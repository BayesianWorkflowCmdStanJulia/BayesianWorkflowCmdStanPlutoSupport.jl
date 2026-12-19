# BayesianWorkflowCmdStanPlutoSupport.jl

The support package of the [BayesianWorkflowCmdStanPluto.jl](https://github.com/BayesianWorkflowCmdStanJulia/BayesianWorkflowCmdStanPluto.jl) notebooks, which work through *Bayesian Workflow* (Gelman, Vehtari, McElreath et al.) with Stan, through [CmdStan.jl](https://github.com/StanJulia/CmdStan.jl) v7, and [Pluto](https://plutojl.org). It re-exports [BayesianWorkflow.jl](https://github.com/BayesianWorkflowCmdStanJulia/BayesianWorkflow.jl), the shared base of the three notebook projects (the datasets, via `bw_datadir`, summaries, convergence diagnostics, PSIS-LOO, simulation-based calibration and the plots), and CmdStan.jl. Its own function is `sbc_run`, simulation-based calibration checking of a `StanModel`.

## Usage

To work through the book, you don't install this package yourself: use the [BayesianWorkflowCmdStanPluto.jl](https://github.com/BayesianWorkflowCmdStanJulia/BayesianWorkflowCmdStanPluto.jl) notebooks. Their project depends on this package, so installing the notebook project (`Pkg.instantiate()`) installs it, together with BayesianWorkflow.jl, and each notebook loads it with one `using` line. [Running the notebooks](https://bayesianworkflowcmdstanjulia.github.io/BayesianWorkflow.jl/dev/#Running-the-notebooks) shows the steps.

The [BayesianWorkflow.jl documentation](https://bayesianworkflowcmdstanjulia.github.io/BayesianWorkflow.jl/dev/) describes the three notebook projects and how the packages fit together.

## Installation (for updates or maintenance)

Add the package yourself only to work on it, or to use its functions outside the notebooks:

```julia
julia> using Pkg
julia> Pkg.add("BayesianWorkflowCmdStanPlutoSupport")
```

This installs the latest registered version. To work on the package, clone it:

```
$ cd ~/.julia/dev
$ git clone https://github.com/BayesianWorkflowCmdStanJulia/BayesianWorkflowCmdStanPlutoSupport.jl.git BayesianWorkflowCmdStanPlutoSupport
$ cd BayesianWorkflowCmdStanPlutoSupport
$ julia --project=. -e 'using Pkg; Pkg.instantiate()'
```

This installs BayesianWorkflow.jl from the registry. To change both packages together, clone BayesianWorkflow.jl as well and run `Pkg.develop(path = "../BayesianWorkflow")` in the package's environment.

Julia 1.11 or later. Sampling also needs a [CmdStan](https://mc-stan.org/docs/cmdstan-guide/installation.html) installation (≥ 2.40), with the environment variable `CMDSTAN` set to its folder; see the CmdStan.jl README.

## Pages

* [Contents](@ref): the functions for CmdStan.jl results, and `sbc_run`;
* [Example](@ref): a normal model with CmdStan.jl;
* [Functions](@ref): the reference of the package's functions.

## License

The code in this package is released under the [MIT License](https://github.com/BayesianWorkflowCmdStanJulia/BayesianWorkflowCmdStanPlutoSupport.jl/blob/main/LICENSE.md). The datasets come with BayesianWorkflow.jl and remain under the terms of their original sources.

## Questions and issues

Please open an [issue](https://github.com/BayesianWorkflowCmdStanJulia/BayesianWorkflowCmdStanPlutoSupport.jl/issues) for problems or questions. Pull requests are welcome.
