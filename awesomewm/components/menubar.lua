--[[ Header ]]--
local helper = require("components.helper")
local menubar = {}


function menubar.arch_logo(screen, window)
	local item = helper.create_button("[Arch]", function()
		window.visible = not window.visible
	end)
	return item
end

function menubar.arch_popup(screen)
	return awful.popup {
		widget = {
			widget = wibox.container.margin,
			margins = 4,
			{
				layout = wibox.layout.fixed.vertical,
				helper.create_button("Exit & Lock", awesome.quit),
				helper.create_button("Shutdown", function()
					awful.spawn{"shutdown", "-P", "now"}
				end),
				helper.create_button("Reboot", function()
					awful.spawn{"shutdown", "-r", "now"}
				end),
			}
		},
		ontop = true,
		visible = false,
		bg = beautiful.black,
		border_color = beautiful.gray,
		border_width = 1,
		y = 29,
	}
end


--[[ EOL ]]--
return menubar
