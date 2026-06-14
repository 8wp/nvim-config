require("lazy").setup({

  ------------------------------------------------
  -- Theme
  ------------------------------------------------

  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,

    config = function()
      require("catppuccin").setup({
        transparent_background = true,
      })

      vim.cmd.colorscheme("catppuccin")

      local transparent = {
        "Normal",
        "NormalFloat",
        "SignColumn",
        "EndOfBuffer",
        "StatusLine",
        "StatusLineNC",
        "NvimTreeNormal",
        "NvimTreeEndOfBuffer",
      }

      for _, group in ipairs(transparent) do
        vim.api.nvim_set_hl(0, group, { bg = "none" })
      end
    end,
  },

  ------------------------------------------------
  -- Telescope
  ------------------------------------------------

  {
    "nvim-telescope/telescope.nvim",

    dependencies = {
      "nvim-lua/plenary.nvim",
    },

    config = function()

      local builtin = require("telescope.builtin")

      vim.keymap.set("n", "<leader>ff", builtin.find_files)
      vim.keymap.set("n", "<leader>fg", builtin.live_grep)
      vim.keymap.set("n", "<leader>fb", builtin.buffers)
      vim.keymap.set("n", "<leader>fh", builtin.help_tags)

    end,
  },

  ------------------------------------------------
  -- File explorer
  ------------------------------------------------

  {
    "nvim-tree/nvim-web-devicons",
  },

  {
    "nvim-tree/nvim-tree.lua",

    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },

    config = function()

      require("nvim-tree").setup()

      vim.keymap.set(
        "n",
        "<leader>e",
        "<cmd>NvimTreeToggle<CR>"
      )

    end,
  },

  ------------------------------------------------
  -- Status line
  ------------------------------------------------

  {
    "nvim-lualine/lualine.nvim",

    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },

    config = function()
      require("lualine").setup()
    end,
  },

  ------------------------------------------------
  -- Git
  ------------------------------------------------

  {
    "lewis6991/gitsigns.nvim",

    config = function()
      require("gitsigns").setup()
    end,
  },

  ------------------------------------------------
  -- TODO comments
  ------------------------------------------------

  {
    "folke/todo-comments.nvim",

    dependencies = {
      "nvim-lua/plenary.nvim",
    },

    config = function()
      require("todo-comments").setup()
    end,
  },

  ------------------------------------------------
  -- Which Key
  ------------------------------------------------

  {
    "folke/which-key.nvim",

    config = function()
      require("which-key").setup()
    end,
  },

  ------------------------------------------------
  -- Trouble
  ------------------------------------------------

  {
    "folke/trouble.nvim",

    config = function()
      require("trouble").setup()
    end,
  },

  ------------------------------------------------
  -- Indent Guides
  ------------------------------------------------

  {
    "lukas-reineke/indent-blankline.nvim",

    main = "ibl",

    config = function()
      require("ibl").setup()
    end,
  },

  ------------------------------------------------
  -- Colorizer
  ------------------------------------------------

  {
    "NvChad/nvim-colorizer.lua",

    config = function()
      require("colorizer").setup()
    end,
  },

  ------------------------------------------------
  -- Mini plugins
  ------------------------------------------------

  {
    "echasnovski/mini.comment",
    version = false,

    config = function()
      require("mini.comment").setup()
    end,
  },

  {
    "echasnovski/mini.pairs",
    version = false,

    config = function()
      require("mini.pairs").setup()
    end,
  },

  {
    "echasnovski/mini.align",
    version = false,
  },

  ------------------------------------------------
  -- Surround
  ------------------------------------------------

  {
    "tpope/vim-surround",
  },

  ------------------------------------------------
  -- Matchup
  ------------------------------------------------

  {
    "andymass/vim-matchup",
  },

  ------------------------------------------------
  -- Dirvish
  ------------------------------------------------

  {
    "justinmk/vim-dirvish",
  },

  ------------------------------------------------
  -- Polyglot
  ------------------------------------------------

  {
    "sheerun/vim-polyglot",
  },

  ------------------------------------------------
  -- Fugitive
  ------------------------------------------------

  {
    "tpope/vim-fugitive",
  },

  ------------------------------------------------
  -- RSI
  ------------------------------------------------

  {
    "tpope/vim-rsi",
  },

  ------------------------------------------------
  -- Unimpaired
  ------------------------------------------------

  {
    "tpope/vim-unimpaired",
  },

  ------------------------------------------------
  -- Discord Presence
  ------------------------------------------------

  {
    "andweeb/presence.nvim",

    config = function()

      require("presence").setup({

        auto_update = true,

        neovim_image_text = "Neovim",

        main_image = "neovim",

      })

    end,
  },

})

------------------------------------------------
-- Global keymaps
------------------------------------------------

vim.keymap.set("n", "<leader>w", "<cmd>w<CR>")
vim.keymap.set("n", "<leader>q", "<cmd>q<CR>")
vim.keymap.set("n", "<leader>x", "<cmd>x<CR>")
