local tables = {}
for _, tbl in getgc(true) do
    if typeof(tbl) == "table" and rawget(tbl, "S") then
        if typeof(rawget(tbl, "S")) == "number" then    
            table.insert(tables, tbl)
        end
    end
end

while task.wait(0.1) do
    for _, tbl in tables do
        rawset(tbl, "S", 100)
    end
end
