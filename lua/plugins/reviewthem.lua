return {
    {
        "KEY60228/reviewthem.nvim",
        config = function()
            require("reviewthem").setup({
                format = {
                    include_diff = false,
                }
            })
        end,

        keys = {
            { "<leader>crs", "<cmd>ReviewThemStart<cr>", desc = "Start review for LLM" },
            { "<leader>cre", "<cmd>ReviewThemSubmit<cr>", desc = "End review + copy to clipboard" },
            { "<leader>crl", "<cmd>ReviewThemSessions<cr>", desc = "List review sessions" },
            { "<leader>crp", "<cmd>ReviewThemPause<cr>", desc = "Pause review session" },
            { "<leader>crx", "<cmd>ReviewThemAbort<cr>", desc = "Destroy review session" },
            { "<leader>crc", "<cmd>ReviewThemAddComment<cr>", desc = "Add new review comment" },
            { "<leader>cru", "<cmd>ReviewThemEditCommit<cr>", desc = "Update comment under cursor" },
            { "<leader>crd", "<cmd>ReviewThemDeleteComment<cr>", desc = "Delete review comment" },
            { "<leader>cra", "<cmd>ReviewThemShowComments<cr>", desc = "Show all comments" },
            { "<leader>crt", "<cmd>ReviewThemTree<cr>", desc = "Toggle tree" },
        },
    },
}
