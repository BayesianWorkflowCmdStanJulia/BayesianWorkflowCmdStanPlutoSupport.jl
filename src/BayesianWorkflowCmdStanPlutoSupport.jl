"""
    BayesianWorkflowCmdStanPlutoSupport

Support functions and datasets for the BayesianWorkflowCmdStanPluto notebooks
(Bayesian Workflow, using Stan through CmdStan.jl and Pluto).

Load CmdStan.jl as well (`using CmdStan`) for the functions on CmdStan.jl
results (`posterior_df`, `fit_summary`, `distr`, `stanc_warnings`, `sbc_run`,
`draws_matrix(fit, name)`): they live in the package extension `CmdStanExt`.
It also has interval and summary helpers, PSIS-LOO / WAIC, convergence
diagnostics and simulation-based calibration checking. Plotting functions live
in the package extension `MakieExt` and become available once Makie or
CairoMakie is loaded.
"""
module BayesianWorkflowCmdStanPlutoSupport

using Reexport

@reexport using CSV, DataFrames, Distributions
@reexport using StatsBase, Statistics, Random, LinearAlgebra
@reexport using NamedArrays, KernelDensity, LaTeXStrings

using PSIS: PSIS
using StatsFuns: logistic, logsumexp
using CategoricalArrays: CategoricalArrays
using DocStringExtensions: SIGNATURES

"""
Default figure size used by the plotting functions and the notebooks.
"""
default_figure_resolution = (1100, 600)

"""
    bw_datadir(parts...)

Path to a dataset shipped with BayesianWorkflowCmdStanPlutoSupport.

### Example
```julia
df = CSV.read(bw_datadir("mydata.csv"), DataFrame)
```
"""
bw_datadir(parts...) = normpath(joinpath(@__DIR__, "..", "data", parts...))

# General helpers (from RegressionAndOtherStories.jl)
include("general/hpdi.jl")
include("general/PI.jl")
include("general/link.jl")
include("general/lin.jl")
include("general/estimparam.jl")
include("general/meanlowerupper.jl")
include("general/simulate.jl")
include("general/logprob.jl")
include("general/model_summary.jl")
include("general/scale.jl")

# Model checking and comparison (from StatisticalRethinking.jl)
include("loo/lppd.jl")
include("loo/psis.jl")
include("loo/pit.jl")
include("loo/compare.jl")
include("loo/sample_dataframe.jl")

# Convergence diagnostics, ESS and MCSE (posterior package)
include("diagnostics/posterior.jl")
include("diagnostics/sbc.jl")

# Functions on CmdStan.jl results (stubs; methods in ext/CmdStanExt.jl)
include("stan/results.jl")
include("notebook/layout.jl")

# Internal utilities for the plotting extension
include("utilities/bin_vector.jl")
include("utilities/rank_vector.jl")

# Function stubs filled in by the Makie extension
include("plotting/stubs.jl")

export
    default_figure_resolution,
    bw_datadir,
    logistic,
    posterior_df,
    fit_summary,
    summary_value,
    stanc_warnings,
    distr,
    notebook_layout

end # module
