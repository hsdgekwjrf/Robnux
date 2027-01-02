ui = system.import("rootfs/lib/ui")
filesystem = system.import("rootfs/lib/filesystem")
--wminit
ui.makeNewObject("Frame","rootfs/dev/monitor","background")
background_colorB = filesystem.open("rootfs/dev/monitor/background/BackgroundColorB")
background_colorB.write("255")
ui.update("rootfs/dev/monitor/background")

while true do
    task.wait(1)
end