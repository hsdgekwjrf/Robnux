local kernel = {}
kernel.version = [[
Made By hsdgekwjrf@github
Robnux Kernel 0.2.2, alpha.2
Standard-Core

This Program used the Blox Dinner Licence, protected by the BDL. 
You need to read <github.com/hsdgekwjrf/Blox-Dinner-Licence> 
that if you want to use the code.
]]

local oslogo = nil
local system = nil
local panic_sign = false

local function deepcopy(orig, copies) -- [!] this function is from http://lua-users.org/wiki/CopyTable
	copies = copies or {}
	local orig_type = type(orig)
	local copy
	if orig_type == 'table' then
		if copies[orig] then
			copy = copies[orig]
		else
			copy = {}
			copies[orig] = copy
			for orig_key, orig_value in next, orig, nil do
				copy[deepcopy(orig_key, copies)] = deepcopy(orig_value, copies)
			end
			setmetatable(copy, deepcopy(getmetatable(orig), copies))
		end
	else -- number, string, boolean, etc
		copy = orig
	end
	return copy
end

local userfenv_task = {}
userfenv_task.wait = task.wait



local will_kill_processes = {
	--pid
}

local pid_counter = 2

local user_fenv = nil

local drvnum = 1

local ui_symlink_table = {
	--{type,rpath,name,ospath}
}

function kernel.ui_path_to_rpath(path)
	for i,v in ipairs(ui_symlink_table) do
		if kernel.filesystem("getminpath",v[4]) == kernel.filesystem("getminpath",path) then
			return 0,v[2]
		end
	end
	return -1,"Not Found"
end

function kernel.ui_symlink_sync(ospath) --only libraries
	for i,v in ipairs(ui_symlink_table) do
		if kernel.filesystem("getminpath",v[4]) == kernel.filesystem("getminpath",ospath) then
			if v[1] == "Text" then
				local textlabel = v[2]
				local symlink = v[4]
				textlabel.Text = kernel.fs_to_path(symlink).Text.Value
				textlabel.TextColor3 = Color3.fromRGB(tonumber(kernel.fs_to_path(symlink).TextColorR.Value),tonumber(kernel.fs_to_path(symlink).TextColorG.Value),tonumber(kernel.fs_to_path(symlink).TextColorB.Value))
				textlabel.TextSize = tonumber(kernel.fs_to_path(symlink).TextSize.Value)
				textlabel.Visible = kernel.fs_to_path(symlink).Visible.Value == "true"
				textlabel.BackgroundColor3 = Color3.fromRGB(tonumber(kernel.fs_to_path(symlink).BackgroundColorR.Value),tonumber(kernel.fs_to_path(symlink).BackgroundColorG.Value),tonumber(kernel.fs_to_path(symlink).BackgroundColorB.Value))
				textlabel.TextTransparency = tonumber(kernel.fs_to_path(symlink).TextTransparency.Value)
				textlabel.BackgroundTransparency = tonumber(kernel.fs_to_path(symlink).BackgroundTransparency.Value)
				textlabel.Size = UDim2.new(0,tonumber(kernel.fs_to_path(symlink).SizeL.Value),0,tonumber(kernel.fs_to_path(symlink).SizeH.Value))
				textlabel.Position = UDim2.new(0,tonumber(kernel.fs_to_path(symlink).PositionX.Value),0,tonumber(kernel.fs_to_path(symlink).PositionY.Value))
				return 0
			elseif v[1] == "Button" then
				local Button = v[2]
				local symlink = v[4]
				Button.Text = kernel.fs_to_path(symlink).Text.Value
				Button.TextColor3 = Color3.fromRGB(tonumber(kernel.fs_to_path(symlink).TextColorR.Value),tonumber(kernel.fs_to_path(symlink).TextColorG.Value),tonumber(kernel.fs_to_path(symlink).TextColorB.Value))
				Button.TextSize = tonumber(kernel.fs_to_path(symlink).TextSize.Value)
				Button.Visible = kernel.fs_to_path(symlink).Visible.Value == "true"
				Button.BackgroundColor3 = Color3.fromRGB(tonumber(kernel.fs_to_path(symlink).BackgroundColorR.Value),tonumber(kernel.fs_to_path(symlink).BackgroundColorG.Value),tonumber(kernel.fs_to_path(symlink).BackgroundColorB.Value))
				Button.TextTransparency = tonumber(kernel.fs_to_path(symlink).TextTransparency.Value)
				Button.BackgroundTransparency = tonumber(kernel.fs_to_path(symlink).BackgroundTransparency.Value)
				Button.Size = UDim2.new(0,tonumber(kernel.fs_to_path(symlink).SizeL.Value),0,tonumber(kernel.fs_to_path(symlink).SizeH.Value))
				Button.Position = UDim2.new(0,tonumber(kernel.fs_to_path(symlink).PositionX.Value),0,tonumber(kernel.fs_to_path(symlink).PositionY.Value))
				return 0
			elseif  v[1] == "Frame" then
				local Frame = v[2]
				local symlink = v[4]
				Frame.Visible = kernel.fs_to_path(symlink).Visible.Value == "true"
				Frame.BackgroundColor3 = Color3.fromRGB(tonumber(kernel.fs_to_path(symlink).BackgroundColorR.Value),tonumber(kernel.fs_to_path(symlink).BackgroundColorG.Value),tonumber(kernel.fs_to_path(symlink).BackgroundColorB.Value))
				Frame.BackgroundTransparency = tonumber(kernel.fs_to_path(symlink).BackgroundTransparency.Value)
				Frame.Size = UDim2.new(0,tonumber(kernel.fs_to_path(symlink).SizeL.Value),0,tonumber(kernel.fs_to_path(symlink).SizeH.Value))
				Frame.Position = UDim2.new(0,tonumber(kernel.fs_to_path(symlink).PositionX.Value),0,tonumber(kernel.fs_to_path(symlink).PositionY.Value))
				return 0
			elseif v[1] == "Input" then
				local Input = v[2]
				local symlink = v[4]
				kernel.fs_to_path(symlink).Text.Value = Input.Text
				Input.TextColor3 = Color3.fromRGB(tonumber(kernel.fs_to_path(symlink).TextColorR.Value),tonumber(kernel.fs_to_path(symlink).TextColorG.Value),tonumber(kernel.fs_to_path(symlink).TextColorB.Value))
				Input.TextSize = tonumber(kernel.fs_to_path(symlink).TextSize.Value)
				Input.Visible = kernel.fs_to_path(symlink).Visible.Value == "true"
				Input.BackgroundColor3 = Color3.fromRGB(tonumber(kernel.fs_to_path(symlink).BackgroundColorR.Value),tonumber(kernel.fs_to_path(symlink).BackgroundColorG.Value),tonumber(kernel.fs_to_path(symlink).BackgroundColorB.Value))
				Input.TextTransparency = tonumber(kernel.fs_to_path(symlink).TextTransparency.Value)
				Input.BackgroundTransparency = tonumber(kernel.fs_to_path(symlink).BackgroundTransparency.Value)
				Input.Size = UDim2.new(0,tonumber(kernel.fs_to_path(symlink).SizeL.Value),0,tonumber(kernel.fs_to_path(symlink).SizeH.Value))
				Input.Position = UDim2.new(0,tonumber(kernel.fs_to_path(symlink).PositionX.Value),0,tonumber(kernel.fs_to_path(symlink).PositionY.Value))
				return 0
			end
		end
	end
