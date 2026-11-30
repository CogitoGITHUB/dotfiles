-- Markdown workspace: rendering, navigation and editing

return {
  'MeanderingProgrammer/render-markdown.nvim',
  dependencies = {
    'nvim-treesitter/nvim-treesitter',
  },
  ft = { 'markdown' },

  opts = {
    enabled = true,
    render_modes = { 'n', 'c', 't' },

    heading = {
      enabled = true,
      sign = false,
      position = 'inline',
      icons = {
        '󰼏 ', '󰎨 ', '󰼑 ', '󰎲 ', '󰼓 ', '󰎴 ',
      },
      width = 'full',
      backgrounds = {
        'RenderMarkdownH1Bg',
        'RenderMarkdownH2Bg',
        'RenderMarkdownH3Bg',
        'RenderMarkdownH4Bg',
        'RenderMarkdownH5Bg',
        'RenderMarkdownH6Bg',
      },
      foregrounds = {
        'RenderMarkdownH1',
        'RenderMarkdownH2',
        'RenderMarkdownH3',
        'RenderMarkdownH4',
        'RenderMarkdownH5',
        'RenderMarkdownH6',
      },
      border = { true, true, false, false, false, false },
      border_prefix = true,
      above = '━',
      below = '━',
    },

    code = {
      enabled = true,
      style = 'full',
      position = 'left',
      width = 'full',
      border = 'thin',
    },

    paragraph = { enabled = true },
    dash = { enabled = true, icon = '─' },
    bullet = { enabled = true },
    checkbox = { enabled = true },
    quote = { enabled = true },
    pipe_table = { enabled = true },
    link = { enabled = true },
  },

  config = function(_, opts)
    require('render-markdown').setup(opts)
    require('render-markdown').enable()

    local black = '#000000'
    local white = '#ffffff'
    local red = '#d00000'

    local function highlights()
      for i = 1, 6 do
        vim.api.nvim_set_hl(0, 'RenderMarkdownH' .. i, {
          fg = red, bg = white, bold = true,
        })

        vim.api.nvim_set_hl(0, 'RenderMarkdownH' .. i .. 'Bg', {
          fg = black, bg = white, bold = true,
        })
      end

      local groups = {
        RenderMarkdownCode = { fg = black, bg = white },
        RenderMarkdownCodeInline = { fg = black, bg = white },
        RenderMarkdownCodeBorder = { fg = red, bg = white },
        RenderMarkdownCodeInfo = { fg = red, bg = white, bold = true },
        RenderMarkdownBullet = { fg = red, bg = white },
        RenderMarkdownDash = { fg = red, bg = white },
        RenderMarkdownQuote = { fg = black, bg = white },
        RenderMarkdownLink = { fg = red, bg = white, underline = true },
        RenderMarkdownWikiLink = { fg = red, bg = white, underline = true },
        RenderMarkdownUnchecked = { fg = red, bg = white },
        RenderMarkdownChecked = { fg = red, bg = white, bold = true },
        RenderMarkdownTableHead = { fg = black, bg = white, bold = true },
        RenderMarkdownTableRow = { fg = black, bg = white },
        RenderMarkdownSign = { fg = red, bg = white },
        RenderMarkdownSuccess = { fg = red, bg = white, bold = true },
        RenderMarkdownInfo = { fg = red, bg = white },
        RenderMarkdownHint = { fg = red, bg = white },
        RenderMarkdownWarn = { fg = red, bg = white, bold = true },
        RenderMarkdownError = { fg = red, bg = white, bold = true },
      }

      for group, style in pairs(groups) do
        vim.api.nvim_set_hl(0, group, style)
      end

      vim.api.nvim_set_hl(0, '@markup.heading', {
        fg = black, bold = true,
      })
      vim.api.nvim_set_hl(0, '@markup.strong', {
        fg = black, bold = true,
      })
      vim.api.nvim_set_hl(0, '@markup.italic', {
        fg = black, italic = true,
      })
    end

    highlights()

    vim.api.nvim_create_autocmd('ColorScheme', {
      callback = highlights,
    })

    -- The Action-Plan vault is the default Markdown workspace.
    local vault = vim.fn.expand('~/Action-Plan')

    local function notes()
      local files = vim.fn.globpath(vault, '**/*.md', false, true)
      local result = {}

      for _, file in ipairs(files) do
        if not file:find('/.Trash/', 1, true) then
          table.insert(result, file)
        end
      end

      table.sort(result)
      return result
    end

    local function normalize(value)
      return value:lower():gsub('[^%w]', '')
    end

    local function find_note(target)
      target = vim.trim(target)
      target = target:gsub('%.md$', '')

      local current = vim.fn.expand('%:p:h')
      local candidates = {
        current .. '/' .. target,
        current .. '/' .. target .. '.md',
        vault .. '/' .. target,
        vault .. '/' .. target .. '.md',
      }

      for _, path in ipairs(candidates) do
        if vim.fn.filereadable(path) == 1 then
          return path
        end
      end

      local wanted = normalize(target)

      for _, path in ipairs(notes()) do
        local basename = vim.fn.fnamemodify(path, ':t:r')

        if normalize(basename) == wanted then
          return path
        end

        local first = vim.fn.readfile(path, '', 1)[1] or ''
        local title = first:match('^#%s+(.+)$')

        if title and normalize(title) == wanted then
          return path
        end
      end
    end

    local function open_outline()
      local buf = vim.api.nvim_get_current_buf()
      local win = vim.api.nvim_get_current_win()
      local items = {}

      for number, line in ipairs(vim.api.nvim_buf_get_lines(buf, 0, -1, false)) do
        local hashes, title = line:match('^(#+)%s+(.+)$')

        if hashes then
          table.insert(items, {
            line = number,
            level = #hashes,
            title = title,
          })
        end
      end

      if #items == 0 then
        return vim.notify('No Markdown headings found.')
      end

      vim.ui.select(items, {
        prompt = 'Document outline',
        format_item = function(item)
          return string.rep('  ', item.level - 1) .. item.title
        end,
      }, function(choice)
        if choice and vim.api.nvim_win_is_valid(win) then
          vim.api.nvim_set_current_win(win)
          vim.api.nvim_win_set_cursor(win, { choice.line, 0 })
          vim.cmd('normal! zz')
        end
      end)
    end

    local function find_markdown()
      local files = notes()

      vim.ui.select(files, {
        prompt = 'Find Markdown document',
        format_item = function(path)
          return vim.fn.fnamemodify(path, ':~:.')
        end,
      }, function(choice)
        if choice then
          vim.cmd('edit ' .. vim.fn.fnameescape(choice))
        end
      end)
    end

    local function follow_link()
      local line = vim.api.nvim_get_current_line()
      local col = vim.fn.col('.')
      local first, last, target

      -- Tnotes wiki links: [[target]] and [[target|alias]]
      first, last, target = line:find('%[%[([^%]]+)%]%]')

      if first and col >= first and col <= last then
        target = target:match('^([^|]+)')
      else
        -- Standard Markdown links: [label](file.md)
        first, last, target = line:find('%[[^%]]-%]%(([^%)]+)%)')

        if not first or col < first or col > last then
          return vim.notify('No link under cursor.')
        end
      end

      target = vim.trim(target)

      if target:match('^https?://') then
        if vim.ui.open then
          return vim.ui.open(target)
        end
        return vim.notify('External URL: ' .. target)
      end

      local path, anchor = target:match('^([^#]*)#?(.*)$')

      if path == '' then
        path = vim.fn.expand('%:p')
      else
        local destination = find_note(path)

        if not destination then
          return vim.notify(
            'Markdown note not found: ' .. path,
            vim.log.levels.WARN
          )
        end

        vim.cmd('edit ' .. vim.fn.fnameescape(destination))
      end

      if anchor and anchor ~= '' then
        local heading = anchor:gsub('-', ' ')
        vim.fn.search('^#\\+\\s\\+.*' .. vim.pesc(heading), 'W')
      end
    end

    local function backlinks()
      local current = vim.fn.expand('%:p')
      local stem = vim.fn.expand('%:t:r')
      local first = vim.fn.getline(1)
      local title = first:match('^#%s+(.+)$') or stem

      local targets = {
        '[[' .. stem:lower(),
        '[[' .. title:lower(),
      }

      local matches = {}

      for _, path in ipairs(notes()) do
        if path ~= current then
          local lines = vim.fn.readfile(path)

          for number, line in ipairs(lines) do
            local lower = line:lower()

            for _, target in ipairs(targets) do
              if lower:find(target, 1, true) then
                table.insert(matches, {
                  path = path,
                  line = number,
                  text = vim.trim(line),
                })
                break
              end
            end
          end
        end
      end

      if #matches == 0 then
        return vim.notify('No backlinks found.')
      end

      vim.ui.select(matches, {
        prompt = 'Backlinks to ' .. title,
        format_item = function(item)
          return vim.fn.fnamemodify(item.path, ':t')
            .. ':' .. item.line .. '  ' .. item.text
        end,
      }, function(choice)
        if choice then
          vim.cmd('edit ' .. vim.fn.fnameescape(choice.path))
          vim.api.nvim_win_set_cursor(0, { choice.line, 0 })
        end
      end)
    end

    local function heading_next()
      vim.fn.search('^#\\+\\s', 'W')
    end

    local function heading_previous()
      vim.fn.search('^#\\+\\s', 'bW')
    end

    vim.api.nvim_create_user_command('MarkdownOutline', open_outline, {})
    vim.api.nvim_create_user_command('MarkdownFind', find_markdown, {})
    vim.api.nvim_create_user_command('MarkdownBacklinks', backlinks, {})

    vim.api.nvim_create_autocmd('FileType', {
      pattern = 'markdown',
      callback = function(event)
        local buf = event.buf

        vim.opt_local.wrap = true
        vim.opt_local.linebreak = true
        vim.opt_local.breakindent = true

        local map = function(key, action, description)
          vim.keymap.set('n', key, action, {
            buffer = buf,
            silent = true,
            desc = description,
          })
        end

        map('<CR>', follow_link, 'Follow Markdown or wiki link')
        map('<BS>', '<C-o>', 'Go back')
        map('<leader>ko', open_outline, 'Document outline')
        map('<leader>kf', find_markdown, 'Find Markdown document')
        map('<leader>kb', backlinks, 'Find backlinks')
        map('<leader>kl', follow_link, 'Follow link')
        map('<leader>kr', '<cmd>RenderMarkdown toggle<CR>', 'Toggle rendering')
        map('<leader>kn', heading_next, 'Next heading')
        map('<leader>kp', heading_previous, 'Previous heading')
        map('<leader>ks', function()
          vim.opt_local.spell = not vim.opt_local.spell:get()
          vim.notify('Spell checking: ' ..
            (vim.opt_local.spell:get() and 'ON' or 'OFF'))
        end, 'Toggle spell checking')
      end,
    })
  end,
}
