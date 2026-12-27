local helpers = require("helpers")

local media_menu = {
	{"RSS Reader", helpers.terminal_command("newsboat")}
}

return media_menu
