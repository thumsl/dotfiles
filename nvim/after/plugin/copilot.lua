require('copilot').setup()
-- {
--     panel = {
--         enabled = true,
--         auto_refresh = false,
--         keymap = {
--             jump_prev = "[[",
--             jump_next = "]]",
--             accept = "<CR>",
--             refresh = "gr",
--             open = "<M-CR>"
--         },
--         layout = {
--             position = "bottom", -- | top | left | right
--             ratio = 0.4
--         },
--     },
--     suggestion = {
--         enabled = true,
--         auto_trigger = true,
--         debounce = 75,
--         keymap = {
--             accept_word = false,
--             accept_line = false,
--             next = "<S-Tab]>",
--             prev = "<C-Tab>",
--             dismiss = "<C-x>",
--         },
--     },
--     filetypes = {
--         ["."] = true,
--     },
--     copilot_node_command = 'node', -- Node.js version must be > 18.x
--     server_opts_overrides = {},
-- })

-- vim.keymap.set('i', '<Tab>', function()
--     if require("copilot.suggestion").is_visible() then
--         require("copilot.suggestion").accept()
--     else
--         vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Tab>", true, false, true), "n", false)
--     end
-- end, { desc = "Super Tab" })
--
--
--
-- vim.keymap.set('i', '<Tab>', function()
--     if require("copilot.suggestion").is_visible() then
--         return require("copilot.suggestion").accept()
--     else
--         return vim.api.nvim_replace_termcodes("<Tab>", true, false, true)
--     end
-- end, { desc = "Super Tab", expr = true })
--
--
vim.keymap.set('i', '<Tab>', function()
    local copilot = require("copilot.suggestion")
    local visible = copilot.is_visible()
    vim.notify("Copilot visible: " .. tostring(visible))
    if visible then
        local accept_result = copilot.accept()
        vim.notify("Copilot accept result: " .. tostring(accept_result))
        return accept_result
    else
        local tab = vim.api.nvim_replace_termcodes("<Tab>", true, false, true)
        vim.notify("Inserting Tab: " .. tostring(tab))
        return tab
    end
end, { desc = "Super Tab", expr = true })
