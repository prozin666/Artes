-- ======================
-- PIXEL PAINTER PRO (V5.3 - SUPORTE 16x16 + 32x32 DINÂMICO)
-- ======================

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Variáveis dinâmicas (agora mudam conforme a arte)
local currentGRID = 32
local currentTOTAL = 1024

-- ⬇⬇⬇ SLOTS (BOT EDITA AQUI) ⬇⬇⬇
local ARTS = {
    {
        name = "Exemplo Base (32x32)",
        playlist = "Todas",
        map = [[Pixel 1 (0,0) = FF0000 | ... ]]
    },
    -- Suas 40+ artes ficam aqui (não mexa)
}
-- ⬆⬆⬆ FIM DOS SLOTS ⬆⬆⬆

local PLAYLISTS = {"Todas", "Aleatórias", "NSFW", "Memes", "Players"}

local selectedMap = nil
local selectedArtName = ""
local selectedArtSize = "32x32"
local isPainting = false
local currentPlaylist = "Todas"

local remote = game.ReplicatedStorage:FindFirstChild("UpdateBoard") or game.Workspace:FindFirstChild("UpdateBoard", true)

-- ======================
-- DETECÇÃO AUTOMÁTICA DE TAMANHO
-- ======================
local function getArtSize(mapText)
    local maxPixel = 0
    for idx in mapText:gmatch("Pixel%s+(%d+)") do
        local n = tonumber(idx)
        if n and n > maxPixel then maxPixel = n end
    end
    if maxPixel <= 256 then
        return 16
    else
        return 32
    end
end

-- ======================
-- UTILITÁRIOS DINÂMICOS
-- ======================
local function logicalToBoardIndex(pixel)
    local zero = pixel - 1
    local y = math.floor(zero / currentGRID)
    local x = zero % currentGRID
    local boardIdx = y * currentGRID + ((currentGRID - 1) - x) + 1
    return boardIdx
end

local function getMyBoard()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj.Name == "1" and obj:IsA("BasePart") and obj.Parent:FindFirstChild(tostring(currentTOTAL)) then
            return obj.Parent
        end
    end
    return nil
end

local function parseTextToArt(text)
    local art = {}
    for idx, hex in text:gmatch("Pixel%s+(%d+)[^=]*=%s*([A-Fa-f0-9]+)") do
        local n = tonumber(idx)
        if n and n >= 1 and n <= currentTOTAL then 
            art[n] = hex:upper() 
        end
    end
    return art
end

local function hexToColor3(hex)
    local r = tonumber(hex:sub(1,2),16) or 255
    local g = tonumber(hex:sub(3,4),16) or 255
    local b = tonumber(hex:sub(5,6),16) or 255
    return Color3.fromRGB(r, g, b)
end

-- ======================
-- VERIFICAÇÃO DE STATUS
-- ======================
local function checkArtStatus(board, artData, setProgress)
    if not board or not artData then 
        setProgress("Aguardando...")
        return 
    end

    local needUpdate = 0
    for i, desiredHex in pairs(artData) do
        local boardIdx = logicalToBoardIndex(i)
        local pixelPart = board:FindFirstChild(tostring(boardIdx))
        if pixelPart and pixelPart:IsA("BasePart") then
            local targetColor = hexToColor3(desiredHex)
            local diff = (pixelPart.Color.R - targetColor.R)^2 + 
                         (pixelPart.Color.G - targetColor.G)^2 + 
                         (pixelPart.Color.B - targetColor.B)^2
            if diff > 0.001 then
                needUpdate = needUpdate + 1
            end
        end
    end

    if needUpdate == 0 then
        setProgress("Arte Feita ✅")
    else
        setProgress("Pronto para pintar!")
    end
end

