"""
    stanc_warnings(source::AbstractString; pedantic = true) -> String
    stanc_warnings(m::StanModel; pedantic = true) -> String

The warnings stanc gives for a Stan program, with `--warn-pedantic` when
`pedantic = true` (as cmdstanr's `cmdstan_model(file, pedantic = TRUE)`).
Returns an empty string when there are none. Throws an `ErrorException` with
stanc's message if the program does not compile.

CmdStan.jl does not show these warnings when a model builds.

### Example
```julia
stanc_warnings(\"""
data { int N; vector[N] y; }
parameters { real mu; }
model { y ~ normal(mu, 1); }
\""")      # "… The parameter mu has no priors. …"
```
"""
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
