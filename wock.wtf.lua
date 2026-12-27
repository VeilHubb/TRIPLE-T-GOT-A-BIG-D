local players = game:GetService("Players")
local guiService = game:GetService("GuiService")
local userInputService = game:GetService("UserInputService")
local runService = game:GetService("RunService")
local teleportService = game:GetService("TeleportService")
local rayfield = loadstring(game:HttpGet("https://raw.githubusercontent.com/SiriusSoftwareLtd/Rayfield/main/source.lua"))()

local wockWtfWindow = rayfield:CreateWindow({
  Name = "TRIPLE T GOT A BIG D",
  Icon = "code-xml",
  LoadingTitle = "WOCK CRACKED",
  LoadingSubtitle = "By Tung Tung Tung Sahur",
  Theme = "Amethyst",
  ConfigurationSaving = { Enabled = false, FolderName = nil, FileName = "TRIPLE T GOT A BIG D" },
  Discord = { Enabled = false, Invite = "dmHYZfMXZR", RememberJoins = true },
  KeySystem = true,
  KeySettings = {
    Title = "Developers: Tung Tung Tung Sahur , Strawberry Elephant , Headless Horseman",
    Subtitle = "Key System",
    Note = "Subscribe to Triple T On YouTube, Join the Discord server",
    FileName = "Key",
    SaveKey = false,
    GrabKeyFromSite = true,
    Key = {
      "wock.", "21tug1-u94l0k-gtbd2j-1vu1va-jm627b-0rrugq-ghwaet", "25adi-1edd56q-11dd1ad-234",
      "aid3to-vc2mic-mut5qs-7zdsac-73i04z-zh6bfz-2314sd", "dazzownzu", "26dade-4d23214d-14678",
    },
  },
})

rayfield:Notify({
  Title = "Executed TRIPLE T GOT A BIG D",
  Content = "South Bronx The Trenches",
  Duration = 4.5,
  Image = "replace-all",
})

local discordTab = wockWtfWindow:CreateTab("Discord", "bell")
discordTab:CreateSection("Join My Discord!")

discordTab:CreateButton({
  Name = "https://discord.gg/dmHYZfMXZR",
  Callback = function(value) end,
})

local aimbotTab = wockWtfWindow:CreateTab("Aimbot", "crosshair")
aimbotTab:CreateSection("Aimbot")

aimbotTab:CreateInput({
  Name = "AimLock Key",
  PlaceholderText = "Enter Key Of choice",
  RemoveTextAfterFocusLost = false,
  Callback = function(value)
    AimLockKey = value:lower()

    rayfield:Notify({
      Title = "Key Updated",
      Content = "Aimlock key updated to: " .. AimLockKey,
      Duration = 3,
    })
  end,
})

aimbotTab:CreateInput({
  Name = "AimLock Prediction",
  PlaceholderText = "Enter Prediction (0.1 - 1)",
  RemoveTextAfterFocusLost = false,
  Callback = function(value)
    local v1 = tonumber(value)

    if v1 then
      PredictionFactor = v1

      rayfield:Notify({
        Title = "Prediction Updated",
        Content = "Prediction factor set to: " .. tostring(PredictionFactor),
        Duration = 3,
      })
    else
      rayfield:Notify({
        Title = "Invalid Input",
        Content = "Please enter a valid number for prediction.",
        Duration = 3,
      })
    end
  end,
})

aimbotTab:CreateButton({
  Name = "Activate AimLock",
  Callback = function()
    local localPlayer = players.LocalPlayer
    local v1 = false

    local function f1()
      local huge = math.huge

      local vector = Vector2.new(
        guiService:GetScreenResolution().X / 2, guiService:GetScreenResolution().Y / 2
      )

      local head

      for _, player in ipairs(players:GetPlayers()) do
        if player ~= localPlayer then
          local character = player.Character

          if character and character:FindFirstChild("Head") and character.Humanoid.Health > 0 then
            local v2, v3 = workspace.CurrentCamera:WorldToViewportPoint(character.Head.Position)

            if v3 then
              local magnitude = (vector - Vector2.new(v2.X, v2.Y)).Magnitude

              if magnitude < huge then
                head = character.Head
                huge = magnitude
              end
            end
          end
        end
      end

      return head
    end

    local function f2(p1)
      if p1 and p1.Velocity then
        return p1.Position + p1.Velocity * PredictionFactor
      end

      return p1.Position
    end

    local heartbeat = runService.Heartbeat
    local v2

    heartbeat:Connect(function()
      if v1 and v2 then
        local v3 = f2(v2)
        workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.p, v3)
      end
    end)

    localPlayer:GetMouse().KeyDown:Connect(function(p1)
      if p1 == AimLockKey then
        v1 = not v1

        if v1 then
          v2 = f1()
        else
          v2 = nil
        end
      end
    end)
  end,
})

local silentAimTab = wockWtfWindow:CreateTab("Silent Aim", "circle-plus")
silentAimTab:CreateSection("Silent Aim")
silentAimTab:CreateButton({ Name = "Silent Aim", Callback = function() end })

