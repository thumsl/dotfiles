vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.autoindent = true
vim.o.clipboard = "unnamedplus"
vim.o.number = true
vim.o.relativenumber = true
vim.o.showmatch = true
vim.o.showcmd = true
vim.o.ignorecase = all
vim.o.smartcase = true
vim.o.hlsearch = true

vim.o.undofile = true
vim.o.undodir = vim.fn.expand('~/.config/nvim/undodir')
vim.o.undolevels = 1000
vim.o.undoreload = 10000
vim.o.list = true

-- Global mappings.
-- See `:help vim.diagnostic.*` for documentation on any of the below functions
-- vim.keymap.set('n', '<space>e', vim.diagnostic.open_float)
vim.keymap.set('n', '[d', vim.diagnostic.goto_prev)
vim.keymap.set('n', ']d', vim.diagnostic.goto_next)
vim.keymap.set('n', '<space>q', vim.diagnostic.setloclist)

-- Force background color to be black (000000)
vim.cmd('highlight Normal guibg=NONE ctermbg=NONE')
-- nvim plugins
--
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- "hrsh7th/nvim-cmp",
-- "hrsh7th/cmp-nvim-lsp",
-- "petertriho/cmp-git",
-- "hrsh7th/cmp-buffer",
-- "hrsh7th/cmp-path",
--
plugins = {
    "neovim/nvim-lspconfig",
    "L3MON4D3/LuaSnip",
    "nvim-lua/plenary.nvim",
    "nvim-lua/popup.nvim",
    "nvim-telescope/telescope.nvim",
    "nvim-telescope/telescope-fzy-native.nvim",
    {
        "andymass/vim-matchup",
        event = "VimEnter",
    },
    {
        "glacambre/firenvim",
        run = function()
            vim.fn["firenvim#install"](0)
        end,
    },
    { "tjdevries/colorbuddy.vim", { "nvim-treesitter/nvim-treesitter", opt = true } },
    { "sainnhe/sonokai" },
    { "numToStr/Comment.nvim", config = function() require("Comment").setup() end },
    { "nvim-treesitter/nvim-treesitter", run = ":TSUpdate" },
    { "nvim-treesitter/playground" },
    { "nvim-treesitter/nvim-treesitter-textobjects" },
    { "nvim-treesitter/nvim-treesitter-refactor" },
    { "nvim-treesitter/nvim-treesitter-context" },
    { "nvim-lua/lsp-status.nvim" },
    { "nvim-lua/lsp_extensions.nvim" },
    { "ray-x/lsp_signature.nvim" },
}
