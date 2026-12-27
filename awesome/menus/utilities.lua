local helpers = require("helpers")

local bluetooth_menu = {
	{"Management", helpers.terminal_command("bluetui")},
	{"Testing", helpers.terminal_command("blendr")}
}

local utilities_menu = {
	{"Bluetooth", bluetooth_menu},
	{"Calculator", helpers.terminal_command("eva")},
	{"File Manager", helpers.terminal_command("yazi ~")},
	{"WiFi", helpers.terminal_command("impala")}
}
return utilities_menu
