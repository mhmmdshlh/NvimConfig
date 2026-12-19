-- Dev core
-- Plugins that are just there.

--    Sections:
--       ## TREE SITTER
--       -> nvim-treesitter                [syntax highlight]
--       -> render-markdown.nvim           [normal mode markdown]
--       -> checkmate.nvim                 [markdown toggle checks]
--       -> nvim-highlight-colors          [hex colors]

--       ## LSP
--       -> nvim-java                      [java support]
--       -> nvim-lspconfig                 [lsp default configs]
--       -> mason-lspconfig                [auto start lsp clients]
--       -> mason.nvim                     [lsp package manager]
--       -> none-ls                        [lsp server for formatters/linters]
--       -> none-ls-autoload.nvim          [auto start none-ls clients]
--       -> garbage-day                    [lsp garbage collector]
--       -> lazydev                        [lua lsp for nvim plugins]

--       ## AUTO COMPLETION
--       -> blink.cmp                      [auto completion engine]

local utils = require("base.utils")

return {
  --  TREE SITTER ---------------------------------------------------------
  --  [syntax highlight]
  --  https://github.com/nvim-treesitter/nvim-treesitter
  --  https://github.com/windwp/nvim-treesitter-textobjects
  {
    "nvim-treesitter/nvim-treesitter",
    dependencies = { "nvim-treesitter/nvim-treesitter-textobjects" },
    event = "User BaseDefered",
    cmd = {
      "TSBufDisable",
      "TSBufEnable",
      "TSBufToggle",
      "TSDisable",
      "TSEnable",
      "TSToggle",
      "TSInstall",
      "TSInstallInfo",
      "TSInstallSync",
      "TSModuleInfo",
      "TSUninstall",
      "TSUpdate",
      "TSUpdateSync",
    },
    build = ":TSUpdate",
    opts = {
      auto_install = false, -- Currently bugged. Use [:TSInstall all] and [:TSUpdate all]

      highlight = {
        enable = true,
        disable = function(_, bufnr) return utils.is_big_file(bufnr) end,
      },
      matchup = {
        enable = true,
        enable_quotes = true,
        disable = function(_, bufnr) return utils.is_big_file(bufnr) end,
      },
      incremental_selection = { enable = true },
      indent = { enable = true },
      textobjects = {
        select = {
          enable = true,
          lookahead = true,
          keymaps = {
            ["ak"] = { query = "@block.outer", desc = "around block" },
            ["ik"] = { query = "@block.inner", desc = "inside block" },
            ["ac"] = { query = "@class.outer", desc = "around class" },
            ["ic"] = { query = "@class.inner", desc = "inside class" },
            ["a?"] = {
              query = "@conditional.outer",
              desc = "around conditional",
            },
            ["i?"] = {
              query = "@conditional.inner",
              desc = "inside conditional",
            },
            ["af"] = { query = "@function.outer", desc = "around function " },
            ["if"] = { query = "@function.inner", desc = "inside function " },
            ["al"] = { query = "@loop.outer", desc = "around loop" },
            ["il"] = { query = "@loop.inner", desc = "inside loop" },
            ["aa"] = { query = "@parameter.outer", desc = "around argument" },
            ["ia"] = { query = "@parameter.inner", desc = "inside argument" },
          },
        },
        move = {
          enable = true,
          set_jumps = true,
          goto_next_start = {
            ["]k"] = { query = "@block.outer", desc = "Next block start" },
            ["]f"] = {
              query = "@function.outer",
              desc = "Next function start",
            },
            ["]a"] = {
              query = "@parameter.inner",
              desc = "Next parameter start",
            },
          },
          goto_next_end = {
            ["]K"] = { query = "@block.outer", desc = "Next block end" },
            ["]F"] = { query = "@function.outer", desc = "Next function end" },
            ["]A"] = {
              query = "@parameter.inner",
              desc = "Next parameter end",
            },
          },
          goto_previous_start = {
            ["[k"] = { query = "@block.outer", desc = "Previous block start" },
            ["[f"] = {
              query = "@function.outer",
              desc = "Previous function start",
            },
            ["[a"] = {
              query = "@parameter.inner",
              desc = "Previous parameter start",
            },
          },
          goto_previous_end = {
            ["[K"] = { query = "@block.outer", desc = "Previous block end" },
            ["[F"] = {
              query = "@function.outer",
              desc = "Previous function end",
            },
            ["[A"] = {
              query = "@parameter.inner",
              desc = "Previous parameter end",
            },
          },
        },
        swap = {
          enable = true,
          swap_next = {
            [">K"] = { query = "@block.outer", desc = "Swap next block" },
            [">F"] = { query = "@function.outer", desc = "Swap next function" },
            [">A"] = {
              query = "@parameter.inner",
              desc = "Swap next parameter",
            },
          },
          swap_previous = {
            ["<K"] = { query = "@block.outer", desc = "Swap previous block" },
            ["<F"] = {
              query = "@function.outer",
              desc = "Swap previous function",
            },
            ["<A"] = {
              query = "@parameter.inner",
              desc = "Swap previous parameter",
            },
          },
        },
      },
    },
    config = function(_, opts)
      -- calling setup() here is necessary to enable conceal and some features.
      require("nvim-treesitter.config").setup(opts)

      -- shortcut: nvim-treesitter main no longer starts highlighting itself,
      -- so do it per buffer; drop this if the plugin brings it back.
      local function start_highlight(buf)
        if not utils.is_big_file(buf) then pcall(vim.treesitter.start, buf) end
      end
      vim.api.nvim_create_autocmd("FileType", {
        desc = "Start treesitter highlighting when a parser is available",
        callback = function(args) start_highlight(args.buf) end,
      })
      start_highlight(vim.api.nvim_get_current_buf())
    end,
  },

  --  render-markdown.nvim [normal mode markdown]
  --  https://github.com/MeanderingProgrammer/render-markdown.nvim
  --  While on normal mode, markdown files will display highlights.
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {
      heading = {
        sign = false,
        icons = require("base.utils").get_icon("RenderMarkdown"),
        width = "block",
      },
      code = {
        sign = false,
        width = "block", -- use 'language' if colorcolumn is important for you.
        right_pad = 1,
      },
      dash = {
        width = 79,
      },
      pipe_table = {
        style = "full", -- use 'normal' if colorcolumn is important for you.
      },
    },
  },

  --  checkmate.nvim [markdown toogle checks]
  --  https://github.com/bngarren/checkmate.nvim
  {
    "bngarren/checkmate.nvim",
    event = "User BaseDefered", -- Note: This plugin do not support 'BufEnter'
    opts = {
      files = { "*.md" },
      keys = { -- TODO: Move to the keymappings file.
        ["g-"] = {
          rhs = "<cmd>Checkmate toggle<CR>",
          desc = "Markdown - Toggle check",
          modes = { "n", "v" },
        },
        ["g*"] = {
          rhs = "<cmd>Checkmate create<CR>",
          desc = "Markdown - Add new check",
          modes = { "n", "v" },
        },
      },
    },
  },

  --  [hex colors]
  --  https://github.com/brenoprata10/nvim-highlight-colors
  {
    "brenoprata10/nvim-highlight-colors",
    event = "User BaseFile",
    cmd = { "HighlightColors" }, -- followed by 'On' / 'Off' / 'Toggle'
    opts = { enabled_named_colors = false },
  },

  --  LSP -------------------------------------------------------------------

  -- nvim-java [java support]
  -- https://github.com/nvim-java/nvim-java
  -- Reliable jdtls support. Must go before lsp-config and mason-lspconfig.
  {
    "nvim-java/nvim-java",
    ft = { "java" },
    dependencies = {
      "MunifTanjim/nui.nvim",
      "neovim/nvim-lspconfig",
      "mfussenegger/nvim-dap",
      "mason-org/mason.nvim",
    },
    opts = {
      notifications = {
        dap = false,
      },
      -- NOTE: One of these files must be in your project root directory.
      --       Otherwise the debugger will end in the wrong directory and fail.
      root_markers = {
        "settings.gradle",
        "settings.gradle.kts",
        "pom.xml",
        "build.gradle",
        "mvnw",
        "gradlew",
        "build.gradle",
        "build.gradle.kts",
        ".git",
      },
    },
    config = function(_, opts)
      require("java").setup(opts) -- Setup.
      vim.api.nvim_create_autocmd("FileType", { -- Enable for java files.
        desc = "Load this plugin for java files.",
        callback = function()
          local lspconf = utils.get_plugin_opts("nvim-lspconfig")
          local is_java = vim.bo.filetype == "java"
          if lspconf and is_java then require("lspconfig").jdtls.setup({}) end
        end,
      })
    end,
  },

  --  nvim-lspconfig [lsp default configs]
  --  https://github.com/neovim/nvim-lspconfig
  --  This plugin is just a dependency for other plugins.
  --  It provides default configs for the lsp servers available on mason.
  {
    "neovim/nvim-lspconfig",
    event = "User BaseFile",
    dependencies = "nvim-java/nvim-java",
  },

  -- mason-lspconfig [auto start lsp clients]
  -- https://github.com/mason-org/mason-lspconfig.nvim
  -- This plugin auto start the lsp clients installed by Mason.
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = { "neovim/nvim-lspconfig" },
    event = "User BaseFile",
    opts = {},
    config = function(_, opts)
      require("mason-lspconfig").setup(opts)
      utils.apply_lsp_diagnostic_defaults() -- Only needs to be called once.

      -- Apply the lsp mappings to each client in each buffer.
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          local bufnr = args.buf
          if client and client.name then
            utils.apply_user_lsp_mappings(client.name, bufnr)
          end
        end,
      })
    end,
  },

  --  mason [lsp package manager]
  --  https://github.com/mason-org/mason.nvim
  --  https://github.com/zeioth/mason-extra-cmds
  {
    "mason-org/mason.nvim",
    dependencies = { "zeioth/mason-extra-cmds", opts = {} },
    cmd = {
      "Mason",
      "MasonInstall",
      "MasonUninstall",
      "MasonUninstallAll",
      "MasonLog",
      "MasonUpdate",
      "MasonUpdateAll", -- this cmd is provided by mason-extra-cmds
    },
    opts = {
      registries = {
        "github:nvim-java/mason-registry",
        "github:mason-org/mason-registry",
      },
      ui = {
        icons = {
          package_installed = require("base.utils").get_icon("MasonInstalled"),
          package_uninstalled = require("base.utils").get_icon(
            "MasonUninstalled"
          ),
          package_pending = require("base.utils").get_icon("MasonPending"),
        },
      },
    },
  },

  -- none-ls-autoload.nvim [auto start none-ls clients]
  -- https://github.com/zeioth/mason-none-ls.nvim
  -- This plugin auto start the none-ls clients installed by Mason.
  {
    "zeioth/none-ls-autoload.nvim",
    event = "User BaseFile",
    dependencies = {
      "mason-org/mason.nvim",
      "zeioth/none-ls-external-sources.nvim",
    },
    opts = {
      -- Here you can add support for sources not oficially suppored by none-ls.
      external_sources = {
        -- diagnostics
        "none-ls-external-sources.diagnostics.cpplint",
        "none-ls-external-sources.diagnostics.eslint",
        "none-ls-external-sources.diagnostics.eslint_d",
        "none-ls-external-sources.diagnostics.flake8",
        "none-ls-external-sources.diagnostics.luacheck",
        "none-ls-external-sources.diagnostics.psalm",
        "none-ls-external-sources.diagnostics.yamllint",

        -- formatting
        "none-ls-external-sources.formatting.autopep8",
        "none-ls-external-sources.formatting.beautysh",
        "none-ls-external-sources.formatting.easy-coding-standard",
        "none-ls-external-sources.formatting.eslint",
        "none-ls-external-sources.formatting.eslint_d",
        "none-ls-external-sources.formatting.jq",
        "none-ls-external-sources.formatting.latexindent",
        "none-ls-external-sources.formatting.reformat_gherkin",
        "none-ls-external-sources.formatting.rustfmt",
        "none-ls-external-sources.formatting.standardrb",
        "none-ls-external-sources.formatting.yq",
      },
    },
  },

  -- none-ls [lsp server for formatters/linters]
  -- https://github.com/nvimtools/none-ls.nvim
  -- None-ls is a special lsp server capable of running formatters, and linters.
  {
    "nvimtools/none-ls.nvim",
    event = "User BaseFile",
    opts = function()
      local builtin_sources = require("null-ls").builtins

      -- You can customize your 'builtin sources' and 'external sources' here.
      builtin_sources.formatting.shfmt.with({
        command = "shfmt",
        args = { "-i", "2", "-filename", "$FILENAME" },
      })
    end,
  },

  --  garbage-day.nvim [lsp garbage collector]
  --  https://github.com/zeioth/garbage-day.nvim
  {
    "zeioth/garbage-day.nvim",
    event = "User BaseFile",
    opts = {
      aggressive_mode = false,
      excluded_lsp_clients = {
        "null-ls",
        "jdtls",
        "marksman",
        "lua_ls",
      },
      grace_period = (60 * 15),
      wakeup_delay = 3000,
      notifications = false,
      retries = 3,
      timeout = 1000,
    },
  },

  --  lazy.nvim [lua lsp for nvim plugins]
  --  https://github.com/folke/lazydev.nvim
  {
    "folke/lazydev.nvim",
    ft = "lua",
    cmd = "LazyDev",
    opts = function(_, opts)
      opts.library = {
        -- Any plugin you wanna have LSP autocompletion for, add it here.
        -- in 'path', write the name of the plugin directory.
        -- in 'mods', write the word you use to require the module.
        -- in 'words' write words that trigger loading a lazydev path (optionally).
        { path = "lazy.nvim", mods = { "lazy" } },
        { path = "yazi.nvim", mods = { "yazi" } },
        { path = "project.nvim", mods = { "project_nvim", "telescope" } },
        { path = "trim.nvim", mods = { "trim" } },
        { path = "stickybuf.nvim", mods = { "stickybuf" } },
        { path = "mini.bufremove", mods = { "mini.bufremove" } },
        { path = "smart-splits.nvim", mods = { "smart-splits" } },
        { path = "toggleterm.nvim", mods = { "toggleterm" } },
        { path = "neovim-session-manager.nvim", mods = { "session_manager" } },
        { path = "nvim-spectre", mods = { "spectre" } },
        { path = "neo-tree.nvim", mods = { "neo-tree" } },
        { path = "nui.nvim", mods = { "nui" } },
        { path = "nvim-ufo", mods = { "ufo" } },
        { path = "promise-async", mods = { "promise-async" } },
        { path = "nvim-neoclip.lua", mods = { "neoclip", "telescope" } },
        { path = "zen-mode.nvim", mods = { "zen-mode" } },
        { path = "vim-suda", mods = { "suda" } }, -- has vimscript
        {
          path = "vim-matchup",
          mods = { "matchup", "match-up", "treesitter-matchup" },
        }, -- has vimscript
        { path = "hop.nvim", mods = { "hop", "hop-treesitter", "hop-yank" } },
        { path = "nvim-autopairs", mods = { "nvim-autopairs" } },
        { path = "lsp_signature", mods = { "lsp_signature" } },
        { path = "nvim-lightbulb", mods = { "nvim-lightbulb" } },
        { path = "hot-reload.nvim", mods = { "hot-reload" } },
        { path = "distroupdate.nvim", mods = { "distroupdate" } },

        { path = "tokyonight.nvim", mods = { "tokyonight" } },
        { path = "astrotheme", mods = { "astrotheme" } },
        { path = "alpha-nvim", mods = { "alpha" } },
        { path = "nvim-notify", mods = { "notify" } },
        { path = "mini.indentscope", mods = { "mini.indentscope" } },
        {
          path = "heirline-components.nvim",
          mods = { "heirline-components" },
        },
        { path = "telescope.nvim", mods = { "telescope" } },
        {
          path = "telescope-undo.nvim",
          mods = { "telescope", "telescope-undo" },
        },
        {
          path = "telescope-fzf-native.nvim",
          mods = { "telescope", "fzf_lib" },
        },
        { path = "dressing.nvim", mods = { "dressing" } },
        { path = "noice.nvim", mods = { "noice", "telescope" } },
        { path = "nvim-web-devicons", mods = { "nvim-web-devicons" } },
        { path = "lspkind.nvim", mods = { "lspkind" } },
        { path = "nvim-scrollbar", mods = { "scrollbar" } },
        { path = "mini.animate", mods = { "mini.animate" } },
        { path = "highlight-undo.nvim", mods = { "highlight-undo" } },
        { path = "which-key.nvim", mods = { "which-key" } },

        { path = "nvim-treesitter", mods = { "nvim-treesitter" } },
        { path = "nvim-ts-autotag", mods = { "nvim-ts-autotag" } },
        {
          path = "nvim-treesitter-textobjects",
          mods = { "nvim-treesitter", "nvim-treesitter-textobjects" },
        },
        { path = "markdown.nvim", mods = { "render-markdown" } },
        { path = "nvim-highlight-colors", mods = { "nvim-highlight-colors" } },
        { path = "nvim-java", mods = { "java" } },
        { path = "nvim-lspconfig", mods = { "lspconfig" } },
        { path = "mason-lspconfig.nvim", mods = { "mason-lspconfig" } },
        {
          path = "mason.nvim",
          mods = { "mason", "mason-core", "mason-registry", "mason-vendor" },
        },
        { path = "mason-extra-cmds", mods = { "masonextracmds" } },
        { path = "none-ls-autoload.nvim", mods = { "none-ls-autoload" } },
        { path = "none-ls.nvim", mods = { "null-ls" } },
        { path = "lazydev.nvim", mods = { "" } },
        { path = "garbage-day.nvim", mods = { "garbage-day" } },
        { path = "LuaSnip", mods = { "luasnip" } },
        { path = "friendly-snippets", mods = { "snippets" } }, -- has vimscript
        { path = "NormalSnippets", mods = { "snippets" } }, -- has vimscript
        { path = "telescope-luasnip.nvim", mods = { "telescop" } },
        { path = "gitsigns.nvim", mods = { "gitsigns" } },
        { path = "vim-fugitive", mods = { "fugitive" } }, -- has vimscript
        {
          path = "aerial.nvim",
          mods = { "aerial", "telescope", "lualine", "resession" },
        },
        { path = "litee.nvim", mods = { "litee" } },
        { path = "litee-calltree.nvim", mods = { "litee" } },
        { path = "dooku.nvim", mods = { "dooku" } },
        { path = "markdown-preview.nvim", mods = { "mkdp" } }, -- has vimscript
        { path = "markmap.nvim", mods = { "markmap" } },
        { path = "neural", mods = { "neural" } },
        { path = "guess-indent.nvim", mods = { "guess-indent" } },
        { path = "compiler.nvim", mods = { "compiler" } },
        {
          path = "overseer.nvim",
          mods = { "overseer", "lualine", "neotest", "resession" },
        },
        { path = "nvim-dap", mods = { "dap" } },
        { path = "nvim-nio", mods = { "nio" } },
        { path = "nvim-dap-ui", mods = { "dapui" } },
        { path = "mason-nvim-dap.nvim", mods = { "mason-nvim-dap" } },

        { path = "one-small-step-for-vimkind", mods = { "osv" } },
        { path = "neotest-dart", mods = { "neotest-dart" } },
        { path = "neotest-dotnet", mods = { "neotest-dotnet" } },
        { path = "neotest-elixir", mods = { "neotest-elixir" } },
        { path = "neotest-golang", mods = { "neotest-golang" } },
        { path = "neotest-java", mods = { "neotest-java" } },
        { path = "neotest-jest", mods = { "neotest-jest" } },
        { path = "neotest-phpunit", mods = { "neotest-phpunit" } },
        { path = "neotest-python", mods = { "neotest-python" } },
        { path = "neotest-rust", mods = { "neotest-rust" } },
        { path = "neotest-zig", mods = { "neotest-zig" } },
        { path = "nvim-coverage.nvim", mods = { "coverage" } },
        { path = "gutentags_plus", mods = { "gutentags_plus" } }, -- has vimscript
        { path = "vim-gutentags", mods = { "vim-gutentags" } }, -- has vimscript

        -- To make it work exactly like neodev, you can add all plugins
        -- without conditions instead like this but it will load slower
        -- on startup and consume ~1 Gb RAM:
        -- vim.fn.stdpath "data" .. "/lazy",

        -- You can also add libs.
        { path = "luvit-meta/library", mods = { "vim%.uv" } },
      }
    end,
    specs = { { "Bilal2453/luvit-meta", lazy = true } },
  },

  --  AUTO COMPLETION --------------------------------------------------------
  {
    "saghen/blink.cmp",
    version = "1.*",
    dependencies = {
      "rafamadriz/friendly-snippets",
      "L3MON4D3/LuaSnip",
      "milanglacier/minuet-ai.nvim",
    },
    event = "InsertEnter",
    opts = {
      enabled = function() return vim.g.cmp_enabled ~= false end,
      snippets = { preset = "luasnip" },
      keymap = {
        preset = "none",
        ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
        ["<C-e>"] = { "hide", "fallback" },
        ["<CR>"] = { "accept", "fallback" },
        ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
        ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
        ["<C-j>"] = { "select_next", "fallback" },
        ["<C-k>"] = { "select_prev", "fallback" },
        ["<C-n>"] = { "select_next", "fallback" },
        ["<C-p>"] = { "select_prev", "fallback" },
        ["<C-u>"] = { "scroll_documentation_up", "fallback" },
        ["<C-d>"] = { "scroll_documentation_down", "fallback" },

        -- manually trigger Minuet
        ["<A-y>"] = {
          function(cmp)
            vim.notify("Alt+y pressed, showing Minuet", vim.log.levels.INFO)
            cmp.show({ providers = { "minuet" } })
          end,
        },
      },
      appearance = {
        nerd_font_variant = "mono",
      },
      completion = {
        list = { selection = { preselect = false, auto_insert = true } },
        ghost_text = { enabled = true, show_without_selection = true },
        menu = {
          border = "rounded",
          draw = {
            columns = {
              { "label", "label_description", gap = 1 },
              { "kind_icon", "kind", gap = 1 },
              { "source_name" }, -- Menampilkan asal saran: [minuet], [LSP], dll.
            },
          },
        },
        documentation = { auto_show = true, window = { border = "rounded" } },
      },
      sources = {
        default = {
          "lsp",
          "path",
          "snippets",
          "buffer",
          "lazydev",
          "minuet",
        },
        providers = {
          lazydev = {
            name = "LazyDev",
            module = "lazydev.integrations.blink",
            score_offset = 100,
          },
          minuet = {
            name = "minuet",
            module = "minuet.blink",
            async = true,
            timeout_ms = 8000,
            score_offset = 50,
          },
        },
      },
    },
  },
}
