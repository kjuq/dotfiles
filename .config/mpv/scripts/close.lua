local overlay = mp.create_osd_overlay("ass-events")
local active = false

local function update()
	local mouse = mp.get_property_native("mouse-pos")
	local w, h = mp.get_osd_size()
	local scale = mp.get_property_number("display-hidpi-scale", 1)
	local size = 36 * scale
	local x = w - 28 * scale
	local y = h - math.max(108 * scale, h * 0.16)
	local visible = mouse and mouse.hover and y > size
		and mouse.x >= x - 2 * size and mouse.y >= y - 2 * size
	local hover = visible and math.abs(mouse.x - x) <= size / 2
		and math.abs(mouse.y - y) <= size / 2

	if hover and not active then
		mp.add_forced_key_binding("MBTN_LEFT", "close", function()
			mp.commandv("quit")
		end)
		active = true
	elseif not hover and active then
		mp.remove_key_binding("close")
		active = false
	end

	if not visible then
		overlay:remove()
		return
	end

	overlay.res_x, overlay.res_y = w, h
	overlay.data = string.format(
		[[{\an5\pos(%.1f,%.1f)\fs%.1f\bord2\shad0\1c&H%s&}×]],
		x, y, size, hover and "5555FF" or "FFFFFF")
	overlay:update()
end

mp.observe_property("mouse-pos", "native", update)
mp.observe_property("osd-dimensions", "native", update)
