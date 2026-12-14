-- NOTES
--[[ KEYBINDINGS
	"modkey" + 'KEY'				open application
	"modkey" + "Shift + 'KEY'		manage windows
	"modkey" + "Control" + 'KEY'	to control WM
	"modkey" + "Mod1" + 'KEY'		-
]]--


--[[ Libraries ]]--
-- Awesome libaries
gears = require("gears")
awful = require("awful")
wibox = require("wibox")
beautiful = require("beautiful")
naughty = require("naughty")
require("awful.autofocus")

-- Custom libraries
local menubar = require("components.menubar")
local keybinds = require("components.keybinds")
local mousebinds = require("components.mousebinds")


--[[ Utility variables ]]--
beautiful.init("/home/rectangle/.config/awesome/theme.lua")
myscreen = awful.screen.focused()
awful.layout.layouts = {
    awful.layout.suit.floating,
    awful.layout.suit.tile,
}
terminal = "kitty"
modkey = "Mod4"


--[[ Bindings ]]--
local clientButtons = mousebinds.create_client_bindings()
local globalKeys = keybinds.create_keybinds()
root.keys(globalKeys)


--[[ Tags ]]--
awful.tag.add("Main", {
	layout = awful.layout.layouts[2],
	screen = myscreen,
	selected = true
})


--[[ Bar ]]--
arch_popup = menubar.arch_popup(myscreen)
local arch = menubar.arch_logo(myscreen, arch_popup)

awful.wibar{
	position = "top",
	screen = myscreen,
	bg = beautiful.black,
}

:setup{
	layout = wibox.layout.align.horizontal,
	arch,
}


--[[ Window rules ]]--
awful.rules.rules = {
	{
		rule = {},
		properties = {
			x = 0,
			y = 0,
			width = myscreen.workarea.width,
			maximized_vertical = true,
			raise = true,
			focus = true,
			floating = false,
			buttons = clientButtons,
			titlebars_enabled = true
		}
	},
	{
		rule = { type = "dialog" },
		properties = {
			floating = true,
			placement = awful.placement.centered
		}
	},
}