-- ======================
-- LOOP DE PINTURA (DINÂMICO)
-- ======================
local function startSmartPaint(updateBar, setProgress)
    if isPainting or not selectedMap or not remote then 
        setProgress("❌ SEM ARTE SELECIONADA")
        task.wait(1.5)
        checkArtStatus(getMyBoard(), parseTextToArt(selectedMap), setProgress)
        return 
    end
    
    isPainting = true
    local board = getMyBoard()
    local artData = parseTextToArt(selectedMap)
    
    local needUpdate = {}
    setProgress("🔍 Escaneando quadro...")

    if board then
        for i, desiredHex in pairs(artData) do
            local boardIdx = logicalToBoardIndex(i)
            local pixelPart = board:FindFirstChild(tostring(boardIdx))
            if pixelPart and pixelPart:IsA("BasePart") then
                local targetColor = hexToColor3(desiredHex)
                local diff = (pixelPart.Color.R - targetColor.R)^2 + 
                             (pixelPart.Color.G - targetColor.G)^2 + 
                             (pixelPart.Color.B - targetColor.B)^2
                if diff > 0.001 then
                    table.insert(needUpdate, {id = tostring(boardIdx), color = desiredHex})
                end
            end
        end
    else
        setProgress("❌ QUADRO NÃO ENCONTRADO")
        task.wait(2)
        checkArtStatus(board, artData, setProgress)
        isPainting = false
        return
    end

    local totalToPaint = #needUpdate
    if totalToPaint == 0 then
        setProgress("Arte Feita ✅")
        updateBar(1)
        task.wait(1.5)
        isPainting = false
        return
    end

    local packet = {}
    local painted = 0

    for i, data in ipairs(needUpdate) do
        packet[data.id] = data.color
        painted = i
        local percent = painted / totalToPaint
        updateBar(percent)
        setProgress("Arte Carregando... " .. math.floor(percent * 100) .. "%")

        if #packet >= 128 or i == totalToPaint then
            pcall(function() remote:InvokeServer(packet) end)
            packet = {}
            task.wait(0.02)
        end
    end

    setProgress("Arte Feita ✅")
    updateBar(1)
    task.wait(1.5)
    isPainting = false
end

