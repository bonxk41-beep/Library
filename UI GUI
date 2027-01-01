local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local FONT_SCRIPT_MEWAH = Font.new(
	"rbxasset://fonts/families/Kalam.json",
	Enum.FontWeight.Bold,
	Enum.FontStyle.Italic
)

local function hiasTeksScript(label, teks, ukuranStroke)
	label.RichText = false
	label.FontFace = FONT_SCRIPT_MEWAH
	label.Text = teks
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.TextStrokeTransparency = 1
	label.TextScaled = true

	local textGrad = Instance.new("UIGradient")
	textGrad.Rotation = 90
	textGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 253, 240)),
		ColorSequenceKeypoint.new(0.55, Color3.fromRGB(224, 255, 240)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(132, 238, 194)),
	})
	textGrad.Parent = label

	local textStroke = Instance.new("UIStroke")
	textStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
	textStroke.Thickness = ukuranStroke or 1.6
	textStroke.Color = Color3.fromRGB(2, 46, 32)
	textStroke.Transparency = 0.25
	textStroke.Parent = label

	local bayanganTeks = Instance.new("TextLabel")
	bayanganTeks.Name = "BayanganTeks"
	bayanganTeks.AnchorPoint = label.AnchorPoint
	bayanganTeks.Size = label.Size
	bayanganTeks.Position = label.Position + UDim2.new(0, 2, 0, 2)
	bayanganTeks.BackgroundTransparency = 1
	bayanganTeks.FontFace = FONT_SCRIPT_MEWAH
	bayanganTeks.Text = teks
	bayanganTeks.TextColor3 = Color3.fromRGB(1, 24, 16)
	bayanganTeks.TextTransparency = 0.48
	bayanganTeks.TextScaled = true
	bayanganTeks.Active = false
	bayanganTeks.ZIndex = math.max(1, label.ZIndex - 1)
	bayanganTeks.Parent = label.Parent

	return label, bayanganTeks
end

local function tambahKilapHijau(target, lebarPita, jedaDetik)
	local shine = Instance.new("Frame")
	shine.Name = "KilapHijau"
	shine.AnchorPoint = Vector2.new(0.5, 0.5)
	shine.Position = UDim2.new(-0.35, 0, 0.5, 0)
	shine.Size = UDim2.new(lebarPita, 0, 2.2, 0)
	shine.Rotation = 25
	shine.BackgroundColor3 = Color3.fromRGB(115, 255, 195)
	shine.BackgroundTransparency = 0.35
	shine.BorderSizePixel = 0
	shine.Active = false
	shine.ZIndex = target.ZIndex + 2
	shine.Parent = target

	local shineGrad = Instance.new("UIGradient")
	shineGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(32, 220, 148)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(185, 255, 222)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(32, 220, 148)),
	})
	shineGrad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.5, 0.15),
		NumberSequenceKeypoint.new(1, 1),
	})
	shineGrad.Parent = shine

	task.spawn(function()
		local tweenInfo = TweenInfo.new(0.95, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		while target.Parent do
			shine.Position = UDim2.new(-0.35, 0, 0.5, 0)
			local tween = TweenService:Create(shine, tweenInfo, {
				Position = UDim2.new(1.35, 0, 0.5, 0),
			})
			tween:Play()
			task.wait(jedaDetik)
		end
	end)
end

local function hiasPermukaanZamrud(obj, radiusSudut, gelap, jedaKilap)
	obj.ClipsDescendants = true
	obj.BorderSizePixel = 0
	obj.BackgroundColor3 = Color3.fromRGB(255, 255, 255)

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, radiusSudut or 10)
	corner.Parent = obj

	local grad = Instance.new("UIGradient")
	grad.Rotation = 35
	if gelap then
		grad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(24, 152, 108)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(8, 96, 68)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(3, 46, 34)),
		})
	else
		grad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 255, 198)),
			ColorSequenceKeypoint.new(0.45, Color3.fromRGB(16, 185, 129)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(4, 88, 63)),
		})
	end
	grad.Parent = obj

	local stroke = Instance.new("UIStroke")
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Thickness = gelap and 2.2 or 1.8
	stroke.Color = Color3.fromRGB(185, 255, 222)
	stroke.Parent = obj

	local strokeGrad = Instance.new("UIGradient")
	strokeGrad.Rotation = 40
	strokeGrad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.05),
		NumberSequenceKeypoint.new(0.4, 0.48),
		NumberSequenceKeypoint.new(1, 0.85),
	})
	strokeGrad.Parent = stroke

	local sunGlow = Instance.new("Frame")
	sunGlow.Name = "CahayaKiriAtas"
	sunGlow.AnchorPoint = Vector2.new(0.5, 0.5)
	sunGlow.Position = UDim2.new(0.12, 0, 0.1, 0)
	sunGlow.Size = UDim2.new(0.75, 0, 1.4, 0)
	sunGlow.BackgroundColor3 = Color3.fromRGB(255, 248, 214)
	sunGlow.BackgroundTransparency = gelap and 0.55 or 0.28
	sunGlow.BorderSizePixel = 0
	sunGlow.Active = false
	sunGlow.ZIndex = obj.ZIndex + 1
	sunGlow.Parent = obj

	local glowCorner = Instance.new("UICorner")
	glowCorner.CornerRadius = UDim.new(1, 0)
	glowCorner.Parent = sunGlow

	local glowGrad = Instance.new("UIGradient")
	glowGrad.Rotation = 45
	glowGrad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.12),
		NumberSequenceKeypoint.new(0.45, 0.68),
		NumberSequenceKeypoint.new(1, 1),
	})
	glowGrad.Parent = sunGlow

	if jedaKilap then
		tambahKilapHijau(obj, gelap and 0.24 or 0.3, jedaKilap)
	end
