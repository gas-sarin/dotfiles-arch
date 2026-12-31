hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.config({
    debug = { enable_stdout_logs = true, disable_logs = false },
    misc = { disable_hyprland_logo = true, allow_session_lock_restore = true },
    animations = { enabled = false },
})

-- botoes fisicos (locked: valem tambem com a tela bloqueada)
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("lornowoctl vol mais"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("lornowoctl vol menos"), { locked = true })
hl.bind("XF86PowerOff", hl.dsp.exec_cmd("lornowoctl tela"), { locked = true })

-- saidas de emergencia: segurar volume menos volta ao Android; segurar volume mais mostra o teclado
hl.bind("XF86AudioLowerVolume", hl.dsp.exit(), { long_press = true, locked = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pkill -RTMIN -x wvkbd-mobintl"), { long_press = true })

hl.on("hyprland.start", function()
    hl.exec_cmd("sh /root/inicio.sh")
end)
