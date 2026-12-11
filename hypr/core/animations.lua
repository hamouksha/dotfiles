-- -----------------
--   CURVES
-- -----------------

-- Sine -the classic curve
hl.curve("easeInSine", {
	type = "bezier",
	points = { { 0.12, 0.00 }, { 0.39, 0.00 } },
})

hl.curve("easeOutSine", {
	type = "bezier",
	points = { { 0.61, 1.00 }, { 0.88, 1.00 } },
})

hl.curve("easeInOutSine", {
	type = "bezier",
	points = { { 0.37, 0.00 }, { 0.63, 1.00 } },
})

-- Quad -smoothest and looks almost linear
hl.curve("easeInQuad", {
	type = "bezier",
	points = { { 0.11, 0.00 }, { 0.50, 0.00 } },
})

hl.curve("easeOutQuad", {
	type = "bezier",
	points = { { 0.50, 1.00 }, { 0.89, 1.00 } },
})

hl.curve("easeInOutQuad", {
	type = "bezier",
	points = { { 0.45, 0.00 }, { 0.55, 1.00 } },
})

-- Cubic
hl.curve("easeInCubic", {
	type = "bezier",
	points = { { 0.32, 0.00 }, { 0.67, 0.00 } },
})

hl.curve("easeOutCubic", {
	type = "bezier",
	points = { { 0.33, 1.00 }, { 0.68, 1.00 } },
})

hl.curve("easeInOutCubic", {
	type = "bezier",
	points = { { 0.65, 0.00 }, { 0.35, 1.00 } },
})

-- Quart
hl.curve("easeInQuart", {
	type = "bezier",
	points = { { 0.50, 0.00 }, { 0.75, 0.00 } },
})

hl.curve("easeOutQuart", {
	type = "bezier",
	points = { { 0.25, 1.00 }, { 0.50, 1.00 } },
})

hl.curve("easeInOutQuart", {
	type = "bezier",
	points = { { 0.76, 0.00 }, { 0.24, 1.00 } },
})

-- Quint
hl.curve("easeInQuint", {
	type = "bezier",
	points = { { 0.64, 0.00 }, { 0.78, 0.00 } },
})

hl.curve("easeOutQuint", {
	type = "bezier",
	points = { { 0.22, 1.00 }, { 0.36, 1.00 } },
})

hl.curve("easeInOutQuint", {
	type = "bezier",
	points = { { 0.83, 0.00 }, { 0.17, 1.00 } },
})

-- Expo
hl.curve("easeInExpo", {
	type = "bezier",
	points = { { 0.70, 0.00 }, { 0.84, 0.00 } },
})

hl.curve("easeOutExpo", {
	type = "bezier",
	points = { { 0.16, 1.00 }, { 0.30, 1.00 } },
})

hl.curve("easeInOutExpo", {
	type = "bezier",
	points = { { 0.87, 0.00 }, { 0.13, 1.00 } },
})

-- Smooth springs (little or no bouncing)

hl.curve("springSmooth", {
	type = "spring",
	mass = 1.0,
	stiffness = 100,
	damping = 20,
})

hl.curve("springGentle", {
	type = "spring",
	mass = 1.0,
	stiffness = 80,
	damping = 25,
})

-- Responsive springs

hl.curve("springSnappy", {
	type = "spring",
	mass = 1.0,
	stiffness = 240,
	damping = 25,
})

-- Bouncy springs

hl.curve("springBouncy", {
	type = "spring",
	mass = 1.0,
	stiffness = 120,
	damping = 10,
})

-- ------------------
--   ANIMATIONS
-- ------------------

hl.config({
	animations = {
		enabled = true,
		workspace_wraparound = false,
	},
})

hl.animation({ leaf = "global", enabled = true, speed = 3.5, bezier = "easeInOutSine" })

-- Windows
hl.animation({ leaf = "windows", enabled = true, speed = 2.5, bezier = "easeInOutCubic", style = "popin 80%" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 2.4, bezier = "easeOutCubic" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.8, bezier = "easeOutCubic" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 2.5, spring = "springSnappy" })

-- Layers
-- disabled because the shell provide the animations
hl.animation({ leaf = "layers", enabled = false, speed = 3, spring = "springSnappy", style = "fade" })
hl.animation({ leaf = "layersIn", enabled = false, speed = 3, spring = "springSnappy", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = false, speed = 3, spring = "springSnappy", style = "fade" })

-- Fade
hl.animation({ leaf = "fade", enabled = true, speed = 2.5, bezier = "easeInOutSine" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 2.0, bezier = "easeOutSine" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.5, bezier = "easeInSine" })

-- disabled because the shell provide the animations
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })

-- Workspaces
hl.animation({ leaf = "workspaces", enabled = true, speed = 3.5, spring = "springSnappy", style = "slidefade" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 3.5, spring = "springSnappy", style = "slidefade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 3.5, spring = "springSnappy", style = "slidefade" })
hl.animation({ leaf = "specialWorkspaceIn", enabled = true, speed = 3, bezier = "easeOutQuad", style = "fade" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 2.6, bezier = "easeInQuad", style = "fade" })

-- Misc
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 5, spring = "springSnappy" })
hl.animation({ leaf = "monitorAdded", enabled = true, speed = 5, spring = "springSmooth" })
