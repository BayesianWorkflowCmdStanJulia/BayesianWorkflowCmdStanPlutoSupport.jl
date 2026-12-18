# Contents

After `using BayesianWorkflowCmdStanPlutoSupport`:

* **Everything BayesianWorkflow.jl exports**: the datasets (`bw_datadir`), summaries
  (`model_summary`, `hpdi`, `link`, `simulate`, …), PSIS-LOO and model comparison,
  convergence diagnostics, SBC ranks and bands, and the plots (with Makie or CairoMakie
  loaded). Its
  [documentation](https://bayesianworkflowcmdstanjulia.github.io/BayesianWorkflow.jl/dev/functions/) lists them.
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
