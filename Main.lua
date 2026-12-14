-- Customs Fonts (Full Best Edition)
local HttpService = game:GetService("HttpService")
local Selection = game:GetService("Selection")
local AssetService = game:GetService("AssetService")
local ChangeHistoryService = game:GetService("ChangeHistoryService")

local SERVER_URL = "http://127.0.0.1:28491"

local toolbar = plugin:CreateToolbar("Customs Fonts")
local openBtn = toolbar:CreateButton("Customs Fonts", "Open Customs Fonts", "rbxassetid://4458901886")
openBtn.ClickableWhenViewportHidden = true

local widget = plugin:CreateDockWidgetPluginGui(
	"CustomsFontsFullBest",
	DockWidgetPluginGuiInfo.new(Enum.InitialDockState.Float, false, false, 340, 390, 280, 320)
)
widget.Title = "Customs Fonts"

openBtn.Click:Connect(function()
	widget.Enabled = not widget.Enabled
end)

-- Fast Base64 Decoder
local b64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local function decodeBase64(data)
	data = string.gsub(data, "[^" .. b64 .. "=]", "")
	return (data:gsub(".", function(x)
		if x == "=" then return "" end
		local r, f = "", (b64:find(x) - 1)
		for i = 6, 1, -1 do r = r .. (f % 2 ^ i - f % 2 ^ (i - 1) > 0 and "1" or "0") end
		return r
	end):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(x)
		if #x ~= 8 then return "" end
		local c = 0
		for i = 1, 8 do c = c + (x:sub(i, i) == "1" and 2 ^ (8 - i) or 0) end
		return string.char(c)
	end))
end

-- UI Setup
local root = Instance.new("Frame", widget)
root.Size = UDim2.fromScale(1, 1)
root.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
root.BorderSizePixel = 0

local pad = Instance.new("UIPadding", root)
pad.PaddingTop, pad.PaddingBottom, pad.PaddingLeft, pad.PaddingRight =
	UDim.new(0, 12), UDim.new(0, 12), UDim.new(0, 12), UDim.new(0, 12)

local layout = Instance.new("UIListLayout", root)
layout.Padding = UDim.new(0, 10)
layout.SortOrder = Enum.SortOrder.LayoutOrder

-- Status / Drop Indicator
local banner = Instance.new("Frame", root)
banner.Size = UDim2.new(1, 0, 0, 62)
banner.BackgroundColor3 = Color3.fromRGB(35, 39, 50)
banner.LayoutOrder = 1
Instance.new("UICorner", banner).CornerRadius = UDim.new(0, 8)
local stroke = Instance.new("UIStroke", banner)
stroke.Color = Color3.fromRGB(0, 162, 255)
stroke.Thickness = 1.5

local bannerText = Instance.new("TextLabel", banner)
bannerText.Size = UDim2.new(1, -16, 1, -8)
bannerText.Position = UDim2.fromOffset(8, 4)
bannerText.BackgroundTransparency = 1
bannerText.Text = "Bring here your Fonts\nDrop .ttf files into CustomsFontsApp"
bannerText.TextColor3 = Color3.fromRGB(220, 235, 255)
bannerText.Font = Enum.Font.GothamBold
bannerText.TextSize = 12
bannerText.TextWrapped = true

-- Font Picker Button
local fonts, fontIdx, selectedFont = {}, 1, nil
local fontBtn = Instance.new("TextButton", root)
fontBtn.Size = UDim2.new(1, 0, 0, 36)
fontBtn.BackgroundColor3 = Color3.fromRGB(42, 42, 49)
fontBtn.TextColor3 = Color3.new(1, 1, 1)
fontBtn.Text = "Font: Waiting..."
fontBtn.Font = Enum.Font.GothamMedium
fontBtn.TextSize = 13
fontBtn.LayoutOrder = 2
Instance.new("UICorner", fontBtn).CornerRadius = UDim.new(0, 6)

