-- Runs in ServerScriptService, normal script
local start = workspace.triangle.StartPos.Position
local length = 80

-- Pick a base direction 
local baseDir = Vector3.new(1,0,0) * length

-- Base points
local p0 = start
local p1 = p0 + baseDir

-- Midpoint of the base
local mid = (p0 + p1) / 2

-- Height of equilateral triangle
local height = math.sqrt(3)/2 * length

-- Third point 
local p2 = mid + Vector3.new(0,0,1) * height

-- Create parts
local function makeCorner(name, pos)
	local part = Instance.new("Part")
	part.Size = Vector3.new(1,1,1)
	part.Anchored = true
	part.Position = pos
	part.Name = name
	part.Parent = workspace.triangle
	return part
end

local a = makeCorner("Corner0", p0)
local b = makeCorner("Corner1", p1)
local c = makeCorner("Corner2", p2)

-- Connect them with edges
local function connect(p1, p2)
	local line = Instance.new("Part")
	line.Anchored = true
	line.Size = Vector3.new(0.2,0.2,(p1.Position - p2.Position).Magnitude)
	line.CFrame = CFrame.new((p1.Position + p2.Position)/2, p1.Position)
	line.Parent = workspace.triangle
end

connect(a, b)
connect(b, c)
connect(c, a)


local function sierpinski()
	local triangleFolder = workspace:WaitForChild("triangle")

	local p0 = triangleFolder:WaitForChild("Corner0")
	local p1 = triangleFolder:WaitForChild("Corner1")
	local p2 = triangleFolder:WaitForChild("Corner2")

	-- starting point 
	local currentPos = p0.Position

	for i = 1, 20000 do
		--wait(0.01)
		-- pick a random corner
		local choice = math.random(1,3)
		local target
		if choice == 1 then
			target = p0.Position
		elseif choice == 2 then
			target = p1.Position
		else
			target = p2.Position
		end

		-- move halfway to target
		currentPos = currentPos + (target - currentPos) * 0.5

		-- create a small part at current position
		local part = Instance.new("Part")
		part.Size = Vector3.new(0.2,0.2,0.2)
		part.Position = currentPos
		part.Anchored = true
		part.Parent = triangleFolder
	end
	
	game.Workspace.triangle:FindFirstChild("random"):Destroy()
	
end

sierpinski()