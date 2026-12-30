vim.diagnostic.config({
    signs = { text = { ERROR = '●', WARN = '●', INFO = '●', HINT = '●' } },
    jump = {
        on_jump = function (_, bufnr)
            -- Show the diagnostic modal when jumping with ]d / [d
            vim.diagnostic.open_float({ bufnr = bufnr, scope = 'cursor', focus = false })
        end
    }
})

vim.api.nvim_create_autocmd('LspAttach', {
    callback = function (args)
        local client = assert(vim.lsp.get_client_by_id(args.data.client_id))

        if client:supports_method('textDocument/completion') then
            local provider = assert(client.server_capabilities.completionProvider)
            local chars = provider.triggerCharacters or {}

            for c in ('ABCDEFGHIJKLMNOPQRSTUVWXYZ_abcdefghijklmnopqrstuvwxyz'):gmatch('.') do
                if not vim.list_contains(chars, c) then
                    table.insert(chars, c)
                end
            end

            provider.triggerCharacters = chars
            vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
        end

        if client:supports_method('textDocument/formatting') then
            vim.api.nvim_create_autocmd('BufWritePre', {
                buffer = args.buf,
                callback = function () vim.lsp.buf.format { bufnr = args.buf, id = client.id } end
            })
        end
    end
})

vim.lsp.enable({ 'clangd', 'emmylua_ls' })
