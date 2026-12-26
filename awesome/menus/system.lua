local vars = require("vars")

local system_menu_monitors = {
	{"Battery", vars.terminal .. " -e jolt"},
	{"System Monitor", vars.terminal .. " -e btm"}
}

local system_menu_power = {
	{"Restart System", vars.terminal .. " -e sudo shutdown now -r" },
	{"Shutdown System", vars.terminal .. " -e sudo shutdown now" }
}

local system_menu = {
	{"Monitors", system_menu_monitors},
	{"Power", system_menu_power}
}

return system_menu
