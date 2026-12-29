local platform = require("utils.platform")
local powershell = require("utils.powershell")

local function surround_quotes(str)
    return '"' .. str .. '"'
end

local function win32_get_shell()
    -- pwsh on path could be an execution alias
    -- neovim does not run execution aliases therefore we need to find the real path to pwsh
    local pwsh_path = powershell.get_pwsh_path()
    if pwsh_path then
        return surround_quotes(pwsh_path), true
    end

    if platform.has_executable("powershell") then
        return "powershell", true
    end

    return "cmd", false
end

local function win32_set_powershell_flags()
    vim.opt.shellcmdflag = table.concat({
        "-NoLogo -NoProfile -Command",
        "[Console]::InputEncoding = [Console]::OutputEncoding = [System.Text.UTF8Encoding]::new();",
        "$PSDefaultParameterValues['Out-File:Encoding'] = 'utf8';",
        "if ($PSVersionTable.PSVersion -ge [version]'7.2') { $PSStyle.OutputRendering = 'PlainText' };",
    }, " ")

    vim.opt.shellpipe = "> %s 2>&1"
    vim.opt.shellquote = ""
    vim.opt.shellxquote = ""
    vim.opt.shelltemp = false
end

local function win32_set_shell()
        local shell, is_powershell = win32_get_shell()

        vim.opt.shell = shell
        if is_powershell then
            win32_set_powershell_flags()
        end
end

if platform.is_windows then
    win32_set_shell()
end