end

local pids = {
	--{pid,process,name}
}

local drivers = {
	--{type,rpath,name,id} type: string: i_txt/o_txt/i_trig/i_sw/o_sw/o_color
}

function kernel.create_tty_dev_link()
	kernel.filesystem("mk",{"tty","rootfs/dev"})
	kernel.filesystem("mk",{"input","rootfs/dev"})
	kernel.filesystem("mk",{"enter","rootfs/dev"})
	kernel.filesystem("write",{"rootfs/dev/enter","0"})
end

function kernel.dev_tty_sync() --run when kernel_init
	kernel.keyboard_textBox:GetPropertyChangedSignal("Text"):Connect(function()
		kernel.fs_to_path("rootfs/dev/input").Value = kernel.keyboard_textBox.Text
	end)
	kernel.fs_to_path("rootfs/dev/tty"):GetPropertyChangedSignal("Value"):Connect(function()
		kernel.screen_textLabel.Text = kernel.fs_to_path("rootfs/dev/tty").Value
	end)
	kernel.enter_event:Connect(function()
		kernel.fs_to_path("rootfs/dev/enter").Value =tostring(tonumber(kernel.fs_to_path("rootfs/dev/enter").Value) + 1) 
	end)
end

function kernel.ui_symlink(cmd,args) --only libraries
	local part = args[1]
	local parent_path = args[2]
	local name = args[3]

	if cmd == "Text" then
		local textlabel = Instance.new("TextLabel")
		local symlink = Instance.new("Folder")
		symlink.Parent = kernel.fs_to_path(parent_path)
		symlink.Name = name
		textlabel.Parent = part
		textlabel.Name = name
		table.insert(ui_symlink_table, {"Text", textlabel, name, kernel.fs_get_path(symlink)})

		local Text = Instance.new("StringValue")
		Text.Name = "Text"
		Text.Parent = symlink
		Text.Value = ""

		local TextColorR = Instance.new("StringValue")
		TextColorR.Name = "TextColorR"
		TextColorR.Parent = symlink
		TextColorR.Value = "0"

		local TextColorG = Instance.new("StringValue")
		TextColorG.Name = "TextColorG"
		TextColorG.Parent = symlink
		TextColorG.Value = "0"

		local TextColorB = Instance.new("StringValue")
		TextColorB.Name = "TextColorB"
		TextColorB.Parent = symlink
		TextColorB.Value = "0"

		local TextSize = Instance.new("StringValue")
		TextSize.Name = "TextSize"
		TextSize.Parent = symlink
		TextSize.Value = "14"

		local Visible = Instance.new("StringValue")
		Visible.Name = "Visible"
		Visible.Parent = symlink
		Visible.Value = "true"

		local BackgroundColorR = Instance.new("StringValue")
		BackgroundColorR.Name = "BackgroundColorR"
		BackgroundColorR.Parent = symlink
		BackgroundColorR.Value = "0"

		local BackgroundColorG = Instance.new("StringValue")
		BackgroundColorG.Name = "BackgroundColorG"
		BackgroundColorG.Parent = symlink
		BackgroundColorG.Value = "0"

		local BackgroundColorB = Instance.new("StringValue")
		BackgroundColorB.Name = "BackgroundColorB"
		BackgroundColorB.Parent = symlink
		BackgroundColorB.Value = "0"

		local TextTransparency = Instance.new("StringValue")
		TextTransparency.Name = "TextTransparency"
		TextTransparency.Parent = symlink
		TextTransparency.Value = "0"

		local BackgroundTransparency = Instance.new("StringValue")
		BackgroundTransparency.Name = "BackgroundTransparency"
		BackgroundTransparency.Parent = symlink
		BackgroundTransparency.Value = "0"

		local SizeL = Instance.new("StringValue")
		SizeL.Name = "SizeL"
		SizeL.Parent = symlink
		SizeL.Value = "100"

		local SizeH = Instance.new("StringValue")
		SizeH.Name = "SizeH"
		SizeH.Parent = symlink
		SizeH.Value = "100"

		local PositionX = Instance.new("StringValue")
		PositionX.Name = "PositionX"
		PositionX.Parent = symlink
		PositionX.Value = "0"

		local PositionY = Instance.new("StringValue")
		PositionY.Name = "PositionY"
		PositionY.Parent = symlink
		PositionY.Value = "0"

		return 0

	elseif cmd == "Button" then
		local button = Instance.new("TextButton")
		local symlink = Instance.new("Folder")
		symlink.Parent = kernel.fs_to_path(parent_path)
		symlink.Name = name
		button.Parent = part
		button.Name = name
		table.insert(ui_symlink_table, {"Button", button, name, kernel.fs_get_path(symlink)})

		local Text = Instance.new("StringValue")
		Text.Name = "Text"
		Text.Parent = symlink
		Text.Value = "Button"

		local TextColorR = Instance.new("StringValue")
		TextColorR.Name = "TextColorR"
		TextColorR.Parent = symlink
		TextColorR.Value = "0"

		local TextColorG = Instance.new("StringValue")
		TextColorG.Name = "TextColorG"
		TextColorG.Parent = symlink
		TextColorG.Value = "0"

		local TextColorB = Instance.new("StringValue")
		TextColorB.Name = "TextColorB"
		TextColorB.Parent = symlink
		TextColorB.Value = "0"

		local TextSize = Instance.new("StringValue")
		TextSize.Name = "TextSize"
		TextSize.Parent = symlink
		TextSize.Value = "14"

		local Visible = Instance.new("StringValue")
		Visible.Name = "Visible"
		Visible.Parent = symlink
		Visible.Value = "true"

		local BackgroundColorR = Instance.new("StringValue")
		BackgroundColorR.Name = "BackgroundColorR"
		BackgroundColorR.Parent = symlink
		BackgroundColorR.Value = "0"

		local BackgroundColorG = Instance.new("StringValue")
		BackgroundColorG.Name = "BackgroundColorG"
		BackgroundColorG.Parent = symlink
		BackgroundColorG.Value = "0"

		local BackgroundColorB = Instance.new("StringValue")
		BackgroundColorB.Name = "BackgroundColorB"
		BackgroundColorB.Parent = symlink
		BackgroundColorB.Value = "0"

		local TextTransparency = Instance.new("StringValue")
		TextTransparency.Name = "TextTransparency"
		TextTransparency.Parent = symlink
		TextTransparency.Value = "0"

		local BackgroundTransparency = Instance.new("StringValue")
		BackgroundTransparency.Name = "BackgroundTransparency"
		BackgroundTransparency.Parent = symlink
		BackgroundTransparency.Value = "0"

		local SizeL = Instance.new("StringValue")
		SizeL.Name = "SizeL"
		SizeL.Parent = symlink
		SizeL.Value = "100"

		local SizeH = Instance.new("StringValue")
		SizeH.Name = "SizeH"
		SizeH.Parent = symlink
		SizeH.Value = "100"

		local PositionX = Instance.new("StringValue")
		PositionX.Name = "PositionX"
		PositionX.Parent = symlink
		PositionX.Value = "0"

		local PositionY = Instance.new("StringValue")
		PositionY.Name = "PositionY"
		PositionY.Parent = symlink
		PositionY.Value = "0"

		local Clicked = Instance.new("StringValue")
		Clicked.Name = "Clicked"
		Clicked.Parent = symlink
		Clicked.Value = "0"

		task.spawn(function()
			button.MouseButton1Click:Connect(function()
				Clicked.Value = tostring(tonumber(Clicked.Value) + 1)
			end)
		end)

		return 0

	elseif cmd == "Frame" then
		local frame = Instance.new("Frame")
		local symlink = Instance.new("Folder")
		symlink.Parent = kernel.fs_to_path(parent_path)
		symlink.Name = name
		frame.Parent = part
		frame.Name = name
		table.insert(ui_symlink_table, {"Frame", frame, name, kernel.fs_get_path(symlink)})

		local Visible = Instance.new("StringValue")
		Visible.Name = "Visible"
		Visible.Parent = symlink
		Visible.Value = "true"

		local BackgroundColorR = Instance.new("StringValue")
		BackgroundColorR.Name = "BackgroundColorR"
		BackgroundColorR.Parent = symlink
		BackgroundColorR.Value = "0"

		local BackgroundColorG = Instance.new("StringValue")
		BackgroundColorG.Name = "BackgroundColorG"
		BackgroundColorG.Parent = symlink
		BackgroundColorG.Value = "0"

		local BackgroundColorB = Instance.new("StringValue")
		BackgroundColorB.Name = "BackgroundColorB"
		BackgroundColorB.Parent = symlink
		BackgroundColorB.Value = "0"

		local BackgroundTransparency = Instance.new("StringValue")
		BackgroundTransparency.Name = "BackgroundTransparency"
		BackgroundTransparency.Parent = symlink
		BackgroundTransparency.Value = "0"

		local SizeL = Instance.new("StringValue")
		SizeL.Name = "SizeL"
		SizeL.Parent = symlink
		SizeL.Value = "100"

		local SizeH = Instance.new("StringValue")
		SizeH.Name = "SizeH"
		SizeH.Parent = symlink
		SizeH.Value = "100"

		local PositionX = Instance.new("StringValue")
		PositionX.Name = "PositionX"
		PositionX.Parent = symlink
		PositionX.Value = "0"

		local PositionY = Instance.new("StringValue")
		PositionY.Name = "PositionY"
		PositionY.Parent = symlink
		PositionY.Value = "0"

		return 0

	elseif cmd == "Input" then
		local input = Instance.new("TextBox")
		local symlink = Instance.new("Folder")
		symlink.Parent = kernel.fs_to_path(parent_path)
		symlink.Name = name
		input.Parent = part
		input.Name = name
		table.insert(ui_symlink_table, {"Input", input, name, kernel.fs_get_path(symlink)})

		local Text = Instance.new("StringValue")
		Text.Name = "Text"
		Text.Parent = symlink
		Text.Value = ""

		local TextColorR = Instance.new("StringValue")
		TextColorR.Name = "TextColorR"
		TextColorR.Parent = symlink
		TextColorR.Value = "0"

		local TextColorG = Instance.new("StringValue")
		TextColorG.Name = "TextColorG"
		TextColorG.Parent = symlink
		TextColorG.Value = "0"

		local TextColorB = Instance.new("StringValue")
		TextColorB.Name = "TextColorB"
		TextColorB.Parent = symlink
		TextColorB.Value = "0"

		local TextSize = Instance.new("StringValue")
		TextSize.Name = "TextSize"
		TextSize.Parent = symlink
		TextSize.Value = "14"

		local Visible = Instance.new("StringValue")
		Visible.Name = "Visible"
		Visible.Parent = symlink
		Visible.Value = "true"

		local BackgroundColorR = Instance.new("StringValue")
		BackgroundColorR.Name = "BackgroundColorR"
		BackgroundColorR.Parent = symlink
		BackgroundColorR.Value = "0"

		local BackgroundColorG = Instance.new("StringValue")
		BackgroundColorG.Name = "BackgroundColorG"
		BackgroundColorG.Parent = symlink
		BackgroundColorG.Value = "0"

		local BackgroundColorB = Instance.new("StringValue")
		BackgroundColorB.Name = "BackgroundColorB"
		BackgroundColorB.Parent = symlink
		BackgroundColorB.Value = "0"

		local TextTransparency = Instance.new("StringValue")
		TextTransparency.Name = "TextTransparency"
		TextTransparency.Parent = symlink
		TextTransparency.Value = "0"

		local BackgroundTransparency = Instance.new("StringValue")
		BackgroundTransparency.Name = "BackgroundTransparency"
		BackgroundTransparency.Parent = symlink
		BackgroundTransparency.Value = "0"

		local SizeL = Instance.new("StringValue")
		SizeL.Name = "SizeL"
		SizeL.Parent = symlink
		SizeL.Value = "100"

		local SizeH = Instance.new("StringValue")
		SizeH.Name = "SizeH"
		SizeH.Parent = symlink
		SizeH.Value = "30"

		local PositionX = Instance.new("StringValue")
		PositionX.Name = "PositionX"
		PositionX.Parent = symlink
		PositionX.Value = "0"

		local PositionY = Instance.new("StringValue")
		PositionY.Name = "PositionY"
		PositionY.Parent = symlink
		PositionY.Value = "0"

		return 0

	else
		return -1, "Bad ui type: " .. tostring(cmd)
	end
