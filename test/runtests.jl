using BayesianWorkflowCmdStanPlutoSupport
using Test

@testset "BayesianWorkflowCmdStanPlutoSupport" begin
    # BayesianWorkflow.jl and CmdStan.jl come with the package
    @test isdefined(@__MODULE__, :StanModel) && isdefined(@__MODULE__, :psisloo)
    @test Base.get_extension(BayesianWorkflow, :CmdStanExt) !== nothing
    @test bw_datadir() == BayesianWorkflow.bw_datadir()
    @test isfile(bw_datadir("golf", "golf_data.txt"))
    include(joinpath(@__DIR__, "test_cmdstan.jl"))
end
