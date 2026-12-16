vim.pack.add({
    { src = "https://github.com/3rd/image.nvim" },
})

require("image").setup({
    backend = "sixel",
    processor = "magick_cli",
})
