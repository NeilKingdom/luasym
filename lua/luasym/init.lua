local module = {}

local width = 60
local height = 20
local row = math.floor((vim.o.lines - height) / 2)
local col = math.floor((vim.o.columns - width) / 2)

local parent_win, parent_buf = nil, nil
local tabs_win, tabs_buf = nil, nil

module._on_attach = {}

vim.api.nvim_set_hl(0, "Tab1", {
    fg = "#8899ff",
    bg = "#7733ee"
})

vim.api.nvim_set_hl(0, "Tab1Term", {
    fg = "#7733ee",
    bg = "#1144ee"
})

vim.api.nvim_set_hl(0, "Tab2", {
    fg = "#ffffff",
    bg = "#1144ee"
})

-- Initializes callbacks
function module.on_attach(callback)
    table.insert(module._on_attach, callback)
end

-- Executes callbacks initialized in on_attach()
function module.setup(opts)
    for _, callback in ipairs(module._on_attach) do
        callback()
    end
end

-- Open the TUI window
function module.open_sym_win()
    parent_buf = vim.api.nvim_create_buf(false, true)
    parent_win = vim.api.nvim_open_win(parent_buf, true, {
        relative = 'editor',
        width = width,
        height = height,
        row = row,
        col = col,
        style = 'minimal',
        border = 'rounded',
        title = ' LuaSym ',
        title_pos = 'center',
        zindex = 100,
    })

    tabs_buf = vim.api.nvim_create_buf(false, true)
    tabs_win = vim.api.nvim_open_win(tabs_buf, false, {
        relative = 'win',
        win = parent_win,
        width = width,
        height = 1,
        row = 0,
        col = 0,
        style = 'minimal',
        border = { "", "", "", "", "", "─", "", "" },
        zindex = 200,
    })

    vim.api.nvim_buf_set_lines(tabs_buf, 0, -1, false, {
        " Math  Philosophy  Emojis "
    })

    vim.api.nvim_buf_set_lines(parent_buf, 0, -1, false, {
        "", "", "", " √ "
    })

    local ns = vim.api.nvim_create_namespace("my_namespace")
    vim.api.nvim_buf_add_highlight(tabs_buf, ns, "Tab1", 0, 0, 6)
    vim.api.nvim_buf_add_highlight(tabs_buf, ns, "Tab1Term", 0, 6, 7)
    vim.api.nvim_buf_add_highlight(tabs_buf, ns, "Tab2", 0, 7, 21)

    -- Focus parent window
    vim.api.nvim_set_current_win(parent_win)
    vim.api.nvim_win_set_cursor(parent_win, {3, 0})
end

function module.close_sym_win()
    if tabs_win and vim.api.nvim_win_is_valid(tabs_win) then
        vim.api.nvim_win_close(tabs_win, true)
        tabs_win = nil
    end
    if tabs_buf and vim.api.nvim_buf_is_valid(tabs_buf) then
        vim.api.nvim_buf_delete(tabs_buf, { force = true })
    end

    if parent_win and vim.api.nvim_win_is_valid(parent_win) then
        vim.api.nvim_win_close(parent_win, true)
        parent_win = nil
    end
    if parent_buf and vim.api.nvim_buf_is_valid(parent_buf) then
        vim.api.nvim_buf_delete(parent_buf, { force = true })
    end
end

return module
