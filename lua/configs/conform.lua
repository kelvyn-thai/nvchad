local function has_biome_config(bufnr)
  local filename = vim.api.nvim_buf_get_name(bufnr)
  if filename == nil or filename == "" then
    return false
  end

  local found = vim.fs.find({ "biome.json", "biome.jsonc" }, {
    path = vim.fs.dirname(filename),
    upward = true,
    type = "file",
    limit = 1,
  })[1]

  return found ~= nil
end

local function web_formatters(bufnr)
  if has_biome_config(bufnr) then
    return { "biome" }
  end

  return { "prettier", "prettierd", stop_after_first = true }
end

local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    javascript = web_formatters,
    typescript = web_formatters,
    javascriptreact = web_formatters,
    typescriptreact = web_formatters,
    json = web_formatters,
    css = web_formatters,
    scss = web_formatters,
    less = web_formatters,
    html = web_formatters,
    markdown = web_formatters,
    yaml = web_formatters,
    sh = { "shfmt" },
    bash = { "shfmt" },
    -- "never": terraform-ls errors on every save when the terraform CLI is missing
    terraform = { "terraform_fmt", lsp_format = "never" },
    ["terraform-vars"] = { "terraform_fmt", lsp_format = "never" },
  },

  format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 2500,
  },

  -- here, not in format_on_save, so a filetype can override it
  default_format_opts = { lsp_format = "fallback" },

  -- -- Prettier configuration - Updated to use prettier.config.js
  formatters = {
    prettier = {
      prepend_args = { "--prose-wrap", "always" },
    },
  },
}

return options
