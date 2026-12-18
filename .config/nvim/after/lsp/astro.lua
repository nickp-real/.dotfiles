local M = {}

-- Astro required typescript.js file, TS 7 remove it, find it first then fallback to Masons
M.before_init = function(_, config)
  local util = require("lspconfig.util")
  local tsdk = util.get_typescript_server_path(config.root_dir)
  local has_server = tsdk ~= ""
    and (vim.uv.fs_stat(tsdk .. "/typescript.js") or vim.uv.fs_stat(tsdk .. "/tsserverlibrary.js"))
  if not has_server then
    tsdk = vim.fn.stdpath("data") .. "/mason/packages/astro-language-server/node_modules/typescript/lib"
  end
  config.init_options.typescript.tsdk = tsdk
end

M.settings = {
  typescript = {
    preferences = { importModuleSpecifier = "non-relative" },
    inlayHints = {
      enumMemberValues = { enabled = true },
      functionLikeReturnTypes = { enabled = false },
      parameterNames = { enabled = "literals" },
      parameterTypes = { enabled = false },
      propertyDeclarationTypes = { enabled = true },
      variableTypes = { enabled = false },
    },
  },
}

return M