end

function kernel.drivers_call(d_id,tmp)
	if tonumber(d_id) == nil then
		return -1,"kernel.drivers_call: Bad d_id".. tostring(d_id)
	end
	local dd = nil
	for i,d in pairs(drivers) do
		if d[4] == tonumber(d_id) then
			dd = d
		end
	end
	if dd == nil then

		return -1,"kernel.drivers_call: d_id not found: "..tostring(d_id)
	end

	if dd[1] == "i_txt" then
		return dd[2].Text
	elseif dd[1] == "o_txt" then
		dd[2].Text = tmp
		return 0
	elseif dd[1] == "i_trig" then
		return dd[2]:Connect(tmp)
	elseif dd[1] == "o_sw" then
		dd[2].Enabled = tmp
		return 0
	elseif dd[1] == "i_sw" then
		return dd[2].Enabled
	elseif dd[1] == "o_color" then
		dd[2].Color = tmp
		return 0
	else
		return -1,"kernel.drivers_call: Bad type"..dd[1]
	end
end

function kernel.reg_driver(type,rpath,name) --efi use
	local id = drvnum
	table.insert(drivers,{type,rpath,name,id})
	drvnum = drvnum + 1
	return id
end

local function get_new_pid()
	local pids_table = {}
	for i in ipairs(pids) do
		table.insert(pids_table,pids[i][1])
	end
	local returnpid = 0
	local notgot = true
	while notgot do
		local newpid = pid_counter
		pid_counter = pid_counter + 1
		local tmp = true
		for i in ipairs(pids_table) do
			if newpid == pids_table[i] then
				tmp = false
				break
			end
		end
		if tmp then
			notgot = false
			returnpid = newpid
		end
	end
	return returnpid
