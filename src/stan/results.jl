# Functions on CmdStan.jl results. Their methods are in the package extension
# `CmdStanExt` (ext/CmdStanExt.jl), loaded with `using CmdStan`.

"""
    posterior_df(fit::StanResult) -> DataFrame
    posterior_df(q::QuapResult) -> DataFrame

The draws as a `DataFrame` with one column per program variable element
(`"mu"`, `"b.1"`, …), chains stacked: `DataFrame(fit)` without the `chain`,
`draw` and `__` columns. This is what v10's `read_samples(m, :dataframe)`
returned.

For a `QuapResult` these are the draws of the quadratic approximation
(CmdStan's Laplace draws at the mode); v10's `sample(qm)`.

### Example
```julia
fit = stan(m, Sample(); data)
post = posterior_df(fit)
model_summary(post, [:a, :b, :sigma])
```

Defined once CmdStan.jl is loaded (`using CmdStan`), by the package extension `CmdStanExt`.
"""
function posterior_df end

"""
    fit_summary(fit::StanResult, pars = nothing; kwargs...) -> DataFrame

CmdStan's `stansummary` of `fit` as a `DataFrame`, restricted to `pars`
(Symbols or Strings) when given. A name selects the scalar of that name and
every element of a container (`:b` selects `"b[1]"`, `"b[2]"`, …). Names
that are not in the summary are ignored. Keywords go to `stan_summary`
(e.g. `percentiles = [5.5, 50, 94.5]`).

Replaces v10's `describe(m, [:a, :b])`.

Defined once CmdStan.jl is loaded (`using CmdStan`), by the package extension `CmdStanExt`.
"""
function fit_summary end

"""
    distr(q::QuapResult)

The quadratic approximation as a Distributions.jl distribution: `Normal`
for a model with one parameter, otherwise `MvNormal` over `q.names`
(in that order). Replaces v10's `qm.distr`.

### Example
```julia
q = quap(m; data, init)
lines!(x, pdf.(distr(q), x))
```

Defined once CmdStan.jl is loaded (`using CmdStan`), by the package extension `CmdStanExt`.
"""
function distr end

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
stanc_warnings(\
Defined once CmdStan.jl is loaded (`using CmdStan`), by the package extension `CmdStanExt`.
"""
function stanc_warnings end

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

Defined once CmdStan.jl is loaded (`using CmdStan`), by the package extension `CmdStanExt`.
"""
function sbc_run end

# Summary tables (no CmdStan.jl needed)

"""
    summary_value(ms::DataFrame, par, stat)

The `stat` column of the row for parameter `par` in a summary table:
`model_summary(...)` (rows named in its `parameters` column) or
`fit_summary(...)` (rows named in its `name` column). Replaces v10's
`ms[:a, :mean]` indexing of summary DataFrames.

### Example
```julia
ms = model_summary(post, [:a, :b, :sigma])
summary_value(ms, :a, :mean) .+ summary_value(ms, :b, :mean) .* x
```
"""
function summary_value(ms::DataFrame, par, stat)
    col = "parameters" in names(ms) ? ms.parameters : ms.name
    i = findfirst(==(string(par)), string.(col))
    isnothing(i) && throw(ArgumentError("no row for parameter $(par)"))
    ms[i, Symbol(stat)]
end
