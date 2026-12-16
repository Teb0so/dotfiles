vim.pack.add({
    { src = "https://github.com/goolord/alpha-nvim" },
})

local alpha_status_ok, alpha = pcall(require, "alpha")
if not alpha_status_ok then
    return
end

local dashboard = require "alpha.themes.dashboard"
dashboard.section.header.val = {
    "", "", "", "", "", "", "", "", "", "", "", "", "", "",
}
dashboard.section.buttons.val = {
    dashboard.button("e", "- " .. " New file", "<CMD>enew<CR>"),
    dashboard.button("SPACE ff", "- " .. " Find file", "<CMD>FzfLua files<CR>"),
    dashboard.button("SPACE fg", "- " .. " Find text", "<CMD>FzfLua live_grep<CR>"),
    dashboard.button("SPACE fo", "- " .. " Change OPTS", "<CMD>FzfLua live_grep<CR>"),
    dashboard.button("c", "- " .. " Config", ":e $MYVIMRC <CR>"),
    dashboard.button("q", "- " .. " Quit", ":qa<CR>"),
}

dashboard.section.header.opts.hl = "Include"
dashboard.section.buttons.opts.hl = "Keyword"

dashboard.opts.opts.noautocmd = true
alpha.setup(dashboard.opts)

-- Image

if vim.fn.argc() == 0 then
    local width = 40
    local screen_width = vim.o.columns

    local x = math.floor((screen_width - width) / 2)


    local image_status_ok, image = pcall(require, "image")
    if not image_status_ok then
        return
    end
    local img = image.from_file(
        vim.fn.stdpath("config") .. "/assets/dashboard.png",
        {
            x = x,
            y = 2,
            width = 40,
            height = 15,
        }
    )

    img:render()
end
