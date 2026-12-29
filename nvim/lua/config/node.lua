local M = {}

local version_to_use = "26.15.1"

function M.cmd(executable, ...)
    return {
        executable,
        "--nvm-use=" .. version_to_use,
        ...
    }
end

return M
