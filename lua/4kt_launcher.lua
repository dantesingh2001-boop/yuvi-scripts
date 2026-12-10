-- ═══════════════════════════════════════════════════════════════════════════
--  4KT LAUNCHER  ·  pick what you want to load
-- ═══════════════════════════════════════════════════════════════════════════
do
    local Players = game:GetService("Players")
    local LP = Players.LocalPlayer
    local INVITE = "https://discord.gg/SjdrM6cAh"
    local THEME = "rbxassetid://112390882492816"
    local SHIM = _G.__4KTShim or ""

    local function holders()
        local t = {}
        local ok, h = pcall(function() return gethui and gethui() end)
        if ok and h then table.insert(t, h) end
        pcall(function() table.insert(t, game:GetService("CoreGui")) end)
        local pg = LP and LP:FindFirstChild("PlayerGui")
        if pg then table.insert(t, pg) end
        return t
    end
    local function attach(g)
        for _, h in ipairs(holders()) do
            local ok = pcall(function() g.Parent = h end)
            if ok and g.Parent then return true end
        end
        return false
    end

    -- ── theme music ────────────────────────────────────────────────────────
    local SS = game:GetService("SoundService")
    local snd = Instance.new("Sound")
    snd.Name = "4KT_Theme"
    snd.SoundId = THEME
    snd.Looped = true
    snd.Volume = 0.32
    snd.PlayOnRemove = false
    snd.Parent = SS
    local musicOn = true
    pcall(function() snd:Play() end)

    -- corner music toggle (own ScreenGui so it survives anything)
    local mg = Instance.new("ScreenGui")
    mg.Name = "4KT_MusicToggle"
    mg.ResetOnSpawn = false
    mg.IgnoreGuiInset = true
    mg.DisplayOrder = 2147483000
    attach(mg)

    local mb = Instance.new("TextButton")
    mb.Name = "4KT_MusicBtn"
    mb.Size = UDim2.fromOffset(34, 34)
    mb.Position = UDim2.new(1, -46, 0, 10)
    mb.BackgroundColor3 = Color3.fromRGB(24, 78, 178)
    mb.BackgroundTransparency = 0.12
    mb.BorderSizePixel = 0
    mb.Text = "♪"
    mb.TextColor3 = Color3.fromRGB(235, 244, 255)
    mb.Font = Enum.Font.GothamBold
    mb.TextSize = 18
    mb.AutoButtonColor = true
    mb.Parent = mg
    local c1 = Instance.new("UICorner"); c1.CornerRadius = UDim.new(0, 9); c1.Parent = mb
    local s1 = Instance.new("UIStroke"); s1.Color = Color3.fromRGB(96, 158, 255); s1.Thickness = 1.2; s1.Parent = mb

    local function syncMusic()
        if musicOn then
            mb.Text = "♪"
            mb.BackgroundTransparency = 0.12
            mb.TextTransparency = 0
            if snd.Parent == nil then snd.Parent = SS end
            snd.Volume = 0.32
            pcall(function() if not snd.IsPlaying then snd:Play() end end)
        else
            mb.Text = "▬"
            mb.BackgroundTransparency = 0.45
            mb.TextTransparency = 0.3
            pcall(function() snd:Stop() end)
        end
    end
    mb.MouseButton1Click:Connect(function()
        musicOn = not musicOn
        syncMusic()
    end)
    syncMusic()

    -- keep the music alive if a payload clears SoundService
    task.spawn(function()
        while true do
            task.wait(1)
            if musicOn then
                pcall(function()
                    if snd.Parent == nil then snd.Parent = SS end
                    if not snd.IsPlaying then snd:Play() end
                end)
            end
        end
    end)

    -- ── launcher window ────────────────────────────────────────────────────
    local gui = Instance.new("ScreenGui")
    gui.Name = "4KT_Launcher"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 2147482000
    attach(gui)

    local panel = Instance.new("Frame")
    panel.Name = "Panel"
    panel.AnchorPoint = Vector2.new(0.5, 0.5)
    panel.Position = UDim2.fromScale(0.5, 0.5)
    panel.Size = UDim2.fromOffset(440, 430)
    panel.BackgroundColor3 = Color3.fromRGB(10, 14, 24)
    panel.BackgroundTransparency = 0.05
    panel.BorderSizePixel = 0
    panel.Active = true
    panel.Draggable = true
    panel.Parent = gui
    local pc = Instance.new("UICorner"); pc.CornerRadius = UDim.new(0, 14); pc.Parent = panel
    local ps = Instance.new("UIStroke"); ps.Color = Color3.fromRGB(48, 112, 232); ps.Thickness = 1.4; ps.Transparency = 0.15; ps.Parent = panel
    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 14); pad.PaddingBottom = UDim.new(0, 14)
    pad.PaddingLeft = UDim.new(0, 16); pad.PaddingRight = UDim.new(0, 16)
    pad.Parent = panel

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -30, 0, 26)
    title.Position = UDim2.fromOffset(0, 0)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBlack
    title.TextSize = 22
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.TextColor3 = Color3.fromRGB(236, 244, 255)
    title.Text = "4KT"
    title.Parent = panel

    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(1, -30, 0, 16)
    sub.Position = UDim2.fromOffset(0, 26)
    sub.BackgroundTransparency = 1
    sub.Font = Enum.Font.Gotham
    sub.TextSize = 11
    sub.TextXAlignment = Enum.TextXAlignment.Left
    sub.TextColor3 = Color3.fromRGB(126, 168, 232)
    sub.Text = "choose a script to load · discord.gg/SjdrM6cAh"
    sub.Parent = panel

    local close = Instance.new("TextButton")
    close.Size = UDim2.fromOffset(24, 24)
    close.Position = UDim2.new(1, -24, 0, 0)
    close.BackgroundColor3 = Color3.fromRGB(28, 40, 66)
    close.BackgroundTransparency = 0.15
    close.BorderSizePixel = 0
    close.Text = "×"
    close.TextColor3 = Color3.fromRGB(220, 232, 255)
    close.Font = Enum.Font.GothamBold
    close.TextSize = 15
    close.Parent = panel
    local cc = Instance.new("UICorner"); cc.CornerRadius = UDim.new(0, 8); cc.Parent = close
    close.MouseButton1Click:Connect(function() gui.Enabled = false end)

    local list = Instance.new("ScrollingFrame")
    list.Name = "Cards"
    list.Position = UDim2.fromOffset(0, 52)
    list.Size = UDim2.new(1, 0, 1, -74)
    list.BackgroundTransparency = 1
    list.BorderSizePixel = 0
    list.ScrollBarThickness = 4
    list.ScrollBarImageColor3 = Color3.fromRGB(58, 110, 200)
    list.CanvasSize = UDim2.new(0, 0, 0, 0)
    list.AutomaticCanvasSize = Enum.AutomaticSize.Y
    list.ScrollingDirection = Enum.ScrollingDirection.Y
    list.Parent = panel
    local ll = Instance.new("UIListLayout")
    ll.Padding = UDim.new(0, 8)
    ll.SortOrder = Enum.SortOrder.LayoutOrder
    ll.Parent = list

    local function card(order, name, desc, action, label)
        local f = Instance.new("Frame")
        f.Size = UDim2.new(1, 0, 0, 74)
        f.BackgroundColor3 = Color3.fromRGB(16, 22, 36)
        f.BackgroundTransparency = 0.08
        f.BorderSizePixel = 0
        f.LayoutOrder = order
        f.Parent = list
        local fc = Instance.new("UICorner"); fc.CornerRadius = UDim.new(0, 10); fc.Parent = f
        local fs = Instance.new("UIStroke"); fs.Color = Color3.fromRGB(44, 84, 160); fs.Thickness = 1; fs.Transparency = 0.35; fs.Parent = f

        local n = Instance.new("TextLabel")
        n.Position = UDim2.fromOffset(12, 10)
        n.Size = UDim2.new(1, -120, 0, 18)
        n.BackgroundTransparency = 1
        n.Font = Enum.Font.GothamBold
        n.TextSize = 14
        n.TextXAlignment = Enum.TextXAlignment.Left
        n.TextColor3 = Color3.fromRGB(232, 242, 255)
        n.Text = name
        n.Parent = f

        local d = Instance.new("TextLabel")
        d.Position = UDim2.fromOffset(12, 30)
        d.Size = UDim2.new(1, -120, 0, 30)
        d.BackgroundTransparency = 1
        d.Font = Enum.Font.Gotham
        d.TextSize = 10
        d.TextWrapped = true
        d.TextXAlignment = Enum.TextXAlignment.Left
        d.TextYAlignment = Enum.TextYAlignment.Top
        d.TextColor3 = Color3.fromRGB(138, 168, 210)
        d.Text = desc
        d.Parent = f

        local b = Instance.new("TextButton")
        b.Size = UDim2.fromOffset(92, 28)
        b.Position = UDim2.new(1, -104, 0.5, -14)
        b.BackgroundColor3 = Color3.fromRGB(34, 96, 205)
        b.BorderSizePixel = 0
        b.Font = Enum.Font.GothamBold
        b.TextSize = 12
        b.TextColor3 = Color3.fromRGB(240, 246, 255)
        b.Text = label or "LOAD"
        b.Parent = f
        local bc = Instance.new("UICorner"); bc.CornerRadius = UDim.new(0, 8); bc.Parent = b
        b.MouseButton1Click:Connect(function()
            b.Text = "..."
            b.Active = false
            local ok, err = pcall(action, d, b)
            if not ok then
                b.Text = "FAILED"
                d.Text = tostring(err)
            else
                b.Text = "LOADED"
                b.BackgroundColor3 = Color3.fromRGB(32, 140, 96)
            end
        end)
        return b
    end

    -- payload lookup: the hub stores its embedded scripts under a few possible
    -- names, so probe them (and the global env) instead of trusting one key
    local function findSource(names, probe)
        for _, n in ipairs(names) do
            local v = _G[n]
            if type(v) == "string" and #v > 1000 then return v, n end
        end
        local envs = {}
        local ok, g = pcall(function() return getgenv() end)
        if ok and type(g) == "table" then table.insert(envs, g) end
        table.insert(envs, _G)
        for _, e in ipairs(envs) do
            for k, v in pairs(e) do
                if type(k) == "string" and type(v) == "string" and #v > 1000 then
                    if not probe or v:find(probe, 1, true) then return v, k end
                end
            end
        end
        return nil
    end

    card(1, "4KT HUB", "welder · target · chat · anti · move · emote · animation · keybinds", function()
        if _G.__4KTHubOpen then
            _G.__4KTHubOpen()
        else
            error("hub not available")
        end
    end, "OPEN")

    -- some executors hide `buffer` from loadstring'ed chunks; muta only needs
    -- buffer.tostring, so hand it a tiny shim when the real one is missing
    local function ensureBuffer(fn)
        local ok, env = pcall(function() return getfenv(fn) end)
        if not ok or type(env) ~= "table" then env = _G end
        local real = rawget(_G, "buffer")
        if type(env.buffer) ~= "table" then
            if type(real) == "table" then
                env.buffer = real
            else
                env.buffer = {
                    tostring = function(b) return type(b) == "string" and b or tostring(b) end,
                    fromstring = function(s) return s end,
                    create = function(n) return string.rep(string.char(0), n or 0) end,
                    len = function(b) return #tostring(b) end,
                }
            end
        end
        if type(env.debug) ~= "table" and type(rawget(_G, "debug")) == "table" then
            env.debug = rawget(_G, "debug")
        end
    end

    card(2, "4ktA", "the angoor / tesla hub build — offline, no key, no telemetry", function(d, b)
        if _G.__4KTAngoorLoaded then
            d.Text = "already running"
            return
        end
        local src = _G.__4KTAngoorSource
            or _G.__YuvicooksYuviOfflineSource
            or _G.__K4TcooksK4TOfflineSource
            or _G.__YuvicooksOfflineSource
        if type(src) ~= "string" then error("angoor payload not attached") end
        local fn, perr = loadstring(SHIM .. "\n" .. src)
        if type(fn) ~= "function" then error(tostring(perr)) end
        local ok, rerr = pcall(fn)
        if not ok then error(tostring(rerr)) end
        _G.__4KTAngoorLoaded = true
    end)

    card(3, "4KT Troll", "v36.7 troll suite · weld · target · chat · emote · animation", function(d, b)
        if _G.__4KTPowderLoaded then
            d.Text = "already running"
            return
        end
        if type(runYuvisPowder) ~= "function" then error("powder not available") end
        runYuvisPowder()
        _G.__4KTPowderLoaded = true
    end)

    local foot = Instance.new("TextLabel")
    foot.Position = UDim2.new(0, 0, 1, -14)
    foot.Size = UDim2.new(1, 0, 0, 14)
    foot.BackgroundTransparency = 1
    foot.Font = Enum.Font.Gotham
    foot.TextSize = 10
    foot.TextXAlignment = Enum.TextXAlignment.Left
    foot.TextColor3 = Color3.fromRGB(96, 130, 176)
    foot.Text = INVITE
    foot.Parent = panel

    -- drag support for touch
    do
        local dragging, dragStart, startPos = false, nil, nil
        panel.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                dragStart = i.Position
                startPos = panel.Position
            end
        end)
        panel.InputEnded:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                dragging = false
            end
        end)
        game:GetService("UserInputService").InputChanged:Connect(function(i)
            if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
                local d = i.Position - dragStart
                panel.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
            end
        end)
    end


    -- ── 4KT reskin: force every script GUI into the blue palette ──────────
    local BLUE = Color3.fromRGB(38, 108, 236)
    local BLUE_LIGHT = Color3.fromRGB(104, 164, 255)
    local BLUE_DARK = Color3.fromRGB(13, 30, 62)
    local function isBlueish(h)
        return h >= 0.5 and h <= 0.72
    end
    local function reskin(d)
        pcall(function()
            if d:IsA("GuiObject") then
                local h, sat, v = Color3.toHSV(d.BackgroundColor3)
                if sat > 0.30 and v > 0.14 and not isBlueish(h) then
                    d.BackgroundColor3 = (v > 0.5) and BLUE_LIGHT or BLUE
                    if d.BackgroundTransparency > 0.55 then d.BackgroundTransparency = 0.12 end
                elseif sat > 0.12 and v <= 0.14 then
                    d.BackgroundColor3 = BLUE_DARK
                end
            end
            if d:IsA("UIStroke") then
                d.Color = BLUE_LIGHT
            end
            if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
                local h, sat = Color3.toHSV(d.TextColor3)
                if sat > 0.40 and not isBlueish(h) then d.TextColor3 = BLUE_LIGHT end
            end
        end)
    end

    -- global text rebrand.
    -- Cheap reject first: a label with nothing to rename costs one string.lower
    -- and a few plain (memmem) finds, instead of ~13 gsub passes.
    local function fix(t)
        if type(t) ~= "string" or #t < 4 then return t end
        local l = t:lower()
        if not (l:find("muta", 1, true) or l:find("yuvi", 1, true)
                or l:find("powder", 1, true) or l:find("wearedevs", 1, true)
                or l:find("discord.gg", 1, true)) then
            return t
        end
        t = t:gsub("https://discord%.gg/[%w]+", INVITE)
        t = t:gsub("MUTAGEN", "4KT"):gsub("Mutagen", "4kt"):gsub("mutagen", "4kt")
        t = t:gsub("MUTA", "4KT"):gsub("Muta", "4kt"):gsub("muta", "4kt")
        t = t:gsub("WeAreDevs", "4KT"):gsub("wearedevs", "4kt")
        t = t:gsub("YUVI", "4KT"):gsub("Yuvi", "4kt"):gsub("yuvi", "4kt")
        t = t:gsub("YUVICOOKS", "4KT"):gsub("Yuvicooks", "4kt")
        t = t:gsub("Powder", "4KT"):gsub("POWDER", "4KT")
        return t
    end

    -- one pass over an object; every visited instance is remembered so repeat
    -- sweeps only ever touch something new.
    local done = setmetatable({}, { __mode = "k" })
    local function patch(d)
        if done[d] then return end
        done[d] = true
        reskin(d)
        if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
            local v = d.Text
            if type(v) == "string" then
                local n = fix(v)
                if n ~= v then d.Text = n end
            end
        end
    end
    local function sweep(root)
        for _, d in ipairs(root:GetDescendants()) do patch(d) end
    end

    local roots = holders()
    for _, h in ipairs(roots) do
        pcall(function() sweep(h) end)
        pcall(function() h.DescendantAdded:Connect(patch) end)
    end

    -- A few short catch-up passes cover GUIs a payload builds after we attach,
    -- then it stops entirely: DescendantAdded handles everything later.
    task.spawn(function()
        for pass = 1, 3 do
            task.wait(0.6)
            for _, h in ipairs(roots) do pcall(function() sweep(h) end) end
        end
    end)
end
