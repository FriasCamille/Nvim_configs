return {
    'nvimdev/lspsaga.nvim',
    dependencies = {
        'nvim-treesitter/nvim-treesitter', -- opcional
        'nvim-tree/nvim-web-devicons',     -- opcional
    },
    config = function()
        require('lspsaga').setup({})
    end,
}
