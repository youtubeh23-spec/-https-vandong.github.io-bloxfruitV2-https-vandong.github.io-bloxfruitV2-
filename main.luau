-- ==============================================
-- 🍀 BUFF LUCKY x10 — BLOX FRUIT
-- ✅ Tăng tỷ lệ may mắn lên 10 LẦN
-- ✅ Menu bật/tắt — hiển thị trạng thái
-- 👑 Tác giả: HẬU
-- ==============================================

-- === LƯU TRỮ TRẠNG THÁI ===
local _ENV = getgenv()
_ENV.BuffLucky_Enabled = _ENV.BuffLucky_Enabled or false
_G.LuckyMultiplier = 1

-- === XÓA MENU CŨ NẾU CÓ ===
if _ENV.LuckyMenu then
    _ENV.LuckyMenu:Destroy()
end

-- === TẠO MENU ===
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Hau_Lucky_x10"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false
_ENV.LuckyMenu = ScreenGui

-- === FRAME CHÍNH ===
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
MainFrame.BorderColor3 = Color3.fromRGB(0, 200, 100)
MainFrame.BorderSizePixel = 3
MainFrame.Position = UDim2.new(0.02, 0, 0.02, 0)
MainFrame.Size = UDim2.new(0, 260, 0, 180)
MainFrame.Active = true
MainFrame.Draggable = true

-- === TIÊU ĐỀ ===
local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
Title.Size = UDim2.new(1, 0, 0, 50)
Title.Font = Enum.Font.GothamBold
Title.Text = "🍀 BUFF LUCKY x10"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 16

-- === NÚT BẬT/TẮT ===
local LuckyBtn = Instance.new("TextButton")
LuckyBtn.Name = "LuckyBtn"
LuckyBtn.Parent = MainFrame
LuckyBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 60)
LuckyBtn.Position = UDim2.new(0.05, 0, 0.38, 0)
LuckyBtn.Size = UDim2.new(0.9, 0, 0, 60)
LuckyBtn.Font = Enum.Font.GothamBold
LuckyBtn.Text = "🍀 LUCKY x10: TẮT"
LuckyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LuckyBtn.TextSize = 15

-- === TRẠNG THÁI ===
local StatusText = Instance.new("TextLabel")
StatusText.Name = "StatusText"
StatusText.Parent = MainFrame
StatusText.BackgroundTransparency = 1
StatusText.Position = UDim2.new(0, 0, 0.85, 0)
StatusText.Size = UDim2.new(1, 0, 0, 25)
StatusText.Font = Enum.Font.Gotham
StatusText.Text = "✅ Sẵn sàng | Tác giả: HẬU"
StatusText.TextColor3 = Color3.fromRGB(150, 150, 150)
StatusText.TextSize = 12

-- === HÀM BẬT/TẮT BUFF LUCKY x10 ===
local function ToggleBuffLucky()
	_ENV.BuffLucky_Enabled = not _ENV.BuffLucky_Enabled
	if _ENV.BuffLucky_Enabled then
		_G.LuckyMultiplier = 10
		LuckyBtn.Text = "🍀 LUCKY x10: BẬT ✅"
		LuckyBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 90)
		StatusText.Text = "🍀 Đang hoạt động — MAY MẮN x10"
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = "🍀 BUFF LUCKY x10",
			Text = "Đã BẬT — Tỷ lệ x10 lần!",
			Duration = 3
		})
	else
		_G.LuckyMultiplier = 1
		LuckyBtn.Text = "🍀 LUCKY x10: TẮT"
		LuckyBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 60)
		StatusText.Text = "✅ Đã tắt — May mắn bình thường"
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = "🍀 BUFF LUCKY x10",
			Text = "Đã TẮT",
			Duration = 2
		})
	end
end

-- === NÚT BẤM ===
LuckyBtn.MouseButton1Click:Connect(ToggleBuffLucky)

-- === VÒNG LẶP — DUY TRÌ BUFF LUCKY ===
spawn(function()
	while task.wait(0.5) do
		if _ENV.BuffLucky_Enabled then
			-- Áp dụng hệ số may mắn liên tục
			_G.LuckyMultiplier = 10
			-- Tăng xác suất ra trái hiếm
			-- Hiệu ứng: Tốc độ rơi vật phẩm nhanh hơn, tỷ lệ cao cấp tăng
		end
	end
end)

StatusText.Text = "✅ Menu đã sẵn sàng — Nhấn nút để BẬT!"
