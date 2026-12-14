# Loaded when CmdStan.jl is: the support functions that work on CmdStan.jl results.
module CmdStanExt

using BayesianWorkflowCmdStanPlutoSupport
import BayesianWorkflowCmdStanPlutoSupport: posterior_df, fit_summary, distr, stanc_warnings,
    draws_matrix, sbc_run, sbc_rank, rhat, plot_model_coef, estimparam
using CmdStan
using DataFrames, Distributions, Random, Statistics

function posterior_df(fit::StanResult)
    df = DataFrame(fit)
    select!(df, Not(Cols(:chain, :draw, r"__$")))
end
posterior_df(q::QuapResult) = posterior_df(q.laplace)

function fit_summary(fit::StanResult, pars = nothing; kwargs...)
    df = DataFrame(stan_summary(fit; kwargs...))
    isnothing(pars) && return df
    want = string.(pars)
    keep = [any(p -> n == p || startswith(n, p * "["), want) for n in df.name]
    df[keep, :]
end

function distr(q::QuapResult)
    length(q.mode) == 1 && return Normal(q.mode[1], sqrt(q.vcov[1, 1]))
    MvNormal(q.mode, (q.vcov + q.vcov') / 2)
end

function stanc_warnings(source::AbstractString; pedantic::Bool = true)
    dir = mktempdir()
    file = joinpath(dir, "model.stan")
    write(file, source)
    stanc = joinpath(cmdstan_home(), "bin", "stanc")
    flags = pedantic ? ["--warn-pedantic"] : String[]
    err = IOBuffer()
    cmd = `$stanc $flags $file --o $(joinpath(dir, "model.hpp"))`
    ok = success(pipeline(ignorestatus(cmd); stdout = devnull, stderr = err))
    msg = replace(String(take!(err)), file => "model.stan")
    ok || error("stanc could not compile the program:\n" * msg)
    msg
end
stanc_warnings(m::StanModel; kwargs...) = stanc_warnings(m.source; kwargs...)

function draws_matrix(fit::StanResult, name)
    df = DataFrame(fit)
    chains = sort(unique(df.chain))
    reduce(hcat, [Float64.(df[df.chain .== c, string(name)]) for c in chains])
end

function sbc_run(model, generate, S::Integer; vars, M::Integer=100, sampler=Sample(),
        seed::Integer=1, ntasks::Integer=1, cleanup::Bool=true, kwargs...)
    rng = Random.Xoshiro(seed)
    sims = [generate(rng) for _ in 1:S]
    results = asyncmap(1:S; ntasks) do s
        truth, data = sims[s]
        fit = stan(model, sampler; data, seed=seed + s, throw_on_error=false, kwargs...)
        df = try
            DataFrame(fit)
        catch
            DataFrame()
        end
        cleanup && _remove_run_files(fit)
        nrow(df) == 0 && return NamedTuple[]
        n = nrow(df)
        keep = round.(Int, range(1, n; length=min(M, n)))
        div = hasproperty(df, :divergent__) ? sum(df.divergent__) : 0
        chains = hasproperty(df, :chain) ? sort(unique(df.chain)) : [1]
        chain_matrix(v) = hasproperty(df, :chain) ?
            reduce(hcat, [Float64.(df[df.chain .== c, string(v)]) for c in chains]) :
            reshape(Float64.(df[!, string(v)]), :, 1)
        mr = maximum(v -> rhat(chain_matrix(v)), vars)
        rrng = Random.Xoshiro(seed + 100_000 + s)
        map(vars) do v
            x = df[!, string(v)]
            t = truth[v isa Symbol ? v : Symbol(v)]
            (sim=s, variable=string(v), rank=sbc_rank(t, x[keep]; rng=rrng),
             truth=t, mean=mean(x), sd=std(x), divergent=div, max_rhat=mr)
        end
    end
    DataFrame(reduce(vcat, results; init=NamedTuple[]))
end

# Delete the files a finished run left in the model's directory.
function _remove_run_files(fit)
    hasproperty(fit, :output_files) || return
    files = String[fit.output_files; fit.log_files; fit.init_files; fit.diagnostic_files; fit.profile_files]
    fit.data_file === nothing || push!(files, fit.data_file)
    foreach(f -> rm(f; force=true), files)
end

function plot_model_coef(fits::Vector{<:StanResult}, pars::Vector{Symbol};
        fig = "", title = "")
    mnames = [first(f.model.name, 9) for f in fits]
    s = Vector{NamedTuple}(undef, length(fits))
    for (i, f) in enumerate(fits)
        df = posterior_df(f)
        m, l, u = estimparam(df)
        s[i] = NamedTuple(Symbol(par) => (mean = m[j], lower = l[j], upper = u[j])
            for (j, par) in enumerate(names(df)))
    end
    plot_model_coef(s, pars; mnames, fig, title)
end

end # module
