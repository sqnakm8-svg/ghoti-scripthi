-- [[ QOTI HUB V42 | OFFICIAL UI CLONE - حقوق قوطي ]] --
-- TikTok: k22v8_8 | Telegram: k22v8

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")

-- 1. رسالة الترحيب
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "قوطي يرحب بك",
    Text = "تم تجهيز واجهة الشراء الرسمية (الوهمية)",
    Duration = 5;
})

-- 2. واجهة إدخال الروبوكس (تختفي بعد الإدخال)
local MainGui = Instance.new("ScreenGui", CoreGui)
local Frame = Instance.new("Frame", MainGui)
Frame.Size = UDim2.new(0, 300, 0, 150); Frame.Position = UDim2.new(0.5, -150, 0.4, 0)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20); Instance.new("UICorner", Frame)

local Box = Instance.new("TextBox", Frame)
Box.Size = UDim2.new(0.8, 0, 0, 40); Box.Position = UDim2.new(0.1, 0, 0.2, 0)
Box.Text = "1,000,212"; Box.BackgroundColor3 = Color3.fromRGB(40, 40, 40); Box.TextColor3 = Color3.fromRGB(255, 255, 255); Instance.new("UICorner", Box)

local Btn = Instance.new("TextButton", Frame)
Btn.Size = UDim2.new(0.8, 0, 0, 40); Btn.Position = UDim2.new(0.1, 0, 0.6, 0)
Btn.Text = "تثبيت الرصيد"; Btn.BackgroundColor3 = Color3.fromRGB(255, 100, 0); Instance.new("UICorner", Btn)

local FakeRobux = "1,000,212"
Btn.MouseButton1Click:Connect(function()
    FakeRobux = Box.Text
    MainGui:Destroy()
end)

-- 3. صنع واجهة الشراء المطابقة للأصلية (The Exact Clone)
function ShowFakePrompt(itemName, itemPrice, itemImg)
    local PromptGui = Instance.new("ScreenGui", CoreGui)
    
    local MainFrame = Instance.new("Frame", PromptGui)
    MainFrame.Size = UDim2.new(0, 380, 0, 240); MainFrame.Position = UDim2.new(0.5, -190, 0.5, -120)
    MainFrame.BackgroundColor3 = Color3.fromRGB(35, 37, 39); MainFrame.BorderSizePixel = 0
    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)

    -- عنوان الواجهة (Buy Item)
    local TopTitle = Instance.new("TextLabel", MainFrame)
    TopTitle.Size = UDim2.new(0, 100, 0, 40); TopTitle.Position = UDim2.new(0.05, 0, 0, 0)
    TopTitle.Text = "Buy Item"; TopTitle.TextColor3 = Color3.fromRGB(255, 255, 255); TopTitle.Font = Enum.Font.GothamBold; TopTitle.TextSize = 18; TopTitle.BackgroundTransparency = 1; TopTitle.TextXAlignment = "Left"

    -- الرصيد الوهمي (بالضبط نفس الصورة)
    local BalanceFrame = Instance.new("Frame", MainFrame)
    BalanceFrame.Size = UDim2.new(0, 120, 0, 40); BalanceFrame.Position = UDim2.new(1, -130, 0, 0); BalanceFrame.BackgroundTransparency = 1
    
    local RobuxIcon = Instance.new("ImageLabel", BalanceFrame)
    RobuxIcon.Size = UDim2.new(0, 18, 0, 18); RobuxIcon.Position = UDim2.new(0, 0, 0.5, -9)
    RobuxIcon.Image = "rbxassetid://13470451554"; RobuxIcon.BackgroundTransparency = 1

    local BalanceText = Instance.new("TextLabel", BalanceFrame)
    BalanceText.Size = UDim2.new(1, -25, 1, 0); BalanceText.Position = UDim2.new(0, 25, 0, 0)
    BalanceText.Text = FakeRobux; BalanceText.TextColor3 = Color3.fromRGB(255, 255, 255); BalanceText.Font = Enum.Font.Gotham; BalanceText.TextSize = 14; BalanceText.BackgroundTransparency = 1; BalanceText.TextXAlignment = "Left"

    -- صورة الغرض
    local ItemImage = Instance.new("ImageLabel", MainFrame)
    ItemImage.Size = UDim2.new(0, 80, 0, 80); ItemImage.Position = UDim2.new(0.05, 0, 0.25, 0)
    ItemImage.BackgroundColor3 = Color3.fromRGB(25, 27, 29); ItemImage.Image = itemImg; Instance.new("UICorner", ItemImage)

    -- اسم السعر
    local Info = Instance.new("TextLabel", MainFrame)
    Info.Size = UDim2.new(0, 200, 0, 80); Info.Position = UDim2.new(0.35, 0, 0.25, 0)
    Info.Text = itemName .. "\n\n" .. "R$ " .. itemPrice; Info.TextColor3 = Color3.fromRGB(200, 200, 200); Info.Font = Enum.Font.GothamMedium; Info.TextSize = 16; Info.BackgroundTransparency = 1; Info.TextXAlignment = "Left"

    -- زر الشراء (Buy)
    local BuyBtn = Instance.new("TextButton", MainFrame)
    BuyBtn.Size = UDim2.new(0.9, 0, 0, 45); BuyBtn.Position = UDim2.new(0.05, 0, 0.75, 0)
    BuyBtn.Text = "Buy"; BuyBtn.BackgroundColor3 = Color3.fromRGB(0, 116, 232); BuyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    BuyBtn.Font = Enum.Font.GothamBold; BuyBtn.TextSize = 18; Instance.new("UICorner", BuyBtn).CornerRadius = UDim.new(0, 8)

    BuyBtn.MouseButton1Click:Connect(function()
        BuyBtn.Text = "Purchased!"; BuyBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 100)
        task.wait(2)
        PromptGui:Destroy()
    end)
    
    -- زر الإغلاق (X)
    local Close = Instance.new("TextButton", MainFrame)
    Close.Size = UDim2.new(0, 30, 0, 30); Close.Position = UDim2.new(1, -35, 0, 5)
    Close.Text = "X"; Close.TextColor3 = Color3.fromRGB(150, 150, 150); Close.BackgroundTransparency = 1; Close.TextSize = 20
    Close.MouseButton1Click:Connect(function() PromptGui:Destroy() end)
end

-- تشغيل الواجهة الوهمية عند محاولة شراء أي شيء في الماب
game:GetService("MarketplaceService").PromptGamePassPurchaseRequested:Connect(function(lp, id)
    ShowFakePrompt("Special Item", "15", "rbxassetid://13470451554")
end)

-- أمر تجريبي: اكتب /test في الشات لإظهار الواجهة فوراً للتصوير
player.Chatted:Connect(function(msg)
    if msg == "/test" then
        ShowFakePrompt("20 Robux Ticket", "15", "rbxassetid://6682583464")
    end
end)
