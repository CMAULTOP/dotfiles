vim.pack.add({
  "https://github.com/nyoom-engineering/oxocarbon.nvim",
  "https://github.com/goolord/alpha-nvim",
  "https://github.com/nvim-lualine/lualine.nvim",
  "https://github.com/lewis6991/gitsigns.nvim",
  "https://github.com/tpope/vim-fugitive",

  -- File explorer
  {
    src = "https://github.com/nvim-neo-tree/neo-tree.nvim",
    version = vim.version.range("3"),
  },

  "https://github.com/nvim-tree/nvim-web-devicons",
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-telescope/telescope.nvim",
  "https://github.com/nvim-treesitter/nvim-treesitter",
  "https://github.com/rafamadriz/friendly-snippets",
  "https://github.com/MunifTanjim/nui.nvim",
  "https://github.com/folke/noice.nvim",

  {
    src = "https://github.com/saghen/blink.cmp",
    version = vim.version.range("1.0"),
  },
})

vim.opt.termguicolors = true
vim.opt.background = "dark"

vim.cmd.colorscheme("oxocarbon")

local dashboard = require("alpha.themes.dashboard")

dashboard.section.header.opts.hl = "Title"
dashboard.section.buttons.opts.hl = "Normal"
dashboard.section.footer.opts.hl = "Comment"

require("alpha").setup(dashboard.config)

require("lualine").setup({
  options = {
    theme = "oxocarbon",
    globalstatus = true,
    icons_enabled = true,
    component_separators = { left = "│", right = "│" },
    section_separators = { left = "", right = "" },
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch", "diff" },
    lualine_c = { "filename" },
    lualine_x = { "diagnostics", "filetype" },
    lualine_y = { "progress" },
    lualine_z = { "location" },
  },
})

require("gitsigns").setup({
  signs = {
    add = { text = "│" },
    change = { text = "│" },
    delete = { text = "_" },
    topdelete = { text = "‾" },
    changedelete = { text = "~" },
    untracked = { text = "┆" },
  },
})

vim.keymap.set("n", "<leader>g", "<cmd>Git<CR>", {
  desc = "Git status",
})

vim.keymap.set("n", "<leader>gf", "<cmd>Gdiffsplit<CR>", {
  desc = "Git diff",
})

require("telescope").setup({
  defaults = {
    prompt_prefix = "   ",
    selection_caret = "  ",
    path_display = { "truncate" },

    sorting_strategy = "ascending",

    layout_config = {
      horizontal = {
        prompt_position = "top",
        preview_width = 0.55,
      },
      width = 0.87,
      height = 0.80,
    },

    border = true,
  },
})

require("nvim-treesitter").setup({
  install_dir = vim.fn.stdpath("data") .. "/site",
})

require("nvim-treesitter").install({
  "rust",
  "cpp",
  "c",
  "python",
  "lua",
  "vim",
  "vimdoc",
  "bash",
  "markdown",
  "markdown_inline",
  "json",
  "toml",
  "yaml",
  "javascript",
  "typescript",
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = {
    "rust", "cpp", "c", "python", "lua",
    "vim", "bash", "markdown", "json",
    "toml", "yaml", "javascript", "typescript",
  },
  callback = function()
    vim.treesitter.start()
  end,
})

require("blink.cmp").setup({
  keymap = {
    preset = "default",
  },

  appearance = {
    nerd_font_variant = "mono",
  },

  completion = {
    documentation = {
      auto_show = true,
      auto_show_delay_ms = 300,
    },
    menu = {
      border = "rounded",
    },
    list = {
      selection = {
        preselect = false,
        auto_insert = true,
      },
    },
  },

  sources = {
    default = {
      "lsp",
      "path",
      "snippets",
      "buffer",
    },
  },
})

require("noice").setup({
  cmdline = {
    enabled = true,
    view = "cmdline",
  },

  messages = {
    enabled = true,
  },

  popupmenu = {
    enabled = true,
    backend = "nui",
  },

  presets = {
    bottom_search = false,
    command_palette = true,
    long_message_to_split = true,
    inc_rename = false,
    lsp_doc_border = true,
  },

  views = {
    cmdline_popup = {
      position = {
        row = 5,
        col = "50%",
      },
      size = {
        width = 60,
        height = "auto",
      },
      border = {
        style = "rounded",
      },
    },
  },
})

local builtin = require("telescope.builtin")

vim.keymap.set("n", "<leader>e", "<Cmd>Neotree toggle<CR>", {
  desc = "Toggle file explorer",
})

vim.keymap.set("n", "<C-h>", "<C-w>h", {
  desc = "Focus left window",
})

vim.keymap.set("n", "<C-j>", "<C-w>j", {
  desc = "Focus lower window",
})

vim.keymap.set("n", "<C-k>", "<C-w>k", {
  desc = "Focus upper window",
})

vim.keymap.set("n", "<C-l>", "<C-w>l", {
  desc = "Focus right window",
})

require("neo-tree").setup({
  close_if_last_window = false,

  enable_git_status = true,
  enable_diagnostics = true,

  filesystem = {
    follow_current_file = {
      enabled = true,
    },

    filtered_items = {
      visible = true,
      hide_dotfiles = false,
      hide_gitignored = false,
    },
  },

  window = {
    position = "left",
    width = 32,

    mappings = {
      ["?"] = "show_help",

      ["l"] = "open",
      ["<Right>"] = "open",

      ["h"] = "close_node",
      ["<Left>"] = "close_node",

      ["<CR>"] = "open",
    },
  },

  default_component_configs = {
    indent = {
      with_expanders = true,
      expander_collapsed = "",
      expander_expanded = "",
    },
  },
})

vim.opt.number = true
vim.opt.relativenumber = false
