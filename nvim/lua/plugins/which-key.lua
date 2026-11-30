-- /014 which-key.lua

return {
  'folke/which-key.nvim',
  event = 'VeryLazy',

  config = function()
    local wk = require('which-key')

    wk.setup({
      preset = 'modern',
      delay = 500,
    })

    wk.add({
      { '<leader>f', group = 'Find' },
      { '<leader>l', group = 'LaTeX/LSP' },
      { '<leader>h', group = 'Git Hunks' },
      { '<leader>n', group = 'Notifications' },
      { '<leader>t', group = 'Terminal' },
      { '<leader>s', group = 'Split' },
      { '<leader>m', group = 'Markdown' },
    })

    local function normalize(str)
      return str:lower():gsub('[^%w]', '')
    end

    local function find_note(target)
      local cwd = vim.fn.getcwd()
      local current_dir = vim.fn.expand('%:p:h')

      local candidates = {
        current_dir .. '/' .. target,
        current_dir .. '/' .. target .. '.md',
        cwd .. '/' .. target,
        cwd .. '/' .. target .. '.md',
      }

      for _, path in ipairs(candidates) do
        if vim.fn.filereadable(path) == 1 then
          return path
        end
      end

      local files = vim.fn.globpath(cwd, '**/*.md', false, true)
      local wanted = normalize(target)

      for _, path in ipairs(files) do
        local basename = vim.fn.fnamemodify(path, ':t:r')

        if normalize(basename) == wanted then
          return path
        end
      end
    end

    local function follow_markdown_link()
      local line = vim.api.nvim_get_current_line()
      local col = vim.fn.col('.')

      -- Tnotes wiki links: [[target]] or [[target|alias]]
      local start_pos, end_pos, target =
        line:find('%[%[([^%]]+)%]%]')

      if start_pos and col >= start_pos and col <= end_pos then
        target = target:match('^([^|]+)')
      else
        -- Standard Markdown links: [text](file.md)
        start_pos, end_pos, target =
          line:find('%b[]%((.-)%)')

        if not start_pos or col < start_pos or col > end_pos then
          return vim.cmd('normal! <CR>')
        end
      end

      if target:match('^https?://') then
        return vim.notify(
          'External links are not configured yet.',
          vim.log.levels.INFO
        )
      end

      local path, anchor = target:match('^([^#]*)#?(.*)$')

      if path == '' then
        return vim.notify(
          'Anchor navigation is not configured yet.',
          vim.log.levels.INFO
        )
      end

      local destination = find_note(path)

      if not destination then
        return vim.notify(
          'Markdown file not found: ' .. path,
          vim.log.levels.WARN
        )
      end

      vim.cmd('edit ' .. vim.fn.fnameescape(destination))

      if anchor and anchor ~= '' then
        vim.fn.search(
          '^#\\+ .*' .. vim.pesc(anchor:gsub('-', ' ')),
          'w'
        )
      end
    end

    local function markdown_toc()
      local buf = vim.api.nvim_get_current_buf()
      local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
      local items = {}

      for i, line in ipairs(lines) do
        local heading = line:match('^(#+)%s+(.+)')

        if heading then
          table.insert(items, {
            bufnr = buf,
            lnum = i,
            col = 1,
            text = line,
          })
        end
      end

      if #items == 0 then
        return vim.notify('No Markdown headings found.')
      end

      vim.fn.setloclist(0, {}, 'r', {
        title = 'Markdown Table of Contents',
        items = items,
      })

      vim.cmd('lopen')
    end

    vim.keymap.set('n', '<leader>mt', function()
      vim.cmd('RenderMarkdown toggle')
    end, { desc = 'Toggle Markdown rendering' })

    vim.keymap.set('n', '<leader>mo', markdown_toc, {
      desc = 'Markdown table of contents',
    })

    vim.api.nvim_create_autocmd('FileType', {
      pattern = 'markdown',

      callback = function(event)
        vim.keymap.set('n', '<CR>', follow_markdown_link, {
          buffer = event.buf,
          desc = 'Follow Markdown link',
        })

        vim.keymap.set('n', '<BS>', '<C-o>', {
          buffer = event.buf,
          desc = 'Go back',
        })
      end,
    })
  end,
}
