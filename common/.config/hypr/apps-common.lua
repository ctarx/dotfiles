-- Application window rules shared by every profile.

-- Chat and messaging applications.
o.window({ class = "^(signal|brave-discord\\.com__channels_@me-Default|brave-web\\.whatsapp\\.com__-Default)$" }, {
  tag = "+chat",
  workspace = "5",
  opacity = "1 1",
})

-- Float and center utility applications at their natural size.
o.window("^(Exodus|[Cc]urse[Ff]orge|net\\.davidotek\\.pupgui2)$", {
  float = true,
  center = true,
})

-- Resize CurseForge window.
o.window("^[Cc]urse[Ff]orge$", {
  size = { "monitor_w*0.75", "monitor_h*0.7" },
})

-- CurseForge draws its own titlebar, like Omarchy's self-framed apps.
hl.window_rule({ match = { class = "^[Cc]urse[Ff]orge$" }, ["hyprbars:no_bar"] = true })

-- Keep Steam's main window at Omarchy's previous floating size.
o.window({ class = "^steam$", title = "^Steam$" }, {
  float = true,
  center = true,
  size = { 1100, 700 },
})

-- Steam's main and Special Offers windows already have their own titlebars.
hl.window_rule({ match = { class = "^steam$", title = "^(Steam|Special Offers)$" }, ["hyprbars:no_bar"] = true })

-- Battle.net launched through Steam. Steam gives non-Steam shortcuts a
-- different steam_app id on each machine, so match any id by the title.
o.window({ class = "^steam_app_.*$", title = "^Battle\\.net.*$" }, {
  float = true,
  center = true,
  size = { 1280, 800 },
  workspace = "4",
})

-- Battle.net draws its own titlebar, like Omarchy's self-framed apps.
hl.window_rule({ match = { class = "^steam_app_.*$", title = "^Battle\\.net.*$" }, ["hyprbars:no_bar"] = true })

-- The Outlands launcher draws its own frame; an extra bar offsets its contents.
-- Match the title because non-Steam shortcut ids differ between machines.
hl.window_rule({
  match = { class = "^steam_app_.*$", title = "^Ultima Online$" },
  ["hyprbars:no_bar"] = true,
  no_anim = true,
})

-- Give the Mudlet editor a larger floating window.
o.window({ class = "^Mudlet$", title = "^Arkadia - Editor$" }, {
  float = true,
  size = { "monitor_w*0.5", "monitor_h*0.7" },
})

-- Keep FreeTube fully opaque.
o.window("^FreeTube$", {
  tag = "-default-opacity",
  opacity = "1 1",
})

-- Folio's Space preview has its own header.
hl.window_rule({ match = { class = "^folio-preview$" }, ["hyprbars:no_bar"] = true })
