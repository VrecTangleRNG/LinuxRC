--[[ Header ]]--
local keybinds = {}


--[[ Keybind definitions ]]--
function keybinds.create_keybinds()
	return gears.table.join(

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

		-- [[ DEBUG ]] Restart WM
		awful.key({ modkey, "Control" }, "r",
		awesome.restart),

		-- [[ DEBUG ]] Quit WM
		awful.key({ modkey, "Control" }, "q",
		awesome.quit)
	)
end


--[[ EOF ]]--
return keybinds
