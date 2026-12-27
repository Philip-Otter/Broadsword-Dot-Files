local vars = require("vars")

local helpers = {}

function helpers.terminal_command(command)
	return vars.terminal .. " -e " .. command
end

return helpers
