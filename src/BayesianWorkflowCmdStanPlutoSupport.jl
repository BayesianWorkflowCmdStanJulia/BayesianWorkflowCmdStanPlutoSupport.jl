"""
    BayesianWorkflowCmdStanPlutoSupport

The package the BayesianWorkflowCmdStanPluto notebooks load: it re-exports
BayesianWorkflow.jl (the datasets, `bw_datadir`, and the functions shared by the
three notebook projects) and CmdStan.jl. Loading CmdStan.jl activates
BayesianWorkflow.jl's CmdStan extension: `posterior_df`, `fit_summary`, `distr`,
`draws_matrix`, `loglik` and `stanc_warnings` of CmdStan.jl results.

Its own function is `sbc_run`, simulation-based calibration checking of a
`StanModel`.
"""
module BayesianWorkflowCmdStanPlutoSupport

using Reexport

@reexport using BayesianWorkflow, CmdStan

include("sbc_run.jl")

export sbc_run

end # module
