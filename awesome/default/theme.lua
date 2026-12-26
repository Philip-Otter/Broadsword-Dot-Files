local theme_assets = require("beautiful.theme_assets")
local xresources = require("beautiful.xresources")
local dpi = xresources.apply_dpi

local gfs = require("gears.filesystem")
local themes_path = gfs.get_configuration_dir()

local colorScheme = {
    voidBlack = "#090909",
    shadowBlack = "#191919",
    handleWrapBrown = "#49332c",
    steelBlade = "#c2beb6",
    silverBlade = "#e0dcd3",
    holyWhite = "#ffffff",
    dulledScabard = "#3b3936",
    scabardLeather = "#30231e",
    rustedBlade = "#9e3027"
}

local theme = {}

theme.font          = "ubuntuMono 12"

theme.bg_normal     = colorScheme.voidBlack --"#090909"
theme.bg_focus      = colorScheme.shadowBlack --"#191919"
theme.bg_urgent     = colorScheme.handleWrapBrown --"#673b30"
theme.bg_minimize   = colorScheme.voidBlack --"#090909"
theme.bg_systray    = theme.bg_normal

theme.fg_normal     = colorScheme.steelBlade --"#c2beb5"
theme.fg_focus      = colorScheme.silverBlade --"#e0dcd3"
theme.fg_urgent     = colorScheme.holyWhite --"#ffffff"
theme.fg_minimize   = colorScheme.dulledScabard --"#3b3936"

theme.useless_gap   = dpi(0)
theme.border_width  = dpi(1)
theme.border_normal = colorScheme.voidBlack --"#090909"
theme.border_focus  = colorScheme.scabardLeather --"#35251f"
theme.border_marked = colorScheme.rustedBlade --"#9e2a22"

theme.bg_home = colorScheme.voidBlack --"#090909"
theme.fg_home = colorScheme.silverBlade --"#e0dcd3"

-- Icon definitions:
theme.icons = {
    home = "󱢾",
    close = "󰯆"
}

theme.icon_font = "UbuntuMono Nerd Font 18"

theme.icon_colors = {
    normal = colorScheme.steelBlade, --theme.fg_normal,
    hover = colorScheme.silverBlade,
}

-- defined, the sets are:

-- prompt_[fg|bg|fg_cursor|bg_cursor|font]
-- ==========================================
-- PROMPT
-- ==========================================

-- Background
theme.prompt_bg = colorScheme.rustedBlade
theme.prompt_bg_cursor = colorScheme.steelBlade

-- Foreground
theme.prompt_fg = colorScheme.silverBlade
theme.fg_cursor = colorScheme.steelBlade

---- mouse_finder_[color|timeout|animate_timeout|radius|factor]
-- ==========================================
-- MOUSE FINDER
-- ==========================================


---- tooltip_[font|opacity|fg_color|bg_color|border_width|border_color]
-- ==========================================
-- TOOLTIP
-- ==========================================

-- Background
theme.tooltip_bg_color = colorScheme.voidBlack
theme.tooltip_opacity = 0.75
theme.tooltip_border_width = dpi(1)
theme.tooltip_border_color = colorScheme.handleWrapBrown

-- Foreground
theme.tooltip_fg_color = colorScheme.steelBlade

---- titlebar_[bg|fg]_[normal|focus]
-- ==========================================
-- TITLEBAR
-- ==========================================

-- Background
theme.titlebar_bg_focus = colorScheme.shadowBlack
theme.titlebar_bg_normal = colorScheme.voidBlack

-- Foreground
theme.titlebar_fg_focus = colorScheme.silverBlade
theme.titlebar_fg_normal = colorScheme.dulledScabard

---- tasklist_[bg|fg]_[focus|urgent]
-- ==========================================
-- TASKLIST
-- ==========================================

-- Background
theme.tasklist_bg_focus = colorScheme.shadowBlack
theme.tasklist_bg_urgent = colorScheme.rustedBlade

-- Foreground
theme.tasklist_fg_focus = colorScheme.steelBlade
theme.tasklist_fg_urgent = colorScheme.holyWhite

---- taglist_[bg|fg]_[focus|urgent|occupied|empty|volatile]
-- ==========================================
-- TAGLIST
-- ==========================================

-- Background
theme.taglist_bg_focus = colorScheme.handleWrapBrown
theme.taglist_bg_empty = colorScheme.voidBlack
theme.taglist_bg_occupied = colorScheme.shadowBlack

-- Foreground
theme.taglist_fg_focus = colorScheme.holyWhite
theme.taglist_fg_empty = colorScheme.dulledScabard
theme.taglist_fg_occupied = colorScheme.steelBlade

---- hotkeys_[bg|fg|border_width|border_color|shape|opacity|modifiers_fg|label_bg|label_fg|group_margin|font|description_font]
-- ==========================================
-- HOTKEYS POPUP
-- ==========================================

theme.hotkeys_bg = colorScheme.voidBlack
theme.hotkeys_fg = colorScheme.silverBlade

-- Popup border
theme.hotkeys_border_width = dpi(2)
theme.hotkeys_border_color = colorScheme.scabardLeather

-- Modifier keys (Super, Ctrl, Alt, etc.)
theme.hotkeys_modifiers_fg = colorScheme.silverBlade

-- Key labels
theme.hotkeys_label_bg = colorScheme.rustedBlade
theme.hotkeys_label_fg = colorScheme.voidBlack

