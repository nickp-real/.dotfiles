local function js_formatter()
  if vim.g.work_mode == "office" then
    return { "prettierd" }
  else
    return { "oxfmt" }
  end
end

local formatters_by_ft = {
  lua = { "stylua" },
  python = { "black" },
  javascript = js_formatter,
  typescript = js_formatter,
  javascriptreact = js_formatter,
  typescriptreact = js_formatter,
  vue = js_formatter,
  astro = js_formatter,
  svelte = js_formatter,
  markdown = js_formatter,
  go = { "goimports-reviser", "gofumpt", "golines" },
  bash = { "shfmt" },
  sh = { "shfmt" },
  json = { "jq" },
  fish = { "fish_indent" },
  gdscript = { "gdscript-formatter" },
  -- Use the "*" filetype to run formatters on all filetypes.
  -- ["*"] = { "codespell" },
  -- Use the "_" filetype to run formatters on filetypes that don't
  -- have other formatters configured.
  -- ["_"] = { "trim_whitespace", "trim_newlines" },
}

local autoformat_setup = function()
  vim.api.nvim_create_user_command("FormatDisable", function(args)
    if args.bang then
      -- FormatDisable! will disable formatting just for this buffer
      vim.b.disable_autoformat = true
    else
      vim.g.disable_autoformat = true
    end
    require("snacks").notify.info("Disabled format on save", { title = "Format" })
  end, {
    desc = "Disable autoformat-on-save",
    bang = true,
  })
  vim.api.nvim_create_user_command("FormatEnable", function()
    vim.b.disable_autoformat = false
    vim.g.disable_autoformat = false
    require("snacks").notify.info("Enabled format on save", { title = "Format" })
  end, {
    desc = "Re-enable autoformat-on-save",
  })
end

return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    keys = {
      {
        "<leader>f",
        function() require("conform").format({ async = true }) end,
        desc = "[F]ormat",
      },
      -- {
      --   "<leader>fe",
      --   toggle_auto_format,
      --   expr = true,
      --   desc = "[F]ormat [E]nable/Disable",
      -- },
    },
    init = function()
      vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
      autoformat_setup()
    end,
    ---@module "conform"
    ---@type conform.setupOpts
    opts = {
      formatters_by_ft = formatters_by_ft,
      default_format_opts = {
        lsp_format = "first",
        timeout_ms = 3000,
        async = false,
        quiet = false,
      },
      -- If this is set, Conform will run the formatter on save.
      -- It will pass the table to conform.format().
      -- This can also be a function that returns the table.
      format_on_save = function(bufnr)
        if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then return end
        return {}
      end,
      formatters = {
        jq = { prepend_args = { "--sort-keys" } },
        ["goimports-reviser"] = {
          prepend_args = { "-rm-unused" },
          tmpfile_format = ".conformtmp/$RANDOM.$FILENAME",
        },
      },
    },
  },
}
