-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

vim.api.nvim_create_autocmd("FileType", {
  pattern = "kotlin",
  callback = function(event)
    require("which-key").add({
      { "<leader>k", group = "Kotlin", buffer = event.buf },
    })

    vim.keymap.set("n", "<leader>kc", function()
      local project_dir = vim.fn.getcwd()

      vim.cmd("botright 12split | enew")
      vim.fn.jobstart({ "./gradlew", "classes" }, {
        cwd = project_dir,
        term = true,
      })
      vim.cmd("startinsert")
    end, {
      buffer = event.buf,
      desc = "Compile Kotlin project",
    })

    vim.keymap.set("n", "<leader>kr", function()
      local main_class = vim.fn.expand("%:t:r") .. "Kt"
      local project_dir = vim.fn.getcwd()

      vim.cmd("botright 12split | enew")

      vim.fn.jobstart({
        "./gradlew",
        "runKt",
        "-PmainClass=" .. main_class,
      }, {
        cwd = project_dir,
        term = true,
      })

      vim.cmd("startinsert")
    end, {
      buffer = event.buf,
      desc = "Run current Kotlin file",
    })
  end,
})
