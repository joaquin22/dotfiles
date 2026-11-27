--------------------------------
------ CONTROL DE VOLUMEN ------
--------------------------------

hl.window_rule({
	name = "pavucontrol-float",
	match = { class = "org.pulseaudio.pavucontrol" },
	float = true,
})

hl.window_rule({
	name = "pavucontrol-center",
	match = { class = "org.pulseaudio.pavucontrol" },
	center = true,
})

--------------------------------
----------- NETWORK ------------
--------------------------------

hl.window_rule({
	name = "network-float",
	match = { class = "nm-connection-editor" },
	float = true,
})

hl.window_rule({
	name = "network-center",
	match = { class = "nm-connection-editor" },
	center = true,
})

--- GHOSTTY (main-terminal) ---

hl.window_rule({
	name = "main-terminal-float",
	match = { class  = "com.mitchellh.ghostty" },
	float = true,
})

hl.window_rule({
	name = "main-terminal-center",
	match = { class = "com.mitchellh.ghostty" },
	center = true,
})

hl.window_rule({
	name = "main-terminal-size",
	match = { class = "com.mitchellh.ghostty" },
	size = {"monitor_w * 0.7", "monitor_h * 0.7"}
})

--- PARU UPDATE ---

hl.window_rule({
	name = "paru-update-float",
	match = { title = "paru-update" },
	float = true,
})

hl.window_rule({
	name = "paru-update-center",
	match = { title = "paru-update" },
	center = true,
})
---VS CODE---

--hl.window_rule({
--	name = "vs-code",
--	match = { class = "code" },
--	workspace = "2 silent",
--})
