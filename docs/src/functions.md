```@meta
CurrentModule = BayesianWorkflowCmdStanPlutoSupport
```

# Functions

The functions this package adds to
[BayesianWorkflow.jl](https://bayesianworkflowcmdstanjulia.github.io/BayesianWorkflow.jl/dev/functions/), which it re-exports.

```@docs
BayesianWorkflowCmdStanPlutoSupport
```

## Simulation-based calibration

```@docs
sbc_run
```

## CmdStan.jl results

These methods come from BayesianWorkflow.jl's CmdStan extension, which is active as
soon as this package is loaded. `fit_summary`, `draws_matrix`, `loglik` and
`stanc_warnings` are described in
[BayesianWorkflow.jl's functions](https://bayesianworkflowcmdstanjulia.github.io/BayesianWorkflow.jl/dev/functions/).

```@docs
posterior_df
distr
```
