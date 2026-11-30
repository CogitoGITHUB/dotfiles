-- /012 markdown.lua
return {
  'MeanderingProgrammer/render-markdown.nvim',
  dependencies = {
    'nvim-treesitter/nvim-treesitter',
    'nvim-mini/mini.nvim',
  },
  ft = { 'markdown' },
  opts = {
    enabled = true,
    render_modes = { 'n', 'c', 't' },
    heading = {
      enabled = true,
      sign = false,
      position = 'inline',
      icons = { '󰼏 ', '󰎨 ', '󰼑 ', '󰎲 ', '󰼓 ', '󰎴 ' },
      width = 'full',
      backgrounds = {
        'RenderMarkdownH1Bg',
        'RenderMarkdownH2Bg',
        'RenderMarkdownH3Bg',
        'RenderMarkdownH4Bg',
        'RenderMarkdownH5Bg',
        'RenderMarkdownH6Bg',
      },
    },
    code = {
      enabled = true,
      style = 'full',
      position = 'left',
      border = 'thin',
    },
    dash = { enabled = true },
    bullet = { enabled = true },
    checkbox = { enabled = true },
    quote = { enabled = true },
    pipe_table = { enabled = true },
    link = { enabled = true },
  },
  config = function(_, opts)
    require('render-markdown').setup(opts)
    require('render-markdown').enable()
  end,
}