end

local function check_process()
	local checked_init = false
	for i=#pids,1,-1 do

		local status = coroutine.status(pids[i][2])
		if status == "dead" then
			table.remove(pids,i)
		elseif pids[i][1] == 1 then
			checked_init = true
		end
	end
	return checked_init
end

function kernel.dev(cmd,arg)
	if cmd == "clearscreen" then
		--kernel.screen_textLabel.Text = ""
		kernel.filesystem("write",{"rootfs/dev/tty",""})
		return 0
	elseif cmd == "getinput" then
		local _,tmp1 = kernel.filesystem("read","rootfs/dev/input")
		return tmp1
		--local tmp1 = kernel.keyboard_textBox.Text
		--kernel.keyboard_textBox.Text = ""
		--kernel.syscall("dev_output",tmp1)
		--return tmp1
	elseif cmd == "clearinput" then
		kernel.keyboard_textBox.Text = ""
		return 0
	elseif cmd == "output" then
		--kernel.screen_textLabel.Text = kernel.screen_textLabel.Text .. arg
		kernel.filesystem("write_add",{"rootfs/dev/tty",arg})
		return 0
	end
end

function kernel.fs_get_path(real_path) -- return os path
	if real_path == nil then
		return nil
	end
	local kernel_path = ""
	local path_tmp = {}
	while true do
		if real_path == kernel.fs_root then
			table.insert(path_tmp,1,"rootfs")
			break
		end
		table.insert(path_tmp,1,real_path.Name)
		real_path = real_path.Parent

	end
	if real_path == nil then
		return nil
	end
	for num,value in pairs(path_tmp) do
		kernel_path = kernel_path .. value .. "/"
	end
	return kernel_path
