local node = require("config.node")

return {
    cmd = node.cmd(
        "bash-language-server",
        "start"
   ),
}
