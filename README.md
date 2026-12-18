# BayesianWorkflowCmdStanPlutoSupport.jl

[![CI](https://github.com/BayesianWorkflowCmdStanJulia/BayesianWorkflowCmdStanPlutoSupport.jl/actions/workflows/CI.yml/badge.svg)](https://github.com/BayesianWorkflowCmdStanJulia/BayesianWorkflowCmdStanPlutoSupport.jl/actions/workflows/CI.yml)
[![Coverage](https://codecov.io/gh/BayesianWorkflowCmdStanJulia/BayesianWorkflowCmdStanPlutoSupport.jl/branch/main/graph/badge.svg)](https://codecov.io/gh/BayesianWorkflowCmdStanJulia/BayesianWorkflowCmdStanPlutoSupport.jl)

The package the [BayesianWorkflowCmdStanPluto.jl](https://github.com/BayesianWorkflowCmdStanJulia/BayesianWorkflowCmdStanPluto.jl) notebooks load,
which work through *Bayesian Workflow* using Stan (through
[CmdStan.jl](https://github.com/StanJulia/CmdStan.jl) v7) and Pluto.

It re-exports [BayesianWorkflow.jl](https://github.com/BayesianWorkflowCmdStanJulia/BayesianWorkflow.jl),
which holds the datasets and the functions the three Bayesian Workflow projects share, and
CmdStan.jl. Its own function is `sbc_run`. One `using BayesianWorkflowCmdStanPlutoSupport`
gives a notebook everything it needs, with the right versions.

The overview of all Bayesian Workflow projects is in [BayesianWorkflow.jl](https://github.com/BayesianWorkflowCmdStanJulia/BayesianWorkflow.jl).

## Installation

```julia
julia> using Pkg
julia> Pkg.add("BayesianWorkflowCmdStanPlutoSupport")
```

Until BayesianWorkflow.jl is registered, this package finds it through `[sources]` at
`../BayesianWorkflow`: clone both into `~/.julia/dev`, next to each other:

```
$ cd ~/.julia/dev
$ git clone https://github.com/BayesianWorkflowCmdStanJulia/BayesianWorkflow.jl.git BayesianWorkflow
$ git clone https://github.com/BayesianWorkflowCmdStanJulia/BayesianWorkflowCmdStanPlutoSupport.jl.git BayesianWorkflowCmdStanPlutoSupport
```

This package needs Julia 1.11 or later. Sampling also needs a CmdStan installation (≥ 2.40); see the CmdStan.jl README.

## Contents

After `using BayesianWorkflowCmdStanPlutoSupport`:

* **Everything BayesianWorkflow.jl exports**: the datasets (`bw_datadir`), summaries
  (`model_summary`, `hpdi`, `link`, `simulate`, …), PSIS-LOO and model comparison,
  convergence diagnostics, SBC ranks and bands, and the plots (with Makie or CairoMakie
  loaded). Its README lists them.
* **CmdStan.jl**, re-exported. That makes BayesianWorkflow.jl's CmdStan extension
  available:

  | Function | Does |
  |---|---|
  | `posterior_df(fit)` | draws as a DataFrame, one column per variable element, no `chain`/`draw`/`__` columns; chains that stopped early are left out, with a warning |
  | `posterior_df(q)` | the draws of a `quap` result |
  | `fit_summary(fit, [:a, :b])` | `stansummary` rows for those variables (`:b` selects `b[1]`, `b[2]`, …) |
  | `distr(q)` | `Normal` (one parameter) or `MvNormal` from a `quap` result |
  | `stanc_warnings(m)` | stanc's warnings for a model in pedantic mode (CmdStan.jl does not show them) |
  | `draws_matrix(fit, name)` | the draws of one variable element as an iterations × chains matrix |
  | `loglik(fit)` | the pointwise log likelihood from the `log_lik` columns |

* **`sbc_run(model, generate, S; vars, M, sampler, ntasks, cleanup, ...)`**: fits `S`
  simulated datasets with a `StanModel` and collects the ranks of the true values, for
  `sbc_gamma`, `sbc_ecdf_band` and `sbc_plot`.

v0.1.0, the first registered version, carried its own copies of the datasets and the
shared functions. `PI`, `lin`, `logprob`, `estimparam`, `meanlowerupper`, `scale!`,
`summary_value`, `pairplot`, `plot_model_coef` and `getellipsepoints`, which no notebook
used, are gone.

## Usage

```julia
using CairoMakie
using BayesianWorkflowCmdStanPlutoSupport     # also loads CmdStan.jl

m = StanModel("normal", "
data { int N; vector[N] y; }
parameters { real mu; real<lower=0> sigma; }
model {
    mu ~ normal(0, 10);
    sigma ~ exponential(1);
    y ~ normal(mu, sigma);
}")

fit = stan(m, Sample(); data = (N = 100, y = randn(100) .+ 3))
fit_summary(fit, [:mu, :sigma])

post = posterior_df(fit)
hpdi(post.mu)
trankplot(post, "mu")
```

## Issues, comments and questions

Please file issues, comments and questions
[here](https://github.com/BayesianWorkflowCmdStanJulia/BayesianWorkflowCmdStanPlutoSupport.jl/issues).
Pull requests are also welcome.
