local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local tables = {}

-- Function to grab the tables you want
local function getTargetTables()
    local found = {}
    for _, tbl in getgc(true) do
        if typeof(tbl) == "table" and rawget(tbl, "S") then
            if typeof(rawget(tbl, "S")) == "number" then    
                table.insert(found, tbl)
            end
        end
    end
    return found
end

-- Keep updating S in a background thread
task.spawn(function()
    while task.wait(0.1) do
        for _, tbl in tables do
            rawset(tbl, "S", 100)
        end
    end
end)

-- Hook into CharacterAdded to refresh tables
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(1) -- give time for things to load
    tables = getTargetTables()
end)

-- Run once at start too
tables = getTargetTables()
