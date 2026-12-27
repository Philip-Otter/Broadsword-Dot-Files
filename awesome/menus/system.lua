local helpers = require("helpers")

local system_menu_monitors = {
	{"System Monitor", helpers.terminal_command("btm")},
	{"Systemd", helpers.terminal_command("systemctl-tui")}
}

local system_menu_power = {
	{"Restart System", helpers.terminal_command("sudo shutdown now -r") },
	{"Shutdown System", helpers.terminal_command("sudo shutdown now") }
}

local system_menu = {
	{"Audio", helpers.terminal_command("wiremix")},
	{"Monitors", system_menu_monitors},
	{"Power", system_menu_power}
}

return system_menu
