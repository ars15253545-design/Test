local Workspace = game:GetService("Workspace")

local function optimizeObject(object)
    -- Если объект — эта деталь или меш
    if object:IsA("BasePart") then
        object.Material = Enum.Material.SmoothPlastic
        object.CastShadow = false -- Отключение теней дополнительно снижает нагрузку
    
    -- Если объект — текстура или картинка на блоке
    elseif object:IsA("Decal") or object:IsA("Texture") then
        object:Destroy()
        
    -- Если объект — специальный MeshPart или SurfaceAppearance
    elseif object:IsA("SurfaceAppearance") then
        object:Destroy()
    end
end

-- Оптимизируем всё, что уже есть на карте
for _, item in ipairs(Workspace:GetDescendants()) do
    optimizeObject(item)
end

-- Подписываемся на появление новых объектов во время игры
Workspace.DescendantAdded:Connect(function(newItem)
    optimizeObject(newItem)
end)
