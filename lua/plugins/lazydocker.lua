---------
-- Plugin for convenient managing Docker compose services like LazyGit
---------

return {
    "mgierada/lazydocker.nvim",
    dependencies = { "akinsho/toggleterm.nvim" },
    config = function()
        require("lazydocker").setup({
            -- valid options are "single" | "double" | "shadow" | "curved"
            border = "curved",
            -- width of the floating window (0-1 for percentage, >1 for absolute columns)
            width = 0.9,
            -- height of the floating window (0-1 for percentage, >1 for absolute rows)
            height = 0.9,
        })
    end,
    event = "BufRead",
    keys = {
        {
            "<leader>ld",
            function()
                require("lazydocker").open()
            end,
            desc = "Open Lazydocker floating window",
        },
    },
}
