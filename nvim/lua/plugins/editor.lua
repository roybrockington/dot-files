return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make",
      },
      "nvim-telescope/telescope-file-browser.nvim",
    },
    keys = {
      {
        "<C-p>",
        function()
          require("telescope.builtin").git_files({})
        end,
        desc = "Find Plugin File",
      },
      {
        "<leader>pf",
        function()
          local builtin = require("telescope.builtin")
          builtin.find_files({
            no_ignore = false,
            hidden = true,
          })
        end,
        desc = "Lists files in your current working directory, respects .gitignore",
      },
      {
        "<leader>ps",
        function()
          local builtin = require("telescope.builtin")
          builtin.grep_string({
            search = vim.fn.input("Grep > "),
          })
        end,
        desc = "Lists files in your current working directory, respects .gitignore",
      },
    },
  },
}
