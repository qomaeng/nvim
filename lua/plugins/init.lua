return {
  -- Neovim Plugin Manager
  {
    "williamboman/mason.nvim",
    opts = function(_, opts)
      local config = require "configs.mason"
      return vim.tbl_deep_extend("force", opts or {}, config)
    end,
  },

  -- Formatter
  {
    "stevearc/conform.nvim",
    -- event = "BufWritePre", -- uncomment for format on save
    opts = function(_, opts)
      local config = require "configs.conform"
      return vim.tbl_deep_extend("force", opts or {}, config)
    end,
  },

  -- LSP
  {
    "neovim/nvim-lspconfig",
    config = function()
      require("nvchad.configs.lspconfig").defaults()
      require "configs.lspconfig"
    end,
  },

  -- Linter
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require "configs.lint"
    end,
  },

  -- Language Syntax
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      local config = require "configs.treesitter"
      return vim.tbl_deep_extend("force", opts or {}, config)
    end,
  },

  -- Auto Completion
  {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    opts = function(_, opts)
      local cmp = require "cmp"
      local config = require "nvchad.configs.cmp"

      config.mapping["<C-f>"] = cmp.mapping.complete()
      config.mapping["<Tab>"] = cmp.mapping.confirm {
        behavior = cmp.ConfirmBehavior.Replace,
        select = false,
      }
      config.mapping["<CR>"] = {}

      -- table.insert(config.sources, { name = "crates" })

      opts.preselect = cmp.PreselectMode.None

      return vim.tbl_deep_extend("force", opts or {}, config)
    end,
  },

  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {
      modes = {
        char = {
          enabled = false, -- f/t/F/T/;/, 비활성화
        },
      },
    },
    keys = {
      { "f", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
      -- { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
      -- { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
      { "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
      -- { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
      -- { "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
    },
  },

  -- File Type Overrider
  -- {
  --   "nathom/filetype.nvim",
  --   overrides = {
  --     extensions = {
  --       tf = "terraform",
  --       tfvars = "terraform-vars",
  --       tfstate = "json",
  --     },
  --   },
  -- },

  -- Auto Tag
  {
    "windwp/nvim-ts-autotag",
    event = "VeryLazy",
    dependencies = "nvim-treesitter/nvim-treesitter",
    config = function()
      require("nvim-ts-autotag").setup {
        opts = {
          enable_rename = true,
          enable_close = true,
          enable_close_on_slash = true,
          filetypes = {
            "html",
            "javascript",
            "javascriptreact",
            "jsx",
            "typescript",
            "typescriptreact",
            "tsx",
            "xml",
          },
        },
      }
    end,
  },

  {
    "kdheepak/lazygit.nvim",
    lazy = true,
    cmd = {
      "LazyGit",
      "LazyGitConfig",
      "LazyGitCurrentFile",
      "LazyGitFilter",
      "LazyGitFilterCurrentFile",
    },
    -- optional for floating window border decoration
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    keys = {
      { "<leader>lg", "<cmd>LazyGit<cr>", desc = "LazyGit" },
    },
  },

  {
    "kevinhwang91/nvim-ufo",
    dependencies = { "kevinhwang91/promise-async" },
    event = "BufReadPost",
    keys = {
      {
        "zX",
        function()
          require("ufo").openFoldsExceptKinds()

          if vim.bo.filetype == "rust" then
            local view = vim.fn.winsaveview()
            vim.cmd([[silent! keeppatterns g/^\s*mod .*test.* {$/normal! zc]])
            vim.fn.winrestview(view)
          end
        end,
      },
      { "zR", function() require("ufo").openAllFolds() end },
      { "zM", function() require("ufo").closeAllFolds() end },
      { "zr", function() require("ufo").openFoldsExceptKinds() end },
      { "zm", function() require("ufo").closeFoldsWith() end },
      { "K", function()
        local winid = require('ufo').peekFoldedLinesUnderCursor()
        if not winid then
          vim.lsp.buf.hover()
        end
      end }
    },
    config = function()
      vim.o.foldcolumn = '0'
      vim.o.foldlevel = 99
      vim.o.foldlevelstart = 99
      vim.o.foldenable = true

      require("ufo").setup({
        close_fold_kinds_for_ft = {
          default = {
            "comment",
            "line_comment",
            "block_comment",
            "documentation_comment",
          },
          python = {
            "comment",
            "string",
          },
        },
        provider_selector = function(_, filetype, buftype)
          if buftype ~= "" or filetype == "" then
            return ""
          end

          if filetype == "rust" then
            return { "lsp", "treesitter" }
          end

          return { "treesitter", "indent" }
        end,
      })
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter-context",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      enable = true,
      multiwindow = false,
      max_lines = 5,
      min_window_height = 0,
      line_numbers = true,
      multiline_threshold = 1,
      trim_scope = "outer",
      mode = "cursor",
      separator = nil,
    },
  },

  -- {
  --   "iamcco/markdown-preview.nvim",
  --   lazy = true,
  --   cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
  --   ft = { "markdown" },
  --   build = function()
  --     vim.uv.fn["mkdp#util#install"]()
  --   end,
  -- },
  -- {
  --   "MeanderingProgrammer/render-markdown.nvim",
  --   dependencies = {
  --     "nvim-treesitter/nvim-treesitter",
  --     "nvim-tree/nvim-web-devicons"
  --   },
  --   opts = {},
  --   ft = { "markdown" },
  -- },
}

-- {
--   "saecki/crates.nvim",
--   dependencies = "hrsh7th/nvim-cmp",
--   ft = { "rust", "toml" },
--   config = function(_, opts)
--     local crates = require "crates"
--     crates.setup(opts)
--     crates.show()
--   end,
-- },
-- {
--   "mfussenegger/nvim-dap"
-- },
