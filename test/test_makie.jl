using CairoMakie

@testset "Makie extension" begin
    @test Base.get_extension(BayesianWorkflowCmdStanPlutoSupport, :MakieExt) !== nothing

    Random.seed!(1)
    df = DataFrame(a = randn(4000), b = randn(4000))   # 4 chains of 1000 draws

    f = trankplot(df, "a")
    @test f isa Figure
    ax = only(filter(x -> x isa Axis, f.content))
    @test length(ax.scene.plots) == 4 * 81

    @test plot_chains(df, [:a, :b]) isa Figure
    @test pairplot(df[1:200, :]) isa Figure

    s, f = plot_model_coef(df, [:a, :b]; mname="m")
    @test f isa Figure
    @test s[1].a.lower < s[1].a.mean < s[1].a.upper
    s, f = plot_model_coef("m" => df, [:a])
    @test f isa Figure

    sbc = DataFrame(variable = repeat(["a", "b"]; inner = 200), rank = rand(0:99, 400))
    @test sbc_plot(sbc; M = 99) isa Figure
    @test sbc_plot(sbc; M = 99, kind = :hist) isa Figure
end

@testset "plot_model_coef with a long model name" begin
    # label padding used to be negative here (ArgumentError from repeat)
    df = DataFrame(a = randn(100))
    s, f = plot_model_coef(df, [:a]; mname="a_long_model_name")
    @test f isa Figure
end
