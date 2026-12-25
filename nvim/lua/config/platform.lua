local M = {}

local uname = vim.uv.os_uname()

-- System information
M.os   = uname.sysname
M.arch = uname.machine

-- Platform detection
M.is_windows = vim.fn.has("win32") == 1
M.is_linux   = vim.fn.has("linux") == 1
M.is_macos   = vim.fn.has("mac")   == 1
M.is_wsl     = vim.fn.has("wsl")   == 1
M.is_unix    = vim.fn.has("unix")   == 1

-- Wrappers
function M.has_executable(name)
    return vim.fn.executable(name) == 1
end

return M 
