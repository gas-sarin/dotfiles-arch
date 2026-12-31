hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.config({
    debug = { enable_stdout_logs = true, disable_logs = false },
    misc = { disable_hyprland_logo = true },
    animations = { enabled = false },
})
hl.bind("XF86AudioLowerVolume", hl.dsp.exit(), { long_press = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pkill -RTMIN -x wvkbd-mobintl"))
hl.on("hyprland.start", function()
    hl.exec_cmd("sh /root/inicio.sh")
end)
