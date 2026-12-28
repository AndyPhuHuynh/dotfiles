local M = {}

local platform = require("config.platform")

local lazy_path = platform.lazy_path
local lazy_repo = "https://github.com/folke/lazy.nvim.git"

local min_required_git_version = vim.version.parse("2.19.0")

local function installation_failed(message)
    vim.notify("Cannot install lazy.nvim: " .. message, vim.log.levels.ERROR)
end

local function ensure_lazy_installed()
    if vim.uv.fs_stat(lazy_path) then return true end
    
    if not platform.git_exists then
        installation_failed("'git' is not installed")
        return false
    end

    if platform.git_version < min_required_git_version then
        installation_failed("git >= 2.19.0 required (found %s)")
        return false
    end

    vim.notify(string.format("lazy.nvim not found on machine. Installing to: %s", lazy_path), vim.log.levels.INFO)    
    local clone_result = vim.system({ 
        "git", 
        "clone", 
        "--filter=blob:none",
        "--branch=stable",
        lazy_repo, 
        lazy_path 
    }, { text = true }):wait()

    if clone_result.code ~= 0 then
        installation_failed(string.format("git clone failed: %s", clone_result.stderr))
        return false
    end


    vim.notify(string.format("Finished installing lazy.nvim to: %s", lazy_path), vim.log.levels.INFO)
    return true
end

function M.setup()
    if not ensure_lazy_installed() then return end
    vim.opt.rtp:prepend(lazy_path)
    require("lazy").setup({
        spec = {{ import = "plugins" }},
        checker = {
            enabled = true,
            notify = false,
            frequency = 86400,
        }
    })
end

return M