end

function kernel.exec(path,args,pid,__system)
	__system = __system or system 
	local pid = pid or 0
	local r_path = kernel.fs_to_path(path)
	local v,code = kernel.syscall("fs_read",path)
	if v==-1 then
		return -2,code
	end
	local com,err = loadstring(code)
	if not com then
		return -1,err
	end
	if tostring(err) ~= "nil" then
		return -1,err
	end
	local p_fenv = deepcopy(user_fenv)
	
	local _fenv = setmetatable({}, {
		__index = function(t, k)
			local kill = false
			for i,v in ipairs(will_kill_processes)  do
				if v == pid then
					kill = true
				end
			end
			if kill then
				error("This process was killed by kernel")
			end
			return p_fenv[k]
		end,
		__newindex = function(t, k, v)
			local kill = false
			for i,v in ipairs(will_kill_processes)  do
				if v == pid then
					kill = true
				end
			end
			if kill then
				error("This process was killed by kernel")
			end
			p_fenv[k] = v
		end,
	})

	rawset(_fenv, "args", args)
	rawset(_fenv, "pid", pid)
	rawset(_fenv, "path", path)
	rawset(p_fenv,"system",__system)
	rawset(p_fenv,"print",__system.print)

	local v,err = pcall(setfenv(com,_fenv))
	if not v then
		return -1,err
	end
	return 0
