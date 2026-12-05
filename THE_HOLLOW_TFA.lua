-- THE HOLLOW | Throw For Animals loader
local __inGame = (function()
    if not game:IsLoaded() then game.Loaded:Wait() end
    local R = game:GetService("ReplicatedStorage"):WaitForChild("Remotes", 8)
    return (R and R:WaitForChild("Throw_Start", 8)) and true or false
end)()

if __inGame then
-- ===== THE HOLLOW KEY SYSTEM =====
if not (function()
    local TweenService = game:GetService("TweenService")
    local UserInputService = game:GetService("UserInputService")
    local CoreGui = game:GetService("CoreGui")
    local Players = game:GetService("Players")
    local HttpService = game:GetService("HttpService")
    local me = Players.LocalPlayer

    local API_URL = "https://hollow-sound-519.df458020.workers.dev/api/check_key"
    local KEY_WEBSITE = "https://hollow-sound-519.df458020.workers.dev/"
    local KEY_FILE = "hollow_key.txt"

    local function saveKey(k) pcall(writefile, KEY_FILE, k) end
    local function loadSavedKey()
        local ok, d = pcall(readfile, KEY_FILE)
        if ok and type(d) == "string" and d ~= "" then return d end
        return nil
    end
    local function deleteSavedKey() pcall(delfile, KEY_FILE) end

    local function checkKeyOnWebsite(key)
        local ok, result = pcall(function()
            return HttpService:JSONDecode(game:HttpGet(API_URL .. "?key=" .. HttpService:UrlEncode(key)))
        end)
        if ok and result then
            return {
                code = result.valid and "KEY_VALID" or (result.expired and "KEY_EXPIRED" or "KEY_INVALID"),
                data = { auth_expire = result.expire or 0 }
            }
        end
        return nil
    end

    local function new(class, props, kids)
        local obj = Instance.new(class)
        for k, v in pairs(props) do
            obj[k] = v
        end
        if kids then
            for _, kid in pairs(kids) do
                kid.Parent = obj
            end
        end
        return obj
    end

    local function tween(obj, props, dur, ease, dir)
        local info = TweenInfo.new(
            dur or 0.3,
            ease or Enum.EasingStyle.Quart,
            dir or Enum.EasingDirection.Out
        )
        local t = TweenService:Create(obj, info, props)
        t:Play()
        return t
    end

    local gameName = "Unknown"
    pcall(function()
        gameName = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
    end)

    local Theme = {
        Background = Color3.fromRGB(10, 0, 0),
        Sidebar = Color3.fromRGB(15, 0, 0),
        Border = Color3.fromRGB(120, 0, 0),
        Accent = Color3.fromRGB(220, 20, 20),
        AccentHover = Color3.fromRGB(255, 50, 50),
        AccentGlow = Color3.fromRGB(255, 80, 80),
        Text = Color3.fromRGB(255, 255, 255),
        Muted = Color3.fromRGB(200, 150, 150),
        Placeholder = Color3.fromRGB(150, 100, 100),
        Input = Color3.fromRGB(20, 0, 0),
        InputFocus = Color3.fromRGB(30, 0, 0),
        ElementBorder = Color3.fromRGB(100, 0, 0),
        TitleBarLine = Color3.fromRGB(80, 0, 0),
        Web = Color3.fromRGB(150, 100, 100),
        Spider = Color3.fromRGB(20, 0, 0)
    }

    local isMobile = UserInputService.TouchEnabled
    local FONT = Enum.Font.BuilderSansMedium
    local FONT_BOLD = Enum.Font.BuilderSansBold
    local FONT_TITLE = Enum.Font.Creepster
    local MAIN_SIZE = isMobile and UDim2.new(0, 420, 0, 250) or UDim2.new(0, 600, 0, 350)
    local SUCCESS_SIZE = isMobile and UDim2.new(0, 360, 0, 260) or UDim2.new(0, 520, 0, 360)
    local SIDEBAR_WIDTH = isMobile and 120 or 170
    local pad = isMobile and 16 or 32
    local btnHeight = isMobile and 30 or 40
    local RADIUS = UDim.new(0, 4)

    local yKey = isMobile and 78 or 136
    local yLogin = isMobile and 116 or 188
    local yRow = isMobile and 154 or 240

    local guiParent
    if type(gethui) == "function" then
        pcall(function() guiParent = gethui() end)
    end
    if not guiParent then
        pcall(function()
            local _ = CoreGui.Name
            guiParent = CoreGui
        end)
    end
    if not guiParent then
        guiParent = me:WaitForChild("PlayerGui")
    end
    local oldGui = guiParent:FindFirstChild("TheHollowLoader")
    if oldGui then oldGui:Destroy() end

    local screenGui = new("ScreenGui", { Name = "TheHollowLoader", ResetOnSpawn = false, DisplayOrder = 10000 })
    screenGui.Parent = guiParent

    local function typeText(label, fullText, baseDelay)
        local delay = baseDelay or 0.035
        for i = 1, #fullText do
            if not label or not label.Parent then return end
            label.Text = string.sub(fullText, 1, i)
            local c = string.sub(fullText, i, i)
            if c == " " then
                task.wait(delay * 0.5)
            elseif c == "," or c == "." then
                task.wait(delay * 2.5)
            else
                task.wait(delay + (math.random() * 0.012))
            end
        end
    end

    local function notify(title, msg, time)
        if not screenGui or not screenGui.Parent then return end

        local container = screenGui:FindFirstChild("NotifContainer")
        if not container then
            container = new("Frame", {
                Name = "NotifContainer",
                Parent = screenGui,
                BackgroundTransparency = 1,
                Position = UDim2.new(1, -20, 1, -20),
                Size = UDim2.new(0, 300, 1, 0),
                AnchorPoint = Vector2.new(1, 1)
            }, {
                new("UIListLayout", {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Bottom,
                    Padding = UDim.new(0, 8)
                })
            })
        end

        local duration = time or 3

        local card = new("Frame", {
            Parent = container,
            BackgroundColor3 = Theme.Background,
            Size = UDim2.new(1, 0, 0, 0),
            BorderSizePixel = 0,
            ClipsDescendants = true,
            BackgroundTransparency = 0.3
        }, {
            new("UICorner", { CornerRadius = UDim.new(0, 4) }),
            new("UIStroke", { Color = Theme.Border, Thickness = 1, Transparency = 0.5 }),
            new("Frame", {
                Name = "TimerBar",
                BackgroundColor3 = Theme.AccentGlow,
                BackgroundTransparency = 0.75,
                Position = UDim2.new(0, 0, 1, -2),
                Size = UDim2.new(1, 0, 0, 2),
                BorderSizePixel = 0
            }),
            new("TextLabel", {
                Name = "Title",
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 14, 0, 10),
                Size = UDim2.new(1, -26, 0, 20),
                Font = FONT_BOLD,
                Text = title or "Notification",
                TextColor3 = Theme.Text,
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTransparency = 1
            }),
            new("TextLabel", {
                Name = "Desc",
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 14, 0, 28),
                Size = UDim2.new(1, -26, 0, 20),
                Font = FONT,
                Text = msg or "",
                TextColor3 = Theme.Text,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTransparency = 1
            })
        })

        tween(card, { Size = UDim2.new(1, 0, 0, 60), BackgroundTransparency = 0 }, 0.4, Enum.EasingStyle.Exponential)

        local nTitle = card:FindFirstChild("Title")
        local nDesc = card:FindFirstChild("Desc")
        local timerBar = card:FindFirstChild("TimerBar")
        local nStroke = card:FindFirstChild("UIStroke")

        task.delay(0.15, function()
            if nTitle and nTitle.Parent then
                tween(nTitle, { TextTransparency = 0 }, 0.35, Enum.EasingStyle.Exponential)
            end
        end)
        task.delay(0.22, function()
            if nDesc and nDesc.Parent then
                tween(nDesc, { TextTransparency = 0 }, 0.35, Enum.EasingStyle.Exponential)
            end
        end)
        if nStroke then
            tween(nStroke, { Transparency = 0 }, 0.4, Enum.EasingStyle.Exponential)
        end

        task.delay(0.4, function()
            if timerBar and timerBar.Parent then
                local info = TweenInfo.new(duration - 0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)
                TweenService:Create(timerBar, info, { Size = UDim2.new(0, 0, 0, 2) }):Play()
            end
        end)

        task.delay(duration, function()
            if card and card.Parent then
                if nTitle and nTitle.Parent then tween(nTitle, { TextTransparency = 1 }, 0.2) end
                if nDesc and nDesc.Parent then tween(nDesc, { TextTransparency = 1 }, 0.2) end
                task.wait(0.12)
                if card and card.Parent then
                    tween(card, { BackgroundTransparency = 1 }, 0.2)
                    if nStroke and nStroke.Parent then tween(nStroke, { Transparency = 1 }, 0.2) end
                    task.wait(0.1)
                    if card and card.Parent then
                        tween(card, { Size = UDim2.new(1, 0, 0, 0) }, 0.3, Enum.EasingStyle.Exponential)
                        task.wait(0.35)
                        if card and card.Parent then card:Destroy() end
                    end
                end
            end
        end)
    end

    local shadow = new("Frame", {
        Name = "Shadow",
        Parent = screenGui,
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 1,
        Position = UDim2.new(0.5, 0, 0.5, 6),
        Size = MAIN_SIZE,
        AnchorPoint = Vector2.new(0.5, 0.5),
        BorderSizePixel = 0,
        ZIndex = 0
    }, {
        new("UICorner", { CornerRadius = UDim.new(0, 8) })
    })

    local mainFrame = new("Frame", {
        Name = "MainFrame",
        Parent = screenGui,
        BackgroundColor3 = Theme.Background,
        Position = UDim2.new(0.5, 0, 0.5, 20),
        Size = UDim2.new(0, 0, 0, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        ZIndex = 1
    }, {
        new("UICorner", { CornerRadius = UDim.new(0, 6) }),
        new("UIStroke", { Color = Theme.Border, Thickness = 1, Transparency = 1 }),
        new("UIGradient", {
            Rotation = 90,
            Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(175, 165, 190))
        })
    })

    local sidebar = new("Frame", {
        Name = "Sidebar",
        Parent = mainFrame,
        BackgroundColor3 = Theme.Sidebar,
        Size = UDim2.new(0, SIDEBAR_WIDTH, 1, 0),
        BorderSizePixel = 0,
        BackgroundTransparency = 1
    }, {
        new("UICorner", { CornerRadius = UDim.new(0, 6) }),
        new("Frame", {
            Name = "Filler",
            BackgroundColor3 = Theme.Sidebar,
            Position = UDim2.new(1, -6, 0, 0),
            Size = UDim2.new(0, 6, 1, 0),
            BorderSizePixel = 0,
            BackgroundTransparency = 1
        }),
        new("Frame", {
            Name = "Divider",
            BackgroundColor3 = Theme.TitleBarLine,
            Position = UDim2.new(1, -1, 0, 0),
            Size = UDim2.new(0, 1, 1, 0),
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            ZIndex = 2
        })
    })

    local avatarContainer = new("Frame", {
        Parent = sidebar,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, isMobile and 12 or 26),
        Size = UDim2.new(1, 0, 0, isMobile and 36 or 56)
    }, {
        new("ImageLabel", {
            Name = "Avatar",
            BackgroundTransparency = 1,
            Position = isMobile and UDim2.new(0.5, -18, 0, 0) or UDim2.new(0.5, -28, 0, 0),
            Size = isMobile and UDim2.new(0, 36, 0, 36) or UDim2.new(0, 56, 0, 56),
            Image = "rbxassetid://0",
            ImageTransparency = 1
        }, {
            new("UICorner", { CornerRadius = UDim.new(1, 0) }),
            new("UIStroke", { Color = Theme.Accent, Thickness = 2, Transparency = 1 })
        })
    })

    task.spawn(function()
        local ok, thumb = pcall(function()
            return Players:GetUserThumbnailAsync(
                me.UserId,
                Enum.ThumbnailType.AvatarBust,
                Enum.ThumbnailSize.Size420x420
            )
        end)
        if ok then avatarContainer.Avatar.Image = thumb end
    end)

    local content = new("Frame", {
        Parent = mainFrame,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, SIDEBAR_WIDTH, 0, 0),
        Size = UDim2.new(1, -SIDEBAR_WIDTH, 1, 0)
    })

    local titleLabel = new("TextLabel", {
        Name = "TitleLabel",
        Parent = content,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, pad, 0, isMobile and 14 or 40),
        Size = UDim2.new(1, -pad * 2, 0, isMobile and 22 or 30),
        Font = FONT_TITLE,
        Text = "",
        TextColor3 = Theme.Text,
        TextSize = isMobile and 22 or 32,
        TextXAlignment = Enum.TextXAlignment.Left
    })

    local welcomeLabel = new("TextLabel", {
        Name = "WelcomeLabel",
        Parent = content,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, pad, 0, isMobile and 37 or 72),
        Size = UDim2.new(1, -pad * 2, 0, 18),
        Font = FONT,
        Text = "",
        TextColor3 = Theme.Muted,
        TextSize = isMobile and 12 or 15,
        TextXAlignment = Enum.TextXAlignment.Left
    })

    local function smallText(text, y, size)
        return new("TextLabel", {
            Parent = content,
            BackgroundTransparency = 1,
            Position = UDim2.new(0, pad, 0, y),
            Size = UDim2.new(1, -pad * 2, 0, 14),
            Font = FONT_BOLD,
            Text = text,
            TextColor3 = Theme.Placeholder,
            TextSize = size,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTransparency = 1
        })
    end

    local keyCaption = smallText("LICENSE KEY", yKey - (isMobile and 15 or 19), isMobile and 10 or 12)
    local footerLabel = smallText("Your key is saved after the first check", isMobile and 226 or 318, isMobile and 10 or 12)
    footerLabel.Font = FONT

    local function buildInput(placeholder, yPos, isPassword)
        local container = new("Frame", {
            Parent = content,
            BackgroundColor3 = Theme.Input,
            Position = UDim2.new(0, pad, 0, yPos),
            Size = UDim2.new(1, -pad * 2, 0, btnHeight),
            BorderSizePixel = 0,
            BackgroundTransparency = 1
        }, {
            new("UICorner", { CornerRadius = RADIUS }),
            new("UIStroke", { Color = Theme.ElementBorder, Thickness = 1, Transparency = 1 })
        })

        local input = new("TextBox", {
            Parent = container,
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 12, 0, 0),
            Size = UDim2.new(1, isPassword and -54 or -24, 1, 0),
            Font = FONT,
            Text = "",
            PlaceholderText = placeholder,
            PlaceholderColor3 = Theme.Placeholder,
            TextColor3 = Theme.Text,
            TextSize = isMobile and 11 or 13,
            TextXAlignment = Enum.TextXAlignment.Left,
            ClearTextOnFocus = false
        })

        local mask
        if isPassword then
            mask = new("TextLabel", {
                Parent = container,
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 12, 0, 0),
                Size = UDim2.new(1, -54, 1, 0),
                Font = FONT_BOLD,
                Text = "",
                TextColor3 = Theme.Text,
                TextSize = isMobile and 12 or 14,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 2
            })
            input.TextTransparency = 1
            input:GetPropertyChangedSignal("Text"):Connect(function()
                mask.Text = string.rep("\226\128\162", #input.Text)
            end)
        end

        input.Focused:Connect(function()
            tween(container, { BackgroundColor3 = Theme.InputFocus }, 0.25, Enum.EasingStyle.Exponential)
        end)
        input.FocusLost:Connect(function()
            tween(container, { BackgroundColor3 = Theme.Input }, 0.35, Enum.EasingStyle.Exponential)
        end)

        return input, container, mask
    end

    local keyInput, keyInputContainer, keyMask = buildInput("Enter your key", yKey, true)

    local function showKey(visible)
        keyInput.TextTransparency = visible and 0 or 1
        if keyMask then keyMask.TextTransparency = visible and 1 or 0 end
    end

    local EYE_CLOSED = "rbxassetid://83952363468155"
    local EYE_OPEN = "rbxassetid://111787823887334"

    local eyeBtn = new("ImageButton", {
        Parent = keyInputContainer,
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -36, 0.5, 0),
        Size = UDim2.new(0, 20, 0, 20),
        AnchorPoint = Vector2.new(0, 0.5),
        Image = EYE_CLOSED,
        ImageColor3 = Theme.Accent,
        ImageTransparency = 1,
        ScaleType = Enum.ScaleType.Fit,
        AutoButtonColor = false,
        ZIndex = 3
    })

    eyeBtn.MouseEnter:Connect(function()
        tween(eyeBtn, { ImageColor3 = Theme.AccentGlow }, 0.2, Enum.EasingStyle.Exponential)
    end)
    eyeBtn.MouseLeave:Connect(function()
        tween(eyeBtn, { ImageColor3 = Theme.Accent }, 0.2, Enum.EasingStyle.Exponential)
    end)

    local keyVisible = false
    eyeBtn.MouseButton1Click:Connect(function()
        keyVisible = not keyVisible
        showKey(keyVisible)
        eyeBtn.Image = keyVisible and EYE_OPEN or EYE_CLOSED
    end)

    local function buildButton(text, yPos, isPrimary, side)
        local pos = UDim2.new(0, pad, 0, yPos)
        local size = UDim2.new(1, -pad * 2, 0, btnHeight)
        if side == "left" then
            size = UDim2.new(0.5, -pad - 5, 0, btnHeight)
        elseif side == "right" then
            pos = UDim2.new(0.5, 5, 0, yPos)
            size = UDim2.new(0.5, -pad - 5, 0, btnHeight)
        end
        local btn = new("TextButton", {
            Parent = content,
            BackgroundColor3 = isPrimary and Theme.Accent or Theme.Input,
            Position = pos,
            Size = size,
            AutoButtonColor = false,
            Text = text,
            Font = FONT_BOLD,
            TextColor3 = Theme.Text,
            TextSize = isMobile and 12 or 15,
            BackgroundTransparency = 1,
            TextTransparency = 1,
            ClipsDescendants = true
        }, {
            new("UICorner", { CornerRadius = RADIUS }),
            (not isPrimary) and new("UIStroke", { Color = Theme.ElementBorder, Thickness = 1, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }) or nil
        })

        btn.MouseEnter:Connect(function()
            if isPrimary then
                tween(btn, { BackgroundTransparency = 0.15 }, 0.2, Enum.EasingStyle.Exponential)
            else
                tween(btn, { BackgroundColor3 = Theme.InputFocus }, 0.2, Enum.EasingStyle.Exponential)
            end
        end)
        btn.MouseLeave:Connect(function()
            if isPrimary then
                tween(btn, { BackgroundTransparency = 0 }, 0.25, Enum.EasingStyle.Exponential)
            else
                tween(btn, { BackgroundColor3 = Theme.Input }, 0.25, Enum.EasingStyle.Exponential)
            end
        end)

        return btn
    end

    local loginBtn = buildButton("Check Key", yLogin, true)
    local getKeyBtn = buildButton("Get Key", yRow, false, "left")
    local closeBtn = buildButton("Close", yRow, false, "right")

    local scanBar = new("Frame", {
        Name = "ScanBar",
        Parent = loginBtn,
        BackgroundColor3 = Theme.AccentGlow,
        BackgroundTransparency = 1,
        Position = UDim2.new(-0.3, 0, 0, 0),
        Size = UDim2.new(0.3, 0, 1, 0),
        BorderSizePixel = 0,
        ZIndex = 2
    }, {
        new("UICorner", { CornerRadius = RADIUS })
    })

    local function getExecutor()
        if typeof(identifyexecutor) == "function" then
            local ok, name = pcall(identifyexecutor)
            if ok and name then
                local clean = tostring(name):gsub("%s*[vV]?%d[%w%.%-]*$", "")
                if clean ~= "" then return clean end
            end
        end
        return "Unknown"
    end

    local sideInfo = new("CanvasGroup", {
        Parent = sidebar,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        GroupTransparency = 1
    })

    local function sideText(text, y, height, font, size, color)
        return new("TextLabel", {
            Parent = sideInfo,
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 8, 0, y),
            Size = UDim2.new(1, -16, 0, height),
            Font = font,
            Text = text,
            TextColor3 = color,
            TextSize = size,
            TextTruncate = Enum.TextTruncate.AtEnd
        })
    end

    sideText(me.DisplayName, isMobile and 52 or 90, isMobile and 15 or 20, FONT_BOLD, isMobile and 13 or 17, Theme.Text)
    sideText("@" .. me.Name, isMobile and 67 or 110, isMobile and 12 or 16, FONT, isMobile and 10 or 13, Theme.Placeholder)

    local rowHeight = isMobile and 20 or 28
    local infoCard = new("Frame", {
        Parent = sideInfo,
        BackgroundColor3 = Theme.Input,
        Position = UDim2.new(0, isMobile and 8 or 12, 0, isMobile and 88 or 140),
        Size = UDim2.new(1, isMobile and -16 or -24, 0, rowHeight * 3),
        BorderSizePixel = 0
    }, {
        new("UICorner", { CornerRadius = RADIUS }),
        new("UIStroke", { Color = Theme.ElementBorder, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
    })

    local function infoRow(index, name, value)
        local row = new("Frame", {
            Parent = infoCard,
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 0, 0, (index - 1) * rowHeight),
            Size = UDim2.new(1, 0, 0, rowHeight)
        })
        new("TextLabel", {
            Parent = row,
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 8, 0, 0),
            Size = UDim2.new(0.5, -8, 1, 0),
            Font = FONT_TITLE,
            Text = name,
            TextColor3 = Theme.Muted,
            TextSize = isMobile and 12 or 16,
            TextXAlignment = Enum.TextXAlignment.Left
        })
        return new("TextLabel", {
            Parent = row,
            BackgroundTransparency = 1,
            Position = UDim2.new(0.4, 0, 0, 0),
            Size = UDim2.new(0.6, -8, 1, 0),
            Font = FONT_BOLD,
            Text = value,
            TextColor3 = Theme.AccentGlow,
            TextSize = isMobile and 10 or 13,
            TextXAlignment = Enum.TextXAlignment.Right,
            TextTruncate = Enum.TextTruncate.AtEnd
        })
    end

    infoRow(1, "Executor", getExecutor())
    local keyTimeLabel = infoRow(2, "Time Left", "--")
    infoRow(3, "Game", gameName)

    local function setTimeLeft(value)
        keyTimeLabel.Text = value
    end

    local function formatLeft(sec)
        if sec <= 0 then return "Expired" end
        local d = math.floor(sec / 86400)
        local h = math.floor(sec % 86400 / 3600)
        local m = math.floor(sec % 3600 / 60)
        if d > 0 then return d .. "d " .. h .. "h" end
        if h > 0 then return h .. "h " .. m .. "m" end
        return math.max(1, m) .. "m"
    end

    local function setKeyTime(status)
        local data = type(status) == "table" and status.data
        local expire = type(data) == "table" and tonumber(data.auth_expire)
        if not expire then
            setTimeLeft("--")
        elseif expire <= 0 then
            setTimeLeft("Lifetime")
        else
            setTimeLeft(formatLeft(expire - os.time()))
        end
    end

    local StatusMessages = {
        KEY_VALID = "Key validated! Loading...",
        KEY_EXPIRED = "Your key is expired, get a new one",
        KEY_INVALID = "Invalid key",
        UNKNOWN_ERROR = "Unknown error, try again"
    }

    local halloweenDecor = new("Frame", {
        Name = "HalloweenDecor",
        Parent = mainFrame,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Visible = false
    })

    local function decorLine(ax, ay, x1, y1, x2, y2, transparency)
        local dx, dy = x2 - x1, y2 - y1
        return new("Frame", {
            Parent = halloweenDecor,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(ax, (x1 + x2) / 2, ay, (y1 + y2) / 2),
            Size = UDim2.new(0, math.sqrt(dx * dx + dy * dy), 0, 1),
            Rotation = math.deg(math.atan2(dy, dx)),
            BackgroundColor3 = Theme.Web,
            BackgroundTransparency = transparency or 0.72,
            BorderSizePixel = 0
        })
    end

    local function cobweb(ax, ay, sx, sy, radius)
        local spokes = {}
        for i = 0, 4 do
            local a = math.rad(6 + i * 19.5)
            local ux, uy = math.cos(a) * sx, math.sin(a) * sy
            decorLine(ax, ay, 0, 0, ux * radius, uy * radius)
            spokes[i] = { ux, uy }
        end
        for _, f in ipairs({ 0.35, 0.6, 0.85 }) do
            local r = radius * f
            for i = 0, 3 do
                local p, q = spokes[i], spokes[i + 1]
                decorLine(ax, ay, p[1] * r, p[2] * r, q[1] * r, q[2] * r, 0.78)
            end
        end
    end

    cobweb(1, 0, -1, 1, isMobile and 45 or 70)

    local function swing(pivot, angle, period)
        pivot.Rotation = -angle
        TweenService:Create(pivot, TweenInfo.new(period, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Rotation = angle }):Play()
    end

    do
        local len = isMobile and 30 or 46
        local pivot = new("Frame", {
            Parent = halloweenDecor,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(1, isMobile and -26 or -40, 0, isMobile and 14 or 22),
            Size = UDim2.new(0, 30, 0, len * 2)
        })
        new("Frame", {
            Parent = pivot,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(0, 1, 0, len),
            BackgroundColor3 = Theme.Web,
            BackgroundTransparency = 0.35,
            BorderSizePixel = 0
        })
        local body = new("Frame", {
            Parent = pivot,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, len + 4),
            Size = UDim2.new(0, 12, 0, 14),
            BackgroundColor3 = Theme.Spider,
            BorderSizePixel = 0
        }, {
            new("UICorner", { CornerRadius = UDim.new(1, 0) })
        })
        new("Frame", {
            Parent = pivot,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, len - 3),
            Size = UDim2.new(0, 8, 0, 8),
            BackgroundColor3 = Theme.Spider,
            BorderSizePixel = 0
        }, {
            new("UICorner", { CornerRadius = UDim.new(1, 0) }),
            new("Frame", { Position = UDim2.new(0.5, -3, 0, 4), Size = UDim2.new(0, 2, 0, 2), BackgroundColor3 = Theme.AccentGlow, BorderSizePixel = 0 }),
            new("Frame", { Position = UDim2.new(0.5, 1, 0, 4), Size = UDim2.new(0, 2, 0, 2), BackgroundColor3 = Theme.AccentGlow, BorderSizePixel = 0 })
        })
        for _, side in ipairs({ -1, 1 }) do
            for i = 1, 3 do
                new("Frame", {
                    Parent = body,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, side * 8, 0, 2 + i * 3),
                    Size = UDim2.new(0, 10, 0, 1),
                    Rotation = side * (i - 2) * 28,
                    BackgroundColor3 = Theme.Spider,
                    BorderSizePixel = 0
                })
            end
        end
        swing(pivot, 9, 2.2)
    end

    local done, accepted = false, false
    local authInProgress = false

    getKeyBtn.MouseButton1Click:Connect(function()
        if type(setclipboard) == "function" then pcall(setclipboard, KEY_WEBSITE) end
        pcall(function() game:GetService("GuiService"):OpenBrowserWindow(KEY_WEBSITE) end)
        notify("Key System", "Key link copied. Paste it in your browser", 5)
    end)

    closeBtn.MouseButton1Click:Connect(function()
        done = true
    end)

    local function finishSuccess()
        if scanBar and scanBar.Parent then
            tween(scanBar, { Size = UDim2.new(1, 0, 1, 0), Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 0.7 }, 0.3, Enum.EasingStyle.Exponential)
            task.wait(0.2)
            tween(scanBar, { BackgroundTransparency = 1 }, 0.3, Enum.EasingStyle.Exponential)
        end

        local stroke = mainFrame:FindFirstChild("UIStroke")

        task.wait(0.4)

        for _, child in pairs(mainFrame:GetDescendants()) do
            pcall(function()
                if child:IsA("TextLabel") or child:IsA("TextButton") or child:IsA("TextBox") then
                    tween(child, { TextTransparency = 1 }, 0.35, Enum.EasingStyle.Exponential)
                end
                if child:IsA("ImageLabel") then
                    tween(child, { ImageTransparency = 1 }, 0.35, Enum.EasingStyle.Exponential)
                end
                if child:IsA("Frame") or child:IsA("TextButton") then
                    tween(child, { BackgroundTransparency = 1 }, 0.35, Enum.EasingStyle.Exponential)
                end
                if child:IsA("UIStroke") then
                    tween(child, { Transparency = 1 }, 0.35, Enum.EasingStyle.Exponential)
                end
            end)
        end

        task.wait(0.2)

        tween(mainFrame, { Size = SUCCESS_SIZE, BackgroundTransparency = 1 }, 0.5, Enum.EasingStyle.Exponential)
        tween(shadow, { BackgroundTransparency = 1 }, 0.4, Enum.EasingStyle.Exponential)
        if stroke then
            tween(stroke, { Transparency = 1 }, 0.4, Enum.EasingStyle.Exponential)
        end

        task.wait(0.55)
        accepted = true
        done = true
    end

    local function checkKey(key, isAuto)
        if authInProgress then return end
        if not key or key == "" then
            notify("Warning", "Key is required", 2)
            return
        end
        authInProgress = true

        loginBtn.Text = "Authenticating..."

        local scanActive = true
        task.spawn(function()
            scanBar.BackgroundTransparency = 0.82
            while scanActive do
                if scanBar and scanBar.Parent then
                    scanBar.Position = UDim2.new(-0.3, 0, 0, 0)
                    local info = TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
                    local sweep = TweenService:Create(scanBar, info, { Position = UDim2.new(1, 0, 0, 0) })
                    sweep:Play()
                    sweep.Completed:Wait()
                    task.wait(0.15)
                else
                    break
                end
            end
            if scanBar and scanBar.Parent then
                scanBar.BackgroundTransparency = 1
            end
        end)

        task.spawn(function()
            local status = checkKeyOnWebsite(key)
            scanActive = false

            if not status then
                loginBtn.Text = "Check Key"
                if scanBar and scanBar.Parent then scanBar.BackgroundTransparency = 1 end
                tween(loginBtn, { BackgroundTransparency = 0, BackgroundColor3 = Theme.Accent }, 0.2)
                notify("Connection Error", "Could not reach the key server. Try again.", 4)
                authInProgress = false
                return
            end

            if status.code == "KEY_VALID" then
                saveKey(key)
                setKeyTime(status)
                notify("Success", StatusMessages.KEY_VALID, 3)
                finishSuccess()
            else
                loginBtn.Text = "Check Key"
                if scanBar and scanBar.Parent then scanBar.BackgroundTransparency = 1 end
                tween(loginBtn, { BackgroundTransparency = 0, BackgroundColor3 = Theme.Accent }, 0.2)

                local code = status.code
                local expired = code == "KEY_EXPIRED"
                if expired then setTimeLeft("Expired") end
                if isAuto or expired then deleteSavedKey() end
                notify(isAuto and "Saved Key" or "Auth Error", StatusMessages[code] or StatusMessages.UNKNOWN_ERROR, 4)
                authInProgress = false
            end
        end)
    end

    loginBtn.MouseButton1Click:Connect(function()
        local key = keyInput.Text:gsub("%s+", "")
        checkKey(key, false)
    end)

    local function makeDraggable(frame)
        local dragging, dragInput, dragStart, startPos
        frame.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                dragStart = input.Position
                startPos = frame.Position
                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        dragging = false
                    end
                end)
            end
        end)
        frame.InputChanged:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                dragInput = input
            end
        end)
        UserInputService.InputChanged:Connect(function(input)
            if input == dragInput and dragging then
                local delta = input.Position - dragStart
                local x = startPos.X.Offset + delta.X
                local y = startPos.Y.Offset + delta.Y
                tween(frame, { Position = UDim2.new(startPos.X.Scale, x, startPos.Y.Scale, y) }, 0.06, Enum.EasingStyle.Sine)
                tween(shadow, { Position = UDim2.new(startPos.X.Scale, x, startPos.Y.Scale, y + 6) }, 0.08, Enum.EasingStyle.Sine)
            end
        end)
    end

    makeDraggable(mainFrame)

    task.delay(0.7, function()
        local saved = loadSavedKey()
        if not saved then
            setTimeLeft("None")
            return
        end
        local status = checkKeyOnWebsite(saved)
        if not status then return end
        if status.code == "KEY_VALID" then
            setKeyTime(status)
        elseif status.code == "KEY_EXPIRED" then
            setTimeLeft("Expired")
        else
            setTimeLeft("None")
        end
    end)

    task.spawn(function()
        tween(shadow, { BackgroundTransparency = 0.5, Position = UDim2.new(0.5, 0, 0.5, 6), Size = MAIN_SIZE }, 0.6, Enum.EasingStyle.Exponential)

        tween(mainFrame, { BackgroundTransparency = 0, Position = UDim2.new(0.5, 0, 0.5, 0) }, 0.5, Enum.EasingStyle.Exponential)
        local mainStroke = mainFrame:FindFirstChild("UIStroke")
        if mainStroke then
            tween(mainStroke, { Transparency = 0 }, 0.5, Enum.EasingStyle.Exponential)
        end
        tween(mainFrame, { Size = MAIN_SIZE }, 0.8, Enum.EasingStyle.Back)

        task.wait(0.25)

        tween(sidebar, { BackgroundTransparency = 0 }, 0.45, Enum.EasingStyle.Exponential)
        local divider = sidebar:FindFirstChild("Divider")
        if divider then tween(divider, { BackgroundTransparency = 0 }, 0.5, Enum.EasingStyle.Exponential) end
        local filler = sidebar:FindFirstChild("Filler")
        if filler then tween(filler, { BackgroundTransparency = 0 }, 0.45, Enum.EasingStyle.Exponential) end

        task.wait(0.12)

        local avatar = avatarContainer:FindFirstChild("Avatar")
        if avatar then
            tween(avatar, { ImageTransparency = 0 }, 0.45, Enum.EasingStyle.Exponential)
            local avatarStroke = avatar:FindFirstChild("UIStroke")
            if avatarStroke then
                tween(avatarStroke, { Transparency = 0 }, 0.45, Enum.EasingStyle.Exponential)
            end
        end

        task.wait(0.06)

        tween(sideInfo, { GroupTransparency = 0 }, 0.45, Enum.EasingStyle.Exponential)
        halloweenDecor.Visible = true

        task.wait(0.18)

        typeText(titleLabel, "The Hollow", 0.045)

        task.wait(0.08)

        typeText(welcomeLabel, "Enter your key to continue", 0.022)

        task.wait(0.12)

        tween(keyCaption, { TextTransparency = 0 }, 0.35, Enum.EasingStyle.Exponential)
        tween(keyInputContainer, { BackgroundTransparency = 0 }, 0.35, Enum.EasingStyle.Exponential)
        local keyStroke = keyInputContainer:FindFirstChild("UIStroke")
        if keyStroke then tween(keyStroke, { Transparency = 0 }, 0.35, Enum.EasingStyle.Exponential) end
        tween(eyeBtn, { ImageTransparency = 0 }, 0.35, Enum.EasingStyle.Exponential)

        task.wait(0.12)

        tween(loginBtn, { BackgroundTransparency = 0, TextTransparency = 0 }, 0.35, Enum.EasingStyle.Exponential)

        task.spawn(function()
            task.wait(0.2)
            local saved = loadSavedKey()
            if saved and saved ~= "" then
                keyInput.Text = saved
                notify("Auto Login", "Checking saved key...", 2)
                checkKey(saved, true)
            end
        end)

        task.wait(0.1)

        tween(getKeyBtn, { BackgroundTransparency = 0, TextTransparency = 0 }, 0.35, Enum.EasingStyle.Exponential)
        local getKeyStroke = getKeyBtn:FindFirstChild("UIStroke")
        if getKeyStroke then tween(getKeyStroke, { Transparency = 0 }, 0.35, Enum.EasingStyle.Exponential) end
        tween(closeBtn, { BackgroundTransparency = 0, TextTransparency = 0 }, 0.35, Enum.EasingStyle.Exponential)
        local closeStroke = closeBtn:FindFirstChild("UIStroke")
        if closeStroke then tween(closeStroke, { Transparency = 0 }, 0.35, Enum.EasingStyle.Exponential) end

        task.wait(0.1)
        tween(footerLabel, { TextTransparency = 0 }, 0.35, Enum.EasingStyle.Exponential)
    end)

    while not done do task.wait(0.1) end
    screenGui:Destroy()
    return accepted
