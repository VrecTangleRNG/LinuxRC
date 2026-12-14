--[[ Header ]]--
local helper = {}


function helper.create_button(customtext, f)
	 local button = wibox.widget {
		widget = wibox.container.background,
		bg = beautiful.black,
		fg = beautiful.white,
		{
			widget = wibox.container.margin,
			left = 2,
			right = 2,
			{
				widget = wibox.widget.textbox,
				text = customtext,
				font = beautiful.font,
				halign = "left"
			}
		},
	}
	button:connect_signal("mouse::enter", function()
		button.fg = beautiful.gray
	end)
	button:connect_signal("mouse::leave", function()
		button.fg = beautiful.white
	end)
	button:connect_signal("button::press", function()
		f()
	end)
	return button
end


--[[ EOF ]]--
return helper
