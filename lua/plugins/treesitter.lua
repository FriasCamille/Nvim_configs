return {
  'nvim-treesitter/nvim-treesitter',
  build = ':TSUpdate',
  lazy = false,
  config = function()
    require("nvim-treesitter").setup({
      ensure_installed = { "lua", "python", "javascript", "c", "cpp" }, -- lenguajes
      highlight = { enable = true },
      indent = { enable = true },
    })
  end, 
}