end

function kernel.fs_to_path(kernel_path) -- return roblox path
	local real_path = kernel.fs_root
	local path_tmp = {}
	string.gsub(kernel_path,'[^/]+',function(tmp1) 
		table.insert(path_tmp,tmp1) 
	end)

	for num,value in pairs(path_tmp) do
		if value == "rootfs" then
			real_path = kernel.fs_root
		elseif value == ".." then
			if real_path == kernel.fs_root then
				real_path = kernel.fs_root
			else
				real_path = real_path.Parent
			end
		elseif value == "." then
			real_path = real_path
		else
			local code
			code,real_path = pcall(function()
				return real_path:FindFirstChild(value)
			end)

			if real_path ~= nil then
				if real_path:IsA("ObjectValue") then
					real_path = real_path.Value
				end

			end
			if not code then
				return nil
			end
		end
	end

	return real_path
end

function kernel.panic(reason)
	panic_sign = true
	kernel.dev("output","Kernel Panic: "..reason.."\n")

	for i,v in ipairs(pids) do
		kernel.kill_process(v[1])
	end

	for i,v in ipairs(ui_symlink_table) do
		ui_symlink_table[i][2]:Remove()
		kernel.fs_to_path(ui_symlink_table[i][4]):Remove()
	end

	system = nil
	will_kill_processes = {}
	ui_symlink_table = {}
	pid_counter = 2
	user_fenv = nil
	drvnum = 1
	pids = {}
	drivers = {}
	kernel.filesystem("rm","rootfs/dev")
	kernel.filesystem("rm","rootfs/info")
	kernel.filesystem("rm","rootfs/tmp")
	panic_sign = false
	return -1
end

function kernel.rm_last(str)
	local path = kernel.fs_to_path(str)
	return kernel.fs_get_path(path.Parent)
end

function kernel.kill_process(pid)
	local checked = false
	local table_spawn = 0
	for i in ipairs(pids) do
		if pids[i][1] == pid then	
			checked = true
			table_spawn = i
		end
	end
	if not checked then
		return -1,"No Process: "..tostring(pid)
	end

	table.insert(will_kill_processes,pid)
	checked = true
	while checked do
		checked = false
		for i in ipairs(pids) do
			if pids[i][1] == pid then	
				checked = true
				table_spawn = i
				pcall(function()
					coroutine.close(pids[table_spawn][2])
					if panic_sign then
						table.remove(pids,table_spawn)
					end
				end)
			end
		end
		task.wait(1)
	end
	for i,v in ipairs(will_kill_processes) do
		if v == pid then
			table.remove(will_kill_processes,i)
		end
	end

	return 0
end

function kernel.exec_redirect(path,args)
	local process = kernel.create_process(path,kernel.getfilename(path),args)

	while coroutine.status(process[2]) ~= "dead" do
		task.wait(0.1)
	end
	return 0
end

function kernel.create_process(path,name,arg3)
	local pid = get_new_pid()
	local process = task.spawn(function()
		kernel.exec(path,arg3,pid)
	end)
	table.insert(pids,{pid,process,name})	
	return {pid,process,name}
end

