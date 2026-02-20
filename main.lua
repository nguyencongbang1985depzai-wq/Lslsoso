local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Binsigma Super Script 1.1 | Rayfield GUI",
   LoadingTitle = "Đang tải hệ thống Binsigma v1.1...",
   LoadingSubtitle = "by Binsigma Team",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "BinsigmaConfig",
      FileName = "BinsigmaMain"
   },
   KeySystem = true, 
   KeySettings = {
      Title = "Hệ Thống Key",
      Subtitle = "Nhập key để sử dụng",
      Note = "Key là: ",
      FileName = "BinsigmaKey",
      SaveKey = true,
      GrabKeyFromSite = false,
      Key = {"binsigmadeptraivai"} 
   }
})

-- VARIABLES
local lp = game.Players.LocalPlayer
local mouse = lp:GetMouse()

-----------------------------------------------------------
-- TAB 1: CHỨC NĂNG CHÍNH
-----------------------------------------------------------
local MainTab = Window:CreateTab("Chức Năng Chính", 4483362458)

MainTab:CreateButton({
   Name = "Bay (Fly)",
   Callback = function()
       loadstring(game:HttpGet("https://raw.githubusercontent.com/XNEOFF/FlyGuiV3/main/FlyGuiV3.lua"))()
   end,
})

MainTab:CreateToggle({
   Name = "Noclip",
   CurrentValue = false,
   Callback = function(Value)
       _G.noclip = Value
       game:GetService("RunService").Stepped:Connect(function()
           if _G.noclip then
               for _, v in pairs(lp.Character:GetDescendants()) do
                   if v:IsA("BasePart") then v.CanCollide = false end
               end
           end
       end)
   end,
})

MainTab:CreateButton({
   Name = "Kill Aura (Phạm vi 15m)",
   Callback = function()
       _G.KillAura = true
       while _G.KillAura do
           task.wait(0.1)
           for _, v in pairs(game.Players:GetPlayers()) do
               if v ~= lp and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
                   local dist = (lp.Character.HumanoidRootPart.Position - v.Character.HumanoidRootPart.Position).magnitude
                   if dist < 15 then
                       local tool = lp.Character:FindFirstChildOfClass("Tool")
                       if tool then tool:Activate() end
                   end
               end
           end
       end
   end,
})

MainTab:CreateInput({
   Name = "Bật Nhạc (Nhập ID)",
   PlaceholderText = "Nhập ID nhạc...",
   Callback = function(Text)
       local s = Instance.new("Sound", game.Workspace)
       s.SoundId = "rbxassetid://"..Text
       s:Play()
   end,
})

MainTab:CreateInput({
   Name = "TP Đến Người Chơi",
   PlaceholderText = "Nhập tên...",
   Callback = function(Text)
       local target = game.Players:FindFirstChild(Text)
       if target then lp.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame end
   end,
})

MainTab:CreateButton({Name = "Dupe Cải Tiến", Callback = function() Rayfield:Notify({Title = "Thông báo", Content = "Đang thực hiện...", Duration = 3}) end})

MainTab:CreateButton({
   Name = "TP Tool",
   Callback = function()
       for _, v in pairs(game.Workspace:GetChildren()) do
           if v:IsA("BackpackItem") or v:IsA("Tool") then
               v.Handle.CFrame = lp.Character.HumanoidRootPart.CFrame
           end
       end
   end,
})

MainTab:CreateButton({
   Name = "Delete Part Tool (Click Part để xoá)",
   Callback = function()
       local tool = Instance.new("Tool")
       tool.RequiresHandle = false
       tool.Name = "Xóa Part"
       tool.Activated:Connect(function() if mouse.Target then mouse.Target:Destroy() end end)
       tool.Parent = lp.Backpack
   end,
})

MainTab:CreateButton({
   Name = "Bất Tử Cải Tiến Mạnh",
   Callback = function()
       lp.Character.Humanoid.MaxHealth = math.huge
       lp.Character.Humanoid.Health = math.huge
   end,
})

MainTab:CreateSlider({
   Name = "Nhảy Cao",
   Range = {50, 500},
   Increment = 10,
   CurrentValue = 50,
   Callback = function(Value) lp.Character.Humanoid.JumpPower = Value end,
})

MainTab:CreateButton({
   Name = "Bật ESP (X-Ray)",
   Callback = function()
       loadstring(game:HttpGet('https://raw.githubusercontent.com/Lucasfin000/SpaceHub/main/EspOnly'))()
   end,
})

-----------------------------------------------------------
-- TAB 2: SCRIPT 99 NIGHT
-----------------------------------------------------------
local NightTab = Window:CreateTab("99 Night", 4483362458)

