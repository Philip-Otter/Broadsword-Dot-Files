local vars = {}

-- This is used later as the default terminal and editor to run.
vars.terminal = "ghostty"
vars.editor = os.getenv("EDITOR") or "nvim"
vars.editor_cmd = vars.terminal .. " -e " .. vars.editor

-- Default modkey.
-- Usually, Mod4 is the key with a logo between Control and Alt.
-- If you do not like this or do not have such a key,
-- I suggest you to remap Mod4 to another key using xmodmap or other tools.
-- However, you can use another modifier like Mod1, but it may interact with others.
vars.modkey = "Mod4"


return vars
