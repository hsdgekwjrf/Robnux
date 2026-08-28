local filesystem = {}
local kernel = nil
local system = nil

function filesystem.init(__kernel,__system)
	kernel = __kernel
	system = __system
end

function filesystem.open(path)
	local file = {}
	file.path = path
	function file.read()
		return system.syscall("fs_read",file.path)
	end
	function file.write(text)
		return system.syscall("fs_write",{file.path,text})
	end
	function file.append(text)
		return system.syscall("fs_write_add",{file.path,text})
	end
	function file.close()
		file = nil
	end
	local code,_ = system.syscall("fs_read",path)
	if code == -1 then
		system.syscall("fs_mk",{system.getfilename(path),system.getparentdir(path)})
	end
	return file
end
function filesystem.copy(path1,path2)
	return system.syscall("fs_cp",{path1,path2})

end
function filesystem.move(path1,path2)
	return system.syscall("fs_mv",{path1,path2})
end
function filesystem.listdir(path)
	return system.syscall("fs_lsdir",path)

end
function filesystem.remove(path)
	return system.syscall("fs_rm",path)
end
function filesystem.mkdir(name,path)
	return system.syscall("fs_mkdir",{name,path})

end

return filesystem