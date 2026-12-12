# Simulation-based calibration checking (SBC), Chapter 14 of Bayesian Workflow.

"""
    sbc_rank(truth, draws; rng = Random.default_rng())

Rank of `truth` among the posterior `draws`: the number of draws smaller than
`truth`, an integer in `0:length(draws)`. Ties are broken uniformly at random.
"""
function sbc_rank(truth::Real, draws::AbstractVector{<:Real}; rng::AbstractRNG=Random.default_rng())
    below = count(<(truth), draws)
    ties = count(==(truth), draws)
    below + (ties > 0 ? rand(rng, 0:ties) : 0)
end

"""
    sbc_gamma(ranks, M)

The γ statistic of eq. (14.1) for SBC `ranks` in `0:M`: twice the smallest
two-sided binomial tail probability of the empirical CDF of the ranks at the points
`z_i = i / (M + 1)`, `i = 1, ..., M`. Small values mean non-uniform ranks; compare
with `sbc_gamma_threshold`.
"""
function sbc_gamma(ranks::AbstractVector{<:Integer}, M::Integer)
    S = length(ranks)
    sorted = sort(ranks)
    minimum(1:M) do i
        R = searchsortedfirst(sorted, i) - 1          # ranks smaller than i
        d = Binomial(S, i / (M + 1))
        2 * min(cdf(d, R), 1 - cdf(d, R - 1))
    end
end

"""
    sbc_gamma_threshold(S, M; prob = 0.95, nsim = 2000, rng = Xoshiro(1))

The `1 - prob` quantile of `sbc_gamma` for `S` uniform ranks in `0:M`, by
simulation. A `γ` below it means the ECDF leaves the `prob` simultaneous band.
"""
function sbc_gamma_threshold(S::Integer, M::Integer; prob::Real=0.95, nsim::Integer=2000,
        rng::AbstractRNG=Random.Xoshiro(1))
    quantile([sbc_gamma(rand(rng, 0:M, S), M) for _ in 1:nsim], 1 - prob)
end

"""
    sbc_ecdf_band(S, M; prob = 0.95, nsim = 2000, rng = Xoshiro(1))

Simultaneous `prob` band for the ECDF of `S` uniform ranks in `0:M`. Returns
`(z, lo, hi)` with `z_i = i / (M + 1)`; plot the ECDF of `ranks ./ (M + 1)` minus `z`
against the band minus `z` for the ECDF difference plot of Figure 14.4.
"""
function sbc_ecdf_band(S::Integer, M::Integer; prob::Real=0.95, nsim::Integer=2000,
        rng::AbstractRNG=Random.Xoshiro(1))
    γ = sbc_gamma_threshold(S, M; prob, nsim, rng)
    z = collect((1:M) ./ (M + 1))
    dists = Binomial.(S, z)
    (z, quantile.(dists, γ / 2) ./ S, quantile.(dists, 1 - γ / 2) ./ S)
end

"""
    sbc_run(model, generate, S; vars, M = 100, sampler = Sample(), seed = 1, ntasks = 1, kwargs...)

Run SBC for a `StanModel`. `generate(rng)` returns `(truth, data)`: a NamedTuple
(or Dict) of true values, keyed by the names in `vars`, and the data for Stan.
All `S` datasets are generated first; then the model is fit to each with `sampler`,
the draws of each variable are thinned to `M` nearly independent draws, and the
rank of the true value is computed. `vars` are column names of `DataFrame(fit)`
(e.g. `"beta.1"`). With `ntasks > 1` that many CmdStan runs go on at the same
time (each run's chains are separate processes as well). With `cleanup = true` the
files of each run (output CSVs, logs, data) are removed once its ranks are computed,
which keeps the model's directory small over thousands of runs.

Returns a DataFrame with columns `sim`, `variable`, `rank`, `truth`, `mean`,
`sd`, `divergent` and `max_rhat` (the largest rank-normalized R-hat of `vars`).
Simulations whose fit failed are left out. Further keyword arguments go to `stan`.
"""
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

export sbc_rank, sbc_gamma, sbc_gamma_threshold, sbc_ecdf_band, sbc_run
