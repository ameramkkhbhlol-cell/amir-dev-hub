-- [[ AMIR DEV HUB 👑 | THE BEST SCRIPT"]]
-- منور/ه سكربت¯ (AMIR)

local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local lp = Players.LocalPlayer

-- 1. [نورت/ي في سكربت المطور Amir ]
if CoreGui:FindFirstChild("AmirLoader") then
    CoreGui:FindFirstChild("AmirLoader"):Destroy()
end

local LoaderGui = Instance.new("ScreenGui")
LoaderGui.Name = "AmirLoader"
LoaderGui.Parent = CoreGui
LoaderGui.IgnoreGuiInset = true

local Background = Instance.new("Frame")
Background.Size = UDim2.new(1, 0, 1, 0)
Background.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Background.BorderSizePixel = 0
Background.Parent = LoaderGui

-- Amir المطور يرحب بك في سكربته± Matrix (01010)
local function CreateMatrixColumn(xPos)
    task.spawn(function()
        while LoaderGui.Parent do
            local Label = Instance.new("TextLabel")
            Label.Size = UDim2.new(0, 20, 0, 20)
            Label.Position = UDim2.new(xPos, 0, -0.1, 0)
            Label.BackgroundTransparency = 1
            Label.TextColor3 = Color3.fromRGB(0, 255, 0)
            Label.TextTransparency = 0.6
            Label.Font = Enum.Font.Code
            Label.TextSize = 15
            Label.Text = math.random(0, 1)
            Label.Parent = Background
            local fallDuration = math.random(3, 6)
            Label:TweenPosition(UDim2.new(xPos, 0, 1.1, 0), "In", "Linear", fallDuration)
            task.delay(fallDuration, function() if Label then Label:Destroy() end end)
            task.wait(math.random(0.1, 0.4))
        end
    end)
end

for i = 0, 1, 0.04 do CreateMatrixColumn(i) end

local MainContainer = Instance.new("Frame")
MainContainer.Size = UDim2.new(0, 450, 0, 250)
MainContainer.Position = UDim2.new(0.5, -225, 0.5, -125)
MainContainer.BackgroundTransparency = 1
MainContainer.Parent = Background

local LoadingText = Instance.new("TextLabel")
LoadingText.Size = UDim2.new(1, 0, 0, 50)
LoadingText.Position = UDim2.new(0, 0, 0.2, 0)
LoadingText.Text =" شكرا لاستخدام السكربت"
LoadingText.Font = Enum.Font.GothamBold
LoadingText.TextSize = 32
LoadingText.TextColor3 = Color3.fromRGB(0, 255, 0)
LoadingText.BackgroundTransparency = 1
LoadingText.Parent = MainContainer

local BarBack = Instance.new("Frame")
BarBack.Size = UDim2.new(0.9, 0, 0, 12)
BarBack.Position = UDim2.new(0.05, 0, 0.6, 0)
BarBack.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
BarBack.BorderSizePixel = 0
BarBack.Parent = MainContainer
Instance.new("UICorner", BarBack).CornerRadius = UDim.new(1, 0)

local Glow = Instance.new("Frame")
Glow.Size = UDim2.new(0, 0, 1, 4)
Glow.Position = UDim2.new(0, 0, 0, -2)
Glow.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
Glow.BackgroundTransparency = 0.7
Glow.BorderSizePixel = 0
Glow.Parent = BarBack
Instance.new("UICorner", Glow).CornerRadius = UDim.new(1, 0)

local BarFill = Instance.new("Frame")
BarFill.Size = UDim2.new(0, 0, 1, 0)
BarFill.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
BarFill.BorderSizePixel = 0
BarFill.Parent = BarBack
Instance.new("UICorner", BarFill).CornerRadius = UDim.new(1, 0)

local PercentText = Instance.new("TextLabel")
PercentText.Size = UDim2.new(1, 0, 0, 30)
PercentText.Position = UDim2.new(0, 0, 0.75, 0)
PercentText.Text = "0%"
PercentText.Font = Enum.Font.GothamMedium
PercentText.TextSize = 22
PercentText.TextColor3 = Color3.fromRGB(255, 255, 255)
PercentText.BackgroundTransparency = 1
PercentText.Parent = MainContainer

local FinishedLoading = false

task.spawn(function()
    local progress = 0
    while progress < 100 do
        progress = progress + math.random(2, 5)
        if progress > 100 then progress = 100 end
        local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Linear)
        TweenService:Create(BarFill, tweenInfo, {Size = UDim2.new(progress/100, 0, 1, 0)}):Play()
        TweenService:Create(Glow, tweenInfo, {Size = UDim2.new(progress/100, 0, 1, 4)}):Play()
        PercentText.Text = progress .. "%"
        task.wait(math.random(0.05, 0.12))
    end
    
    LoadingText.Text = "Amir نورت/ي في سكربت المطور"
    task.wait(0.5)
    
    local tweenInfoOut = TweenInfo.new(1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    local bgTween = TweenService:Create(Background, tweenInfoOut, {BackgroundTransparency = 1})
    bgTween:Play()

    for _, v in pairs(MainContainer:GetDescendants()) do
        if v:IsA("TextLabel") then
            TweenService:Create(v, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
        elseif v:IsA("Frame") then
            TweenService:Create(v, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
        end
    end
    
    bgTween.Completed:Wait()
    LoaderGui:Destroy()
    FinishedLoading = true
end)

repeat task.wait() until FinishedLoading == true

-- 2. [ . ]
local RE = ReplicatedStorage:WaitForChild("RE", 5)
local Remotes = ReplicatedStorage:WaitForChild("Remotes", 5)

local function WearItem(id)
    pcall(function() Remotes.Wear:InvokeServer(tonumber(id)) end)
end

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Amir سكربت المطور",
   LoadingTitle = "Amir سكربت المطور",
   LoadingSubtitle = "By Amir",
   ConfigurationSaving = { Enabled = true, FolderName = "SpookiFresh" }
})

-- المطور Amir
task.spawn(function()
    pcall(function()
        if RE then
            local NameText = RE:WaitForChild("1RPNam1eTex1t", 5)
            local NameColor = RE:WaitForChild("1RPNam1eColo1r", 5)
            NameText:FireServer("RolePlayName", " AMIR DEV HUB تم تفعيل السكربت")
            NameText:FireServer("RolePlayBio", "Amir نورت/ي السكربت المطور ")
            local hue = 0
            while true do
                hue = (hue + 0.01) % 1
                local color = Color3.fromHSV(hue, 1, 1)
                NameColor:FireServer("PickingRPNameColor", color)
                NameColor:FireServer("PickingRPBioColor", color)
                task.wait(0.05)
            end
        end
    end)
end)

-- [ . ]

-- 1.Amir سكربت المطور 
local HeadsTab = Window:CreateTab("الرؤوس", 4483362458)
HeadsTab:CreateSection("يتم اظافه اكثر في تحديثات القادمه")
HeadsTab:CreateButton({Name="راس روبوت", Callback=function() WearItem(3210773801) end}) 
HeadsTab:CreateButton({Name="(Headless) راس مخفي", Callback=function() WearItem(134082579) end})

-- 2. ³
local ClothingTab = Window:CreateTab(" سكنات", 4483362458)

ClothingTab:CreateSection("تطقيمات")
ClothingTab:CreateButton({Name="لفاف اسود", Callback=function() WearItem(9239689111) end})
ClothingTab:CreateButton({Name="سوتر اسود", Callback=function() WearItem(89892588488089) end})
ClothingTab:CreateButton({Name="تيشيرت وردي", Callback=function() WearItem(99429391843259) end})
ClothingTab:CreateButton({Name="قفازات سوداء 1", Callback=function() WearItem(10789914680) end})
ClothingTab:CreateButton({Name="قفازات سوداء 2", Callback=function() WearItem(11363898043) end})
ClothingTab:CreateButton({Name="3 قفازات سوداء",Callback=function() WearItem(10791180072) end})
ClothingTab:CreateButton({Name="قفازات بيضاء", Callback=function() WearItem(10871965173) end})
ClothingTab:CreateButton({Name="قفازات ورديه", Callback=function() WearItem(10789939838) end})
ClothingTab:CreateButton({Name="قفازات حمراء", Callback=function() WearItem(12379676852) end})
ClothingTab:CreateButton({Name="يتم استبداله", Callback=function() WearItem(12825022709) end})

ClothingTab:CreateSection("الاحذيه")
ClothingTab:CreateButton({Name=" حذاء وردي وابيش الشيطان", Callback=function() WearItem(14388006902) end})
ClothingTab:CreateButton({Name="حذاء احمر واسود الشيطان", Callback=function() WearItem(14388019333) end})
ClothingTab:CreateButton({Name="حذاء ابيض واسود الشيطان", Callback=function() WearItem(14387999337) end})
ClothingTab:CreateButton({Name="حذاء اسود الشيطان", Callback=function() WearItem(14388004031) end})
ClothingTab:CreateButton({Name="حذاء اسود بس (", Callback=function() WearItem(11433864064) end})
ClothingTab:CreateButton({Name="حذاء اسود(", Callback=function() WearItem(11111279400) end})
ClothingTab:CreateButton({Name=" حذاء ابيض واحمر ", Callback=function() WearItem(11708887517) end})

ClothingTab:CreateSection("الورود")
ClothingTab:CreateButton({Name="ورده سوداء", Callback=function() WearItem(12465465333) end})
ClothingTab:CreateButton({Name="ورده بيضاء", Callback=function() WearItem(12465472210) end})
ClothingTab:CreateButton({Name="ورده حمراء", Callback=function() WearItem(12465376206) end})

ClothingTab:CreateSection("الاشواك")
ClothingTab:CreateButton({Name="اشواك جسم لون اسود1", Callback=function() WearItem(13463287248) end})
ClothingTab:CreateButton({Name="اشواك جسم لون اسود 2", Callback=function() WearItem(3463272877) end})
ClothingTab:CreateButton({Name="اشواك جسم لون ابيض 4", Callback=function() WearItem(13463355223) end})

ClothingTab:CreateSection("سكنات دببه")
ClothingTab:CreateButton({Name="دبس اسود  1", Callback=function() WearItem(84110484978046) end})
ClothingTab:CreateButton({Name="دب ابيض 2", Callback=function() WearItem(75698084918608) end})

-- 3. 
local MusicTab = Window:CreateTab("الاغاني", 4483362458)
local function playMusic(id)
    pcall(function()
        RE:FindFirstChild("1NoMoto1rVehicle1s"):FireServer("SkateBoard")
        task.wait(0.3)
        RE:FindFirstChild("1NoMoto1rVehicle1s"):FireServer("PickingScooterMusicText", tostring(id))
    end)
end

MusicTab:CreateSection("لازم كيم باس")
MusicTab:CreateInput({
   Name = "الموسيقى ",
   PlaceholderText = "كود: 17647322226",
   RemoveTextAfterFocusLost = false,
   Callback = function(Text)
       if tonumber(Text) then
           playMusic(Text)
           Rayfield:Notify({Title = "", Content = "?" .. Text, Duration = 2})
       end
   end,
})

MusicTab:CreateSection("لازم كيم باس")
local songs = {
    {"ط§ظپط®ظ… ظپظˆظ†ظƒ", "17647322226"}, {"ظپظˆظ†ظƒ ط؛ط¶ط¨", "115859025716354"}, {"ظپظˆظ†ظƒ 5x30", "73966367524216"},
    {"ظپظˆظ†ظƒ ط¹ط§ظ„ظ…ظٹ", "76578817848504"}, {"ظپظˆظ†ظƒ طھظٹظƒ طھظˆظƒ", "93218265275853"}, {"ظپظˆظ†ظƒ ظ…ظ…طھط§ط²", "102402883551679"},
    {"سكنتك والکلب مشتعل 1", "81023003196738"}, {"عراقي 2", "134833118817796"}, {"سعودي راب (2) 3", "131794008455004"},
    {"سعودي راب 4", "80281881556916"}, {"اسمع الحقيقه يا هاشم (2)5", "91611648163631"}, {"فونك 6", "140498577577255"},
    {"فونك 7", "103288558732219"}, {"كل ليله اسهر 8", "97647421021323"}, {"يتم استبداله 9", "105438850576001"},
    {"اسمع الحقيقه يا هاشم10", "94943308357738"}, {"سب11", "7942547789"}, {"سب 12", "6713993281"},
    {"سب  13", "99113135294997"}, {"طنين قوي مزعج 14", "77446238713316"}, {"سب (1)15", "5849978429"},
    {"يتم استبداله 16", "78162685107156"}, {"جيد17", "97527941489881"}, {"ااا يادنياي 18", "137441889952684"},
    {"سب (2) 19", "6536444735"}, {"سب (3) 20", "134954359122953"}, {"اجنبي 21", "112355709978731"},
    {"يتم استبداله 22", "81130579221281"}, {"فونك 23", "127491720343331"}, {"يتم استبداله 24", "111654307080397"},
    {"ماعرفه بس بنت صغيره تغني 25", "102655780019271"}, {"ميت اني من فركاك 26", "98313375960954"}, {"يتم استبداله 27", "126128443619187"},
    {"شكاي 28", "80469096504953"}, {"يابو عيون جذابه 29", "136909019669593"}, {"صرخه دجاجه عاليه 30", "117909139728666"},
    {"شباب وكر العصفور 31", "94943308357738"}
}
for _, s in ipairs(songs) do
    MusicTab:CreateButton({Name = s[1], Callback = function() playMusic(s[2]) end})
end

-- 4. [ ؟ ]
local ScriptsTab = Window:CreateTab("سكربتات يتم اضافه سكربتات اكثر", 4483362458)

ScriptsTab:CreateButton({
    Name = "Gaza emote سكربت",
    Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Gaze-emote-74592"))()
    end
})

ScriptsTab:CreateButton({
    Name = "Nokia سكربت",
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Ndora1/Ndora1/main/Nokia%20Hub.lua'))()
    end
})

ScriptsTab:CreateButton({
    Name = "ALFA سكربت",
    Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-ALFA-IRAQ-34036"))()
    end
})

ScriptsTab:CreateButton({
    Name = " VR7 سكربت",
    Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-VR7-45290"))()
    end
})

ScriptsTab:CreateButton({
    Name = "Mickey chat سكربت",
    Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Brookhaven-RP-Mickey-Chat-85762"))()
    end
})

ScriptsTab:CreateButton({
    Name = "Bruton سكربت",
    Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Bruton-script-arab-195454"))()
    end
})

ScriptsTab:CreateButton({
    Name = "Neymar سكربت",
    Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Neymar-Hub-56435"))()
    end
})

-- 5
local CreditTab = Window:CreateTab("يتم اضافه اشياء جديده (مجهول)", 4483362458)
CreditTab:CreateSection("لا يوجد وصف")
CreditTab:CreateLabel("يتم اضافه اشياء جديده")

Rayfield:Notify({
   Title = "منور/ه السكربت",
   Content = "منور/ه السكربت",
   Duration = 5
})
