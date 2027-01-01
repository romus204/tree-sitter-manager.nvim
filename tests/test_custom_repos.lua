local T = new_set({ hooks = { post_case = child.cleanup } })

T["local"] = MiniTest.new_set({
    hooks = {
        pre_case = function()
            local info = {
                url = "/home/sroeca/src/pappasam/tree-sitter-console",
                branch = "main",
                queries = "queries",
            }
            child.setup({ languages = { console = { install_info = info } } })
        end,
    },
})
T["local"].fail = function()
    er(function()
        child.install("console")
    end, "does not exist")
end

T.queries = MiniTest.new_set({
    hooks = {
        pre_case = function()
            local info = {
                revision = "c9ef947ec67fb6b500d5def4f5e09b56990a9f91",
                url = "https://github.com/acristoffers/tree-sitter-matlab",
                queries = "queries/neovim",
            }
            child.setup({ languages = { perl = { install_info = info } } })
        end,
    },
})
T.queries.pass = function()
    child.install("matlab")
    child.works("matlab", "highlights")
end
T.queries.fail = function()
    child.lua("config.effective_repos.matlab.install_info.queries = 'queries'")
    child.install("matlab")
    child.fails("matlab", "highlights")
end

return T
