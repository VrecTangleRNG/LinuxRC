--[[ Header ]]--
local mousebinds = {}


--[[ Mousebind definitions ]]--
function mousebinds.create_client_bindings()
	return gears.table.join(

		-- Focus on mouse click
		awful.button({}, 1,
		function(c)
			arch_popup.visible = false
			client.focus = c
			c:raise()
		end)

	)
end


--[[ EOF ]]--
return mousebinds