end

local function hiasTombol(tombol, radiusSudut, teks)
	tombol.Text = ""
	hiasPermukaanZamrud(tombol, radiusSudut, false, 3.1)

	local labelTombol = Instance.new("TextLabel")
	labelTombol.Name = "LabelScript"
	labelTombol.AnchorPoint = Vector2.new(0.5, 0.5)
	labelTombol.Position = UDim2.new(0.5, 0, 0.5, 0)
	labelTombol.Size = UDim2.new(0.86, 0, 0.72, 0)
	labelTombol.BackgroundTransparency = 1
	labelTombol.Active = false
	labelTombol.ZIndex = tombol.ZIndex + 4
	labelTombol.Parent = tombol
	return hiasTeksScript(labelTombol, teks, 1.4)
end

local ZamrudUI = {}

function ZamrudUI.buatMenu(judulMenu, teksTombolBuka)
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "ZamrudLibraryUI"
	screenGui.ResetOnSpawn = false
	screenGui.Parent = playerGui

	local toggleBtn = Instance.new("TextButton")
	toggleBtn.Name = "TombolBukaMenu"
	toggleBtn.Size = UDim2.new(0.22, 0, 0.085, 0)
	toggleBtn.Position = UDim2.new(0.03, 0, 0.45, 0)
	toggleBtn.ZIndex = 2
	toggleBtn.Parent = screenGui
	hiasTombol(toggleBtn, 10, teksTombolBuka or "Buka Menu")

	local panel = Instance.new("Frame")
	panel.Name = "PanelUtama"
	panel.AnchorPoint = Vector2.new(0.5, 0.5)
	panel.Position = UDim2.new(0.5, 0, 0.5, 0)
	panel.Size = UDim2.new(0.76, 0, 0.62, 0)
	panel.Visible = false
	panel.ZIndex = 2
	panel.Parent = screenGui
	hiasPermukaanZamrud(panel, 14, true, 3.8)

	local shadow = Instance.new("Frame")
	shadow.Name = "BayanganPanel"
	shadow.AnchorPoint = panel.AnchorPoint
	shadow.Size = panel.Size
	shadow.Position = panel.Position + UDim2.new(0, 6, 0, 8)
	shadow.BackgroundColor3 = Color3.fromRGB(2, 18, 12)
	shadow.BackgroundTransparency = 0.5
	shadow.BorderSizePixel = 0
	shadow.Visible = panel.Visible
	shadow.ZIndex = 1
	shadow.Parent = screenGui

	local shadowCorner = Instance.new("UICorner")
	shadowCorner.CornerRadius = UDim.new(0, 14)
	shadowCorner.Parent = shadow

	panel:GetPropertyChangedSignal("Position"):Connect(function()
		shadow.Position = panel.Position + UDim2.new(0, 6, 0, 8)
	end)
	panel:GetPropertyChangedSignal("Visible"):Connect(function()
		shadow.Visible = panel.Visible
	end)

	local drag = Instance.new("UIDragDetector")
	drag.BoundingUI = screenGui
	drag.Parent = panel

	local title = Instance.new("TextLabel")
	title.Position = UDim2.new(0.04, 0, 0.03, 0)
	title.Size = UDim2.new(0.74, 0, 0.13, 0)
	title.BackgroundTransparency = 1
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.ZIndex = 6
	title.Parent = panel
	hiasTeksScript(title, judulMenu or "Menu Utama", 1.8)

	local closeBtn = Instance.new("TextButton")
	closeBtn.Size = UDim2.new(0.14, 0, 0.11, 0)
	closeBtn.Position = UDim2.new(0.83, 0, 0.04, 0)
	closeBtn.ZIndex = 6
	closeBtn.Parent = panel
	hiasTombol(closeBtn, 9, "X")

	local sidebar = Instance.new("ScrollingFrame")
	sidebar.Name = "SidebarTab"
	sidebar.Position = UDim2.new(0.03, 0, 0.19, 0)
	sidebar.Size = UDim2.new(0.27, 0, 0.76, 0)
	sidebar.BackgroundColor3 = Color3.fromRGB(3, 42, 30)
	sidebar.BackgroundTransparency = 0.35
	sidebar.BorderSizePixel = 0
	sidebar.ScrollBarThickness = 3
	sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
	sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
	sidebar.ZIndex = 5
	sidebar.Parent = panel

	local sideCorner = Instance.new("UICorner")
	sideCorner.CornerRadius = UDim.new(0, 10)
	sideCorner.Parent = sidebar

	local sideLayout = Instance.new("UIListLayout")
	sideLayout.Padding = UDim.new(0, 6)
	sideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	sideLayout.Parent = sidebar

	local sidePad = Instance.new("UIPadding")
	sidePad.PaddingTop = UDim.new(0, 6)
	sidePad.PaddingBottom = UDim.new(0, 6)
	sidePad.Parent = sidebar

	local contentHost = Instance.new("Frame")
	contentHost.Name = "AreaKonten"
	contentHost.Position = UDim2.new(0.32, 0, 0.19, 0)
	contentHost.Size = UDim2.new(0.65, 0, 0.76, 0)
	contentHost.BackgroundColor3 = Color3.fromRGB(3, 38, 27)
	contentHost.BackgroundTransparency = 0.42
	contentHost.BorderSizePixel = 0
	contentHost.ZIndex = 5
	contentHost.Parent = panel

	local hostCorner = Instance.new("UICorner")
	hostCorner.CornerRadius = UDim.new(0, 10)
	hostCorner.Parent = contentHost

	toggleBtn.Activated:Connect(function()
		panel.Visible = not panel.Visible
	end)
	closeBtn.Activated:Connect(function()
		panel.Visible = false
	end)

	local menu = {}
	local daftarHalaman = {}

	local function pilihHalaman(halamanAktif)
		for _, item in daftarHalaman do
			local aktif = (item.page == halamanAktif)
			item.page.Visible = aktif
			item.btn.BackgroundTransparency = aktif and 0 or 0.32
		end
	end

	function menu:tambahTab(namaTab)
		local tabBtn = Instance.new("TextButton")
		tabBtn.Size = UDim2.new(0.9, 0, 0, 38)
		tabBtn.ZIndex = 6
		tabBtn.Parent = sidebar
		hiasTombol(tabBtn, 8, namaTab)

		local page = Instance.new("ScrollingFrame")
		page.Name = "Tab_" .. namaTab
		page.Size = UDim2.new(1, 0, 1, 0)
		page.BackgroundTransparency = 1
		page.BorderSizePixel = 0
		page.ScrollBarThickness = 3
		page.AutomaticCanvasSize = Enum.AutomaticSize.Y
		page.CanvasSize = UDim2.new(0, 0, 0, 0)
		page.Visible = false
		page.ZIndex = 6
		page.Parent = contentHost

		local pageLayout = Instance.new("UIListLayout")
		pageLayout.Padding = UDim.new(0, 8)
		pageLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		pageLayout.Parent = page

		local pagePad = Instance.new("UIPadding")
		pagePad.PaddingTop = UDim.new(0, 8)
		pagePad.PaddingBottom = UDim.new(0, 8)
		pagePad.Parent = page

		table.insert(daftarHalaman, { btn = tabBtn, page = page })
		if #daftarHalaman == 1 then
			pilihHalaman(page)
		end

		tabBtn.Activated:Connect(function()
			pilihHalaman(page)
		end)

		local tab = {}

		function tab:tambahTombol(teksTombol, aksi)
			local btn = Instance.new("TextButton")
			btn.Size = UDim2.new(0.94, 0, 0, 40)
			btn.ZIndex = 7
			btn.Parent = page
			hiasTombol(btn, 9, teksTombol)
			btn.Activated:Connect(function()
				if aksi then
					aksi()
				end
			end)
			return btn
		end

		function tab:tambahToggle(teksLabel, nilaiAwal, saatUbah)
			local status = nilaiAwal == true

			local row = Instance.new("TextButton")
			row.Size = UDim2.new(0.94, 0, 0, 42)
			row.Text = ""
			row.ZIndex = 7
			row.Parent = page
			hiasPermukaanZamrud(row, 9, true, nil)

			local lbl = Instance.new("TextLabel")
			lbl.Position = UDim2.new(0.04, 0, 0.14, 0)
			lbl.Size = UDim2.new(0.66, 0, 0.72, 0)
			lbl.BackgroundTransparency = 1
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.Active = false
			lbl.ZIndex = 9
			lbl.Parent = row
			hiasTeksScript(lbl, teksLabel, 1.3)

			local track = Instance.new("Frame")
			track.AnchorPoint = Vector2.new(1, 0.5)
			track.Position = UDim2.new(0.96, 0, 0.5, 0)
			track.Size = UDim2.new(0, 50, 0, 24)
			track.BorderSizePixel = 0
			track.Active = false
			track.ZIndex = 9
			track.Parent = row

			local trackCorner = Instance.new("UICorner")
			trackCorner.CornerRadius = UDim.new(1, 0)
			trackCorner.Parent = track

			local knob = Instance.new("Frame")
			knob.AnchorPoint = Vector2.new(0, 0.5)
			knob.Size = UDim2.new(0, 18, 0, 18)
			knob.BackgroundColor3 = Color3.fromRGB(240, 255, 248)
			knob.BorderSizePixel = 0
			knob.Active = false
			knob.ZIndex = 10
			knob.Parent = track

			local knobCorner = Instance.new("UICorner")
			knobCorner.CornerRadius = UDim.new(1, 0)
			knobCorner.Parent = knob

			local function perbaruiVisual(langsung)
				local warnaTrack = status and Color3.fromRGB(34, 211, 153) or Color3.fromRGB(16, 62, 46)
				local posKnob = status and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
				if langsung then
					track.BackgroundColor3 = warnaTrack
					knob.Position = posKnob
				else
					local info = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
					TweenService:Create(track, info, { BackgroundColor3 = warnaTrack }):Play()
					TweenService:Create(knob, info, { Position = posKnob }):Play()
				end
			end

			perbaruiVisual(true)
			row.Activated:Connect(function()
				status = not status
				perbaruiVisual(false)
				if saatUbah then
					saatUbah(status)
				end
			end)

			return {
				set = function(nilaiBaru)
					status = nilaiBaru == true
					perbaruiVisual(false)
				end,
				get = function()
					return status
				end,
			}
		end

		function tab:tambahSlider(teksLabel, minNilai, maxNilai, nilaiAwal, saatUbah)
			local nilai = math.clamp(nilaiAwal or minNilai, minNilai, maxNilai)

			local card = Instance.new("Frame")
			card.Size = UDim2.new(0.94, 0, 0, 56)
			card.ZIndex = 7
			card.Parent = page
			hiasPermukaanZamrud(card, 9, true, nil)

			local lbl = Instance.new("TextLabel")
			lbl.Position = UDim2.new(0.04, 0, 0.08, 0)
			lbl.Size = UDim2.new(0.92, 0, 0.44, 0)
			lbl.BackgroundTransparency = 1
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.ZIndex = 9
			lbl.Parent = card
			local labelUtama, labelBayangan = hiasTeksScript(lbl, teksLabel .. ": " .. tostring(nilai), 1.2)

			local bar = Instance.new("Frame")
			bar.Position = UDim2.new(0.04, 0, 0.66, 0)
			bar.Size = UDim2.new(0.92, 0, 0, 10)
			bar.BackgroundColor3 = Color3.fromRGB(10, 44, 32)
			bar.BorderSizePixel = 0
			bar.ZIndex = 9
			bar.Parent = card

			local barCorner = Instance.new("UICorner")
			barCorner.CornerRadius = UDim.new(1, 0)
			barCorner.Parent = bar

			local fill = Instance.new("Frame")
			fill.Size = UDim2.new(0, 0, 1, 0)
			fill.BackgroundColor3 = Color3.fromRGB(52, 240, 174)
			fill.BorderSizePixel = 0
			fill.ZIndex = 10
			fill.Parent = bar

			local fillCorner = Instance.new("UICorner")
			fillCorner.CornerRadius = UDim.new(1, 0)
			fillCorner.Parent = fill

			local thumb = Instance.new("Frame")
			thumb.AnchorPoint = Vector2.new(0.5, 0.5)
			thumb.Size = UDim2.new(0, 16, 0, 16)
			thumb.BackgroundColor3 = Color3.fromRGB(240, 255, 248)
			thumb.BorderSizePixel = 0
			thumb.ZIndex = 11
			thumb.Parent = bar

			local thumbCorner = Instance.new("UICorner")
			thumbCorner.CornerRadius = UDim.new(1, 0)
			thumbCorner.Parent = thumb

			local function terapkanNilai(baru, panggilCallback)
				nilai = math.clamp(math.floor(baru + 0.5), minNilai, maxNilai)
				local rasio = (maxNilai == minNilai) and 0 or ((nilai - minNilai) / (maxNilai - minNilai))
				fill.Size = UDim2.new(rasio, 0, 1, 0)
				thumb.Position = UDim2.new(rasio, 0, 0.5, 0)
				local teksBaru = teksLabel .. ": " .. tostring(nilai)
				labelUtama.Text = teksBaru
				labelBayangan.Text = teksBaru
				if panggilCallback and saatUbah then
					saatUbah(nilai)
				end
			end

			local sedangGeser = false
			local function geserDariX(posX)
				if bar.AbsoluteSize.X <= 0 then
					return
				end
				local rasio = math.clamp((posX - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
				terapkanNilai(minNilai + (maxNilai - minNilai) * rasio, true)
			end

			bar.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					sedangGeser = true
					geserDariX(input.Position.X)
				end
			end)
			UserInputService.InputChanged:Connect(function(input)
				if sedangGeser and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
					geserDariX(input.Position.X)
				end
			end)
			UserInputService.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					sedangGeser = false
				end
			end)

			terapkanNilai(nilai, false)

			return {
				set = function(nilaiBaru)
					terapkanNilai(nilaiBaru, false)
				end,
				get = function()
					return nilai
				end,
			}
		end

		return tab
	end

	return menu
end

return ZamrudUI
