-- Note to self
--[[ KEYBINDINGS
	"modkey" + 'other key' to open application
	"modkey" + "Shift + 'other key' to manage windows
	"modkey" + "Control" + 'other key' to control WM
	"modkey" + "Mod1" + 'other key' -
]]--


--[[ Standard awesome libraries ]]--
local gears = require("gears")
local awful = require("awful")
local wibox = require("wibox")
local beautiful = require("beautiful")
local naughty = require("naughty")
require("awful.autofocus")

local menubar = require("menubar")


--[[ Utility variables ]]--
beautiful.init("/home/rectangle/.config/awesome/theme.lua")

myscreen = awful.screen.focused()
awful.layout.layouts = {
    awful.layout.suit.floating,
    awful.layout.suit.tile,
}
terminal = "alacritty"
modkey = "Mod4"


--[[ Keyboard bindings ]]--
local globalKeys = gears.table.join(

	-- Open terminal
	awful.key({ modkey }, "Return",
	function()
		awful.spawn(terminal)
	end),

	-- Switch focused client up
	awful.key({ modkey, "Shift" }, "j",
	function()
		awful.client.focus.byidx(1)
	end),

	-- Switch focused client down
	awful.key({ modkey, "Shift" }, "k",
	function()
		awful.client.focus.byidx(-1)
	end),

	-- Kill focused client
	awful.key({ modkey, "Shift" }, "q",
	function()
		client.focus:kill()
	end),

	-- Restart WM
	awful.key({ modkey, "Control" }, "r",
	awesome.restart),

	-- Quit WM
	awful.key({ modkey, "Control" }, "q",
	awesome.quit)
)
root.keys(globalKeys)


--[[ Client mouse bindings ]]--
local clientButtons = gears.table.join(

	-- Focus on mouse click
	awful.button({}, 1, function(c)
		client.focus = c
		c:raise()
	end)
)


--[[ Tags ]]--
awful.tag.add("Main", {
	layout = awful.layout.layouts[2],
	screen = myscreen,
	selected = true
})


--[[ Bar ]]--
local arch = menubar.arch_logo(myscreen)
local width, height = arch:get_preferred_size(myscreen)

awful.wibar{
	position = "bottom",
	screen = myscreen,
	height = height,
	bg = beautiful.black,
}

-- Set where each menu item belong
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


--[[ Signals ]]--