function kernel.filesystem(cmd,arg)
	if cmd == "mk" then
		local file = Instance.new("StringValue")
		file.Name = arg[1]
		file.Parent = kernel.fs_to_path(arg[2])
		return 0
	elseif cmd == "rm" then
		if kernel.fs_to_path(arg) == nil then
			return -1,"File Not Found: "..arg
		end
		kernel.fs_to_path(arg):Remove()
		--kernel.fs_to_path(arg).Parent = nil
		return 0
	elseif cmd == "mkdir" then
		local file = Instance.new("Folder")
		file.Name = arg[1]
		file.Parent = kernel.fs_to_path(arg[2])
		return 0
	elseif cmd == "write_add" then
		local script = kernel.fs_to_path(arg[1])
		if script == nil then
			return -1,"File Not Found: "..arg[1]
		end
		if script.ClassName ~= "StringValue" then
			return -1,"Bad File Type: "..script.ClassName
		end
		script.Value = script.Value .. arg[2]
		return 0
	elseif cmd == "write" then
		local script = kernel.fs_to_path(arg[1])
		if script == nil then
			return -1,"File Not Found: "..arg[1]
		end
		if script.ClassName ~= "StringValue" then
			return -1,"Bad File Type: "..script.ClassName
		end
		script.Value = arg[2]
		return 0
	elseif cmd == "read" then
		local script = kernel.fs_to_path(arg)

		if script == nil then
			return -1,"File Not Found: "..arg
		end

		if script.ClassName ~= "StringValue" then
			return -1,"Bad File Type: "..script.ClassName
		end
		return 0,script.Value
	elseif cmd == "mv" then
		local file = kernel.fs_to_path(arg[1])
		if file == nil then
			return -1,"File Not Found: "..arg[1]
		end

		local parent = kernel.fs_to_path(arg[2])
		if parent == nil then
			return -1,"Folder Not Found: "..arg
		end
		if parent.ClassName ~= "Folder" then
			return -1,"Not a Folder"
		end
		file.Parent = parent
		return 0
	elseif cmd == "cp" then
		if kernel.fs_to_path(arg[1]) == nil then
			return -1,"File Not Found: "..arg[1]
		end
		local file = kernel.fs_to_path(arg[1]):Clone()
		file.Name = kernel.getfilename(arg[2])
		file.Parent = kernel.fs_to_path(kernel.getparentdir(arg[2]))
		return 0
	elseif cmd == "lsdir" then
		local _tmp = {}
		local return_v = pcall(function()
			_tmp = kernel.fs_to_path(arg):GetChildren()
		end)
		if return_v == false then
			return -1
		end

		--print(_tmp)
		local __tmp = {}
		for i,value in pairs(_tmp) do
			table.insert(__tmp,value.Name)
		end
		return __tmp
	elseif cmd == "getminpath" then
		return kernel.fs_get_path(kernel.fs_to_path(arg))

	elseif cmd == "createsymlink" then
		local symlink = Instance.new("ObjectValue")
		symlink.Value = kernel.fs_to_path(arg[1])
		symlink.Parent = kernel.fs_to_path(arg[2])
		return 0

	else
		kernel.panic("filesystem: Bad call")
	end
	return 0
end

function kernel.getparentdir(path)
	return path:match("(.*/)")
end

function kernel.getfilename(path)
	return path:match("[^/]+$")
end

function kernel.syscall(cmd,arg)
	--ban exec, use create_process
	--  if cmd == "exec"              then return kernel.exec(arg[1],arg[2])
	if cmd == "exec"              then return kernel.exec_redirect(arg[1],arg[2])
	elseif cmd == "create_process"    then return kernel.create_process(arg[1],arg[2],arg[3])
	elseif cmd == "get_process_table" then return pids
	elseif cmd == "kill_process"      then return kernel.kill_process(arg)
	elseif cmd == "fs_mk"             then return kernel.filesystem("mk",arg)
	elseif cmd == "fs_rm"             then return kernel.filesystem("rm",arg)
	elseif cmd == "fs_mkdir"          then return kernel.filesystem("mkdir",arg)
	elseif cmd == "fs_write"          then return kernel.filesystem("write",arg)
	elseif cmd == "fs_write_add"      then return kernel.filesystem("write_add",arg)
	elseif cmd == "fs_cp"             then return kernel.filesystem("cp",arg)
	elseif cmd == "fs_read"           then return kernel.filesystem("read",arg)
	elseif cmd == "fs_lsdir"          then return kernel.filesystem("lsdir",arg)
	elseif cmd == "dev_clearscreen"   then return kernel.dev("clearscreen",arg)
	elseif cmd == "dev_clearinput"   then return kernel.dev("clearinput",arg)
	elseif cmd == "dev_getinput"      then return kernel.dev("getinput",arg)
	elseif cmd == "dev_output"        then return kernel.dev("output",arg)
	elseif cmd == "fs_getminpath"     then return kernel.filesystem("getminpath",arg)
	elseif cmd == "fs_createsymlink"     then return kernel.filesystem("createsymlink",arg)
	elseif cmd == "fs_mv"             then return kernel.filesystem("mv",arg)
	elseif cmd == "drv"               then return kernel.drivers_call(arg[1],arg[2])
	elseif cmd == "tool_getparentdir" then return kernel.getparentdir(arg)
	elseif cmd == "tool_getfilename"  then return kernel.getfilename(arg)
	else return -1,"Bad Syscall: \""..cmd.."\""	
	end
end

