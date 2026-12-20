-- Laptop application window rules.
require("hypr.apps-common")

-- Games.
o.window({ class = "^(steam_app.*|gamescope)$" }, { tag = "+game", workspace = "4" })
o.window({ title = "^World of Warcraft$" }, { tag = "+game" })
-- Outlands runs Razor under Proton; Wine maps every Razor window, dialog and
-- dropdown to a separate window. None of them are game windows, so remove the
-- game tag from the whole class instead of matching each title separately.
o.window({ class = "^steam_app_2286886121$" }, { tag = "-game", workspace = "4" })
o.window({ tag = "game" }, { opacity = "1 1", fullscreen = true, workspace = "4" })
o.window({ class = "^steam_app_2286886121$", initial_title = "^(Razor Outlands Edition|ClassicUO.*)$" }, {
	float = true,
	center = true,
	fullscreen = false,
})
-- Let Wine position its self-framed launcher without compositor centering.
o.window({ class = "^steam_app_2286886121$", initial_title = "^Ultima Online$" }, {
	float = true,
	fullscreen = false,
})
-- The launcher ("Ultima Online") has a fixed size; forcing one stretches it
-- and offsets its click targets, so only Razor gets resized.
o.window({ class = "^steam_app_2286886121$", initial_title = "^Razor Outlands Edition$" }, {
	size = { "monitor_w*0.35", "monitor_h*0.35" },
})
o.window({ class = "^steam$", title = "^Steam$" }, { workspace = "4" })

-- Battle.net launched through Steam is a game-class window, but the launcher
-- should not inherit the fullscreen game rule. Its float, size and workspace
-- come from apps-common.
o.window({ class = "^steam_app_.*$", title = "^Battle\\.net.*$" }, {
  tag = "-game",
  fullscreen = false,
})
o.window({ class = "^steam_app_.*$", title = "^Battle\\.net.*$" }, {
  tag = "+game-launcher",
  fullscreen = false,
})

-- Keep the Nextcloud client consistently sized and centered.
o.window({ class = "^Nextcloud$" }, {
	float = true,
	center = true,
	fullscreen = false,
	size = { "monitor_w*0.7", "monitor_h*0.8" },
})
