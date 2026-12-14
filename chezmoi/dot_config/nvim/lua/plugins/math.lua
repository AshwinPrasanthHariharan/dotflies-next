return {
    "pxwg/math-conceal.nvim",
    event = "VeryLazy",
    main = "math-conceal",

    -- Build the optional graphical rendering service
    build = "cargo build --release --manifest-path service/Cargo.toml",

    opts = {
        conceal = {
            "greek",
            "script",
            "math",
            "font",
            "delim",
            "phy",
        },

        ft = {
            "plaintex",
            "tex",
            "context",
            "bibtex",
            "markdown",
            "typst",
        },

        opt = {
            conceallevel = 2,
            concealcursor = "n",
        },

        image = {
            enabled = true,
        },
    },
}
