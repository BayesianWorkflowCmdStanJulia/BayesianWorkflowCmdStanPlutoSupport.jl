# Example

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
