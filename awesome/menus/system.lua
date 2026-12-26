local vars = require("vars")

local system_menu_monitors = {
	{"Battery", vars.terminal .. " -e jolt"},
	{"System Monitor", vars.terminal .. " -e btm"}
}

local system_menu = {
	{"Monitors", system_menu_monitors}
}

return system_menu
