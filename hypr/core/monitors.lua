-- --------------------
--	MONITORS
-- --------------------

-- laptop monitor
hl.monitor({ output = "eDP-1", disabled = false, mode = "preferred", scale = 1.2, cm = "srgb" })

-- HDMI output
hl.monitor({ output = "HDMI-A-1", scale = 1, mirror = "edp-1", mode = "preferred" })

-- fallback monitor
hl.monitor({ output = "", mode = "preferred", scale = 1.2 })
