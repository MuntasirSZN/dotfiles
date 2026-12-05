if hl.plugin.dynamic_cursors then
	hl.config({
		plugin = {
			dynamic_cursors = {
				mode = "none",
				shake = {
					enabled = true,
					threshold = 5.5,
					base = 3.0,
					speed = 2.0,
					influence = 0.2,
					limit = 4.0,
					timeout = 450,
					effects = false,
				},
				hyprcursor = {
					nearest = 0,
					enabled = true,
					resolution = -1,
					fallback = "default",
				},
			},
		},
	})
end
