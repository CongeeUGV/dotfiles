return {
  {
    "mikavilpas/yazi.nvim",
    version = "*",
    event = "VeryLazy",
    dependencies = {
      { "nvim-lua/plenary.nvim", lazy = true },
    },
    keys = {
      {
        "<leader>-",
        mode = { "n", "v" },
        "<cmd>Yazi<cr>",
        desc = "Open yazi at current file",
      },
      {
        "<leader>cw",
        "<cmd>Yazi cwd<cr>",
        desc = "Open yazi in working directory",
      },
      {
        "<C-Up>",
        "<cmd>Yazi toggle<cr>",
        desc = "Resume last yazi session",
      },
    },
    opts = {
      open_for_directories = false,
      open_multiple_tabs = true,
      change_neovim_cwd_on_close = false,
      floating_window_scaling_factor = 0.98,
      yazi_floating_window_border = "none",
      keymaps = {
        show_help = "<F1>",
      },
      integrations = {
        picker_add_copy_relative_path_action = "snacks.picker",
      },
    },
  },
}
