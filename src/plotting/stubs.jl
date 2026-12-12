function plot_model_coef(df::DataFrame, pars::Vector{Symbol};
    mname="", fig="", title="")

  if length(mname) > 9
    mname = mname[1:9]
  end
 
  s = Vector{NamedTuple}(undef, 1)
  for mindx in 1:1
    m, l, u = estimparam(df)
    d = Dict{Symbol, NamedTuple}()
    for (indx, par) in enumerate(names(df))
      d[Symbol(par)] = (mean=m[indx], lower=l[indx], upper=u[indx])
    end
    s[mindx] =   (; d...)
  end

  plot_model_coef(s, pars; mnames=[mname], fig, title)
end

function plot_model_coef(p::Pair{String, DataFrame}, pars::Vector{Symbol};
    fig="", title="")

  mname = p.first
  if length(mname) > 9
    mname = mname[1:9]
  end
 
  s = Vector{NamedTuple}(undef, 1)
  for mindx in 1:1
    m, l, u = estimparam(p.second)
    d = Dict{Symbol, NamedTuple}()
    for (indx, par) in enumerate(names(p.second))
      d[Symbol(par)] = (mean=m[indx], lower=l[indx], upper=u[indx])
    end
    s[mindx] =   (; d...)
  end

  plot_model_coef(s, pars; mnames=[mname], fig, title)
end


"""

Create a trankplot.

$(SIGNATURES)

## Positional arguments
```julia
* `df::DataFrame` # DataFrame holding the draws
* `param::AbstractString` # Symbol to use
```

## Keyword arguments
```julia
* `bins = 40` # Number of bins
* `n_draws = 1000` # Number of draws in df
* `n_chains = 4` # Number of chains appended in df
* `n_eff = 0` # Effective number of samples
```

"""
function trankplot() end


"""

Plot the traces and densities of the chains.

$(SIGNATURES)

## Positional arguments
```julia
* `df::DataFrame` # DataFrame holding the draws
* `pars::Vector{Symbol}` # Vector of Symbols or Strings to be included
```

## Keyword arguments
```julia
* `no_of_chains = 4` # Number of chains
* 'no_of_draws = 1000' # Number of draws (after warmup) in each chain
```

KernelDensity.jl keyword arguments are passed on to `kde()`.

"""
function plot_chains() end


"""

Pairplot

$(SIGNATURES)

## Positional arguments
```julia
* `df::DataFrame` # DataFrame holding the values
```

"""
function pairplot() end


"""
    sbc_plot(sbc; M = 100, kind = :ecdf_diff, prob = 0.95, bins = 20, ncols = 3, size = nothing)

SBC plot of the ranks in `sbc`, a DataFrame with columns `variable` and `rank`
(as returned by `sbc_run`), one panel per variable (Figures 14.3 and 14.4 of the book).
`kind = :hist` gives rank histograms with the approximate 95% range of a bin count for
uniform ranks; `kind = :ecdf_diff` gives the ECDF of the ranks minus the uniform
CDF with a simultaneous `prob` band. Ranks are in `0:M`. Needs a Makie backend.
"""
function sbc_plot() end


"""
# getellipsepoints

Plot confidence intervals of a covariance matrix.

$(SIGNATURES)

Extended by the Makie extension.

"""
function getellipsepoints() end

function _getellipsepoints() end


export
    plot_model_coef,
    trankplot,
    plot_chains,
    pairplot,
    sbc_plot,
    getellipsepoints,
    _getellipsepoints
