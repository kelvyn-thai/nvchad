require "nvchad.options"

-- add yours here!

-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!

-- Add fnm's node to PATH so Mason can find node/npm
-- This is needed because fnm uses shell hooks that don't run in Neovim's environment
local fnm_node_path = vim.fn.expand("~/.local/share/fnm/aliases/default/bin")
if vim.fn.isdirectory(fnm_node_path) == 1 then
  vim.env.PATH = fnm_node_path .. ":" .. vim.env.PATH
end

-- Specific YAML filetypes, so the right servers attach and prettier skips Helm templates
local function in_chart(ft)
  return function(path)
    return vim.fs.root(path, "Chart.yaml") and ft or nil
  end
end

vim.filetype.add {
  pattern = {
    [".*/templates/.*%.ya?ml"] = in_chart "helm",
    [".*/templates/.*%.tpl"] = in_chart "helm",
    [".*/values[^/]*%.ya?ml"] = in_chart "yaml.helm-values",
    [".*/[^/]*gitlab%-ci[^/]*%.ya?ml"] = "yaml.gitlab",
    [".*/docker%-compose[^/]*%.ya?ml"] = "yaml.docker-compose",
    [".*/compose[^/]*%.ya?ml"] = "yaml.docker-compose",
  },
}
