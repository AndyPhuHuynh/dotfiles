local platform = require("utils.platform")
local powershell = require("utils.powershell")

local function get_bundle_path()
    if platform.is_windows then
        return vim.fn.expand("~/scoop/apps/powershell-editor-services/current")
    end

    return nil
end

return {
    bundle_path = get_bundle_path(),
    shell = powershell.get_pwsh_path(),
}
