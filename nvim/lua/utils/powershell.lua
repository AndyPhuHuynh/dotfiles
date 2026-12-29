local M = {}

local platform = require("config.platform")
local cache_file = vim.fs.joinpath(platform.nvim_cache_dir, "utils", "pwsh_path")
local pwsh_not_found_sentinel = "NOT_FOUND"

local cached_pwsh_path = nil

local function read_cache()
    local file = io.open(cache_file, "r")
    if not file then return nil end

    cached_pwsh_path = file:read("*a")
    file:close()

    return cached_pwsh_path
end

local function write_cache(path)
    vim.fn.mkdir(vim.fs.dirname(cache_file), "p")
    local file, err = io.open(cache_file, "w")

    if not file then
        vim.notify("Failed to open file: " .. tostring(err), vim.log.levels.ERROR)
        return
    end

    file:write(path)
    file:close()
end

local function resolve_pwsh_path()
    local result = vim.system({
        "cmd", "/c",
        "pwsh", "-NoProfile", "-NonInteractive", "-Command", "(Get-Process -Id $pid).Path"
    }, { text = true, timeout = 5000 }):wait()

    if result.code == 0 then
        return vim.fn.trim(result.stdout)
    end
    
    return nil
end

function M.get_pwsh_path()
    if cached_pwsh_path == nil then
        cached_pwsh_path = read_cache()
    end

    if cached_pwsh_path == nil then
        cached_pwsh_path = resolve_pwsh_path() or pwsh_not_found_sentinel 
        write_cache(cached_pwsh_path)
    end

    if cached_pwsh_path == pwsh_not_found_sentinel then 
        return nil 
    end

    return cached_pwsh_path
end

function M.clear_cache()
    cached_pwsh_path = nil
    return os.remove(cache_file)
end

return M
