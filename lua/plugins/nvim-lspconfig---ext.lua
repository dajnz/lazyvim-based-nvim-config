return {
    {
        "neovim/nvim-lspconfig",
        opts = function(_, opts)
            -- Disabling default virtual diagnostics text, it is enough to have icons + diagnostics jumps + search by all diagnostics
            opts.diagnostics.virtual_text = false

            opts.servers = {
                ts_ls = {
                    filetypes = {
                        "typescript",
                        "javascript",
                        "typescriptreact",
                        "javascriptreact",
                        -- ts_ls should know about Vue files
                        "vue",
                    },
                    init_options = {
                        plugins = {
                            {
                                name = "@vue/typescript-plugin",
                                location = vim.fn.expand(
                                    "$HOME/.local/share/nvim/mason/packages/vue-language-server/node_modules/@vue/typescript-plugin"
                                ),
                                languages = { "vue" },
                            },
                        },
                    },
                },
            }

            return opts
        end,
    },
}
