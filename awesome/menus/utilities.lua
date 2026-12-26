local vars = require("vars")
local utilities_menu = {
	{"Calculator", vars.terminal .. " -e eva"},
	{"File Manager", vars.terminal .. " -e yazi ~"},
	{"WiFi", vars.terminal .. " -e iwctl"}
}

return utilities_menu
