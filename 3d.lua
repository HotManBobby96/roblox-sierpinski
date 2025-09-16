-- runs in ServerScriptService, normal script (3d) 
local start = game.Workspace.td:FindFirstChild("spawn").Position
local length = 20 -- determins the side length of eahc thingy
local randomP = game.Workspace.td:FindFirstChild("random").Position

local p0 = start -- first corner
local p1 = p0 + Vector3.new(length,0,0) -- second corner
local p2 = p1 + Vector3.new(0,0,length) -- third corner
local p3 = p2 + Vector3.new(-length,0,0) -- fourth corner


local baseCenter = (p0 + p1 + p2 + p3) / 4


local height = length / math.sqrt(2)
local p4 = baseCenter + Vector3.new(0, height, 0)

local function makeCorner(name, pos)
	local part = Instance.new("Part")
	part.Size = Vector3.new(1,1,1)
	part.Parent = game.Workspace.td
	part.Name = name
	part.Anchored = true
	part.Position = pos
	return part
end

local a = makeCorner("Corner0", p0)
local b = makeCorner("Corner1", p1)
local c = makeCorner("Corner2", p2)
local d = makeCorner("Corner3", p3)
local t = makeCorner("top", p4) -- top

local function connect(p1, p2)
	local line = Instance.new("Part")
	line.Anchored = true
	line.Size = Vector3.new(0.2,0.2,(p1.Position - p2.Position).Magnitude)
	line.CFrame = CFrame.new((p1.Position + p2.Position)/2, p1.Position)
	line.Parent = workspace.triangle
end

--connecting the first corners
connect(a,b)
connect(c,b)
connect(c,d)
connect(d,a)
-- connecting to the top
connect(a,t)
connect(b,t)
connect(c,t)
connect(d,t)


local function sierpinski()
	local triangleFolder = workspace:WaitForChild("td")

	local p0 = triangleFolder:WaitForChild("Corner0")
	local p1 = triangleFolder:WaitForChild("Corner1")
	local p2 = triangleFolder:WaitForChild("Corner2")
	local p3 = triangleFolder:WaitForChild("Corner3")
	local top = triangleFolder:WaitForChild("top")

	-- starting point (randomly inside triangle or at some corner)
	local currentPos = p0.Position

	for i = 1, 40000 do
		--wait(0.001)
		-- pick a random corner
		local choice = math.random(1,5)
		local target
		if choice == 1 then
			target = p0.Position
		elseif choice == 2 then
			target = p1.Position
		elseif choice == 3 then
			target = p2.Position
		elseif choice == 4 then
			target = p3.Position
		else
			target = top.Position
		end

		-- move halfway to target
		currentPos = currentPos + (target - currentPos) * 0.5

		-- create a small part at current position
		local part = Instance.new("Part")
		part.Size = Vector3.new(0.2,0.2,0.2)
		part.Position = currentPos
		part.Anchored = true
		part.Parent = triangleFolder
		part.BrickColor = BrickColor.new("Black")
	end

	game.Workspace.td:FindFirstChild("random"):Destroy()

end


sierpinski()