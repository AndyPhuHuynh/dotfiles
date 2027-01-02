return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",

    config = function()
        local treesitter = require("nvim-treesitter")

        treesitter.install({
            -- Programming languages
            "bash",
            "c",
            "cpp",
            "lua",
            "ocaml",
            "powershell",
            "rust",

            -- Build systems
            "cmake",
            "make",

            -- Configuration and data
            "json",
            "toml",
            "yaml",
            "xml",

            -- Documentation
            "markdown",
            "markdown_inline",
            "vim",
            "vimdoc",
            "query",

            -- Git
            "gitcommit",
            "gitignore",
            "diff",
        })
    end,
}