local color = Color3.fromRGB(255, 255, 255)
local showUsernames = false

local espTab = wockWtfWindow:CreateTab("ESP", "user")
espTab:CreateSection("ESP")

espTab:CreateColorPicker({
  Name = "ESP Color",
  Color = Color3.fromRGB(255, 0, 0),
  Flag = "ESPColor",
  Callback = function(value) color = value end,
})

espTab:CreateToggle({
  Name = "Show Usernames",
  CurrentValue = false,
  Flag = "NamesToggle",
  Callback = function(value) showUsernames = value end,
})

espTab:CreateButton({
  Name = " Esp",
  Callback = function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Blissful4992/ESPs/refs/heads/main/2D%20Box%20ESP/ESP%20%2B%20Health%20Bars.lua"))()
  end,
})

local miscTab = wockWtfWindow:CreateTab("Misc", "moon-star")
miscTab:CreateSection("Misc")

miscTab:CreateButton({
  Name = "Alt + Click = Delete (Dont Delete The Floor, Be Careful.)",
  Callback = function()
    local mouse = players.LocalPlayer:GetMouse()

    mouse.Button1Down:connect(function()
      if not userInputService:IsKeyDown(Enum.KeyCode.LeftAlt) then
        return
      end

      if not mouse.Target then
        return
      end

      mouse.Target:Destroy()
    end)
  end,
})

local character = game.Players.LocalPlayer.Character

local teleportationTab = wockWtfWindow:CreateTab("Teleportation", "arrow-up")
teleportationTab:CreateSection("Teleportation")

teleportationTab:CreateButton({
  Name = "Toggle Forward Teleport On, Keybind:T",
  Callback = function()
    userInputService.InputBegan:Connect(function(input, p1)
      if input.KeyCode == Enum.KeyCode.T then
        if not p1 then
          character.PrimaryPart.CFrame = character.PrimaryPart.CFrame * CFrame.new(0, 0, -5)
        end
      end
    end)
  end,
})

local function onPlayerAdded(player)
  if player == LocalPlayer then
    return
  end

  local function onCharacterAdded(character2)
    local child = character2:WaitForChild("Head", 5)

    if not child then
      return
    end

    local nameTag = child:FindFirstChild("NameTag")

    if nameTag then
      nameTag:Destroy()
    end

    local nameTag2 = Instance.new("BillboardGui")
    nameTag2.Name = "NameTag"
    nameTag2.Size = UDim2.new(0, 200, 0, 40)
    nameTag2.StudsOffset = Vector3.new(0, 2.5, 0)
    nameTag2.AlwaysOnTop = true
    nameTag2.Enabled = false
    nameTag2.Parent = child

    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = player.Name
    textLabel.TextSize = 14
    textLabel.Font = Enum.Font.SourceSansBold
    textLabel.TextColor3 = color
    textLabel.Parent = nameTag2

    task.spawn(function()
      while character2.Parent do
        nameTag2.Enabled = showUsernames
        textLabel.TextColor3 = color
        task.wait(0.1)
      end
    end)
  end

  if player.Character then
    onCharacterAdded(player.Character)
  end

  player.CharacterAdded:Connect(onCharacterAdded)
end

for _, player in ipairs(players:GetPlayers()) do
  onPlayerAdded(player)
end

players.PlayerAdded:Connect(onPlayerAdded)

local spooferTab = wockWtfWindow:CreateTab("Spoofer", "sparkles")
spooferTab:CreateSection("Fake Username / Fake Custom")

spooferTab:CreateInput({
  Name = "Username",
  PlaceholderText = "Enter",
  RemoveTextAfterFocusLost = false,
  Callback = function(value) UserName = "Text" end,
})

spooferTab:CreateInput({
  Name = "Custom",
  PlaceholderText = "Enter",
  RemoveTextAfterFocusLost = false,
  Callback = function(value) DisplayName = "Text" end,
})

local consoleTab = wockWtfWindow:CreateTab("Console", "gamepad-2")
consoleTab:CreateSection("Console Servers")

consoleTab:CreateParagraph({
  Title = "Join Console Servers (only do it in a  BASEPLATE game that allows 3rd party teleports or in the wock baseplate game. Wock baseplate game link: ",
  Content = "",
})

consoleTab:CreateLabel("https://www.roblox.com/games/105763350661876/wock-baseplate")

consoleTab:CreateButton({
  Name = "Console Servers",
  Callback = function()
    queue_on_teleport([[
    local mt = getrawmetatable(game)
    local old = mt.__namecall
    setreadonly(mt, false)

    mt.__namecall = newcclosure(function(self, ...)
        local method = getnamecallmethod()

        if method == "IsTenFootInterface" and self == game:GetService("GuiService") then
            return true
        end

        return old(self, ...)
    end)
]])

    teleportService:Teleport(10179538382, game.Players.LocalPlayer)
  end,
})
