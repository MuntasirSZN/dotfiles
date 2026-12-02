hl.bind("ALT + Tab", function()
	hl.dispatch(hl.dsp.window.cycle_next())
	hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end)

local MAX_ZOOM = 3
local MIN_ZOOM = 1
local ZOOM_TOGGLE_FACTOR = 0.5

---@param offset number
---@return nil
local function zoom(offset)
	local current = hl.get_config("cursor.zoom_factor")

	-- If no offset is provided, default to zoom after toggle, else use passed zoom value
	current = current + (offset and offset or ZOOM_TOGGLE_FACTOR)
	if current < MIN_ZOOM then
		current = MIN_ZOOM
	end
	if current > MAX_ZOOM then
		current = MAX_ZOOM
	end

	hl.config({ cursor = { zoom_factor = current } })
end

hl.bind("SUPER + Z", zoom)
hl.bind("SUPER + KP_ADD", function()
	zoom(0.5)
end)
hl.bind("SUPER + Minus", function()
	zoom(-0.5)
end)
hl.bind("SUPER + SHIFT + Equal", function()
	zoom(0.5)
end)
hl.bind("SUPER + KP_SUBTRACT", function()
	zoom(-0.5)
end)

hl.bind(
	"ALT + L",
	hl.dsp.send_shortcut({
		mods = "ALT",
		key = "L",
		window = "class:zen-beta",
	})
)
