-- /011 treesitter.lua
return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',

  config = function()
    require('nvim-treesitter').setup({
      install_dir = vim.fn.stdpath('data') .. '/site',
    })

    local parsers = {
      'lua', 'vim', 'vimdoc', 'query',
      'python', 'javascript', 'typescript',
      'html', 'css', 'json', 'yaml',
      'bash', 'markdown', 'markdown_inline', 'latex',
      'c', 'cpp', 'rust', 'go',
    }

    vim.api.nvim_create_autocmd('FileType', {
      pattern = {
        'lua', 'vim', 'vimdoc', 'query',
        'python', 'javascript', 'typescript',
        'html', 'css', 'json', 'yaml',
        'sh', 'markdown', 'tex',
        'c', 'cpp', 'rust', 'go',
      },
      callback = function()
        vim.treesitter.start()
      end,
    })
  end,
}
