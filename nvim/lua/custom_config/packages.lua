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

-- Git integration
fugitive = "tpope/vim-fugitive"

-- LSP, Linters, etc package manager
mason = "williamboman/mason.nvim"

-- lsp integration/config
lsp_config = "neovim/nvim-lspconfig"

cmp_nvim = "hrsh7th/nvim-cmp"

cmp_nvim_lsp = "hrsh7th/cmp-nvim-lsp"

-- syntax parsing used to language highlight,
-- folding, etc
nvim_tree_sitter = {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  run = ":TSUpdate"
}

-- Color Theme
dracula_ui = {"dracula/vim", name = "dracula" }

-- Fuzzy finder
telescope = {
  'nvim-telescope/telescope.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    -- optional but recommended
    { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
  }
}

-- close end blocks for ruby
nvim_tree_sitter_endwise = "RRethy/nvim-treesitter-endwise"

-- tmux + nvim movement integration/mappings
tmux_navigator = "christoomey/vim-tmux-navigator"

-- cmp autocompletion
cmp = {'hrsh7th/nvim-cmp'}         -- Required

-- cmp lsp integration
cmp_nvim_lsp = {'hrsh7th/cmp-nvim-lsp'}

-- slim syntax highlight since treesitter does not support it yet
vim_slim = "slim-template/vim-slim"

-- statusline
lightline = "itchyny/lightline.vim"

-- vim test
vim_test = "vim-test/vim-test"

dispatch = "tpope/vim-dispatch"

emmet = "mattn/emmet-vim"

luasnip = "L3MON4D3/LuaSnip"

cmp_luasnip = "saadparwaiz1/cmp_luasnip"

-- dependency for molten-nvim
-- no `opts` here: setup() is called from after/plugin/image.lua
image = "3rd/image.nvim"

molten = {
  "benlubas/molten-nvim",
  version = "^1.0.0", -- use version <2.0.0 to avoid breaking changes
  dependencies = { "3rd/image.nvim" },
  build = ":UpdateRemotePlugins",
  init = function()
    -- these are examples, not defaults. Please see the readme
    vim.g.molten_image_provider = "image.nvim"
    vim.g.molten_output_win_max_height = 20
  end,
}

require("lazy").setup({
  cmp,
  cmp_luasnip,
  cmp_nvim,
  cmp_nvim_lsp,
  dispatch,
  dracula_ui,
  emmet,
  fugitive,
  image,
  lightline,
  lsp_config,
  luasnip,
  mason,
  molten,
  nvim_tree_sitter,
  nvim_tree_sitter_endwise,
  telescope,
  tmux_navigator,
  vim_slim,
  vim_test
})