-- ======================
-- INTERFACE (AGORA DINÂMICA)
-- ======================
local function createGUI()
    if playerGui:FindFirstChild("PixelPainterHUD") then 
        playerGui.PixelPainterHUD:Destroy() 
    end

    local gui = Instance.new("ScreenGui", playerGui)
    gui.Name = "PixelPainterHUD"
    gui.ResetOnSpawn = false

    local toggle = Instance.new("TextButton", gui)
    toggle.Size = UDim2.new(0, 40, 0, 40)
    toggle.Position = UDim2.new(1, -50, 0, 20)
    toggle.Text = "🎨"
    toggle.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    toggle.TextColor3 = Color3.new(1,1,1)
    Instance.new("UICorner", toggle)

    local main = Instance.new("Frame", gui)
    main.Size = UDim2.new(0, 280, 0, 325)
    main.AnchorPoint = Vector2.new(1, 0.5)
    main.Position = UDim2.new(1, -10, 0.5, 0)
    main.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    main.BackgroundTransparency = 0.15
    main.Visible = false
    main.Active = true
    main.Draggable = true
    Instance.new("UICorner", main)

    toggle.MouseButton1Click:Connect(function() main.Visible = not main.Visible end)

    -- Playlists (CORRIGIDO PARA ROLAGEM HORIZONTAL)
    local plFrame = Instance.new("ScrollingFrame", main)
    plFrame.Size = UDim2.new(1, -20, 0, 30)
    plFrame.Position = UDim2.new(0, 10, 0, 10)
    plFrame.BackgroundTransparency = 1
    plFrame.ScrollBarThickness = 0
    plFrame.CanvasSize = UDim2.new(0, 0, 0, 0) -- Reseta o tamanho base
    plFrame.AutomaticCanvasSize = Enum.AutomaticSize.X -- Cresce automaticamente na horizontal
    plFrame.ScrollingDirection = Enum.ScrollingDirection.X -- Força a rolagem horizontal
    
    local plLayout = Instance.new("UIListLayout", plFrame)
    plLayout.FillDirection = Enum.FillDirection.Horizontal
    plLayout.Padding = UDim.new(0, 5)
    plLayout.SortOrder = Enum.SortOrder.LayoutOrder

    -- Scroll de artes (CORRIGIDO PARA ROLAGEM VERTICAL INFINITA)
    local artScroll = Instance.new("ScrollingFrame", main)
    artScroll.Size = UDim2.new(0, 120, 0, 200)
    artScroll.Position = UDim2.new(0, 10, 0, 50)
    artScroll.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
    artScroll.BackgroundTransparency = 0.3
    artScroll.ScrollBarThickness = 2
    artScroll.CanvasSize = UDim2.new(0, 0, 0, 0) -- Reseta o tamanho base
    artScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y -- Cresce automaticamente na vertical
    artScroll.ScrollingDirection = Enum.ScrollingDirection.Y -- Força a rolagem vertical
    
    Instance.new("UIListLayout", artScroll).Padding = UDim.new(0, 2)

    -- Preview (será recriado dinamicamente)
    local previewFrame = Instance.new("Frame", main)
    previewFrame.Size = UDim2.new(0, 130, 0, 130)
    previewFrame.Position = UDim2.new(0, 140, 0, 50)
    previewFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    previewFrame.BackgroundTransparency = 0.2

    local previewGrid = Instance.new("UIGridLayout", previewFrame)
    previewGrid.CellPadding = UDim2.new(0, 0, 0, 0)

    local pixels = {}

    -- Barra e botão
    local progBg = Instance.new("Frame", main)
    progBg.Size = UDim2.new(0, 130, 0, 15)
    progBg.Position = UDim2.new(0, 140, 0, 190)
    progBg.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    Instance.new("UICorner", progBg)

    local progBar = Instance.new("Frame", progBg)
    progBar.Size = UDim2.new(0, 0, 1, 0)
    progBar.BackgroundColor3 = Color3.fromRGB(0, 255, 120)
    Instance.new("UICorner", progBar)

    local progTxt = Instance.new("TextLabel", progBg)
    progTxt.Size = UDim2.new(1, 0, 1, 0)
    progTxt.BackgroundTransparency = 1
    progTxt.Text = "Aguardando..."
    progTxt.TextColor3 = Color3.new(1,1,1)
    progTxt.TextSize = 11
    progTxt.Font = Enum.Font.GothamSemibold

    local startBtn = Instance.new("TextButton", main)
    startBtn.Size = UDim2.new(0, 130, 0, 35)
    startBtn.Position = UDim2.new(0, 140, 0, 215)
    startBtn.Text = "INICIAR ARTE"
    startBtn.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
    startBtn.TextColor3 = Color3.new(1,1,1)
    startBtn.TextSize = 13
    Instance.new("UICorner", startBtn)

    -- Info
    local infoFrame = Instance.new("Frame", main)
    infoFrame.Size = UDim2.new(0, 130, 0, 75)
    infoFrame.Position = UDim2.new(0, 140, 0, 255)
    infoFrame.BackgroundTransparency = 1

    local infoLabel = Instance.new("TextLabel", infoFrame)
    infoLabel.Size = UDim2.new(1, 0, 1, 0)
    infoLabel.BackgroundTransparency = 1
    infoLabel.TextColor3 = Color3.new(0.9, 0.9, 0.9)
    infoLabel.TextSize = 12.5
    infoLabel.Font = Enum.Font.GothamMedium
    infoLabel.TextXAlignment = Enum.TextXAlignment.Left
    infoLabel.TextYAlignment = Enum.TextYAlignment.Top
    infoLabel.TextWrapped = true

    local function updateBar(percent)
        progBar.Size = UDim2.new(math.clamp(percent, 0, 1), 0, 1, 0)
    end

    local function setProgress(txt)
        progTxt.Text = txt
    end

    local function updateInfo()
        local dataHoje = os.date("%d/%m/%Y")
        infoLabel.Text = "Nome: " .. selectedArtName .. "\nAdicionada em: " .. dataHoje .. "\nTamanho: " .. selectedArtSize
    end

    local function createPreview(size)
        -- Limpa preview anterior
        for _, child in ipairs(previewFrame:GetChildren()) do
            if child:IsA("Frame") then child:Destroy() end
        end
        pixels = {}

        previewGrid.CellSize = size == 16 and UDim2.new(0, 8, 0, 8) or UDim2.new(0, 4, 0, 4)

        local total = size * size
        for i = 1, total do
            local p = Instance.new("Frame", previewFrame)
            p.BorderSizePixel = 0
            p.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
            pixels[i] = p
        end
    end

    local function updatePreview(mapText)
        local art = {}
        local total = currentTOTAL
        for i = 1, total do art[i] = "FFFFFF" end

        for idx, hex in mapText:gmatch("Pixel%s+(%d+)[^=]*=%s*([A-Fa-f0-9]+)") do
            local n = tonumber(idx)
            if n then art[n] = hex:upper() end
        end

        for i = 1, #pixels do
            if art[i] then
                pixels[i].BackgroundColor3 = Color3.fromHex(art[i])
            end
        end
    end

    startBtn.MouseButton1Click:Connect(function()
        startSmartPaint(updateBar, setProgress)
    end)

    -- Carregar artes
    local function loadArts()
        for _, c in ipairs(artScroll:GetChildren()) do 
            if c:IsA("TextButton") then c:Destroy() end 
        end

        for _, art in ipairs(ARTS) do
            if currentPlaylist == "Todas" or art.playlist == currentPlaylist then
                local btn = Instance.new("TextButton", artScroll)
                btn.Size = UDim2.new(1, -5, 0, 25)
                btn.Text = art.name
                btn.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
                btn.TextColor3 = Color3.new(1,1,1)
                btn.TextSize = 10
                Instance.new("UICorner", btn)

                btn.MouseButton1Click:Connect(function()
                    selectedMap = art.map
                    selectedArtName = art.name
                    
                    local artGrid = getArtSize(art.map)
                    currentGRID = artGrid
                    currentTOTAL = artGrid * artGrid
                    selectedArtSize = artGrid .. "x" .. artGrid

                    createPreview(artGrid)          -- Recria preview com tamanho correto
                    updatePreview(art.map)
                    updateInfo()

                    -- Destaque
                    for _, b in ipairs(artScroll:GetChildren()) do 
                        if b:IsA("TextButton") then b.BackgroundColor3 = Color3.fromRGB(45, 45, 50) end 
                    end
                    btn.BackgroundColor3 = Color3.fromRGB(70, 130, 180)

                    progBar.Size = UDim2.new(0, 0, 1, 0)
                    
                    local board = getMyBoard()
                    local artData = parseTextToArt(selectedMap)
                    checkArtStatus(board, artData, setProgress)
                end)
            end
        end
    end

    -- Playlists
    for _, name in ipairs(PLAYLISTS) do
        local plBtn = Instance.new("TextButton", plFrame)
        plBtn.Size = UDim2.new(0, 75, 1, 0) -- Aumentei a largura levemente
        plBtn.Text = name
        plBtn.TextScaled = true -- Garante que o texto caiba no botão sem sumir
        plBtn.TextWrapped = true
        plBtn.BackgroundColor3 = (name == "Todas") and Color3.fromRGB(70, 130, 180) or Color3.fromRGB(45, 45, 50)
        plBtn.TextColor3 = Color3.new(1,1,1)
        Instance.new("UICorner", plBtn)

        -- Prevenindo que o TextScaled deixe a fonte gigante e feia se sobrar espaço:
        local constraint = Instance.new("UITextSizeConstraint", plBtn)
        constraint.MaxTextSize = 11 

        plBtn.MouseButton1Click:Connect(function()
            currentPlaylist = name
            for _, b in ipairs(plFrame:GetChildren()) do 
                if b:IsA("TextButton") then b.BackgroundColor3 = Color3.fromRGB(45, 45, 50) end 
            end
            plBtn.BackgroundColor3 = Color3.fromRGB(70, 130, 180)
            loadArts()
        end)
    end

    loadArts()
end

createGUI()
