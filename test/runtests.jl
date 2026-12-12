using BayesianWorkflowCmdStanPlutoSupport
using Test

@testset "BayesianWorkflowCmdStanPlutoSupport" begin
    include(joinpath(@__DIR__, "test_general.jl"))
    include(joinpath(@__DIR__, "test_loo.jl"))
    include(joinpath(@__DIR__, "test_diagnostics.jl"))
    include(joinpath(@__DIR__, "test_sbc.jl"))
    include(joinpath(@__DIR__, "test_makie.jl"))
    include(joinpath(@__DIR__, "test_cmdstan.jl"))
end
