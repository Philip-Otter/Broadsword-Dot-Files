local vars = require("vars")
local utilities_menu = {
	{"Battery", vars.terminal .. " -e jolt"},
	{"Calculator", vars.terminal .. " -e eva"},
	{"File Manager", vars.terminal .. " -e yazi ~"},
	{"WiFi", vars.terminal .. " -e iwctl"}
}

return utilities_menu
