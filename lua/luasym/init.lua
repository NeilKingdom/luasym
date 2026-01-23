local module = {}

module._on_attach = {}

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
    -- [listed=false, scratch=true]
    local buf = vim.api.nvim_create_buf(false, true)

    local width = 40
    local height = 10
    local row = (vim.o.lines - height) / 2
    local col = (vim.o.columns - width) / 2

    local win = vim.api.nvim_open_win(buf, true, {
        relative = 'editor',
        width = width,
        height = height,
        row = row,
        col = col,
        style = 'minimal',
        border = 'rounded'
    })

    vim.api.nvim_buf_set_lines(buf, 0, -1, false, {
        "Hello World"
    })
end

return module