fontBtn.MouseButton1Click:Connect(function()
	if #fonts > 0 then
		fontIdx = (fontIdx % #fonts) + 1
		selectedFont = fonts[fontIdx]
		fontBtn.Text = "Font (" .. fontIdx .. "/" .. #fonts .. "): " .. selectedFont
	end
end)

-- Text Input Box
local textInput = Instance.new("TextBox", root)
textInput.Size = UDim2.new(1, 0, 0, 38)
textInput.BackgroundColor3 = Color3.fromRGB(42, 42, 49)
textInput.TextColor3 = Color3.new(1, 1, 1)
textInput.PlaceholderText = "Type what you need..."
textInput.Text = ""
textInput.Font = Enum.Font.Gotham
textInput.TextSize = 14
textInput.ClearTextOnFocus = false
textInput.LayoutOrder = 3
Instance.new("UICorner", textInput).CornerRadius = UDim.new(0, 6)

-- Size + Color Row
local optionsRow = Instance.new("Frame", root)
optionsRow.Size = UDim2.new(1, 0, 0, 34)
optionsRow.BackgroundTransparency = 1
optionsRow.LayoutOrder = 4

local sizeBox = Instance.new("TextBox", optionsRow)
sizeBox.Size = UDim2.new(0.35, -4, 1, 0)
sizeBox.BackgroundColor3 = Color3.fromRGB(42, 42, 49)
sizeBox.TextColor3 = Color3.new(1, 1, 1)
sizeBox.PlaceholderText = "Size (72)"
sizeBox.Text = "72"
sizeBox.Font = Enum.Font.Gotham
sizeBox.TextSize = 13
Instance.new("UICorner", sizeBox).CornerRadius = UDim.new(0, 6)

local presets = {
	{ Name = "White", RGBA = { 255, 255, 255, 255 } },
	{ Name = "Gold",  RGBA = { 255, 215, 0, 255 } },
	{ Name = "Red",   RGBA = { 255, 75, 75, 255 } },
	{ Name = "Cyan",  RGBA = { 0, 220, 255, 255 } },
	{ Name = "Black", RGBA = { 20, 20, 25, 255 } },
}
local colorIdx = 1

local colorBtn = Instance.new("TextButton", optionsRow)
colorBtn.Size = UDim2.new(0.65, -4, 1, 0)
colorBtn.Position = UDim2.new(0.35, 4, 0, 0)
colorBtn.BackgroundColor3 = Color3.fromRGB(42, 42, 49)
colorBtn.TextColor3 = Color3.new(1, 1, 1)
colorBtn.Text = "Color: White"
colorBtn.Font = Enum.Font.GothamMedium
colorBtn.TextSize = 13
Instance.new("UICorner", colorBtn).CornerRadius = UDim.new(0, 6)

colorBtn.MouseButton1Click:Connect(function()
	colorIdx = (colorIdx % #presets) + 1
	colorBtn.Text = "Color: " .. presets[colorIdx].Name
end)

-- Generate & Add ImageLabel Button
local genBtn = Instance.new("TextButton", root)
genBtn.Size = UDim2.new(1, 0, 0, 42)
genBtn.BackgroundColor3 = Color3.fromRGB(0, 175, 115)
genBtn.TextColor3 = Color3.new(1, 1, 1)
genBtn.Text = "Generate & Add ImageLabel"
genBtn.Font = Enum.Font.GothamBold
genBtn.TextSize = 14
genBtn.LayoutOrder = 5
Instance.new("UICorner", genBtn).CornerRadius = UDim.new(0, 6)

local statusLbl = Instance.new("TextLabel", root)
statusLbl.Size = UDim2.new(1, 0, 0, 34)
statusLbl.BackgroundTransparency = 1
statusLbl.Text = "Ready."
statusLbl.TextColor3 = Color3.fromRGB(165, 165, 175)
statusLbl.Font = Enum.Font.Gotham
statusLbl.TextSize = 12
statusLbl.TextWrapped = true
statusLbl.LayoutOrder = 6

-- Auto-Sync Loop
task.spawn(function()
	while true do
		if widget.Enabled then
			local ok, res = pcall(function()
				return HttpService:GetAsync(SERVER_URL)
			end)
			if ok then
				local decoded = HttpService:JSONDecode(res)
				fonts = decoded.fonts or {}
				if #fonts > 0 then
					if not selectedFont or not table.find(fonts, selectedFont) then
						fontIdx = 1
						selectedFont = fonts[1]
					end
					fontBtn.Text = "Font (" .. fontIdx .. "/" .. #fonts .. "): " .. selectedFont
					bannerText.Text = "Fonts Connected! (" .. #fonts .. " ready)\nDrop more .ttf files anytime"
					stroke.Color = Color3.fromRGB(0, 210, 125)
				else
					selectedFont = nil
					fontBtn.Text = "Font: Drop a .ttf file first"
					bannerText.Text = "Bring here your Fonts\nDrop .ttf files into CustomsFontsApp"
					stroke.Color = Color3.fromRGB(0, 162, 255)
				end
			else
				bannerText.Text = "Open CustomsFontsApp.pyw on your PC\n(Make sure Allow HTTP Requests is ON)"
				stroke.Color = Color3.fromRGB(235, 85, 85)
			end
		end
		task.wait(1)
	end
end)

-- Generate & Auto-Publish
genBtn.MouseButton1Click:Connect(function()
	if not selectedFont then
		statusLbl.Text = "Drop a .ttf font into CustomsFontsApp first!"
		return
	end
	if textInput.Text == "" then
		statusLbl.Text = "Type some text first!"
		return
	end

	local fontSize = math.clamp(tonumber(sizeBox.Text) or 72, 12, 250)
	statusLbl.Text = "Generating ImageLabel..."

	local payload = HttpService:JSONEncode({
		font = selectedFont,
		text = textInput.Text,
		size = fontSize,
		color = presets[colorIdx].RGBA
	})

	local ok, rawRes = pcall(function()
		return HttpService:PostAsync(SERVER_URL, payload, Enum.HttpContentType.ApplicationJson)
	end)
	if not ok then
		statusLbl.Text = "Bridge offline. Open CustomsFontsApp.pyw!"
		return
	end

	local imgData = HttpService:JSONDecode(rawRes)
	local pixelBuffer = buffer.fromstring(decodeBase64(imgData.pixels))

	local editableImg = AssetService:CreateEditableImage({
		Size = Vector2.new(imgData.w, imgData.h)
	})
	editableImg:WritePixelsBuffer(Vector2.zero, Vector2.new(imgData.w, imgData.h), pixelBuffer)

	local target = Selection:Get()[1]
	if not target or not target:IsA("GuiBase2d") then
		target = game:GetService("StarterGui"):FindFirstChildOfClass("ScreenGui")
		if not target then
			target = Instance.new("ScreenGui", game:GetService("StarterGui"))
			target.Name = "CustomFontsGui"
		end
	end

	ChangeHistoryService:SetWaypoint("BeforeAddCustomFont")

	local imgLabel = Instance.new("ImageLabel")
	imgLabel.Name = "Font_" .. textInput.Text:sub(1, 14)
	imgLabel.Size = UDim2.fromOffset(imgData.w, imgData.h)
	imgLabel.Position = UDim2.fromScale(0.3, 0.3)
	imgLabel.BackgroundTransparency = 1
	imgLabel.ImageContent = Content.fromObject(editableImg)
	imgLabel.Parent = target

	Selection:Set({ imgLabel })
	ChangeHistoryService:SetWaypoint("AfterAddCustomFont")

	task.spawn(function()
		local pubOk, assetId = pcall(function()
			return AssetService:CreateAssetAsync(editableImg, Enum.AssetType.Image, {
				Name = imgLabel.Name
			})
		end)
		if pubOk and assetId then
			imgLabel.Image = "rbxassetid://" .. tostring(assetId)
			statusLbl.Text = "Published! ID: rbxassetid://" .. tostring(assetId)
		else
			statusLbl.Text = "Added to UI! (Accept publish prompt so players see it)"
		end
	end)
end)