NightTab:CreateButton({Name = "Voidware", Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/VW-Add/main/loader.lua", true))() end})
NightTab:CreateButton({Name = "H4x Scripts", Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/H4xScripts/Loader/refs/heads/main/loader2.lua", true))() end})
NightTab:CreateButton({Name = "Fox Scripts", Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/caomod2077/Script/refs/heads/main/FoxnameHub.lua"))() end})
NightTab:CreateButton({Name = "CPS Script", Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Rx1m/CpsHub/refs/heads/main/Hub",true))() end})
NightTab:CreateButton({Name = "The Dark Ones", Callback = function() loadstring(game:HttpGet('https://raw.githubusercontent.com/TheDarkoneMarcillisePex/Other-Scripts/refs/heads/main/99%20Nights%20In%20The%20Forest%20GUI'))() end})

-----------------------------------------------------------
-- TAB 3: THOÁT KHỎI SÓNG THẦN
-----------------------------------------------------------
local TsunamiTab = Window:CreateTab("Sóng Thần", 4483362458)
TsunamiTab:CreateButton({Name = "Rez Script", Callback = function() loadstring(game:HttpGet('https://raw.githubusercontent.com/rezhubz/rez/refs/heads/main/rez.lua'))() end})
TsunamiTab:CreateButton({Name = "Gumbana (Brainrot)", Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/gumanba/Scripts/main/EscapeTsunamiForBrainrots"))() end})

-----------------------------------------------------------
-- TAB 4: MURDER MYSTERY 2
-----------------------------------------------------------
local MM2Tab = Window:CreateTab("MM2", 4483362458)
MM2Tab:CreateButton({Name = "MM2 Keyless Main", Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Free-Keyless-Script/MurderMystery2/refs/heads/main/Main.lua"))() end})
MM2Tab:CreateButton({Name = "Elina Script", Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/NEWVERSION-latest/MURDER-MYSTERY2/refs/heads/main/WORKINGSCRIPTS"))() end})
MM2Tab:CreateButton({Name = "Ra Đồ Ngon", Callback = function() loadstring(game:HttpGet("https://pastebin.com/raw/HkEWAaTD"))() end})

-----------------------------------------------------------
-- TAB 5: BLOX FRUIT (V1.1 UPDATE)
-----------------------------------------------------------
local BloxTab = Window:CreateTab("Blox Fruit", 4483362458)

-- CÁC NÚT CŨ
BloxTab:CreateButton({Name = "Redz Hub", Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/luraobermeyer-jpg/redzhub/refs/heads/main/redzhub.lua.txt"))() end})
BloxTab:CreateButton({Name = "Gravity Script", Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Dev-GravityHub/BloxFruit/refs/heads/main/Main.lua"))() end})
BloxTab:CreateButton({
   Name = "Banana Hub",
   Callback = function()
       repeat wait() until game:IsLoaded() and game.Players.LocalPlayer
       getgenv().Key = "Nhập Key"
       loadstring(game:HttpGet("https://raw.githubusercontent.com/obiiyeuem/vthangsitink/main/BananaHub.lua"))()
   end,
})
BloxTab:CreateButton({Name = "HoHo Hub", Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/acsu123/HOHO_H/main/Loading_UI"))() end})
BloxTab:CreateButton({Name = "Thunder Z", Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/ThunderZ-HUB/HUB/main/Script"))() end})
BloxTab:CreateButton({Name = "Mukuro Hub", Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/xQuartyx/QuartyzScript/main/Loader.lua"))() end})

-- CẬP NHẬT MỚI V1.1
BloxTab:CreateSection("Cập Nhật V1.1")

BloxTab:CreateButton({
   Name = "Bear Hub Premium",
   Callback = function()
       loadstring(game:HttpGet("https://raw.githubusercontent.com/Huylovemy/Bearhud/refs/heads/main/BearHudPremium"))()
   end,
})

BloxTab:CreateButton({
   Name = "Long HiHi Script",
   Callback = function()
       loadstring(game:HttpGet("https://raw.githubusercontent.com/longhihilonghihi-hub/Devs-LongHiHiV2/refs/heads/main/MainV2.txt"))()
   end,
})

BloxTab:CreateButton({
   Name = "Teddy Hub Premium",
   Callback = function()
       repeat task.wait() until game:IsLoaded() and game:GetService("Players") and game.Players.LocalPlayer and game.Players.LocalPlayer:FindFirstChild("PlayerGui")
       loadstring(game:HttpGet("https://raw.githubusercontent.com/Teddyseetink/Haidepzai/refs/heads/main/TEDDYHUB-FREEMIUM"))()
   end,
})

BloxTab:CreateButton({
   Name = "Min Gaming",
   Callback = function()
       getgenv().Team = "Marines"
       loadstring(game:HttpGet("https://github.com/LuaCrack/Min/raw/refs/heads/main/MinVnV5"))()
   end,
})

BloxTab:CreateButton({
   Name = "NHT Script",
   Callback = function()
       getgenv().Team = "Pirates"
       loadstring(game:HttpGet("https://raw.githubusercontent.com/trongdeptraihucscript/Main/refs/heads/main/Hoangtrongdepzai.lua"))()
   end,
})

BloxTab:CreateButton({
   Name = "Zynex Hub",
   Callback = function()
       loadstring(game:HttpGet("https://raw.
          
