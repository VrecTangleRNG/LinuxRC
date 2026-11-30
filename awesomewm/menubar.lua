--[[ Variable definitions ]]--
local awful = require("awful")
local wibox = require("wibox")
local beautiful = require("beautiful")
local naughty = require("naughty")

local menubar = {}


--[[ Item creation functions ]]--
function menubar.arch_logo(screen)
	local item = wibox.widget{
		markup = '<span foreground="#1793D1">[Arch]</span>',
		font = beautiful.font,
		widget = wibox.widget.textbox,
	}
	item:connect_signal("mouse::enter", function()
		item.markup = '<span foreground="#FFFFFF">[Arch]</span>'
	end)
	item:connect_signal("mouse::leave", function()
		item.markup = '<span foreground="#1793D1">[Arch]</span>'
	end)
	item:connect_signal("button::press", function()
		naughty.notify{ text = "hello!", timeout = 2 }
	end)
	return item
end


--[[ EOL ]]--
return menubar
