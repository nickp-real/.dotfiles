local M = {}

local work_mode_pattern = { ".nvim_work" }

M.detect = function() return vim.fs.root(vim.fn.getcwd(), work_mode_pattern) end

return M
