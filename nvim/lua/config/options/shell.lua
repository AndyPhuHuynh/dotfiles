local opt = vim.opt
local async = vim.async
local await_system = vim.async.wrap(3, vim.system)

local function surround_quotes(str)
    return '"' .. str .. '"'
end

local function get_pwsh_real_path()
    local result = await_system({
        "cmd", "/c",
        "pwsh", "-NoProfile", "-NonInteractive", "-Command", "(Get-Process -Id $pid).Path"
    }, { text = true, timeout = 5000 })

    if result.code == 0 then
        return vim.fn.trim(result.stdout)
    end

    return nil
end

local function win32_get_shell()
    -- pwsh on path could be an execution alias
    -- neovim does not run execution aliases therefore we need to find the real path to pwsh
    local pwsh_path = get_pwsh_real_path()
    if pwsh_path then
        return surround_quotes(pwsh_path), true
    end

    if vim.fn.executable("powershell") == 1 then
        return "powershell", true
    end

    return "cmd", false
end

local function win32_set_powershell_flags()
    opt.shellcmdflag = table.concat({
        "-NoLogo -NoProfile -Command",
        "[Console]::InputEncoding = [Console]::OutputEncoding = [System.Text.UTF8Encoding]::new();",
        "$PSDefaultParameterValues['Out-File:Encoding'] = 'utf8';",
        "if ($PSVersionTable.PSVersion -ge [version]'7.2') { $PSStyle.OutputRendering = 'PlainText' };",
    }, " ")

    opt.shellpipe = "> %s 2>&1"
    opt.shellquote = ""
    opt.shellxquote = ""
    opt.shelltemp = false
end

local function win32_set_shell()
    async.run(function()
        local shell, is_powershell = win32_get_shell() 

        vim.schedule(function()
            opt.shell = shell

            if is_powershell then 
                win32_set_powershell_flags()
            end
        end)
    end)
end

if vim.fn.has("win32") == 1 then
    win32_set_shell()
end
