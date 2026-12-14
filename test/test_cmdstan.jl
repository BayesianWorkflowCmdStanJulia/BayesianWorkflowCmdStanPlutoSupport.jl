@testset "CmdStan.jl helpers" begin
    @test Base.get_extension(BayesianWorkflowCmdStanPlutoSupport, :CmdStanExt) !== nothing
    @test notebook_layout() isa HTML
    @test occursin("38%", repr("text/html", notebook_layout(right = "max(200px, 38%)")))

    if haskey(ENV, "CMDSTAN")
        stan_model = "
        data { int N; vector[N] y; }
        parameters { real mu; real<lower=0> sigma; vector[2] b; }
        model { mu ~ normal(0, 5); sigma ~ exponential(1); b ~ normal(0, 1);
                y ~ normal(mu, sigma); }"
        Random.seed!(1)
        m = StanModel("bwsupport", stan_model)
        data = (N = 50, y = randn(50) .+ 3)
        fit = stan(m, Sample(); data, seed = 1)

        post = posterior_df(fit)
        @test names(post) == ["mu", "sigma", "b.1", "b.2"]
        @test nrow(post) == 4000
        @test mean(post.mu) ≈ 3 atol = 0.5

        fs = fit_summary(fit, [:mu, :b, :nothere])
        @test fs.name == ["mu", "b[1]", "b[2]"]
        @test nrow(fit_summary(fit)) > 4

        @test stanc_warnings(m) == ""
        w = stanc_warnings("data { int N; vector[N] y; } parameters { real mu; } model { y ~ normal(mu, 1); }")
        @test occursin("mu has no priors", w)
        @test stanc_warnings("parameters { real mu; } model { mu ~ normal(0, 1); }"; pedantic = false) == ""
        @test_throws ErrorException stanc_warnings("parameters { real mu } model { }")

        q = quap(m; data, init = (mu = 3.0, sigma = 1.0, b = [0.0, 0.0]), seed = 1)
        @test distr(q) isa MvNormal && length(distr(q)) == 4
        @test names(posterior_df(q)) == ["mu", "sigma", "b.1", "b.2"]

        q1 = quap(StanModel("bwsupport1",
            "data { int W; int L; } parameters { real<lower=0, upper=1> p; }
             model { W ~ binomial(W + L, p); }"); data = (W = 6, L = 3), init = (p = 0.5,))
        @test distr(q1) isa Normal
        @test mean(distr(q1)) ≈ 2 / 3 atol = 0.01

        dm = draws_matrix(fit, "mu")
        @test size(dm) == (1000, 4) && dm[:, 1] == post.mu[1:1000]

        sbc = sbc_run(m, rng -> ((mu = 3.0, sigma = 1.0), (N = 20, y = 3 .+ randn(rng, 20))), 3;
            vars = ["mu", "sigma"], M = 50, sampler = Sample(num_samples = 250))
        @test nrow(sbc) == 6 && all(0 .<= sbc.rank .<= 50)

        s, f = plot_model_coef([fit, fit], [:mu, :sigma])
        @test f isa Figure
        @test s[1].mu.mean ≈ mean(post.mu)
    else
        @info "CMDSTAN not set: skipping the CmdStan.jl tests"
    end
end
