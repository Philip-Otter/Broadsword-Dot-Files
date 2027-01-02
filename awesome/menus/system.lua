local helpers = require("helpers")

local system_menu_brightness_display = {
	{"+5%", helpers.terminal_command("brightnessctl --class backlight set +5%")},
	{"+10%", helpers.terminal_command("brightnessctl --class backlight set +10%")},
	{"-10%", helpers.terminal_command("brightnessctl --class backlight set 10%-")},
	{"-5%", helpers.terminal_command("brightnessctl --class backlight set -5%-")},
	{"Max", helpers.terminal_command("brightnessctl --class backlight set +100%")}
}

local system_menu_brightness_leds = {
	{"+5%", helpers.terminal_command("brightnessctl --class backlight set +5%")},
	{"+10%", helpers.terminal_command("brightnessctl --class backlight set +10%")},
	{"-10%", helpers.terminal_command("brightnessctl --class backlight set 10%-")},
	{"-5%", helpers.terminal_command("brightnessctl --class backlight set -5%-")},
	{"Max", helpers.terminal_command("brightnessctl --class backlight set +100%")}
}

local system_menu_brightness = {
	{"Display", system_menu_brightness_display }
}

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
	{"Brightness", system_menu_brightness},
	{"Monitors", system_menu_monitors},
	{"Power", system_menu_power}
}

return system_menu