function kernel.init(init_program)

	kernel.syscall("dev_output","Loading init ("..init_program..")...\n")
	local success,err = pcall (function()
		--kernel.syscall("dev_clearscreen")
		local exec_error = nil
		local exec_error_reason = nil
		local init_process = task.spawn(function()
			local code,err = kernel.exec(init_program)
			if code == -1 or code == -2 then
				exec_error = true
				exec_error_reason = err
			else
				exec_error = false
				exec_error_reason = err
			end
		end)

		table.insert(pids,{1,init_process,"init"})

		while exec_error == nil do
			local init_running = check_process()
			if not init_running then
				kernel.panic(init_program.." exited.")
				break
			end
			task.wait(1)
		end
		if exec_error then
			error("\nFailed to load init ("..init_program.."): "..exec_error_reason.."\n")
		end
	end)
	if not success then
		pids = {}
		if init_program == "rootfs/app/wminit" then
			kernel.screen_textLabel.Visible = true
			kernel.keyboard_textBox.Visible = true
			kernel.keyboard_enter.Visible = true
			kernel.syscall("dev_output","[FAILED] rootfs/app/wminit NOT FOUND or CAN NOT RUN\n".."[ERROR] "..err)
			kernel.syscall("dev_output","\nWill load rootfs/bin/init instead.\n")
			kernel.init("rootfs/bin/init")
		else
			return kernel.panic("rootfs/bin/init NOT FOUND or CAN NOT RUN\n".."[ERROR] "..err)
		end
	end

	kernel.panic("Init process exited.")

	return -1

end

function kernel.kernel_init(screen_textLabel,keyboard_textBox,keyboard_enter,fs_root,monitor) --efi use

	kernel.monitor = nil
	kernel.monitormode = false
	kernel.screen_textLabel = nil
	kernel.keyboard_textBox = nil
	kernel.keyboard_enter = nil
	kernel.fs_root = nil
	kernel.enter_event = nil

	--base device init
	kernel.screen_textLabel = screen_textLabel
	kernel.keyboard_textBox = keyboard_textBox
	kernel.keyboard_enter = keyboard_enter
	kernel.enter_event = kernel.keyboard_enter.MouseButton1Click
	kernel.fs_root = fs_root

	kernel.filesystem("mkdir",{"dev","rootfs"})
	kernel.filesystem("mkdir",{"info","rootfs"})
	kernel.filesystem("mkdir",{"tmp","rootfs"})
	
	kernel.create_tty_dev_link()
	kernel.dev_tty_sync()

	kernel.syscall("dev_output","Initialized devices.")
	--kernel init
	kernel.syscall("dev_clearscreen",0)
	kernel.syscall("dev_output","Loading Robnux kernel...")
	local success,err = pcall(function()
		oslogo = script.Parent.oslogo.Value
		kernel.syscall("dev_output"," [ OK ] \n")
		--kernel.dev("output",oslogo.."\n")
		kernel.syscall("dev_output",kernel.version .. "\n")
	end)
	if not success then
		kernel.syscall("dev_output"," [FAILED] \n")
		kernel.panic("Failed to load kernel.\n[ERROR] "..err)
	end
	kernel.syscall("dev_output","[INFO] Loading library rootfs/bin/system ...\n")
	local success,err = pcall(function()
		local __system = require(kernel.fs_to_path("rootfs/lib/system"))
		system = __system
		system.init(kernel)
	end)

	if not success then
		kernel.panic("Failed to load rootfs/bin/system.\n[ERROR] "..err)
	else
		system.print(" [ OK ]\n")

		if monitor == nil then
			kernel.filesystem("mk",{"monitormode","rootfs/info"})
			kernel.filesystem("write",{"rootfs/info/monitormode","0"})
			kernel.syscall("dev_output","[INFO] No monitor found, monitor mode disabled.\n")
			kernel.monitormode = false
		else
			if monitor.ClassName == "SurfaceGui" then
				kernel.filesystem("mk",{"monitormode","rootfs/info"})
				kernel.filesystem("write",{"rootfs/info/monitormode","1"})
				kernel.monitor = monitor
				kernel.syscall("dev_output","[INFO] Loaded monitor device, monitor mode enabled.\n")
				kernel.monitormode = true
			else
				kernel.filesystem("mk",{"monitormode","rootfs/info"})
				kernel.filesystem("write",{"rootfs/info/monitormode","0"})
				kernel.syscall("dev_output","[WARN] Monitor device failed to load, monitor mode disabled.\n")
				kernel.monitormode = false
			end
		end

		kernel.ui_symlink_sync()

		system.print("Initializing user space...")

		user_fenv = {
			string=string,
			assert=assert,
			buffer=buffer,
			bit32=bit32,
			Color3=Color3,
			Enum=Enum,
			error=error,
			gcinfo=gcinfo,
			ipairs=ipairs,
			math=math,
			next=next,
			os=os,
			pcall=pcall,
			pairs=pairs,
			table=table,
			type=type,
			typeof=typeof,
			tostring=tostring,
			tonumber=tonumber,
			utf8=utf8,
			unpack=unpack,
			task=userfenv_task,
			xpcall=xpcall,
			_G=nil,
			_VERSION="Luau",
			args=nil,
			path=nil
		}

		user_fenv._G=user_fenv
		system.print(" [ OK ]\n")

	end
	if kernel.monitormode then
		kernel.screen_textLabel.Visible = false
		kernel.keyboard_textBox.Visible = false
		kernel.keyboard_enter.Visible = false
		kernel.init("rootfs/app/wminit")
	else
		kernel.init("rootfs/bin/init")
	end
end

return kernel