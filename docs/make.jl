using BayesianWorkflowCmdStanPlutoSupport, Documenter

# The package loads CmdStan.jl, which activates BayesianWorkflow.jl's CmdStan extension:
# its docstrings are included as well.
makedocs(
    sitename = "BayesianWorkflowCmdStanPlutoSupport.jl",
    authors = "Rob Goedman and contributors.",
    modules = [BayesianWorkflowCmdStanPlutoSupport, Base.get_extension(BayesianWorkflow, :CmdStanExt)],
    checkdocs = :exports,
    repo = Remotes.GitHub("BayesianWorkflowCmdStanJulia", "BayesianWorkflowCmdStanPlutoSupport.jl"),
    format = Documenter.HTML(prettyurls = haskey(ENV, "GITHUB_ACTIONS"), edit_link = "main"),
    pages = [
        "Home" => "index.md",
        "Contents" => "contents.md",
        "Example" => "example.md",
        "Functions" => "functions.md",
    ],
)

deploydocs(
    repo = "github.com/BayesianWorkflowCmdStanJulia/BayesianWorkflowCmdStanPlutoSupport.jl.git",
    devbranch = "main",
    push_preview = true,
)
