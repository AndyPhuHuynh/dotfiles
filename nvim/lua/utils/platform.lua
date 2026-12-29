local M = {}

local uname = vim.uv.os_uname()

local function is_file_readable(path)
    return vim.fn.filereadable(path) == 1
end

local function has_executable(name)
    return vim.fn.executable(name) == 1
end

local function get_git_version()
    if not M.has_executable("git") then
        return nil
    end

    local result = vim.system({ "git", "--version" }, { text = true }):wait()
    local version_str = 
        result.code == 0
        and result.stdout
        and result.stdout:match("(%d+%.%d+%.%d+)")

    return vim.version.parse(version_str) or nil
end

-- System information
M.os   = uname.sysname
M.arch = uname.machine

-- Platform detection
M.is_windows = vim.fn.has("win32") == 1
M.is_linux   = vim.fn.has("linux") == 1
M.is_macos   = vim.fn.has("mac")   == 1
M.is_wsl     = vim.fn.has("wsl")   == 1
M.is_unix    = vim.fn.has("unix")   == 1

-- Paths
M.nvim_cache_dir  = vim.fn.stdpath("cache")
M.nvim_config_dir = vim.fn.stdpath("config")
M.nvim_data_dir   = vim.fn.stdpath("data")
M.lazy_path = vim.fs.joinpath(M.nvim_data_dir, "lazy", "lazy.nvim")

-- Wrappers
M.has_executable   = has_executable
M.is_file_readable = is_file_readable 

-- Executable information
M.git_exists  = M.has_executable("git")
M.git_version = get_git_version()
M.lazygit_exists = M.has_executable("lazygit")

return M 
