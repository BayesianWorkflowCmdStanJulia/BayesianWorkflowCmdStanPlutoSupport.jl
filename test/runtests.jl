using BayesianWorkflowCmdStanPlutoSupport
using Test

# Without CmdStan.jl the stubs exist but have no methods
@testset "without CmdStan.jl" begin
    @test Base.get_extension(BayesianWorkflowCmdStanPlutoSupport, :CmdStanExt) === nothing
    @test isempty(methods(posterior_df))
    @test !isdefined(Main, :StanModel)
end

using CmdStan

@testset "BayesianWorkflowCmdStanPlutoSupport" begin
    include(joinpath(@__DIR__, "test_general.jl"))
    include(joinpath(@__DIR__, "test_loo.jl"))
    include(joinpath(@__DIR__, "test_diagnostics.jl"))
    include(joinpath(@__DIR__, "test_sbc.jl"))
    include(joinpath(@__DIR__, "test_makie.jl"))
    include(joinpath(@__DIR__, "test_cmdstan.jl"))
end
