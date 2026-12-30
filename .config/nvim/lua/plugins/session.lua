return {
  -- Session Manager
  {
    "coffebar/neovim-project",
    dependencies = { "Shatur/neovim-session-manager" },
    lazy = false,
    priority = 100,
    keys = {
      { "<leader>sl", "<cmd>NeovimProjectLoadRecent<cr>", desc = "Load Last Project" },
      { "<leader>sn", "<cmd>Telescope neovim-project history<cr>", desc = "View History Project" },
      { "<leader>sf", "<cmd>Telescope neovim-project discover<cr>", desc = "View All Project" },
    },
    init = function()
      local augroup = vim.api.nvim_create_augroup("user_cmds", { clear = true })

      local function update_git_env_for_dotfiles()
        -- Auto change ENV variables to enable
        -- bare git repository for dotfiles after
        -- loading saved session
        local home = vim.fn.expand("~")
        local git_dir = home .. "/.dotfiles"

        if vim.env.GIT_DIR ~= nil and vim.env.GIT_DIR ~= git_dir then return end

        -- check dotfiles dir exists on current machine
        if vim.fn.isdirectory(git_dir) ~= 1 then
          vim.env.GIT_DIR = nil
          vim.env.GIT_WORK_TREE = nil
          return
        end

        -- check if the current working directory should belong to dotfiles
        local cwd = vim.uv.cwd()
        if vim.startswith(cwd or "", home .. "/.config/") or cwd == home or cwd == home .. "/.local/bin" then
          if vim.env.GIT_DIR == nil then
            -- export git location into ENV
            vim.env.GIT_DIR = git_dir
            vim.env.GIT_WORK_TREE = home
          end
        else
          if vim.env.GIT_DIR == git_dir then
            -- unset variables
            vim.env.GIT_DIR = nil
            vim.env.GIT_WORK_TREE = nil
          end
        end
      end

      vim.api.nvim_create_autocmd("DirChanged", {
        pattern = { "*" },
        group = augroup,
        desc = "Update git env for dotfiles after changing directory",
        callback = function() update_git_env_for_dotfiles() end,
      })

      vim.api.nvim_create_autocmd("User", {
        pattern = { "SessionLoadPost" },
        group = augroup,
        desc = "Update git env for dotfiles after loading session",
        callback = function() update_git_env_for_dotfiles() end,
      })
    end,
    opts = function()
      local projects = { "~/.dotfiles/.config/*", "~/Coding/*" }
      local office_projects = vim.fn.glob("~/Coding/*/.nvim_work", false, true)

      for _, dir in ipairs(office_projects) do
        table.insert(projects, vim.fs.dirname(dir) .. "/*")
      end

      return {
        projects = projects,
        last_session_on_startup = false,
        datapath = vim.fn.stdpath("data") .. "/sessions",
        picker = { type = "snacks" },
        session_manager_opts = {
          autosave_ignore_filetypes = {
            "man",
            "ccc-ui",
            "gitcommit",
            "gitrebase",
            "qf",
            "toggleterm",
          },
        },
      }
    end,
  },
}
