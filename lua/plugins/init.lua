return {
  {
    "stevearc/conform.nvim",
    event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    'nvim-lua/plenary.nvim',
  },

  {
    'nvim-pack/nvim-spectre',
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
      require('spectre').setup()
    end,
  },

  {
    'tpope/vim-surround',
    event = "VeryLazy",
  },

  {
    'akinsho/git-conflict.nvim',
    version = "*",
    event = "VeryLazy",
    config = true,
  },

  {
    "rachartier/tiny-inline-diagnostic.nvim",
    event = "VeryLazy",
    priority = 1000,
    config = function()
      require('tiny-inline-diagnostic').setup({
        preset = "modern", -- Beautiful modern style
        transparent_bg = false,
        transparent_cursorline = true,
        options = {
          show_source = {
            enabled = true,
            if_many = true,
          },
          throttle = 20,
          multilines = {
            enabled = true,
            always_show = false,
          },
          overflow = {
            mode = "wrap",
            padding = 2,
          },
        },
      })
      -- Disable default virtual text to use the enhanced version
      -- But keep signs and underline enabled for visual diagnostics
      vim.diagnostic.config({ 
        virtual_text = false,
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
      })
    end,
  },

  -- Tailwind CSS colorizer for autocompletion
  {
    "roobert/tailwindcss-colorizer-cmp.nvim",
    event = "VeryLazy",
    opts = {},
  },

  -- Configure nvim-cmp to work with Tailwind colorizer
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      { "roobert/tailwindcss-colorizer-cmp.nvim", opts = {} },
    },
    opts = function(_, opts)
      -- Use the recommended approach from the plugin documentation
      opts.formatting = {
        format = require("tailwindcss-colorizer-cmp").formatter
      }
    end,
  },

  -- Telescope configuration to show hidden files
  {
    "nvim-telescope/telescope.nvim",
    opts = require "configs.telescope",
  },

  -- nvim-lint for running external linters like yamllint
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require "configs.lint"
    end,
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "lua", "luadoc", "printf", "vim", "vimdoc",
        "yaml", "helm", "gotmpl", "terraform", "hcl", "dockerfile", "bash", "json",
      },
    },
    -- master branch ignores opts unless they go through nvim-treesitter.configs
    config = function(_, opts)
      require("nvim-treesitter.configs").setup(opts)
    end,
  },
}