-- Spacing between groups
theme.hotkeys_group_margin = dpi(12)

-- Typography
theme.hotkeys_font = "Ubuntu Mono 14"
theme.hotkeys_description_font = "Ubuntu Mono 12"

-- Popup opacity
theme.hotkeys_opacity = 1


-- Generate taglist squares:
local taglist_square_size = dpi(4)
theme.taglist_squares_sel = theme_assets.taglist_squares_sel(
    taglist_square_size, colorScheme.handleWrapBrown
)
theme.taglist_squares_unsel = theme_assets.taglist_squares_unsel(
    taglist_square_size, colorScheme.shadowBlack
)

-- Variables set for theming notifications:
-- notification_font
-- notification_[bg|fg]
-- notification_[width|height|margin]
-- notification_[border_color|border_width|shape|opacity]

-- Variables set for theming the menu:
-- menu_[bg|fg]_[normal|focus]
-- menu_[border_color|border_width]
theme.menu_submenu_icon = themes_path.."default/submenu.png"
theme.menu_height = dpi(26)
theme.menu_width  = dpi(200)

-- You can add as many variables as
-- you wish and access them by using
-- beautiful.variable in your rc.lua
--theme.bg_widget = "#cc0000"

-- Define the image to load
theme.titlebar_close_button_normal = themes_path.."default/titlebar/close_normal.png"
theme.titlebar_close_button_focus  = themes_path.."default/titlebar/close_focus.png"

theme.titlebar_minimize_button_normal = themes_path.."default/titlebar/minimize_normal.png"
theme.titlebar_minimize_button_focus  = themes_path.."default/titlebar/minimize_focus.png"

theme.titlebar_ontop_button_normal_inactive = themes_path.."default/titlebar/ontop_normal_inactive.png"
theme.titlebar_ontop_button_focus_inactive  = themes_path.."default/titlebar/ontop_focus_inactive.png"
theme.titlebar_ontop_button_normal_active = themes_path.."default/titlebar/ontop_normal_active.png"
theme.titlebar_ontop_button_focus_active  = themes_path.."default/titlebar/ontop_focus_active.png"

theme.titlebar_sticky_button_normal_inactive = themes_path.."default/titlebar/sticky_normal_inactive.png"
theme.titlebar_sticky_button_focus_inactive  = themes_path.."default/titlebar/sticky_focus_inactive.png"
theme.titlebar_sticky_button_normal_active = themes_path.."default/titlebar/sticky_normal_active.png"
theme.titlebar_sticky_button_focus_active  = themes_path.."default/titlebar/sticky_focus_active.png"

theme.titlebar_floating_button_normal_inactive = themes_path.."default/titlebar/floating_normal_inactive.png"
theme.titlebar_floating_button_focus_inactive  = themes_path.."default/titlebar/floating_focus_inactive.png"
theme.titlebar_floating_button_normal_active = themes_path.."default/titlebar/floating_normal_active.png"
theme.titlebar_floating_button_focus_active  = themes_path.."default/titlebar/floating_focus_active.png"

theme.titlebar_maximized_button_normal_inactive = themes_path.."default/titlebar/maximized_normal_inactive.png"
theme.titlebar_maximized_button_focus_inactive  = themes_path.."default/titlebar/maximized_focus_inactive.png"
theme.titlebar_maximized_button_normal_active = themes_path.."default/titlebar/maximized_normal_active.png"
theme.titlebar_maximized_button_focus_active  = themes_path.."default/titlebar/maximized_focus_active.png"

theme.wallpaper = themes_path.."default/background.jpg"

-- You can use your own layout icons like this:
theme.layout_fairh = themes_path.."default/layouts/fairhw.png"
theme.layout_fairv = themes_path.."default/layouts/fairvw.png"
theme.layout_floating  = themes_path.."default/layouts/floatingw.png"
theme.layout_magnifier = themes_path.."default/layouts/magnifierw.png"
theme.layout_max = themes_path.."default/layouts/maxw.png"
theme.layout_fullscreen = themes_path.."default/layouts/fullscreenw.png"
theme.layout_tilebottom = themes_path.."default/layouts/tilebottomw.png"
theme.layout_tileleft   = themes_path.."default/layouts/tileleftw.png"
theme.layout_tile = themes_path.."default/layouts/tilew.png"
theme.layout_tiletop = themes_path.."default/layouts/tiletopw.png"
theme.layout_spiral  = themes_path.."default/layouts/spiralw.png"
theme.layout_dwindle = themes_path.."default/layouts/dwindlew.png"
theme.layout_cornernw = themes_path.."default/layouts/cornernww.png"
theme.layout_cornerne = themes_path.."default/layouts/cornernew.png"
theme.layout_cornersw = themes_path.."default/layouts/cornersww.png"
theme.layout_cornerse = themes_path.."default/layouts/cornersew.png"

-- Generate Awesome icon:
theme.awesome_icon = theme_assets.awesome_icon(
    theme.menu_height, theme.bg_focus, theme.fg_focus
)

-- Define the icon theme for application icons. If not set then the icons
-- from /usr/share/icons and /usr/share/icons/hicolor will be used.
theme.icon_theme = nil

return theme

-- vim: filetype=lua:expandtab:shiftwidth=4:tabstop=8:softtabstop=4:textwidth=80
