# sbc_run; the methods for CmdStan.jl results are tested in BayesianWorkflow.jl.
@testset "sbc_run" begin
    if haskey(ENV, "CMDSTAN")
        m = StanModel("bwsupport_sbc", "
        data { int N; vector[N] y; }
        parameters { real mu; real<lower=0> sigma; }
        model { mu ~ normal(0, 5); sigma ~ exponential(1); y ~ normal(mu, sigma); }")
        sbc = sbc_run(m, rng -> ((mu = 3.0, sigma = 1.0), (N = 20, y = 3 .+ randn(rng, 20))), 3;
            vars = ["mu", "sigma"], M = 50, sampler = Sample(num_samples = 250))
        @test nrow(sbc) == 6 && all(0 .<= sbc.rank .<= 50)
        @test names(sbc) == ["sim", "variable", "rank", "truth", "mean", "sd", "divergent", "max_rhat"]
        # cleanup = true leaves no output files behind
        @test !any(endswith(".csv"), readdir(m.tmpdir))
    else
        @info "CMDSTAN not set: skipping the CmdStan.jl tests"
    end
end
