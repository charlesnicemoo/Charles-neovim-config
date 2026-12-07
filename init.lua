vim.opt.cursorline = true
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "industry",
  callback = function()
    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "#1a1a1a" })
    vim.api.nvim_set_hl(0, "CursorLine", { bg = "#1c1c1c" })  -- subtle grey band
  end,
})
vim.cmd [[colorscheme industry]]
vim.opt.guicursor = ""
vim.opt.wrap = false
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.colorcolumn = "120"
vim.opt.path:append("**")
vim.opt.wildmenu = true
vim.opt.wildignore:append({ "*/node_modules/*", "*/.git/*", "*/dist/*", "*/.next/*", "*/.turbo/*", "*/target/*", "*/coverage/*","*.DS_Store" })
vim.opt.splitbelow = true
-- requires rg(ripgrep), if not available just use vimgrep, it is slower, but its builtin
-- :vimgrep searchString **/*
vim.opt.grepprg = "~/rg/rg -g '!node_modules' -g '!.git' -g '!dist/' -g '!.next' -g '!.turbo/' -g '!target' -g '!coverage' --vimgrep -uuu --no-binary --ignore-case"
vim.cmd("cnoreabbrev gr grep")
vim.cmd("cnoreabbrev rg grep")
vim.cmd("cnoreabbrev vg vimgrep")
vim.api.nvim_create_user_command("E", "Explore", {})
vim.g.netrw_banner = 0
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    local path = vim.fn.expand("%:p")
    if vim.fn.isdirectory(path) == 1 then
      vim.fn.chdir(path)
    end
  end,
})
vim.lsp.config("tsgo", {
  cmd = { "tsc", "--lsp", "--stdio" },
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
  root_markers = { "tsconfig.json", "jsconfig.json", "package.json"},
})
vim.lsp.enable({"tsgo"})
vim.opt.signcolumn = "auto"
vim.diagnostic.config({
  virtual_text = true,
  update_in_insert = false,
  severity_sort = true,
  float = {
    -- <C-w>d to open diagnostic window a further <C-w>/<C-w>d to move focus to the diagnostic window.
    focusable = true,
    style = "minimal",
    border = "single",
    header = "",
    prefix = "",
  },
  signs = {
    enable = true,
    text = {
      [vim.diagnostic.severity.ERROR] = "E",
      [vim.diagnostic.severity.WARN]  = "W",
      [vim.diagnostic.severity.HINT]  = "H",
      [vim.diagnostic.severity.INFO]  = "I",
    },
  },
})
-- See https://neovim.io/doc/user/news-0.11.html for nice update on some new default keys
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
    end
    vim.keymap.set("n", "gd", function()
      vim.lsp.buf.definition()
      vim.cmd("normal! zz")
    end, { buffer = args.buf })
  end,
})
vim.opt.completeopt = { "menuone", "noselect", "popup" }
-- vim.keymap.set("n", "<leader>vl", vim.diagnostic.setloclist, { desc = "Set diagnostics to loclist" })
-- lua vim.cmd.edit(vim.lsp.get_log_path()) is a useful command to see your LSP debug log
-- vim.lsp.set_log_level("debug")
