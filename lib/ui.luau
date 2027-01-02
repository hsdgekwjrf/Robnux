local ui = {}
local kernel = nil
local system = nil

function ui.init(__kernel,__system)
	kernel = __kernel
	system = __system
	ui.screen = kernel.monitor

	kernel.ui_symlink("Frame",{kernel.monitor,"rootfs/dev","monitor"})
end

function ui.makeNewObject(_type,parentObjectPath,name)
	local _,rpath = kernel.ui_path_to_rpath(parentObjectPath)
	return kernel.ui_symlink(_type,{rpath,parentObjectPath,name})
end

function ui.update(path)
	return kernel.ui_symlink_sync(path)
end

return ui
