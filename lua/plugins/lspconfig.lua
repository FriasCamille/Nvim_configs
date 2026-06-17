return {
    'neovim/nvim-lspconfig',
    config = function()
        -- Configurar servidor
        vim.lsp.config('ts_ls', {})

        -- Activarlo
        vim.lsp.enable('ts_ls')
    end,
}