end)() then return end
-- ===== END KEY SYSTEM =====
end

-- ===== THE HOLLOW LOADER: Throw For Animals =====
do
    local ORIGINAL_URL = "https://raw.githubusercontent.com/Dr6seven/throwforanimals/refs/heads/main/script.lua"
    local MY_BASE = "https://raw.githubusercontent.com/df458020-afk/HOLLOW/main/"
    local MY_FILE = "THE_HOLLOW_TFA.lua"

    local ok, src = pcall(function() return game:HttpGet(ORIGINAL_URL) end)
    if not ok or type(src) ~= "string" or #src < 2000 then
        warn("[THE HOLLOW] could not download the script")
        return
    end

    local function esc(s) return (s:gsub("%p", "%%%0")) end
    local function rep(old, new)
        src = src:gsub(esc(old), (new:gsub("%%", "%%%%")))
    end

    -- colors: black / red theme
    rep("Color3.fromRGB(18, 18, 22)", "Color3.fromRGB(10, 2, 3)")
    rep("Color3.fromRGB(26, 26, 32)", "Color3.fromRGB(22, 4, 6)")
    rep("Color3.fromRGB(34, 34, 42)", "Color3.fromRGB(34, 8, 10)")
    rep("Color3.fromRGB(70, 70, 82)", "Color3.fromRGB(84, 36, 40)")
    rep("Color3.fromRGB(60, 190, 100)", "Color3.fromRGB(220, 20, 20)")
    rep("Color3.fromRGB(150, 55, 55)", "Color3.fromRGB(190, 25, 25)")
    rep("Color3.fromRGB(150, 150, 160)", "Color3.fromRGB(196, 140, 146)")
    rep("Color3.fromRGB(90, 200, 120)", "Color3.fromRGB(255, 95, 95)")
    rep("Color3.fromRGB(60, 60, 72)", "Color3.fromRGB(120, 0, 0)")
    rep("Color3.fromRGB(220, 130, 30)", "Color3.fromRGB(220, 20, 20)")
    rep("Color3.fromRGB(70, 70, 85)", "Color3.fromRGB(120, 0, 0)")
    rep("Color3.fromRGB(40, 66, 52)", "Color3.fromRGB(74, 12, 16)")
    rep("Color3.fromRGB(120, 120, 130)", "Color3.fromRGB(150, 22, 28)")

    -- name
    rep("Throw For Animals V3", "THE HOLLOW")
    rep("TFA V3", "THE HOLLOW")
    rep('miniLetter.Text = "T"', 'miniLetter.Text = "H"')
    rep('local ICON_URL = "https://raw.githubusercontent.com/Dr6seven/throwforanimals/refs/heads/main/icon/icon.png"', 'local ICON_URL = ""')

    -- after a server hop the script must load through this loader again (with the key window)
    rep('local SCRIPT_BASE = "https://raw.githubusercontent.com/Dr6seven/throwforanimals/refs/heads/main/"', 'local SCRIPT_BASE = "' .. MY_BASE .. '"')
    rep('local SCRIPT_FILES = { "script.lua", "throw-2.lua", "throw.lua" }', 'local SCRIPT_FILES = { "' .. MY_FILE .. '" }')

    -- remove scriptblox stats call and the Discord block
    rep('"https://scriptblox.com/ingest/clientv2.lua"', '""')
    rep('groupTitle(p, "Discord")', 'groupTitle(p, " ")')
    rep('local sD = section(p, "discord group komunitas")',
        'local sD = section(p, "discord group komunitas"); sD.Size = UDim2.new(0, 0, 0, 0); sD.AutomaticSize = Enum.AutomaticSize.None; sD.ClipsDescendants = true')

    local fn, err = loadstring(src)
    if not fn then
        warn("[THE HOLLOW] load error: " .. tostring(err))
        return
    end
    fn()
end
