# BayesianWorkflowCmdStanPlutoSupport.jl

[![CI](https://github.com/BayesianWorkflowCmdStanJulia/BayesianWorkflowCmdStanPlutoSupport.jl/actions/workflows/CI.yml/badge.svg)](https://github.com/BayesianWorkflowCmdStanJulia/BayesianWorkflowCmdStanPlutoSupport.jl/actions/workflows/CI.yml)

Support functions and datasets for the
[BayesianWorkflowCmdStanPluto.jl](https://github.com/BayesianWorkflowCmdStanJulia/BayesianWorkflowCmdStanPluto.jl) notebooks,
which work through *Bayesian Workflow* using Stan (through
[CmdStan.jl](https://github.com/StanJulia/CmdStan.jl) v7) and Pluto.

Most functions come from
[StatisticalRethinkingCmdStanPlutoSupport.jl](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl),
which took them from StatisticalRethinking.jl and RegressionAndOtherStories.jl.
Collecting only what the notebooks use in one package keeps their dependency tree small.

The overview of all Bayesian Workflow projects is in [BayesianWorkflow.jl](https://github.com/BayesianWorkflowCmdStanJulia/BayesianWorkflow.jl).

## Installation

```julia
julia> using Pkg
julia> Pkg.add("BayesianWorkflowCmdStanPlutoSupport")
```

This package needs Julia 1.11 or later. Sampling also needs a CmdStan installation (≥ 2.40); see the CmdStan.jl README.

## Contents

Always available after `using BayesianWorkflowCmdStanPlutoSupport`:

* Data: `bw_datadir(...)`, the path to the datasets in `data/`, one folder per case study of the book (`bioassay/bioassay.csv`, `multiple_choice/final_exam_responses.csv`, …).
* Summaries and intervals: `model_summary`, `hpdi`, `PI`, `estimparam`, `meanlowerupper`.
* Posterior helpers: `link`, `lin`, `simulate`, `logprob`, `scale!` / `scale_df_cols!`, `sample(df, n)`.
* Model checking and comparison: `lppd`, `psisloo`, `pk_qualify`, `waic`, `var2`, `psis_weights`, `loo_pit`, `importance_weights`, `pit_ecdf_band`, `loo_compare`, `stacking_weights`.
* Convergence diagnostics (as in the R package `posterior`): `draws_matrix`, `rank_normalize`, `rhat`, `rhat_basic`, `ess_bulk`, `ess_tail`, `ess_basic`, `ess_mean`, `ess_quantile`, `mcse_mean`, `mcse_quantile`, `draws_summary`.
* Simulation-based calibration checking: `sbc_rank` gives the rank of a true value among the draws, `sbc_gamma` / `sbc_gamma_threshold` test their uniformity, and `sbc_ecdf_band` gives the simultaneous band of the ECDF difference plot.
* `logistic` (from StatsFuns), `default_figure_resolution`, `notebook_layout(; left, right)` (the page-width `<style>` cell) and `summary_value(ms, :a, :mean)` (one statistic for one parameter from a `fit_summary`/`model_summary` table).
* Re-exported: CSV, DataFrames, Distributions, StatsBase, Statistics, Random, LinearAlgebra,
  NamedArrays, KernelDensity and LaTeXStrings.

Through the package extension `CmdStanExt`, once CmdStan.jl is loaded (`using CmdStan`; since v0.2.0 this package no longer loads it):

  | Function | Does |
  |---|---|
  | `posterior_df(fit)` | draws as a DataFrame, one column per variable element, no `chain`/`draw`/`__` columns |
  | `posterior_df(q)` | the draws of a `quap` result |
  | `fit_summary(fit, [:a, :b])` | `stansummary` rows for those variables (`:b` selects `b[1]`, `b[2]`, …) |
  | `distr(q)` | `Normal` (one parameter) or `MvNormal` from a `quap` result |
  | `stanc_warnings(m)` | stanc's warnings for a model in pedantic mode (CmdStan.jl does not show them) |
  | `draws_matrix(fit, name)` | the draws of one variable element as an iterations × chains matrix |
  | `sbc_run(model, generate, S; vars, M, ntasks, ...)` | fits simulated datasets and collects the ranks of the true values |

Through the package extension `MakieExt`, once Makie (or CairoMakie) is loaded:
`trankplot`, `plot_chains`, `pairplot`, `plot_model_coef` (also for a vector of `StanResult`s, with CmdStan.jl loaded), `sbc_plot` (rank histograms or ECDF differences of an `sbc_run` result) and `getellipsepoints`.

## Usage

```julia
using CairoMakie
using CmdStan
using BayesianWorkflowCmdStanPlutoSupport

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
