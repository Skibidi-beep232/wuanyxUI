local _0xE6BA = {}
_0xE6BA.__index = _0xE6BA
_0xE6BA.Version =string.char(51,46,49,46,48)_0xE6BA.Name =string.char(86,101,110,121,120,32,77,111,100,100,101,100)_0xE6BA.Build =string.char(70,97,115,116,66,111,111,116,45,51,49,48,45,86,105,114,116,117,97,108,105,122,101,100)_0xE6BA.SourceBytes = 0
local _0x55FD = game:GetService(string.char(80,108,97,121,101,114,115))
local _0x5BAE = game:GetService(string.char(85,115,101,114,73,110,112,117,116,83,101,114,118,105,99,101))
local _0x8ED5 = game:GetService(string.char(84,119,101,101,110,83,101,114,118,105,99,101))
local _0xF150 = game:GetService(string.char(84,101,120,116,83,101,114,118,105,99,101))
local _0x4EA8 = game:GetService(string.char(72,116,116,112,83,101,114,118,105,99,101))
local _0x66B0 = game:GetService(string.char(87,111,114,107,115,112,97,99,101))
local _0x7727 = game:GetService(string.char(82,117,110,83,101,114,118,105,99,101))
local _0x3EFB = game:GetService(string.char(83,116,97,116,115))
local _0x84DE = {}
_0x84DE.__index = _0x84DE
local _0x22B5 = {}
_0x22B5.__index = _0x22B5
local _0x988C = {}
_0x988C.__index = _0x988Clocal _0xED25 = {
Success = Color3.fromRGB(68, 214, 118),
Warn = Color3.fromRGB(245, 176, 65),
Danger = Color3.fromRGB(235, 87, 87),
Info = Color3.fromRGB(88, 166, 255),
Idle = Color3.fromRGB(145, 152, 165),
Placeholder = Color3.fromRGB(136, 144, 158),
RingIdle = Color3.fromRGB(96, 104, 118),
BannerBlue = Color3.fromRGB(36, 74, 138),
Hairline = Color3.fromRGB(255, 255, 255),
}
local function _0x8303(_0xB9F8, _0x2B8D, _0x0FF8)
local _0x8BF3 = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0x8BF3.Color = _0x0FF8 or _0xED25.Hairline
_0x8BF3.Thickness = 1
_0x8BF3.Transparency = _0x2B8D ~= nil and _0x2B8D or 0.9
_0x8BF3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_0x8BF3.Parent = _0xB9F8
return _0x8BF3
end
local _0x405Blocal function _0xB87B(_0x560B, _0xB9F8, _0xF233)
if not _0x560B or not _0xB9F8 or not _0xF233 or not _0xF233._track then return end
local _0xE73A = (_0xB9F8:IsA(string.char(73,109,97,103,101,66,117,116,116,111,110)) or _0xB9F8:IsA(string.char(73,109,97,103,101,76,97,98,101,108))) andstring.char(73,109,97,103,101,67,111,108,111,114,51)orstring.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51)_0xF233:_track(_0xB9F8.MouseEnter:Connect(function()
if not _0xF233._destroyed and _0xB9F8.Parent then
_0x405B(_0xB9F8, 0.12, { [_0xE73A] = _0x560B.Theme.LightContrast }, nil, nil, _0x560B)
end
end))
_0xF233:_track(_0xB9F8.MouseLeave:Connect(function()
if not _0xF233._destroyed and _0xB9F8.Parent then
_0x405B(_0xB9F8, 0.14, { [_0xE73A] = _0x560B.Theme.DarkContrast }, nil, nil, _0x560B)
end
end))
end
local _0xB436 = {
Background = Color3.fromRGB(12, 14, 18),
Glow = Color3.fromRGB(2, 4, 10),
Accent = Color3.fromRGB(7, 8, 11),
LightContrast = Color3.fromRGB(19, 23, 30),
DarkContrast = Color3.fromRGB(9, 11, 15),
TextColor = Color3.fromRGB(238, 243, 252),
ModernAccent = Color3.fromRGB(255, 255, 255),
}local _0xF11A = {
_0x5668 = _0xB436,
classic = {
Background = Color3.fromRGB(24, 24, 24),
Glow = Color3.fromRGB(0, 0, 0),
Accent = Color3.fromRGB(10, 10, 10),
LightContrast = Color3.fromRGB(20, 20, 20),
DarkContrast = Color3.fromRGB(14, 14, 14),
TextColor = Color3.fromRGB(255, 255, 255),
ModernAccent = Color3.fromRGB(104, 166, 185),
},
cobalt = {
Background = Color3.fromRGB(18, 22, 32),
Glow = Color3.fromRGB(8, 16, 36),
Accent = Color3.fromRGB(12, 16, 26),
LightContrast = Color3.fromRGB(28, 34, 48),
DarkContrast = Color3.fromRGB(15, 19, 28),
TextColor = Color3.fromRGB(238, 244, 255),
ModernAccent = Color3.fromRGB(88, 156, 255),
},
ember = {
Background = Color3.fromRGB(28, 20, 18),
Glow = Color3.fromRGB(36, 10, 6),
Accent = Color3.fromRGB(18, 12, 10),
LightContrast = Color3.fromRGB(40, 28, 24),
DarkContrast = Color3.fromRGB(22, 15, 13),
TextColor = Color3.fromRGB(255, 242, 235),
ModernAccent = Color3.fromRGB(240, 118, 68),
},
amethyst = {
Background = Color3.fromRGB(24, 18, 32),
Glow = Color3.fromRGB(24, 8, 40),
Accent = Color3.fromRGB(16, 11, 24),
LightContrast = Color3.fromRGB(36, 26, 48),
DarkContrast = Color3.fromRGB(20, 14, 28),
TextColor = Color3.fromRGB(246, 238, 255),
ModernAccent = Color3.fromRGB(178, 122, 255),
},
frost = {
Background = Color3.fromRGB(20, 28, 32),
Glow = Color3.fromRGB(10, 28, 34),
Accent = Color3.fromRGB(13, 19, 23),
LightContrast = Color3.fromRGB(30, 42, 48),
DarkContrast = Color3.fromRGB(16, 22, 26),
TextColor = Color3.fromRGB(236, 250, 255),
ModernAccent = Color3.fromRGB(102, 214, 232),
},
rose = {
Background = Color3.fromRGB(30, 19, 24),
Glow = Color3.fromRGB(38, 8, 20),
Accent = Color3.fromRGB(20, 11, 16),
LightContrast = Color3.fromRGB(42, 27, 34),
DarkContrast = Color3.fromRGB(24, 14, 19),
TextColor = Color3.fromRGB(255, 238, 245),
ModernAccent = Color3.fromRGB(240, 110, 158),
},
}local _0xD2DF = nil
local _0x7620 = 48
local _0xCA15 = { home = nil, _0x545C = nil, combat = nil, _0x1F81 = nil }
local function _0x4BB3(moduleOrFn, defaultSize)
if type(moduleOrFn) ==string.char(116,97,98,108,101)and type(moduleOrFn.GetAsset) ==string.char(102,117,110,99,116,105,111,110)then
_0xD2DF = moduleOrFn
elseif type(moduleOrFn) ==string.char(102,117,110,99,116,105,111,110)then
_0xD2DF = { GetAsset = moduleOrFn }
else
_0xD2DF = nil
end
if tonumber(defaultSize) then _0x7620 = tonumber(defaultSize) end
return _0xD2DF ~= nil
end
local function _0x4FCC(url, defaultSize)
if type(url) ~=string.char(115,116,114,105,110,103)or url ==""then return false,string.char(73,110,118,97,108,105,100,32,76,117,99,105,100,101,32,85,82,76)end
local _0xFF0E, _0xE8FA = pcall(function() return game:HttpGet(url) end)
if not _0xFF0E or type(_0xE8FA) ~=string.char(115,116,114,105,110,103)or #_0xE8FA == 0 then
return false,string.char(70,97,105,108,101,100,32,116,111,32,100,111,119,110,108,111,97,100,32,76,117,99,105,100,101,32,109,111,100,117,108,101)end
local _0xB19F, _0xB63D = loadstring(_0xE8FA)
if type(_0xB19F) ~=string.char(102,117,110,99,116,105,111,110)then return false,string.char(76,117,99,105,100,101,32,99,111,109,112,105,108,101,32,101,114,114,111,114,58,32).. tostring(_0xB63D) end
local _0xD40C, _0x6958 = pcall(_0xB19F)
if not _0xD40C then return false,string.char(76,117,99,105,100,101,32,114,117,110,116,105,109,101,32,101,114,114,111,114,58,32).. tostring(_0x6958) end
local _0x4140 = _0x4BB3(_0x6958, defaultSize)
return _0x4140, _0x4140 and _0x6958 orstring.char(76,117,99,105,100,101,32,109,111,100,117,108,101,32,109,105,115,115,105,110,103,32,71,101,116,65,115,115,101,116,40,41)end
local function _0x629A(name, assetOrSpec)
if type(name) ==string.char(115,116,114,105,110,103)and name ~=""and assetOrSpec ~= nil then
_0xCA15[name:lower()] = assetOrSpec
end
end
local function _0x88DA(_0x30D8)
if type(_0x30D8) ==string.char(115,116,114,105,110,103)then
local _0x43D7 = _0xCA15[_0x30D8:lower()]
if _0x43D7 ~= nil then return _0x43D7 end
end
return _0x30D8
end
local _0x8683 = {
Main =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,52,54,52,49,49,52,57,53,53,52),
Glow =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,53,48,50,56,56,53,55,48,56,52),
Pages =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,53,48,49,50,53,51,52,50,55,51),
TopBar =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,52,53,57,53,50,56,54,57,51,51),
Module =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,53,48,50,56,56,53,55,52,55,50),
SliderCircle =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,52,54,48,56,48,50,48,48,53,52),
}
local _0x56B2 = Rect.new(2, 2, 298, 298)
local _0x3015 = Rect.new(4, 4, 296, 296)
local _0xE7AD = {
Background = true,
Glow = true,
Accent = true,
LightContrast = true,
DarkContrast = true,
TextColor = true,
ModernAccent = true,
}local _0x3F13 = 0
local _0xD73D = {}
local _0x1EB4 = 0
local function _0xA88B(_0xBB8A, ...)
if type(_0xBB8A) ~=string.char(102,117,110,99,116,105,111,110)then return end
local _0x06CB, _0xE841 = pcall(_0xBB8A, ...)
if not _0x06CB then
local _0x5F7F = os.clock()
local _0x64FB = tostring(_0xE841)
_0xD73D = _0xD73D or {}
if not _0xD73D[_0x64FB] or (_0x5F7F - _0xD73D[_0x64FB] >= 1.5) then
local _0x6EFE = _0x1EB4 > 0 and (string.char(32,40,43).. tostring(_0x1EB4) ..string.char(32,115,117,112,112,114,101,115,115,101,100,41)) or""warn(string.char(91,86,101,110,121,120,32,77,111,100,100,101,100,93,32,67,97,108,108,98,97,99,107,32,101,114,114,111,114,58,32).. _0x64FB .. _0x6EFE)
_0xD73D[_0x64FB] = _0x5F7F
_0x3F13 = _0x5F7F
_0x1EB4 = 0
else
_0x1EB4 += 1
end
end
endlocal function _0x1C10(_0xC88D)
if type(_0xC88D) ~=string.char(116,97,98,108,101)then return end
for i = 1, #_0xC88D do
local _0xF255 = _0xC88D[i]
_0xC88D[i] = nil
if _0xF255 and type(_0xF255.Disconnect) ==string.char(102,117,110,99,116,105,111,110)then pcall(_0xF255.Disconnect, _0xF255) end
end
end
local function _0x6D4C(_0xC88D)
if type(_0xC88D) ~=string.char(116,97,98,108,101)then return end
for i = 1, #_0xC88D do
local _0xC4FB = _0xC88D[i]
_0xC88D[i] = nil
if _0xC4FB and typeof(_0xC4FB) ==string.char(73,110,115,116,97,110,99,101)and _0xC4FB.Parent then pcall(_0xC4FB.Destroy, _0xC4FB) end
end
endlocal function _0xB705(factory, resetFn, maxSize)
local _0x39B7 = {}
local _0x1D2D = tonumber(maxSize) or 64
return {
acquire = function(...)
local _0xC4FB = table.remove(_0x39B7)
if _0xC4FB then
if resetFn then resetFn(_0xC4FB, ...) end
return _0xC4FB
end
return factory(...)
end,
release = function(_0xC4FB)
if _0xC4FB == nil then return end
if #_0x39B7 < _0x1D2D then
_0x39B7[#_0x39B7 + 1] = _0xC4FB
elseif typeof(_0xC4FB) ==string.char(73,110,115,116,97,110,99,101)then
pcall(_0xC4FB.Destroy, _0xC4FB)
end
end,
clear = function()
for i = #_0x39B7, 1, -1 do
local _0xC4FB = _0x39B7[i]
_0x39B7[i] = nil
if typeof(_0xC4FB) ==string.char(73,110,115,116,97,110,99,101)then pcall(_0xC4FB.Destroy, _0xC4FB) end
end
end,
_0x7E46 = function() return #_0x39B7 end,
}
endlocal _0x1DEE = 1024
local _0xADDC = {}
local _0xE950 = {}
local _0xBDFC = 1
local function _0xC373(_0xF999, fontSize, fontEnum, maxWidth)
local _0x16B3 = tostring(_0xF999 or"")
local _0x9A9D = tonumber(fontSize) or 12
local _0xB19F = fontEnum or Enum.Font.Gotham
local _0x6632 = tonumber(maxWidth) or 10000
local _0xA767 = tostring(_0xB19F.Name) ..string.char(124).. tostring(_0x9A9D) ..string.char(124).. tostring(_0x6632) ..string.char(124).. _0x16B3
local _0xB850 = _0xADDC[_0xA767]
if _0xB850 then return _0xB850 end
local _0x06CB, _0x7E46 = pcall(function()
return _0xF150:GetTextSize(_0x16B3, _0x9A9D, _0xB19F, Vector2.new(_0x6632, 10000))
end)
local _0x9D45 = _0x06CB and _0x7E46 or Vector2.new(#_0x16B3 * _0x9A9D * 0.55, _0x9A9D + 2)
_0xADDC[_0xA767] = _0x9D45
_0xE950[#_0xE950 + 1] = _0xA767
if #_0xE950 - _0xBDFC + 1 > _0x1DEE then
local _0x868F = _0xE950[_0xBDFC]
_0xE950[_0xBDFC] = nil
_0xBDFC += 1
if _0x868F then _0xADDC[_0x868F] = nil end
if _0xBDFC > 256 then
local _0x1BAC = {}
for i = _0xBDFC, #_0xE950 do
_0x1BAC[#_0x1BAC + 1] = _0xE950[i]
end
_0xE950 = _0x1BAC
_0xBDFC = 1
end
end
return _0x9D45
endlocal _0x94B1 = 16
local _0xD277 = {}
local _0x0F15 = {}
local _0x9DDE = {}
local _0x8B33 = setmetatable({}, { __mode =string.char(107)})
local _0x56DC =string.char(86,101,110,121,120,65,115,115,101,116,115)local _0x68C4 = 0
local _0x6333 = 0
local _0x04E9 = setmetatable({}, { __mode =string.char(107)})local function _0x5BAD(_0xA767)
for i = #_0x0F15, 1, -1 do
if _0x0F15[i] == _0xA767 then
table.remove(_0x0F15, i)
break
end
end
_0x0F15[#_0x0F15 + 1] = _0xA767
while #_0x0F15 > _0x94B1 do
local _0xDE8F = table.remove(_0x0F15, 1)
if _0xDE8F then _0xD277[_0xDE8F] = nil end
end
end
local function _0x3D67()
if type(isfolder) ==string.char(102,117,110,99,116,105,111,110)and type(makefolder) ==string.char(102,117,110,99,116,105,111,110)then
local _0x06CB, _0xC87D = pcall(isfolder, _0x56DC)
if _0x06CB and not _0xC87D then pcall(makefolder, _0x56DC) end
end
end
local function _0xEA53(cacheKey, urlOrId, targetInstance, propertyName, onSettled)
if targetInstance and propertyName then _0x8B33[targetInstance] = cacheKey end
local _0xB850 = _0xD277[cacheKey]
if _0xB850 then
_0x68C4 += 1
_0x5BAD(cacheKey)
if targetInstance and targetInstance.Parent and _0x8B33[targetInstance] == cacheKey then
pcall(function() targetInstance[propertyName] = _0xB850 end)
_0x8B33[targetInstance] = nil
end
if type(onSettled) ==string.char(102,117,110,99,116,105,111,110)then onSettled(_0xB850, nil) end
return _0xB850
end
if type(urlOrId) ~=string.char(115,116,114,105,110,103)then
if type(onSettled) ==string.char(102,117,110,99,116,105,111,110)then onSettled(nil,string.char(105,110,118,97,108,105,100,95,117,114,108)) end
return nil
end
if urlOrId:match(string.char(94,114,98,120,97,115,115,101,116,105,100,58,47,47)) or urlOrId:match(string.char(94,114,98,120,116,104,117,109,98,58,47,47)) then
_0x68C4 += 1
_0xD277[cacheKey] = urlOrId
_0x5BAD(cacheKey)
if targetInstance and targetInstance.Parent and _0x8B33[targetInstance] == cacheKey then
pcall(function() targetInstance[propertyName] = urlOrId end)
_0x8B33[targetInstance] = nil
end
if type(onSettled) ==string.char(102,117,110,99,116,105,111,110)then onSettled(urlOrId, nil) end
return urlOrId
endlocal _0x1F23 = getcustomasset or getsynasset
local _0x19AC = _0x56DC ..string.char(47).. tostring(cacheKey):gsub(string.char(91,94,37,119,95,37,45,37,46,93),string.char(95))
if type(_0x1F23) ==string.char(102,117,110,99,116,105,111,110)and type(isfile) ==string.char(102,117,110,99,116,105,111,110)then
local _0xFB1F, _0xC87D = pcall(isfile, _0x19AC)
if _0xFB1F and _0xC87D then
local _0x4B01, _0x1498 = pcall(_0x1F23, _0x19AC)
if _0x4B01 and _0x1498 then
_0x68C4 += 1
_0xD277[cacheKey] = _0x1498
_0x5BAD(cacheKey)
if targetInstance and targetInstance.Parent and _0x8B33[targetInstance] == cacheKey then
pcall(function() targetInstance[propertyName] = _0x1498 end)
_0x8B33[targetInstance] = nil
end
if type(onSettled) ==string.char(102,117,110,99,116,105,111,110)then onSettled(_0x1498, nil) end
return _0x1498
end
end
endif _0x9DDE[cacheKey] then
_0x68C4 += 1
local _0x0A4A = _0x9DDE[cacheKey]
_0x0A4A[#_0x0A4A + 1] = {
_0x0188 = targetInstance,
_0xE73A = propertyName,
cb = onSettled,
}
return nil
end
_0x6333 += 1
_0x9DDE[cacheKey] = {}
task.spawn(function()
local _0xFC01 = nil
local _0xE841 = nil
local _0xFF0E, _0xE8FA = pcall(function() return game:HttpGet(urlOrId) end)
if _0xFF0E and type(_0xE8FA) ==string.char(115,116,114,105,110,103)and #_0xE8FA > 0 then
if type(_0x1F23) ==string.char(102,117,110,99,116,105,111,110)and type(writefile) ==string.char(102,117,110,99,116,105,111,110)then
_0x3D67()
if pcall(writefile, _0x19AC, _0xE8FA) then
local _0x4B01, _0x7043 = pcall(_0x1F23, _0x19AC)
if _0x4B01 and _0x7043 then
_0xFC01 = _0x7043
else
_0xE841 =string.char(99,117,115,116,111,109,97,115,115,101,116,95,102,97,105,108,101,100)end
else
_0xE841 =string.char(119,114,105,116,101,102,105,108,101,95,102,97,105,108,101,100)end
else
_0xE841 =string.char(110,111,95,99,117,115,116,111,109,97,115,115,101,116,95,97,112,105)end
else
_0xE841 =string.char(104,116,116,112,95,102,97,105,108,101,100)end
local _0x0A4A = _0x9DDE[cacheKey]
_0x9DDE[cacheKey] = nil
if _0xFC01 then
_0xD277[cacheKey] = _0xFC01
_0x5BAD(cacheKey)
if targetInstance and targetInstance.Parent and _0x8B33[targetInstance] == cacheKey then
pcall(function() targetInstance[propertyName] = _0xFC01 end)
_0x8B33[targetInstance] = nil
end
end
if type(onSettled) ==string.char(102,117,110,99,116,105,111,110)then onSettled(_0xFC01, _0xE841) end
if _0x0A4A then
for i = 1, #_0x0A4A do
local _0xBF86 = _0x0A4A[i]
if _0xFC01 and _0xBF86.inst and _0xBF86.inst.Parent and _0x8B33[_0xBF86.inst] == cacheKey then
pcall(function() _0xBF86.inst[_0xBF86.prop] = _0xFC01 end)
_0x8B33[_0xBF86.inst] = nil
end
if type(_0xBF86.cb) ==string.char(102,117,110,99,116,105,111,110)then _0xBF86.cb(_0xFC01, _0xE841) end
end
end
end)
return nil
endlocal _0xDEA2 = {}
local function _0x0F7C(url, timeoutSeconds)
if type(url) ~=string.char(115,116,114,105,110,103)or url ==""then return nil,string.char(73,110,118,97,108,105,100,32,85,82,76)end
if _0xDEA2[url] ~= nil then return _0xDEA2[url] end
local _0x4F24 = tonumber(timeoutSeconds) or 5
local _0x43EA, _0x37CF, _0x7EDC = false, false, nil
task.spawn(function()
local _0x06CB, _0x9D45 = pcall(function()
local _0x0FC2 = game:HttpGet(url)
local _0x11AE, _0xB63D = loadstring(_0x0FC2)
if not _0x11AE then error(_0xB63D) end
return _0x11AE()
end)
_0x37CF, _0x7EDC = _0x06CB, _0x9D45
_0x43EA = true
end)
local _0xAE01 = os.clock()
while not _0x43EA and (os.clock() - _0xAE01) < _0x4F24 do
task.wait()
end
if not _0x43EA then return nil,string.char(84,105,109,101,111,117,116)end
if not _0x37CF then return nil, tostring(_0x7EDC) end
_0xDEA2[url] = _0x7EDC
return _0x7EDC
end_0xE6BA.measureText = _0xC373
_0xE6BA.createPool = _0xB705
_0xE6BA.loadModule = _0x0F7C
_0xE6BA.Themes = _0xF11A
_0xE6BA.registerIcon = _0x629A
_0xE6BA.resolveIcon = _0x88DA
_0xE6BA.setLucide = _0x4BB3
_0xE6BA.loadLucide = _0x4FCC
local function _0xE4C3(_0xBB8A, ...)
if type(_0xBB8A) ~=string.char(102,117,110,99,116,105,111,110)then return true end
local _0x9D45 = table.pack(pcall(_0xBB8A, ...))
if not _0x9D45[1] then
warn(string.char(91,86,101,110,121,120,32,77,111,100,100,101,100,93,32,67,97,108,108,98,97,99,107,32,101,114,114,111,114,58,32).. tostring(_0x9D45[2]))
return false, _0x9D45[2]
end
return true, table.unpack(_0x9D45, 2, _0x9D45.n)
end
local function _0x4A9B(className, parent, properties)
local _0x855D = Instance.new(className)
for property, _0x30D8 in pairs(properties or {}) do
_0x855D[property] = _0x30D8
end
if parent then _0x855D.Parent = parent end
return _0x855D
endlocal function _0x11D1(explicitParent)
local _0x6BB2 = {}
local _0xBFB0 = {}
local function _0x0220(parent)
if typeof(parent) ==string.char(73,110,115,116,97,110,99,101)and not _0xBFB0[parent] then
_0xBFB0[parent] = true
table.insert(_0x6BB2, parent)
end
end
_0x0220(explicitParent)
local _0x1942, _0x5F05 = pcall(function()
if type(gethui) ==string.char(102,117,110,99,116,105,111,110)then return gethui() end
if type(get_hidden_gui) ==string.char(102,117,110,99,116,105,111,110)then return get_hidden_gui() end
return nil
end)
if _0x1942 then _0x0220(_0x5F05) end
local _0x1D18, _0x5EAD = pcall(function()
return game:GetService(string.char(67,111,114,101,71,117,105))
end)
local _0xDBFF = _0x55FD.LocalPlayer
local _0x2F01
if _0xDBFF then
pcall(function()
_0x2F01 = _0xDBFF:WaitForChild(string.char(80,108,97,121,101,114,71,117,105), 5)
end)
end
if _0x7727:IsStudio() then
_0x0220(_0x2F01)
if _0x1D18 then _0x0220(_0x5EAD) end
else
if _0x1D18 then _0x0220(_0x5EAD) end
_0x0220(_0x2F01)
end
return _0x6BB2
end
local function _0xEED2(parentOverride, properties)
local _0x8B7C = Instance.new(string.char(83,99,114,101,101,110,71,117,105))
for property, _0x30D8 in pairs(properties or {}) do
local _0x06CB, _0xE841 = pcall(function()
_0x8B7C[property] = _0x30D8
end)
if not _0x06CB then
_0x8B7C:Destroy()
error(string.char(67,111,117,108,100,32,110,111,116,32,115,101,116,32,83,99,114,101,101,110,71,117,105,32,112,114,111,112,101,114,116,121,32).. tostring(property) ..string.char(58,32).. tostring(_0xE841))
end
end
local _0x4712 = {}
for _0xEDF8, parent in ipairs(_0x11D1(parentOverride)) do
local _0x06CB, _0xE841 = pcall(function()
_0x8B7C.Parent = parent
end)
if _0x06CB then return _0x8B7C end
table.insert(_0x4712, tostring(_0xE841))
end
_0x8B7C:Destroy()
error(string.char(86,101,110,121,120,32,99,111,117,108,100,32,110,111,116,32,112,97,114,101,110,116,32,105,116,115,32,83,99,114,101,101,110,71,117,105,46,32,84,114,105,101,100,32,103,101,116,104,117,105,47,67,111,114,101,71,117,105,47,80,108,97,121,101,114,71,117,105,46,32).. table.concat(_0x4712,string.char(32,124,32)))
endlocal _0x6C9A = {}
local function _0xD2F8(_0x06C2, _0x07E8, direction)
local _0x597C = _0x06C2 or 0.18
local _0x16B3 = _0x07E8 or Enum.EasingStyle.Quad
local _0x27BD = direction or Enum.EasingDirection.Out
local _0xA767 = tostring(_0x597C) ..string.char(124).. _0x16B3.Name ..string.char(124).. _0x27BD.Name
local _0x1F81 = _0x6C9A[_0xA767]
if not _0x1F81 then
_0x1F81 = TweenInfo.new(_0x597C, _0x16B3, _0x27BD)
_0x6C9A[_0xA767] = _0x1F81
end
return _0x1F81
endlocal function _0xC6FC(_0x855D, _0x560B)
if _0x855D and _0x560B then _0x04E9[_0x855D] = _0x560B end
end
local function _0x4D36(_0x855D, explicitUi)
if explicitUi then return explicitUi end
local _0x356F = _0x855D
local _0x5295 = 0
while _0x356F and _0x5295 < 8 do
local _0x5236 = _0x04E9[_0x356F]
if _0x5236 then return _0x5236 end
_0x356F = _0x356F.Parent
_0x5295 += 1
end
return nil
end
_0x405B = function(_0x855D, _0x06C2, properties, _0x07E8, direction, explicitUi)
if not _0x855D or not _0x855D.Parent then return nil end
local _0x5236 = _0x4D36(_0x855D, explicitUi)
local _0x81CB = _0x5236 and _0x5236._reducedMotion == true or false
local _0x3B12 = _0x5236 and _0x5236._performanceMode orstring.char(78,111,114,109,97,108)local _0x6AF4 = _0x06C2
if _0x3B12 ==string.char(80,101,114,102,111,114,109,97,110,99,101)and _0x6AF4 and _0x6AF4 > 0 then _0x6AF4 = _0x6AF4 * 0.5 end
if _0x81CB or (_0x6AF4 and _0x6AF4 <= 0) then
for property, _0x30D8 in pairs(properties) do
pcall(function()
_0x855D[property] = _0x30D8
end)
end
return nil
end
local _0xA4F5, _0x5DB4 = pcall(function()
return _0x8ED5:Create(_0x855D, _0xD2F8(_0x6AF4, _0x07E8, direction), properties)
end)
if not _0xA4F5 or not _0x5DB4 then
local _0x5F7F = os.clock()
if _0x5F7F - _0x3F13 >= 0.5 then
warn(string.char(91,86,101,110,121,120,93,32,84,119,101,101,110,32,115,107,105,112,112,101,100,32,111,110,32).. tostring(_0x855D.Name) ..string.char(58,32).. tostring(_0x5DB4))
_0x3F13 = _0x5F7F
end
return nil
end
if _0x5236 and _0x5236._tweens then _0x5236._tweens[_0x5DB4] = true end
pcall(function() _0x5DB4:Play() end)
return _0x5DB4
endlocal _0x8A23 =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,53,48,50,56,56,53,55,52,55,50)local _0xCFB2 = Rect.new(2, 2, 298, 298)
local function _0x8F88(parent, name, _0xF5AF, imageColor)
return _0x4A9B(string.char(73,109,97,103,101,66,117,116,116,111,110), parent, {
Name = name,
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.new(1, 0, 0, _0xF5AF or 30),
ZIndex = 2,
Image = _0x8A23,
ImageColor3 = imageColor,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0xCFB2,
})
endlocal function _0x08B4(_0x855D, shrink)
if not _0x855D or not _0x855D.Parent then return end
local _0x2CC2 = shrink or 10
local _0x6685 = _0x855D:FindFirstChild(string.char(86,101,110,121,120,80,111,112))
if not _0x6685 then
_0x6685 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x855D, {
Name =string.char(86,101,110,121,120,80,111,112),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Image = _0x855D.Image,
ImageColor3 = _0x855D.ImageColor3,
ScaleType = _0x855D.ScaleType,
SliceCenter = _0x855D.SliceCenter,
ZIndex = _0x855D.ZIndex,
Visible = false,
})
else
_0x6685.ImageColor3 = _0x855D.ImageColor3
end
local _0xE5D1 = _0x855D.Size
_0x6685.Size = UDim2.new(_0xE5D1.X.Scale, _0xE5D1.X.Offset - _0x2CC2, _0xE5D1.Y.Scale, _0xE5D1.Y.Offset - _0x2CC2)
_0x6685.Visible = true
_0x855D.ImageTransparency = 1
_0x405B(_0x6685, 0.2, { Size = _0xE5D1 })
task.delay(0.2, function()
if _0x855D and _0x855D.Parent then _0x855D.ImageTransparency = 0 end
if _0x6685 and _0x6685.Parent then _0x6685.Visible = false end
end)
end
local function _0x3BF7(_0x30D8, fallback)
if type(_0x30D8) ==string.char(116,97,98,108,101)then return tostring(_0x30D8.title or fallback orstring.char(85,110,116,105,116,108,101,100)), _0x30D8 end
return tostring(_0x30D8 or fallback orstring.char(85,110,116,105,116,108,101,100)), {}
end
local function _0x11C6(_0x30D8)
return tonumber(string.format(string.char(37,46,54,102), _0x30D8)) or _0x30D8
endlocal function _0x7627(_0x30D8, _0x891B)
local _0x191F = tonumber(_0x30D8) or 0
local _0xA39C = math.floor(math.clamp(tonumber(_0x891B) or 0, 0, 6))
local _0xF98D =string.char(37)..string.char(46).. tostring(_0xA39C) ..string.char(102)local _0x06CB, _0xCD50 = pcall(string.format, _0xF98D, _0x191F)
if _0x06CB then return _0xCD50 end
return tostring(_0x191F)
endlocal function _0x9612(_0x30D8)
if type(_0x30D8) ==string.char(110,117,109,98,101,114)then
if _0x30D8 > 0 then returnstring.char(114,98,120,97,115,115,101,116,105,100,58,47,47).. tostring(math.floor(_0x30D8)) end
return nil
end
if type(_0x30D8) ~=string.char(115,116,114,105,110,103)then return nil end
_0x30D8 = _0x30D8:match(string.char(94,37,115,42,40,46,45,41,37,115,42,36)) or""if _0x30D8 ==""then return nil end
if _0x30D8:match(string.char(94,114,98,120,97,115,115,101,116,105,100,58,47,47)) or _0x30D8:match(string.char(94,114,98,120,116,104,117,109,98,58,47,47)) or _0x30D8:match(string.char(94,114,98,120,97,115,115,101,116,58,47,47)) then
return _0x30D8
end
if _0x30D8:match(string.char(94,37,100,43,36)) then returnstring.char(114,98,120,97,115,115,101,116,105,100,58,47,47).. _0x30D8 end
return nil
endlocal function _0x2823(_0x30D8, sizeOverride)
if _0x30D8 == nil then return nil end
if type(_0x30D8) ==string.char(115,116,114,105,110,103)then
local _0xFC01 = _0x88DA(_0x30D8)
if _0xFC01 ~= _0x30D8 then return _0x2823(_0xFC01, sizeOverride) end
local _0xC922 = _0x30D8:match(string.char(94,108,117,99,105,100,101,58,40,91,37,119,95,37,45,93,43,41,36))
if _0xC922 and _0xD2DF then
local _0x06CB, _0xCDA5 = pcall(_0xD2DF.GetAsset, _0xD2DF, _0xC922, sizeOverride or _0x7620)
if _0x06CB and type(_0xCDA5) ==string.char(116,97,98,108,101)then
local _0x962D = _0x9612(_0xCDA5.Url or _0xCDA5.Image or _0xCDA5.Id)
if _0x962D then
return {
Image = _0x962D,
ImageRectOffset = _0xCDA5.ImageRectOffset,
ImageRectSize = _0xCDA5.ImageRectSize,
}
end
end
end
local _0xF794 = _0x9612(_0x30D8)
if _0xF794 then return { Image = _0xF794 } end
return nil
elseif type(_0x30D8) ==string.char(110,117,109,98,101,114)then
local _0xF794 = _0x9612(_0x30D8)
return _0xF794 and { Image = _0xF794 } or nil
elseif type(_0x30D8) ==string.char(116,97,98,108,101)then
local _0x962D = _0x9612(_0x30D8.Image or _0x30D8.Url or _0x30D8.Id or _0x30D8.image or _0x30D8.url)
if _0x962D then
return {
Image = _0x962D,
ImageRectOffset = _0x30D8.ImageRectOffset or _0x30D8.offset,
ImageRectSize = _0x30D8.ImageRectSize or _0x30D8.rectSize or _0x30D8.size,
}
end
end
return nil
end
local function _0x4B7B(imageLabel, spec)
if not imageLabel or not spec then return end
imageLabel.Image = spec.Image or""if typeof(spec.ImageRectOffset) ==string.char(86,101,99,116,111,114,50)then
imageLabel.ImageRectOffset = spec.ImageRectOffset
else
imageLabel.ImageRectOffset = Vector2.zero
end
if typeof(spec.ImageRectSize) ==string.char(86,101,99,116,111,114,50)then
imageLabel.ImageRectSize = spec.ImageRectSize
else
imageLabel.ImageRectSize = Vector2.zero
end
end
_0xE6BA.getIcon = _0x2823local function _0xDBC3(parent, _0xF999, _0x7E46, _0x0FF8, font, alignment)
local _0xEE58 = (parent and parent:IsA(string.char(71,117,105,79,98,106,101,99,116))) and (parent.ZIndex + 1) or 2
return _0x4A9B(string.char(84,101,120,116,76,97,98,101,108), parent, {
BackgroundTransparency = 1,
BorderSizePixel = 0,
Font = font or Enum.Font.Gotham,
Text = tostring(_0xF999 or""),
TextColor3 = _0x0FF8 or Color3.fromRGB(255, 255, 255),
TextSize = _0x7E46 or 12,
TextXAlignment = alignment or Enum.TextXAlignment.Left,
TextYAlignment = Enum.TextYAlignment.Center,
ZIndex = _0xEE58,
})
end
local function _0x312D(_0x050E, _0x42D7, _0xAB2E, valueType, _0x2BF2)
local _0x560B = _0x050E.page.library
_0x560B._controlIndex = _0x560B._controlIndex + 1
local _0x56BE = tostring(_0x42D7 orstring.char(67,111,110,116,114,111,108)):gsub(string.char(91,94,37,119,95,37,45,93),string.char(95))
local _0xF8D6 = type(_0x2BF2) ==string.char(115,116,114,105,110,103)and _0x2BF2 ~=""local _0xA767
if _0xF8D6 then
_0xA767 = _0x2BF2
else
local _0x37F8 = tostring(_0x050E.page and _0x050E.page.title orstring.char(80,97,103,101)):gsub(string.char(91,94,37,119,95,37,45,93),string.char(95))
local _0xF780 = tostring(_0x050E.title orstring.char(83,101,99,116,105,111,110)):gsub(string.char(91,94,37,119,95,37,45,93),string.char(95))
_0x050E._keyCounts = _0x050E._keyCounts or {}
local _0x48A3 = _0x37F8 ..string.char(58,58).. _0xF780 ..string.char(58,58).. _0x56BE
local _0xD51E = (_0x050E._keyCounts[_0x48A3] or 0) + 1
_0x050E._keyCounts[_0x48A3] = _0xD51E
_0xA767 = _0xD51E == 1 and _0x48A3 or (_0x48A3 ..string.char(95).. tostring(_0xD51E))
end
local _0xF233 = {
Instance = _0xAB2E,
Options = {},
ConfigKey = _0xA767,
_section = _0x050E,
_type = valueType orstring.char(86,97,108,117,101),
_connections = {},_destroyed = false,
}
_0x560B._controls[_0xA767] = _0xF233
_0xF233.Options.title = tostring(_0x42D7 orstring.char(67,111,110,116,114,111,108))
_0xF233._pinned = false
_0xF233._baseLayoutOrder = #_0x050E._handles + 1
if _0xAB2E and _0xAB2E:IsA(string.char(71,117,105,79,98,106,101,99,116)) then _0xAB2E.LayoutOrder = _0xF233._baseLayoutOrder end
table.insert(_0x050E._handles, _0xF233)
function _0xF233:IsPinned()
return _0x2FB7._pinned == true
end
function _0xF233:SetPinned(pinned)
local _0x0F6A = pinned == true
if _0x2FB7._pinned == _0x0F6A then return _0x2FB7 end
_0x2FB7._pinned = _0x0F6A
if _0xAB2E and _0xAB2E:IsA(string.char(71,117,105,79,98,106,101,99,116)) then
if _0x0F6A then
_0x560B._pinOrderCounter = (_0x560B._pinOrderCounter or 0) + 1
_0xAB2E.LayoutOrder = -1000 + _0x560B._pinOrderCounter
local _0xF1C1 = _0xAB2E:FindFirstChild(string.char(86,101,110,121,120,80,105,110,77,97,114,107,101,114))
if not _0xF1C1 then
_0xF1C1 = _0x4A9B(string.char(70,114,97,109,101), _0xAB2E, {
Name =string.char(86,101,110,121,120,80,105,110,77,97,114,107,101,114),
BackgroundColor3 = _0x560B.Theme.ModernAccent,
BorderSizePixel = 0,
Position = UDim2.new(0, 1, 0, 4),
Size = UDim2.new(0, 2, 1, -8),
ZIndex = (_0xAB2E.ZIndex or 2) + 4,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0xF1C1, { CornerRadius = UDim.new(1, 0) })
_0x560B:_bindTheme(_0xF1C1,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(77,111,100,101,114,110,65,99,99,101,110,116))
end
_0xF1C1.Visible = true
else
_0xAB2E.LayoutOrder = _0x2FB7._baseLayoutOrder or 1
local _0xF1C1 = _0xAB2E:FindFirstChild(string.char(86,101,110,121,120,80,105,110,77,97,114,107,101,114))
if _0xF1C1 then _0xF1C1.Visible = false end
end
end
if _0x2FB7._section and _0x2FB7._section.Resize then _0x2FB7._section:Resize() end
return _0x2FB7
end
function _0xF233:TogglePin()
return _0x2FB7:SetPinned(not _0x2FB7._pinned)
end
function _0xF233:Pin()
return _0x2FB7:SetPinned(true)
end
function _0xF233:Unpin()
return _0x2FB7:SetPinned(false)
endfunction _0xF233:_track(_0x3B5E)
if _0x3B5E then
_0x2FB7._connections[_0x3B5E] = true
_0x560B._connections[_0x3B5E] = true
end
return _0x3B5E
end
function _0xF233:_disconnect()
for _0x3B5E in pairs(_0x2FB7._connections) do
pcall(function()
_0x3B5E:Disconnect()
end)
_0x560B._connections[_0x3B5E] = nil
end
table.clear(_0x2FB7._connections)
end
function _0xF233:OnChange(_0xB19F)
if type(_0xB19F) ~=string.char(102,117,110,99,116,105,111,110)then return _0x2FB7 end
local _0xA68C = _0x2FB7._callback
if type(_0xA68C) ==string.char(102,117,110,99,116,105,111,110)then
_0x2FB7._callback = function(...)
_0xA68C(...)
return _0xB19F(...)
end
else
_0x2FB7._callback = _0xB19F
end
return _0x2FB7
end
function _0xF233:AddCleanup(_0xF25B)
if _0xF25B == nil then return _0x2FB7 end
if _0x2FB7._destroyed then
if type(_0xF25B) ==string.char(102,117,110,99,116,105,111,110)then
pcall(_0xF25B)
elseif typeof(_0xF25B) ==string.char(82,66,88,83,99,114,105,112,116,67,111,110,110,101,99,116,105,111,110)then
pcall(function() _0xF25B:Disconnect() end)
elseif typeof(_0xF25B) ==string.char(73,110,115,116,97,110,99,101)then
pcall(function() if _0xF25B.Parent then _0xF25B:Destroy() end end)
elseif type(_0xF25B) ==string.char(116,97,98,108,101)then
if type(_0xF25B.Disconnect) ==string.char(102,117,110,99,116,105,111,110)then pcall(_0xF25B.Disconnect, _0xF25B)
elseif type(_0xF25B.Destroy) ==string.char(102,117,110,99,116,105,111,110)then pcall(_0xF25B.Destroy, _0xF25B)
elseif type(_0xF25B.Cancel) ==string.char(102,117,110,99,116,105,111,110)then pcall(_0xF25B.Cancel, _0xF25B) end
end
return _0x2FB7
end
_0x2FB7._cleanups = _0x2FB7._cleanups or {}
_0x2FB7._cleanups[#_0x2FB7._cleanups + 1] = _0xF25B
return _0x2FB7
end
function _0xF233:Destroy()
if _0x2FB7._destroyed then return end
_0x2FB7._destroyed = true
if _0x2FB7._cleanups then
for i = #_0x2FB7._cleanups, 1, -1 do
local _0xF25B = _0x2FB7._cleanups[i]
_0x2FB7._cleanups[i] = nil
if type(_0xF25B) ==string.char(102,117,110,99,116,105,111,110)then
pcall(_0xF25B)
elseif typeof(_0xF25B) ==string.char(82,66,88,83,99,114,105,112,116,67,111,110,110,101,99,116,105,111,110)then
pcall(function() _0xF25B:Disconnect() end)
elseif typeof(_0xF25B) ==string.char(73,110,115,116,97,110,99,101)then
pcall(function() if _0xF25B.Parent then _0xF25B:Destroy() end end)
elseif type(_0xF25B) ==string.char(116,97,98,108,101)then
if type(_0xF25B.Disconnect) ==string.char(102,117,110,99,116,105,111,110)then pcall(_0xF25B.Disconnect, _0xF25B)
elseif type(_0xF25B.Destroy) ==string.char(102,117,110,99,116,105,111,110)then pcall(_0xF25B.Destroy, _0xF25B)
elseif type(_0xF25B.Cancel) ==string.char(102,117,110,99,116,105,111,110)then pcall(_0xF25B.Cancel, _0xF25B) end
end
end
end
if _0x2FB7._gearClose then
if _0x560B._activeGearClose == _0x2FB7._gearClose then _0x560B._activeGearClose = nil end
pcall(_0x2FB7._gearClose)
_0x2FB7._gearClose = nil
end
if _0x2FB7._gearSection and _0x2FB7._gearSection._handles then
for i = #_0x2FB7._gearSection._handles, 1, -1 do
local _0xC63F = _0x2FB7._gearSection._handles[i]
if _0xC63F and _0xC63F.Destroy then pcall(_0xC63F.Destroy, _0xC63F) end
end
_0x2FB7._gearSection._destroyed = true
_0x2FB7._gearSection = nil
end
if _0x2FB7._gearDrawer then
if _0x560B._overlays then _0x560B._overlays[_0x2FB7._gearDrawer] = nil end
if _0x2FB7._gearDrawer.Parent then _0x2FB7._gearDrawer:Destroy() end
_0x2FB7._gearDrawer = nil
end
_0x2FB7:_disconnect()
if _0x560B._controls[_0x2FB7.ConfigKey] == _0x2FB7 then _0x560B._controls[_0x2FB7.ConfigKey] = nil end
for index = #_0x2FB7._section._handles, 1, -1 do
if _0x2FB7._section._handles[index] == _0x2FB7 then
table.remove(_0x2FB7._section._handles, index)
break
end
end
for index = #_0x2FB7._section.modules, 1, -1 do
if _0x2FB7._section.modules[index] == _0x2FB7.Instance then
table.remove(_0x2FB7._section.modules, index)
break
end
end
if _0x2FB7.Instance and _0x2FB7.Instance.Parent then _0x2FB7.Instance:Destroy() end
task.defer(function() if _0x2FB7._section and not _0x2FB7._section._destroyed then _0x2FB7._section:Resize() end end)
endlocal function _0x8BDF()
local _0xC88D = _0x050E and _0x050E._handles
if not _0xC88D then return end
for _0x2248 = 1, #_0xC88D do
local _0xFBE2 = _0xC88D[_0x2248]
if _0xFBE2 and _0xFBE2.Instance then _0xFBE2.Instance.LayoutOrder = _0x2248 end
end
end
function _0xF233:MoveTo(targetIndex)
local _0xC88D = _0x050E and _0x050E._handles
if not _0xC88D or #_0xC88D <= 1 then return _0x2FB7 end
local _0xEF85 = nil
for i = 1, #_0xC88D do
if _0xC88D[i] == _0x2FB7 then _0xEF85 = i; break end
end
if not _0xEF85 then return _0x2FB7 end
local _0xA8F7 = math.max(1, math.min(#_0xC88D, math.floor(tonumber(targetIndex) or _0xEF85)))
if _0xA8F7 ~= _0xEF85 then
table.remove(_0xC88D, _0xEF85)
table.insert(_0xC88D, _0xA8F7, _0x2FB7)
_0x8BDF()
end
return _0x2FB7
end
function _0xF233:MoveToTop() return _0x2FB7:MoveTo(1) end
function _0xF233:MoveToBottom()
local _0xC88D = _0x050E and _0x050E._handles
return _0x2FB7:MoveTo(_0xC88D and #_0xC88D or 1)
end
function _0xF233:MoveUp()
local _0xC88D = _0x050E and _0x050E._handles
if not _0xC88D then return _0x2FB7 end
for i = 1, #_0xC88D do
if _0xC88D[i] == _0x2FB7 then return _0x2FB7:MoveTo(i - 1) end
end
return _0x2FB7
end
function _0xF233:MoveDown()
local _0xC88D = _0x050E and _0x050E._handles
if not _0xC88D then return _0x2FB7 end
for i = 1, #_0xC88D do
if _0xC88D[i] == _0x2FB7 then return _0x2FB7:MoveTo(i + 1) end
end
return _0x2FB7
endlocal function _0x48D0(_0xB9F8, slotKind)
local _0x48A3 = (_0xB9F8._type ==string.char(66,111,111,108,101,97,110)) and -58 or -118
if _0xB9F8._type ==string.char(66,117,116,116,111,110)then _0x48A3 = -10 end
if slotKind ==string.char(105,110,102,111)and _0xB9F8._gearBtn then
return _0x48A3 - 22
elseif slotKind ==string.char(103,101,97,114)and _0xB9F8._infoBtn then
return _0x48A3 - 22
end
return _0x48A3
endfunction _0xF233:AddGear(builderFn)
if type(builderFn) ~=string.char(102,117,110,99,116,105,111,110)or not _0x2FB7.Instance then return _0x2FB7 end
if _0x2FB7._gearBtn then return _0x2FB7 end
local _0xF593 = _0x48D0(_0x2FB7,string.char(103,101,97,114))
local _0x29F7 = _0x4A9B(string.char(73,109,97,103,101,66,117,116,116,111,110), _0x2FB7.Instance, {
Name =string.char(69,120,112,97,110,100,71,101,97,114),
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, _0xF593, 0.5, 0),
Size = UDim2.new(0, 18, 0, 18),
BackgroundColor3 = _0x560B.Theme.LightContrast,
BackgroundTransparency = 0.45,
BorderSizePixel = 0,
AutoButtonColor = false,
Image ="",
ZIndex = 6,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x29F7, { CornerRadius = UDim.new(0, 4) })
_0x560B:_bindTheme(_0x29F7,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
local _0xDEF8 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x29F7, {
Name =string.char(73,99,111,110),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.new(0, 11, 0, 11),
BackgroundTransparency = 1,
Image = _0x88DA(string.char(115,101,116,116,105,110,103,115)),
ImageColor3 = _0x560B.Theme.TextColor,
ScaleType = Enum.ScaleType.Fit,
ZIndex = 7,
})
_0x560B:_bindTheme(_0xDEF8,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xE862 = false
local _0x9A55 = nil
local _0x7BF0 = false
local _0x40D1 = nil
local _0xE91D = 0
_0x2FB7._gearBtn = _0x29F7
local function _0x9C49()
if not _0xE862 then return end
_0xE862 = false
_0xE91D += 1
local _0x08A0 = _0xE91D
if _0x40D1 then
_0x560B:_disconnectTracked(_0x40D1)
_0x40D1 = nil
end
_0x405B(_0xDEF8, 0.2, { Rotation = 0, ImageColor3 = _0x560B.Theme.TextColor }, nil, nil, _0x560B)
if _0x9A55 and _0x9A55.Parent then
_0x405B(_0x9A55, 0.16, { BackgroundTransparency = 1 }, nil, nil, _0x560B)
task.delay(0.17, function()
if _0x08A0 == _0xE91D and not _0xE862 and _0x9A55 and _0x9A55.Parent then
_0x9A55.Visible = false
end
end)
end
end
_0x2FB7._gearClose = _0x9C49
local function _0xEA51()
if not _0x9A55 or not _0x9A55.Parent or not _0x29F7.Parent then return end
local _0xE22B = _0x29F7.AbsolutePosition
local _0x687D = _0x29F7.AbsoluteSize
local _0x67AE = _0x66B0.CurrentCamera
local _0xAAEE = _0x67AE and _0x67AE.ViewportSize or Vector2.new(1280, 720)
local _0x072D = 216
local _0x17B0 = math.max(40, _0x9A55.AbsoluteSize.Y)
local _0x8F03 = _0xE22B.X + _0x687D.X + 8
if _0x8F03 + _0x072D > _0xAAEE.X - 10 then _0x8F03 = math.max(10, _0xE22B.X - _0x072D - 8) end
local _0x5FCA = math.clamp(_0xE22B.Y - 6, 10, math.max(10, _0xAAEE.Y - _0x17B0 - 10))
_0x9A55.Position = UDim2.new(0, _0x8F03, 0, _0x5FCA)
end
_0x2FB7:_track(_0x29F7.Activated:Connect(function()
if _0xE862 then
_0x9C49()
return
end
if _0x560B._activeGearClose and _0x560B._activeGearClose ~= _0x9C49 then pcall(_0x560B._activeGearClose) end
_0xE862 = true
_0x560B._activeGearClose = _0x9C49
_0xE91D += 1
if not _0x7BF0 then
_0x7BF0 = true
_0x9A55 = _0x4A9B(string.char(70,114,97,109,101), _0x560B._gui, {
Name = (_0x2FB7.Instance.Name orstring.char(67,111,110,116,114,111,108)) ..string.char(95,71,101,97,114,80,111,112,111,118,101,114),
BackgroundColor3 = _0x560B.Theme.Background,
BackgroundTransparency = 0.04,
BorderSizePixel = 0,
Size = UDim2.new(0, 216, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
Visible = false,
ZIndex = 45,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x9A55, { CornerRadius = UDim.new(0, 6) })
_0x8303(_0x9A55, 0.88, _0xED25.Hairline)
_0x4A9B(string.char(85,73,80,97,100,100,105,110,103), _0x9A55, {
PaddingTop = UDim.new(0, 6),
PaddingBottom = UDim.new(0, 6),
PaddingLeft = UDim.new(0, 8),
PaddingRight = UDim.new(0, 8),
})
local _0xD152 = _0x4A9B(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0x9A55, {
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, 4),
})
_0x560B:_bindTheme(_0x9A55,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(66,97,99,107,103,114,111,117,110,100))
local _0x7E86 = setmetatable({
_0xBA6B = _0x050E.page,
_0x42D7 = tostring(_0x42D7) ..string.char(32,83,101,116,116,105,110,103,115),
_0xD926 = _0x9A55,
_0x5877 = _0xD152,
_0x6DB1 = _0x9A55,
modules = {},
_handles = {},
_destroyed = false,
_isGearDrawer = true,
}, _0x988C)
function _0x7E86:Resize() end
_0x560B._overlays = _0x560B._overlays or {}
_0x560B._overlays[_0x9A55] = true
_0x2FB7._gearDrawer = _0x9A55
_0x2FB7._gearSection = _0x7E86
_0xE4C3(builderFn, _0x7E86)
end
_0x9A55.Visible = true
_0x9A55.BackgroundTransparency = 0.5
_0xEA51()
_0x405B(_0xDEF8, 0.22, { Rotation = 90, ImageColor3 = _0x560B.Theme.ModernAccent }, nil, nil, _0x560B)
_0x405B(_0x9A55, 0.18, { BackgroundTransparency = 0.04 }, nil, nil, _0x560B)
if _0x40D1 then _0x560B:_disconnectTracked(_0x40D1) end
_0x40D1 = _0x560B:_connect(_0x5BAE.InputBegan, function(inp)
if not _0xE862 or not _0x9A55 or not _0x9A55.Parent then return end
if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
local _0x1F0E = inp.Position
local _0x45CD, _0xF399 = _0x9A55.AbsolutePosition, _0x9A55.AbsoluteSize
local _0x351E, _0x8A2C = _0x29F7.AbsolutePosition, _0x29F7.AbsoluteSize
local _0x8120 = _0x1F0E.X >= _0x45CD.X and _0x1F0E.X <= _0x45CD.X + _0xF399.X and _0x1F0E.Y >= _0x45CD.Y and _0x1F0E.Y <= _0x45CD.Y + _0xF399.Y
local _0x06A7 = _0x1F0E.X >= _0x351E.X and _0x1F0E.X <= _0x351E.X + _0x8A2C.X and _0x1F0E.Y >= _0x351E.Y and _0x1F0E.Y <= _0x351E.Y + _0x8A2C.Y
if not _0x8120 and not _0x06A7 then _0x9C49() end
end
end)
end))
return _0x2FB7
end
_0xF233.addGear = _0xF233.AddGearfunction _0xF233:AddInfo(infoText)
if not infoText or tostring(infoText) ==""or not _0x2FB7.Instance then return _0x2FB7 end
if _0x2FB7._infoBtn then return _0x2FB7 end
local _0x69E1 = tostring(infoText)
local _0x55A2 = _0x2FB7._titleLabel or _0x2FB7.Instance:FindFirstChild(string.char(84,105,116,108,101))
local _0xA55E = (_0x55A2 and _0x55A2:IsA(string.char(84,101,120,116,76,97,98,101,108)) and _0x55A2.Parent) or _0x2FB7.Instance
local _0x6859 = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0xA55E, {
Name =string.char(73,110,102,111,66,97,100,103,101),
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(1, _0x48D0(_0x2FB7,string.char(105,110,102,111)), 0.5, 0),
Size = UDim2.new(0, 14, 0, 14),
BackgroundColor3 = _0x560B.Theme.LightContrast,
BackgroundTransparency = 0.15,
BorderSizePixel = 0,
AutoButtonColor = false,
Font = Enum.Font.GothamBold,
Text =string.char(105),
TextColor3 = _0x560B.Theme.TextColor,
TextSize = 9,
ZIndex = math.max(6, (_0x55A2 and _0x55A2.ZIndex or 3) + 2),
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x6859, { CornerRadius = UDim.new(1, 0) })
_0x560B:_bindTheme(_0x6859,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
_0x560B:_bindTheme(_0x6859,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0x2FB7._infoBtn = _0x6859
local function _0x4441()
if not _0x6859.Parent then return end
if _0x2FB7._gearBtn then
_0x2FB7._gearBtn.Position = UDim2.new(1, _0x48D0(_0x2FB7,string.char(103,101,97,114)), 0.5, 0)
end
if not (_0x55A2 and _0x55A2:IsA(string.char(84,101,120,116,76,97,98,101,108))) then
_0x6859.AnchorPoint = Vector2.new(1, 0.5)
_0x6859.Position = UDim2.new(1, _0x48D0(_0x2FB7,string.char(105,110,102,111)), 0.5, 0)
return
end
local _0xEAAE, _0x9A9D = pcall(function()
return _0xF150:GetTextSize(
_0x55A2.Text,
_0x55A2.TextSize,
_0x55A2.Font,
Vector2.new(260, 40)
)
end)
local _0x66C6 = (_0xEAAE and _0x9A9D) and _0x9A9D.X or (#_0x55A2.Text * 6.5)
local _0x4FBA = _0x55A2.Position
local _0x641A = _0x55A2.Size
local _0x8F3D = _0x55A2.AnchorPointlocal _0x69C2 = (_0xA55E.AbsoluteSize and _0xA55E.AbsoluteSize.Y > 0) and _0xA55E.AbsoluteSize.Y or 30
local _0xF7E6 = _0x4FBA.Y.Scale
local _0xC9B6 = _0x4FBA.Y.Offset
if _0x641A.Y.Scale > 0 then
_0xF7E6 = _0xF7E6 + (0.5 - _0x8F3D.Y) * _0x641A.Y.Scale
_0xC9B6 = _0xC9B6 + (0.5 - _0x8F3D.Y) * _0x641A.Y.Offset
elseif _0x641A.Y.Offset > 0 then
_0xC9B6 = _0xC9B6 + (0.5 - _0x8F3D.Y) * _0x641A.Y.Offset
endlocal _0xE587 = _0xF7E6 * _0x69C2 + _0xC9B6
if _0xE587 < 8 then _0xE587 = 14 endif _0x55A2.TextXAlignment == Enum.TextXAlignment.Center then
_0x6859.AnchorPoint = Vector2.new(1, 0.5)
_0x6859.Position = UDim2.new(1, -10, 0.5, 0)
return
endlocal _0xE0FC = _0x4FBA.X.Scale
local _0xEC5C = _0x4FBA.X.Offset + math.ceil(_0x66C6) + 6
local _0xF92D = (_0xA55E.AbsoluteSize and _0xA55E.AbsoluteSize.X > 0) and _0xA55E.AbsoluteSize.X or 280
local _0x7910 = math.max(40, _0xF92D - 24)
local _0x79BA = _0xE0FC * _0xF92D + _0xEC5C
if _0x79BA > _0x7910 then
_0xE0FC = 0
_0xEC5C = _0x7910 - 14
end
_0x6859.AnchorPoint = Vector2.new(0, 0.5)
_0x6859.Position = UDim2.new(_0xE0FC, math.floor(_0xEC5C + 0.5), 0, math.floor(_0xE587 + 0.5))
end
_0x4441()
if _0x55A2 and _0x55A2:IsA(string.char(84,101,120,116,76,97,98,101,108)) then
_0x2FB7:_track(_0x55A2:GetPropertyChangedSignal(string.char(84,101,120,116)):Connect(_0x4441))
end
if _0xA55E:IsA(string.char(71,117,105,79,98,106,101,99,116)) then
_0x2FB7:_track(_0xA55E:GetPropertyChangedSignal(string.char(65,98,115,111,108,117,116,101,83,105,122,101)):Connect(_0x4441))
end
local _0x9B97, _0xF975, _0xBD95
local _0x146F = false
local _0x08A0 = 0
local _0x9EF7, _0x5CDE = 9, 6
local _0x5BEB = 210
local function _0x5820()
if not _0x146F then return end
_0x146F = false
_0x08A0 += 1
local _0x6CB3 = _0x08A0
if _0x560B._activeTooltip == _0x5820 then _0x560B._activeTooltip = nil end
if _0x9B97 and _0x9B97.Parent then
_0x405B(_0x9B97, 0.12, { BackgroundTransparency = 1 }, nil, nil, _0x560B)
if _0xBD95 then _0x405B(_0xBD95, 0.1, { TextTransparency = 1 }, nil, nil, _0x560B) end
if _0xF975 then _0x405B(_0xF975, 0.1, { Transparency = 1 }, nil, nil, _0x560B) end
task.delay(0.13, function()
if _0x6CB3 == _0x08A0 and not _0x146F and _0x9B97 and _0x9B97.Parent then _0x9B97.Visible = false end
end)
end
end
local function _0xFC3F()
if _0x146F or _0x560B._destroyed then return end
if _0x560B._activeTooltip and _0x560B._activeTooltip ~= _0x5820 then pcall(_0x560B._activeTooltip) end
_0x560B._activeTooltip = _0x5820
_0x146F = true
_0x08A0 += 1
local _0x07BA, _0x5A59 = pcall(function()
return _0xF150:GetTextSize(_0x69E1, 11, Enum.Font.Gotham, Vector2.new(_0x5BEB, 300))
end)
local _0xD24A = math.clamp((_0x07BA and _0x5A59) and math.ceil(_0x5A59.X) or 160, 40, _0x5BEB)
local _0x91FF = math.max(14, (_0x07BA and _0x5A59) and math.ceil(_0x5A59.Y) or 16)
local _0x15D1 = _0xD24A + _0x9EF7 * 2
local _0xF9F9 = _0x91FF + _0x5CDE * 2
if not _0x9B97 then
_0x9B97 = _0x4A9B(string.char(70,114,97,109,101), _0x560B._gui, {
Name =string.char(86,101,110,121,120,73,110,102,111,84,111,111,108,116,105,112),
BackgroundColor3 = _0x560B.Theme.Background,
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.new(0, _0x15D1, 0, _0xF9F9),
Visible = false,
ZIndex = 48,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x9B97, { CornerRadius = UDim.new(0, 5) })
_0xF975 = _0x8303(_0x9B97, 1, _0xED25.Hairline)
_0xBD95 = _0xDBC3(_0x9B97, _0x69E1, 11, _0x560B.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0xBD95.Position = UDim2.new(0, _0x9EF7, 0, _0x5CDE)
_0xBD95.Size = UDim2.new(0, _0xD24A, 0, _0x91FF)
_0xBD95.TextWrapped = true
_0xBD95.TextYAlignment = Enum.TextYAlignment.Center
_0xBD95.TextTransparency = 1
_0xBD95.ZIndex = 49
_0x560B:_bindTheme(_0x9B97,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(66,97,99,107,103,114,111,117,110,100))_0x560B:_bindTheme(_0xBD95,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0x560B._overlays = _0x560B._overlays or {}
_0x560B._overlays[_0x9B97] = true
else
_0x9B97.Size = UDim2.new(0, _0x15D1, 0, _0xF9F9)
_0xBD95.Size = UDim2.new(0, _0xD24A, 0, _0x91FF)
_0xBD95.Text = _0x69E1
endlocal _0x2C91 = (_0x2FB7.Instance and _0x2FB7.Instance:IsA(string.char(71,117,105,79,98,106,101,99,116))) and _0x2FB7.Instance or _0x6859
local _0xBAF0 = _0x2C91.AbsolutePosition
local _0x0148 = _0x2C91.AbsoluteSize
local _0x1523 = (_0x560B._main and _0x560B._main:IsA(string.char(71,117,105,79,98,106,101,99,116))) and _0x560B._main or _0x2C91
local _0x9E9F = _0x1523.AbsolutePosition
local _0xDC7A = _0x1523.AbsoluteSize
local _0x67AE = _0x66B0.CurrentCamera
local _0xAAEE = _0x67AE and _0x67AE.ViewportSize or Vector2.new(1280, 720)
local _0x91A3 = 8
local _0x0B46 = _0x9E9F.X + _0xDC7A.X + _0x91A3
if _0x0B46 + _0x15D1 + 8 > _0xAAEE.X then
local _0x81BE = _0x9E9F.X - _0x15D1 - _0x91A3
if _0x81BE >= 8 then
_0x0B46 = _0x81BE
else
_0x0B46 = math.max(8, _0xAAEE.X - _0x15D1 - 8)
end
end
local _0xB6C6 = _0xBAF0.Y + _0x0148.Y * 0.5
local _0x4F0B = math.clamp(_0xB6C6 - _0xF9F9 * 0.5, 8, math.max(8, _0xAAEE.Y - _0xF9F9 - 8))
_0x9B97.Position = UDim2.new(0, math.floor(_0x0B46 + 0.5), 0, math.floor(_0x4F0B + 0.5))
_0x9B97.BackgroundTransparency = 0.65
_0xBD95.TextTransparency = 0.6
_0xF975.Transparency = 0.8
_0x9B97.Visible = true
_0x405B(_0x9B97, 0.14, { BackgroundTransparency = 0.04 }, nil, nil, _0x560B)
_0x405B(_0xBD95, 0.14, { TextTransparency = 0 }, nil, nil, _0x560B)
_0x405B(_0xF975, 0.14, { Transparency = 0.9 }, nil, nil, _0x560B)
end
_0x2FB7:_track(_0x6859.MouseEnter:Connect(_0xFC3F))
_0x2FB7:_track(_0x6859.MouseLeave:Connect(_0x5820))
_0x2FB7:_track(_0x6859.Activated:Connect(function()
if _0x146F then _0x5820() else _0xFC3F() end
end))
local _0x1CDC = _0x2FB7.Destroy
function _0x2FB7:Destroy()
if _0x146F then _0x5820() end
if _0x9B97 and _0x9B97.Parent then
if _0x560B._overlays then _0x560B._overlays[_0x9B97] = nil end
_0x9B97:Destroy()
end
_0x1CDC(_0x2FB7)
end
return _0x2FB7
end
_0xF233.addInfo = _0xF233.AddInfo
function _0xF233:Update(_0x9EA0)
_0x9EA0 = _0x9EA0 or {}
if _0x9EA0.title and _0x2FB7._setTitle then _0x2FB7:_setTitle(_0x9EA0.title) end
if _0x9EA0.value ~= nil and _0x2FB7.Set then
_0x2FB7:Set(_0x9EA0.value)
elseif _0x9EA0.default ~= nil and _0x2FB7.Set then
_0x2FB7:Set(_0x9EA0.default)
end
if _0x9EA0.callback ~= nil then _0x2FB7._callback = _0x9EA0.callback end
return _0x2FB7
end
return _0xF233
endfunction _0x84DE:_connect(signal, _0xBB8A)
if not signal or type(signal.Connect) ~=string.char(102,117,110,99,116,105,111,110)or type(_0xBB8A) ~=string.char(102,117,110,99,116,105,111,110)then
return nil
end
local _0x06CB, _0x3B5E = pcall(function()
return signal:Connect(function(...)
_0xA88B(_0xBB8A, ...)
end)
end)
if not _0x06CB or not _0x3B5E then
return nil
end
_0x2FB7._connections[_0x3B5E] = true
return _0x3B5E
endfunction _0x84DE:_bindTheme(_0x855D, property, _0xD886)
if not _0x855D or not _0xD886 then return end
_0x04E9[_0x855D] = _0x2FB7
local _0x0FF8 = _0x2FB7.Theme[_0xD886]
if _0x0FF8 then
pcall(function()
_0x855D[property] = _0x0FF8
end)
end
local _0x782C = _0x2FB7._themeObjects[_0x855D]
if not _0x782C then
_0x782C = {}
_0x2FB7._themeObjects[_0x855D] = _0x782C
end
local _0x5C19 = _0x782C[property]
if _0x5C19 and _0x5C19 ~= _0xD886 then
local _0xC2CE = _0x2FB7._themeBuckets[_0x5C19]
if _0xC2CE and _0xC2CE[_0x855D] == property then _0xC2CE[_0x855D] = nil end
end
_0x782C[property] = _0xD886
local _0x3C45 = _0x2FB7._themeBuckets[_0xD886]
if not _0x3C45 then
_0x3C45 = setmetatable({}, { __mode =string.char(107)})
_0x2FB7._themeBuckets[_0xD886] = _0x3C45
end
_0x3C45[_0x855D] = property
end
function _0x84DE:_tween(_0x855D, _0x06C2, properties, _0x07E8, direction)
return _0x405B(_0x855D, _0x06C2, properties, _0x07E8, direction, _0x2FB7)
end
function _0x84DE:_applyThemeBucket(_0xD886, _0x0FF8)
local _0x3C45 = _0x2FB7._themeBuckets[_0xD886]
if not _0x3C45 then return end
for _0x855D, property in pairs(_0x3C45) do
if not _0x855D or not _0x855D.Parent then
_0x3C45[_0x855D] = nil
else
pcall(function()
_0x855D[property] = _0x0FF8
end)
end
end
end
function _0x84DE:setTheme(_0xD886, _0x0FF8)
if type(_0xD886) ==string.char(116,97,98,108,101)then
_0x0FF8 = _0xD886.color3 or _0xD886.color
_0xD886 = _0xD886.theme
end
if not _0xE7AD[_0xD886] then
warn(string.char(91,86,101,110,121,120,32,77,111,100,100,101,100,93,32,85,110,107,110,111,119,110,32,116,104,101,109,101,32,107,101,121,58,32).. tostring(_0xD886))
return false
end
if typeof(_0x0FF8) ~=string.char(67,111,108,111,114,51)then
warn(string.char(91,86,101,110,121,120,32,77,111,100,100,101,100,93,32,84,104,101,109,101,32,118,97,108,117,101,32,109,117,115,116,32,98,101,32,97,32,67,111,108,111,114,51))
return false
end
_0x2FB7.Theme[_0xD886] = _0x0FF8if _0x2FB7._collapsed and _0x2FB7._autoSleep then
_0x2FB7._dirtyThemeKeys[_0xD886] = true
return true
end
_0x2FB7:_applyThemeBucket(_0xD886, _0x0FF8)
return true
end
function _0x84DE:resetTheme()
for _0xA767, _0x0FF8 in pairs(_0xB436) do
_0x2FB7:setTheme(_0xA767, _0x0FF8)
end
endfunction _0x84DE:_refreshGridTexture()
if _0x2FB7._gridTexture and _0x2FB7._gridTexture.Parent then _0x2FB7._gridTexture:Destroy() end
_0x2FB7._gridTexture = nil
local _0x545C = _0x2FB7._assetSettings or {}
local _0xA001 = _0x9612(_0x545C.GridTexture)
if not _0xA001 or not _0x2FB7._navRoot or not _0x2FB7._navRoot.Parent then return false end
local _0x2B8D = math.clamp(tonumber(_0x545C.GridTransparency) or 0.945, 0.80, 0.99)
local _0x41F1 = math.clamp(math.floor(tonumber(_0x545C.GridTileSize) or 32), 12, 128)
local _0x8804 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x2FB7._navRoot, {
Name =string.char(86,101,110,121,120,77,111,100,101,114,110,71,114,105,100,84,101,120,116,117,114,101),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.fromScale(0, 0),
Size = UDim2.fromScale(1, 1),
Image = _0xA001,
ImageColor3 = _0x2FB7.Theme.ModernAccent,
ImageTransparency = _0x2B8D,
ScaleType = Enum.ScaleType.Tile,
TileSize = UDim2.fromOffset(_0x41F1, _0x41F1),
ZIndex = 3,
})
_0x2FB7:_bindTheme(_0x8804,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(77,111,100,101,114,110,65,99,99,101,110,116))
_0x2FB7._gridTexture = _0x8804
return true
end
function _0x84DE:_refreshHeaderDecoration()
if _0x2FB7._headerDecoration and _0x2FB7._headerDecoration.Parent then _0x2FB7._headerDecoration:Destroy() end
_0x2FB7._headerDecoration = nil
local _0x545C = _0x2FB7._assetSettings or {}
local _0xA001 = _0x9612(_0x545C.HeaderDecoration)
local _0xD0DC = _0x2FB7._topbar
if not _0xA001 or not _0xD0DC or not _0xD0DC.Parent then
if _0x2FB7._titleLabel and _0x2FB7._titleLabel.Parent then
_0x2FB7._titleLabel.Size = UDim2.new(1, -24, 1, 0)
end
return false
end
local _0x2B8D = math.clamp(tonumber(_0x545C.HeaderTransparency) or 0.94, 0.82, 0.99)
local _0x4E0B = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0xD0DC, {
Name =string.char(86,101,110,121,120,72,101,97,100,101,114,68,101,99,111,114,97,116,105,111,110),
BackgroundTransparency = 1,
BorderSizePixel = 0,
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -12, 0.5, 0),
Size = UDim2.new(0, 104, 0, 34),
Image = _0xA001,
ImageColor3 = _0x2FB7.Theme.ModernAccent,
ImageTransparency = _0x2B8D,
ScaleType = Enum.ScaleType.Stretch,
Active = false,
Selectable = false,
ZIndex = 6,
})
_0x2FB7:_bindTheme(_0x4E0B,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(77,111,100,101,114,110,65,99,99,101,110,116))
_0x2FB7._headerDecoration = _0x4E0B
if _0x2FB7._titleLabel and _0x2FB7._titleLabel.Parent then _0x2FB7._titleLabel.Size = UDim2.new(1, -128, 1, 0) end
return true
end
function _0x84DE:_setButtonIcon(_0xF233, _0x30D8)
if not _0xF233 or _0xF233._destroyed or not _0xF233.Instance or not _0xF233.Instance.Parent then
return false
end
local _0x117F = _0x2823(_0x30D8)
local _0x6337 = _0xF233.Instance
local _0xC879 = _0xF233._titleLabel or _0x6337:FindFirstChild(string.char(84,105,116,108,101))
if not _0x117F then
if _0xF233._iconImage and _0xF233._iconImage.Parent then _0xF233._iconImage:Destroy() end
_0xF233._iconImage = nil
if _0xC879 and _0xC879:IsA(string.char(84,101,120,116,76,97,98,101,108)) then
_0xC879.Position = UDim2.new(0, 0, 0, 0)
_0xC879.Size = UDim2.new(1, 0, 1, 0)
_0xC879.TextXAlignment = Enum.TextXAlignment.Center
end
return true
end
if _0xF233._iconImage and _0xF233._iconImage.Parent then
_0x4B7B(_0xF233._iconImage, _0x117F)
else
_0xF233._iconImage = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x6337, {
Name =string.char(73,99,111,110),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(0, 10, 0.5, -7),
Size = UDim2.new(0, 14, 0, 14),
Image = _0x117F.Image,
ImageColor3 = _0x2FB7.Theme.ModernAccent,
ImageTransparency = 0.08,
ZIndex = 4,
})
_0x4B7B(_0xF233._iconImage, _0x117F)
_0x2FB7:_bindTheme(_0xF233._iconImage,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(77,111,100,101,114,110,65,99,99,101,110,116))
end
if _0xC879 and _0xC879:IsA(string.char(84,101,120,116,76,97,98,101,108)) then
_0xC879.Position = UDim2.new(0, 30, 0, 0)
_0xC879.Size = UDim2.new(1, -38, 1, 0)
_0xC879.TextXAlignment = Enum.TextXAlignment.Left
end
return true
end
function _0x84DE:_setPageIcon(_page, _value)
return falseend
function _0x84DE:setAssets(_0x9EA0)
if type(_0x9EA0) ~=string.char(116,97,98,108,101)then return false end
_0x2FB7._assetSettings = _0x2FB7._assetSettings or {}
if _0x9EA0.GridTexture ~= nil then _0x2FB7._assetSettings.GridTexture = _0x9EA0.GridTexture end
if _0x9EA0.GridTransparency ~= nil then
_0x2FB7._assetSettings.GridTransparency = _0x9EA0.GridTransparency
end
if _0x9EA0.GridTileSize ~= nil then _0x2FB7._assetSettings.GridTileSize = _0x9EA0.GridTileSize end
if _0x9EA0.HeaderDecoration ~= nil then
_0x2FB7._assetSettings.HeaderDecoration = _0x9EA0.HeaderDecoration
end
if _0x9EA0.HeaderTransparency ~= nil then
_0x2FB7._assetSettings.HeaderTransparency = _0x9EA0.HeaderTransparency
end
if _0x9EA0.PageIcons ~= nil and type(_0x9EA0.PageIcons) ==string.char(116,97,98,108,101)then
_0x2FB7._assetSettings.PageIcons = _0x9EA0.PageIcons
end
if _0x9EA0.ButtonIcons ~= nil and type(_0x9EA0.ButtonIcons) ==string.char(116,97,98,108,101)then
_0x2FB7._assetSettings.ButtonIcons = _0x9EA0.ButtonIcons
end
_0x2FB7:_refreshGridTexture()
_0x2FB7:_refreshHeaderDecoration()
for _0xEDF8, _0xBA6B in ipairs(_0x2FB7.pages) do
if not _0xBA6B._explicitIcon then
local _0x241F = _0x2FB7._assetSettings.PageIcons and _0x2FB7._assetSettings.PageIcons[_0xBA6B.title]
if _0x241F ~= nil then _0x2FB7:_setPageIcon(_0xBA6B, _0x241F) end
end
end
for _0xEDF8, _0xF233 in pairs(_0x2FB7._controls) do
if _0xF233 and _0xF233._type ==string.char(66,117,116,116,111,110)and not _0xF233._iconExplicit then
local _0xDFBA = _0x2FB7._assetSettings.ButtonIcons and _0x2FB7._assetSettings.ButtonIcons[_0xF233.Options.title]
_0x2FB7:_setButtonIcon(_0xF233, _0xDFBA)
end
end
return _0x2FB7
end
_0x84DE.SetAssets = _0x84DE.setAssets
function _0x84DE:_makePanel(parent, name, _0xF5AF)
local _0x3984 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), parent, {
Name = name orstring.char(86,101,110,121,120,82,111,119),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.new(1, 0, 0, _0xF5AF or 30),
Image = _0x8683.Module,
ImageColor3 = _0x2FB7.Theme.DarkContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
ZIndex = 2,
})
_0x2FB7:_bindTheme(_0x3984,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
return _0x3984
end
function _0x84DE:_registerControlValue(_0xF233, getter, setter)
_0xF233.Get = getter
_0xF233.Set = setter
return _0xF233
end
function _0x84DE:addPage(titleOrOptions, icon)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(80,97,103,101))
if type(titleOrOptions) ~=string.char(116,97,98,108,101)then _0x9EA0.icon = icon end
local _0x8103 = _0x9EA0.icon ~= nil
local _0x241F = _0x9EA0.icon
if _0x241F == nil and _0x2FB7._assetSettings and _0x2FB7._assetSettings.PageIcons then
_0x241F = _0x2FB7._assetSettings.PageIcons[_0x42D7]
end
local _0x56BC = type(_0x9EA0.builder) ==string.char(102,117,110,99,116,105,111,110)and _0x9EA0.builder or nil
local _0xB961 = _0x56BC ~= nil and _0x9EA0.eager ~= true
local _0xBA6B = setmetatable({
library = _0x2FB7,
_0x42D7 = _0x42D7,
icon = _0x241F,
_explicitIcon = _0x8103,
sections = {},
_destroyed = false,
_lazyBuilder = _0xB961 and _0x56BC or nil,
_built = not _0xB961,
}, _0x22B5)
function _0xBA6B:_ensureBuilt()
if _0x2FB7._destroyed or _0x2FB7._built or type(_0x2FB7._lazyBuilder) ~=string.char(102,117,110,99,116,105,111,110)then return false end
local _0xAFCA = _0x2FB7._lazyBuilder
_0x2FB7._lazyBuilder = nil
_0x2FB7._built = true
local _0x560B = _0x2FB7.library
if _0x560B then _0x560B:BeginBatch() end
local _0x06CB, _0xE841 = pcall(_0xAFCA, _0x2FB7)
if _0x560B then _0x560B:EndBatch() end
if not _0x06CB then
warn(string.char(91,86,101,110,121,120,32,70,97,115,116,66,111,111,116,93,32,76,97,122,121,32,112,97,103,101,32,98,117,105,108,100,32,102,97,105,108,101,100,32,40).. tostring(_0x2FB7.title) ..string.char(41,58,32).. tostring(_0xE841))
endif _0x560B and _0x560B._pendingConfig and next(_0x560B._pendingConfig) then
for _0x8CA8, _0x30D8 in pairs(_0x560B._pendingConfig) do
local _0xA15A = _0x560B._controls[_0x8CA8]
if _0xA15A and _0xA15A.Set then
pcall(_0xA15A.Set, _0xA15A, _0x30D8)
_0x560B._pendingConfig[_0x8CA8] = nil
end
end
end
return _0x06CB
end
local _0xF451 = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0x2FB7._nav, {
Name =string.char(80,97,103,101,95).. _0x42D7,
BackgroundTransparency = 1,
BorderSizePixel = 0,
AutoButtonColor = false,
Size = UDim2.new(1, 0, 0, 26),
Text ="",
ZIndex = 4,
LayoutOrder = #_0x2FB7.pages + 1,
})
_0x2FB7:_connect(_0xF451.MouseButton2Click, function()
if not _0xBA6B._parentPage and _0xBA6B.TogglePin then _0xBA6B:TogglePin() end
end)
local _0xB115 = _0xDBC3(_0xF451, _0x42D7, 12, _0x2FB7.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0xB115.Name =string.char(84,105,116,108,101)_0xB115.AnchorPoint = Vector2.new(0, 0.5)
_0xB115.Position = UDim2.new(0, 14, 0.5, 0)
_0xB115.Size = UDim2.new(1, -20, 1, 0)
_0xB115.TextTruncate = Enum.TextTruncate.AtEnd
_0xB115.TextTransparency = 0.65
_0xB115.ZIndex = 5
_0x2FB7:_bindTheme(_0xB115,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))_0xBA6B._pinStarBtn = nillocal _0x1BA4 = _0x4A9B(string.char(70,114,97,109,101), _0xF451, {
Name =string.char(65,99,116,105,118,101,73,110,100,105,99,97,116,111,114),
BackgroundColor3 = Color3.fromRGB(255, 255, 255),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(0, 5, 0.5, -7),
Size = UDim2.new(0, 2, 0, 14),
ZIndex = 6,
})local _0xA001 = nil
local _0xCF1B = _0x4A9B(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101), _0x2FB7._main, {
Name =string.char(80,97,103,101,95).. _0x42D7,
Active = true,
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(0, 134, 0, 56),
Size = UDim2.new(1, -142, 1, -66),
CanvasSize = UDim2.new(0, 0, 0, 0),
ScrollBarThickness = 3,
ScrollBarImageColor3 = _0x2FB7.Theme.DarkContrast,
Visible = false,
ZIndex = 2,
})
_0x2FB7:_bindTheme(_0xCF1B,string.char(83,99,114,111,108,108,66,97,114,73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0xC88D = _0x4A9B(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0xCF1B, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 10) })
_0xBA6B.button = _0xF451
_0xBA6B.titleLabel = _0xB115
_0xBA6B.iconImage = _0xA001
_0xBA6B.indicator = _0x1BA4
_0xBA6B.container = _0xCF1B
_0xBA6B.layout = _0xC88D
table.insert(_0x2FB7.pages, _0xBA6B)
_0x2FB7:_connect(_0xF451.Activated, function()
_0x2FB7:SelectPage(_0xBA6B)
end)
_0x2FB7:_connect(_0xC88D:GetPropertyChangedSignal(string.char(65,98,115,111,108,117,116,101,67,111,110,116,101,110,116,83,105,122,101)), function()
_0xBA6B:Resize()
end)function _0xBA6B:setLazyBuilder(_0xB19F)
if type(_0xB19F) ~=string.char(102,117,110,99,116,105,111,110)then return _0x2FB7 end
_0x2FB7._lazyBuilder = _0xB19F
_0x2FB7._built = false
if _0x2FB7.library and _0x2FB7.library.focusedPage == _0x2FB7 then
_0x2FB7:_ensureBuilt()
elseif _0x2FB7.library and _0x2FB7.library._schedulePrewarm then
_0x2FB7.library:_schedulePrewarm()
end
return _0x2FB7
end
function _0xBA6B:_buildLazy()
return _0x2FB7:_ensureBuilt()
end
function _0xBA6B:BuildNow()
return _0x2FB7:_ensureBuilt()
end
if _0x56BC then
if _0xB961 then
_0xBA6B:setLazyBuilder(_0x56BC)
else
_0x2FB7:BeginBatch()
_0xE4C3(_0x56BC, _0xBA6B)
_0x2FB7:EndBatch()
end
endfunction _0xBA6B:addSubTab(subTitleOrOptions, subIcon)
local _0x5FA8, _0xD0D5 = _0x3BF7(subTitleOrOptions,string.char(83,117,98,32,84,97,98))
if type(subTitleOrOptions) ~=string.char(116,97,98,108,101)then _0xD0D5.icon = subIcon end
_0x2FB7._subTabs = _0x2FB7._subTabs or {}
if _0x2FB7._subExpanded == nil then _0x2FB7._subExpanded = true end
_0xD0D5.title = _0x5FA8
_0xD0D5.icon = _0xD0D5.icon
local _0x02B6 = _0x2FB7.library:addPage(_0xD0D5)
_0x02B6._parentPage = _0x2FB7
_0x02B6.button.LayoutOrder = (_0x2FB7.button.LayoutOrder or 1)
_0x02B6.titleLabel.Position = UDim2.new(0, 24, 0.5, 0)
_0x02B6.titleLabel.Size = UDim2.new(1, -30, 1, 0)
_0x02B6.titleLabel.TextSize = 11
_0x02B6.button.Size = UDim2.new(1, 0, 0, 22)
_0x02B6.button.Visible = _0x2FB7._subExpandedif not _0x2FB7._subChevron then
local _0xB769 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x2FB7.button, {
Name =string.char(83,117,98,67,104,101,118,114,111,110),
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -8, 0.5, 0),
Size = UDim2.new(0, 10, 0, 10),
BackgroundTransparency = 1,
Image =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,53,48,49,50,53,51,57,52,48,51),
ImageColor3 = _0x2FB7.library.Theme.TextColor,
ImageTransparency = 0.25,
Rotation = _0x2FB7._subExpanded and 0 or -90,
ZIndex = 6,
})
_0x2FB7.library:_bindTheme(_0xB769,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0x2FB7._subChevron = _0xB769
local _0x5CB6 = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0x2FB7.button, {
Name =string.char(83,117,98,67,104,101,118,114,111,110,72,105,116,98,111,120),
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -2, 0.5, 0),
Size = UDim2.new(0, 22, 1, 0),
BackgroundTransparency = 1,
Text ="",
AutoButtonColor = false,
ZIndex = 7,
})
_0x2FB7.library:_connect(_0x5CB6.Activated, function()
_0x2FB7:ToggleSubTabs()
end)
end
local _0xB8BB = _0x2FB7.button and _0x2FB7.button:FindFirstChild(string.char(84,105,116,108,101))
if _0xB8BB and _0xB8BB:IsA(string.char(84,101,120,116,76,97,98,101,108)) then _0xB8BB.Size = UDim2.new(1, -34, 1, 0) end
table.insert(_0x2FB7._subTabs, _0x02B6)
if _0x2FB7.library._repackNav then _0x2FB7.library:_repackNav() end
return _0x02B6
end
function _0xBA6B:IsPinned()
return false
end
function _0xBA6B:SetPinned(_pinned)_0x2FB7._pinned = false
return _0x2FB7
end
function _0xBA6B:TogglePin()
return _0x2FB7
end
_0xBA6B.addSubPage = _0xBA6B.addSubTab
function _0xBA6B:ToggleSubTabs(forceState)
if not _0x2FB7._subTabs then return false end
if forceState ~= nil then
_0x2FB7._subExpanded = forceState == true
else
_0x2FB7._subExpanded = not _0x2FB7._subExpanded
end
local _0xFC50 = _0x2FB7._subExpanded
if _0x2FB7._subChevron then _0x405B(_0x2FB7._subChevron, 0.18, { Rotation = _0xFC50 and 0 or -90 }) end
_0x2FB7._subAnimToken = (_0x2FB7._subAnimToken or 0) + 1
local _0x08A0 = _0x2FB7._subAnimToken
for _0xEDF8, sp in ipairs(_0x2FB7._subTabs) do
local _0x6F00 = sp.button
if _0x6F00 and _0x6F00.Parent then
_0x6F00.ClipsDescendants = true
if _0xFC50 then
_0x6F00.Size = UDim2.new(1, 0, 0, 0)
_0x6F00.Visible = true
if sp.titleLabel then
sp.titleLabel.TextTransparency = 1
_0x405B(sp.titleLabel, 0.2, { TextTransparency = (_0x2FB7.library.focusedPage == sp) and 0 or 0.65 })
end
_0x405B(_0x6F00, 0.2, { Size = UDim2.new(1, 0, 0, 22) })
else
if sp.titleLabel then _0x405B(sp.titleLabel, 0.14, { TextTransparency = 1 }) end
_0x405B(_0x6F00, 0.16, { Size = UDim2.new(1, 0, 0, 0) })
task.delay(0.17, function()
if _0x08A0 == _0x2FB7._subAnimToken and not _0x2FB7._subExpanded and _0x6F00 and _0x6F00.Parent then
_0x6F00.Visible = false
end
end)
end
end
end
return _0x2FB7._subExpanded
end
if #_0x2FB7.pages == 1 then _0x2FB7:SelectPage(_0xBA6B) end
if _0xB961 and _0x2FB7._autoPrewarm and _0x2FB7._schedulePrewarm then _0x2FB7:_schedulePrewarm() end
return _0xBA6B
end
function _0x84DE:_repackNav()
local _0x9071 = 0for _0xEDF8, _0x5A54 in ipairs(_0x2FB7.pages) do
if not _0x5A54._parentPage and _0x5A54._pinned then
_0x9071 += 1
if _0x5A54.button then _0x5A54.button.LayoutOrder = _0x9071 end
if _0x5A54._subTabs then
for _0xEDF8, sp in ipairs(_0x5A54._subTabs) do
_0x9071 += 1
if sp.button then sp.button.LayoutOrder = _0x9071 end
end
end
end
endfor _0xEDF8, _0x5A54 in ipairs(_0x2FB7.pages) do
if not _0x5A54._parentPage and not _0x5A54._pinned then
_0x9071 += 1
if _0x5A54.button then _0x5A54.button.LayoutOrder = _0x9071 end
if _0x5A54._subTabs then
for _0xEDF8, sp in ipairs(_0x5A54._subTabs) do
_0x9071 += 1
if sp.button then sp.button.LayoutOrder = _0x9071 end
end
end
end
end
return _0x2FB7
end
function _0x84DE:SelectPage(pageOrTitle)
if _0x2FB7._activeGearClose then pcall(_0x2FB7._activeGearClose); _0x2FB7._activeGearClose = nil end
local _0x7FC4 = pageOrTitle
if type(pageOrTitle) ==string.char(116,97,98,108,101)and pageOrTitle.page then
_0x7FC4 = pageOrTitle.page
elseif type(pageOrTitle) ~=string.char(116,97,98,108,101)then
_0x7FC4 = nil
for _0xEDF8, candidate in ipairs(_0x2FB7.pages) do
if candidate.title == tostring(pageOrTitle) then
_0x7FC4 = candidate
break
end
end
end
if not _0x7FC4 or _0x7FC4.library ~= _0x2FB7 or _0x7FC4._destroyed then return false end
if _0x2FB7._settingsOverlayOpen then _0x2FB7:CloseSettings() end
if _0x2FB7.focusedPage == _0x7FC4 then return true end
if _0x7FC4._ensureBuilt then _0x7FC4:_ensureBuilt() end
_0x2FB7._pageSelectionToken = (_0x2FB7._pageSelectionToken or 0) + 1
local _0x6719 = _0x2FB7._pageSelectionToken
local _0x74F8 = _0x2FB7.focusedPage
_0x2FB7.focusedPage = _0x7FC4for _0xEDF8, _0xBA6B in ipairs(_0x2FB7.pages) do
local _0xBFEC = _0xBA6B == _0x7FC4
_0xBA6B.titleLabel.TextTransparency = _0xBFEC and 0 or 0.65
_0xBA6B.titleLabel.Font = _0xBFEC and Enum.Font.GothamSemibold or Enum.Font.Gotham
if _0xBA6B.iconImage then _0xBA6B.iconImage.ImageTransparency = _0xBFEC and 0 or 0.64 end
if _0xBA6B.indicator then
_0x405B(_0xBA6B.indicator, 0.12, {
BackgroundTransparency = _0xBFEC and 0.12 or 1,
})
end
endif _0x74F8 and _0x74F8 ~= _0x7FC4 then
_0x74F8.lastPosition = _0x74F8.container.CanvasPosition.Y
_0x74F8.container.Visible = false
endif not _0x7FC4._built and _0x7FC4._ensureBuilt then _0x7FC4:_ensureBuilt() end
_0x7FC4.container.Visible = true
if _0x7FC4.lastPosition then
_0x7FC4.container.CanvasPosition = Vector2.new(0, _0x7FC4.lastPosition)
endfor _0xEDF8, newSection in ipairs(_0x7FC4.sections) do
if _0x6719 ~= _0x2FB7._pageSelectionToken or _0x2FB7._destroyed then return false end
if newSection.outer and newSection.outer.Parent then
newSection.outer.ImageTransparency = 0.55
_0x405B(newSection.outer, 0.2, { ImageTransparency = 0 }, nil, nil, _0x2FB7)
if newSection.titleLabel then
newSection.titleLabel.TextTransparency = 0.55
_0x405B(newSection.titleLabel, 0.2, { TextTransparency = 0 }, nil, nil, _0x2FB7)
end
newSection:_flushResize()
end
end
_0x7FC4:_flushResize()
if not _0x2FB7._firstPageTime then
_0x2FB7._firstPageTime = os.clock() - (_0x2FB7._initStartClock or os.clock())
end
return true
end
_0x84DE.selectPage = _0x84DE.SelectPage
function _0x22B5:addSection(titleOrOptions)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(83,101,99,116,105,111,110))
local _0x422D = _0x9EA0.collapsible == true
local _0x425D = _0x422D and (_0x9EA0.collapsed == true)
local _0x050E = setmetatable({
_0xBA6B = _0x2FB7,
_0x42D7 = _0x42D7,
modules = {},
_handles = {},
_destroyed = false,
_collapsible = _0x422D,
_collapsed = _0x425D,
}, _0x988C)
local _0x6DB1 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x2FB7.container, {
Name =string.char(83,101,99,116,105,111,110,95).. _0x42D7,
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.new(1, -10, 0, 28),
Image = _0x8683.Module,
ImageColor3 = _0x2FB7.library.Theme.LightContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x3015,
ClipsDescendants = true,
ZIndex = 2,
})
_0x2FB7.library:_bindTheme(_0x6DB1,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
local _0xCF1B = _0x4A9B(string.char(70,114,97,109,101), _0x6DB1, {
Name =string.char(67,111,110,116,97,105,110,101,114),
Active = true,
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(0, 8, 0, 8),
Size = UDim2.new(1, -16, 0, 0),
ZIndex = 1,
})
local _0x5E4E = _0xDBC3(_0xCF1B, _0x42D7, 12, _0x2FB7.library.Theme.TextColor, Enum.Font.GothamSemibold)
_0x5E4E.Name =string.char(84,105,116,108,101)_0x5E4E.Size = UDim2.new(1, 0, 0, 20)
_0x5E4E.LayoutOrder = 0
_0x5E4E.TextTransparency = 1
_0x5E4E.ZIndex = 2
_0x2FB7.library:_bindTheme(_0x5E4E,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x5877 = _0x4A9B(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0xCF1B, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4) })if _0x422D then
local _0xAA53 = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0x5E4E, {
Name =string.char(67,111,108,108,97,112,115,101,72,105,116,98,111,120),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.new(1, 0, 0, 20),
Position = UDim2.new(0, 0, 0, 0),
Text ="",
AutoButtonColor = false,
ZIndex = 4,
})
local _0x4502 = _0xDBC3(_0x5E4E, _0x425D andstring.char(43)orstring.char(226,128,147), 12, _0x2FB7.library.Theme.TextColor, Enum.Font.GothamBold, Enum.TextXAlignment.Right)
_0x4502.Name =string.char(67,104,101,118,114,111,110)_0x4502.Size = UDim2.new(0, 18, 1, 0)
_0x4502.Position = UDim2.new(1, -18, 0, 0)
_0x4502.ZIndex = 3
_0x2FB7.library:_bindTheme(_0x4502,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0x050E._chevron = _0x4502
_0x2FB7.library:_connect(_0xAA53.Activated, function()
_0x050E:SetCollapsed(not _0x050E._collapsed)
end)
end
function _0x050E:SetCollapsed(collapsed)
if not _0x2FB7._collapsible then return _0x2FB7 end
_0x2FB7._collapsed = collapsed == true
_0x2FB7._collapseAnimToken = (_0x2FB7._collapseAnimToken or 0) + 1
local _0x08A0 = _0x2FB7._collapseAnimToken
if _0x2FB7._chevron then
_0x2FB7._chevron.Text = _0x2FB7._collapsed andstring.char(43)orstring.char(226,128,147)_0x405B(_0x2FB7._chevron, 0.18, { Rotation = _0x2FB7._collapsed and 90 or 0 }, nil, nil, _0x2FB7.page and _0x2FB7.page.library)
end
local _0x560B = _0x2FB7.page and _0x2FB7.page.library
if not _0x2FB7._collapsed then
for _0xEDF8, child in ipairs(_0x2FB7.container:GetChildren()) do
if child:IsA(string.char(71,117,105,79,98,106,101,99,116)) and child ~= _0x2FB7.titleLabel then child.Visible = true end
end
local _0x7B74 = _0x2FB7.layout and _0x2FB7.layout.AbsoluteContentSize.Y or 20
_0x405B(_0x2FB7.container, 0.22, { Size = UDim2.new(1, -16, 0, _0x7B74) }, nil, nil, _0x560B)
_0x405B(_0x2FB7.outer, 0.22, { Size = UDim2.new(1, -10, 0, math.max(28, _0x7B74 + 16)) }, nil, nil, _0x560B)
if _0x2FB7.page then _0x2FB7.page:Resize() end
else
_0x405B(_0x2FB7.container, 0.2, { Size = UDim2.new(1, -16, 0, 20) }, nil, nil, _0x560B)
_0x405B(_0x2FB7.outer, 0.2, { Size = UDim2.new(1, -10, 0, 36) }, nil, nil, _0x560B)
task.delay(0.21, function()
if _0x08A0 == _0x2FB7._collapseAnimToken and _0x2FB7._collapsed and not _0x2FB7._destroyed then
for _0xEDF8, child in ipairs(_0x2FB7.container:GetChildren()) do
if child:IsA(string.char(71,117,105,79,98,106,101,99,116)) and child ~= _0x2FB7.titleLabel then child.Visible = false end
end
if _0x2FB7.page then _0x2FB7.page:Resize() end
end
end)
end
return _0x2FB7
end
function _0x050E:ToggleCollapsed()
return _0x2FB7:SetCollapsed(not _0x2FB7._collapsed)
end
_0x050E.container = _0xCF1B
_0x050E.outer = _0x6DB1
_0x050E.titleLabel = _0x5E4E
_0x050E.layout = _0x5877
table.insert(_0x2FB7.sections, _0x050E)
if _0x2FB7.library.focusedPage == _0x2FB7 then
_0x6DB1.ImageTransparency = 0
_0x405B(_0x5E4E, 0.1, { TextTransparency = 0 })
else
_0x6DB1.ImageTransparency = 1
endlocal _0xCB4A = tonumber(_0x9EA0.virtualizeThreshold or _0x2FB7.library._autoVirtualizeThreshold) or 30local _0x22D6 = (_0x9EA0.virtualized == true) and (_0xCB4A > 0)
local _0xB548 = (_0x9EA0.virtualized == true)
_0x050E._autoVirtualThreshold = _0xCB4A
_0x050E._autoVirtualAllowed = _0x22D6
local function _0xDD07()
if type(_0xE6BA._installVirtual) ~=string.char(102,117,110,99,116,105,111,110)then
warn(string.char(91,86,101,110,121,120,93,32,118,105,114,116,117,97,108,46,108,117,97,32,109,111,100,117,108,101,32,110,111,116,32,108,111,97,100,101,100,59,32,102,97,108,108,105,110,103,32,98,97,99,107,32,116,111,32,115,116,97,110,100,97,114,100,32,99,111,110,116,114,111,108,115,46))
return
end
return _0xE6BA._installVirtual(_0x050E, _0x2FB7.library, _0xCF1B, _0x6DB1, _0x42D7, _0x9EA0)
end
if _0xB548 then
_0xDD07()
else
_0x050E._enableVirtualized = _0xDD07
endlocal _0xDE22 = 30
local _0xA7F2 = 180
local _0x5C81 = false
local function _0x524F()
_0x5C81 = false
if _0x050E._destroyed or _0x050E._isVirtualized or _0x050E._collapsed then return end
local _0xFA17 = _0x050E._handles
if not _0xFA17 or #_0xFA17 <= _0xDE22 then return end
local _0x5C2D = _0x2FB7.container
if not _0x5C2D or not _0x5C2D:IsA(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101)) or not _0x5C2D.Visible then return end
local _0xA8FA = _0x5C2D.AbsolutePosition.Y - _0xA7F2
local _0x2EA9 = _0x5C2D.AbsolutePosition.Y + _0x5C2D.AbsoluteSize.Y + _0xA7F2
for i = 1, #_0xFA17 do
local _0xFBE2 = _0xFA17[i]
local _0x0188 = _0xFBE2 and _0xFBE2.Instance
if _0x0188 and _0x0188.Parent then
if _0xFBE2._searchHidden then
if _0x0188.Visible then _0x0188.Visible = false end
else
local _0x4F0B = _0x0188.AbsolutePosition.Y
local _0x355F = _0x4F0B + _0x0188.AbsoluteSize.Y
local _0xBD98 = (_0x355F >= _0xA8FA) and (_0x4F0B <= _0x2EA9)
if _0x0188.Visible ~= _0xBD98 then _0x0188.Visible = _0xBD98 end
end
end
end
end
local function _0x6DD6()
if _0x5C81 or _0x050E._destroyed or _0x050E._isVirtualized then return end
if not _0x050E._handles or #_0x050E._handles <= _0xDE22 then return end
_0x5C81 = true
task.defer(_0x524F)
end
_0x050E._refreshRealCulling = _0x524F
_0x050E._queueRealCulling = _0x6DD6
if _0x2FB7.container and _0x2FB7.container:IsA(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101)) then
_0x2FB7.library:_connect(_0x2FB7.container:GetPropertyChangedSignal(string.char(67,97,110,118,97,115,80,111,115,105,116,105,111,110)), _0x6DD6)
_0x2FB7.library:_connect(_0x2FB7.container:GetPropertyChangedSignal(string.char(65,98,115,111,108,117,116,101,83,105,122,101)), _0x6DD6)
end
_0x050E:Resize()
_0x2FB7.library:_connect(_0x5877:GetPropertyChangedSignal(string.char(65,98,115,111,108,117,116,101,67,111,110,116,101,110,116,83,105,122,101)), function()
if not _0x050E._destroyed then
_0x050E:Resize()
_0x6DD6()
end
end)
return _0x050E
end
_0x22B5.AddSection = _0x22B5.addSectionlocal function _0x598C(optionsOrFlag)
if type(optionsOrFlag) ==string.char(116,97,98,108,101)then
return optionsOrFlag.flag or optionsOrFlag.Flag
elseif type(optionsOrFlag) ==string.char(115,116,114,105,110,103)then
return optionsOrFlag
end
return nil
end
function _0x988C:_makeHandle(_0x42D7, _0xAB2E, kind, optionsOrFlag)
local _0x2BF2 = _0x598C(optionsOrFlag)
local _0xF233 = _0x312D(_0x2FB7, _0x42D7, _0xAB2E, kind, _0x2BF2)
table.insert(_0x2FB7.modules, _0xAB2E)
_0xF233._setTitle = function(_0xEDF8, newTitle)
local _0x7890 = _0xAB2E:FindFirstChild(string.char(84,105,116,108,101))
if _0x7890 and _0x7890:IsA(string.char(84,101,120,116,76,97,98,101,108)) then _0x7890.Text = tostring(newTitle) end
end
return _0xF233
end
function _0x988C:addLabel(_0xF999)
local _0x560B = _0x2FB7.page.library
local _0x3984 = _0x560B:_makePanel(_0x2FB7.container,string.char(76,97,98,101,108), 28)
local _0xC879 = _0xDBC3(_0x3984, tostring(_0xF999 or""), 12, _0x560B.Theme.TextColor)
_0xC879.Name =string.char(84,105,116,108,101)_0xC879.Position = UDim2.new(0, 10, 0, 0)
_0xC879.Size = UDim2.new(1, -20, 1, 0)
_0x560B:_bindTheme(_0xC879,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xF233 = _0x2FB7:_makeHandle(_0xF999 orstring.char(76,97,98,101,108), _0x3984,string.char(76,97,98,101,108))
function _0xF233:Set(_0x30D8)
_0xC879.Text = tostring(_0x30D8 or"")
end
function _0xF233:Get()
return _0xC879.Text
end
function _0xF233:_setTitle(_0x30D8)
_0xC879.Text = tostring(_0x30D8)
end
return _0xF233
end
function _0x988C:addParagraph(titleOrOptions, description)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(80,97,114,97,103,114,97,112,104))
description = description or _0x9EA0.description or""local _0x560B = _0x2FB7.page.library
local _0x3984 = _0x560B:_makePanel(_0x2FB7.container,string.char(80,97,114,97,103,114,97,112,104), 52)
local _0x5E4E = _0xDBC3(_0x3984, _0x42D7, 12, _0x560B.Theme.TextColor, Enum.Font.GothamSemibold)
_0x5E4E.Name =string.char(84,105,116,108,101)_0x5E4E.Position = UDim2.new(0, 10, 0, 6)
_0x5E4E.Size = UDim2.new(1, -20, 0, 16)
local _0xE8FA = _0xDBC3(_0x3984, description, 11, _0x560B.Theme.TextColor, Enum.Font.Gotham)
_0xE8FA.Name =string.char(68,101,115,99,114,105,112,116,105,111,110)_0xE8FA.TextTransparency = 0.22
_0xE8FA.TextWrapped = true
_0xE8FA.TextYAlignment = Enum.TextYAlignment.Top
_0xE8FA.Position = UDim2.new(0, 10, 0, 24)
_0xE8FA.Size = UDim2.new(1, -20, 0, 18)
_0x560B:_bindTheme(_0x5E4E,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0x560B:_bindTheme(_0xE8FA,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local function _0x3007()
local _0xD08C = math.max(100, _0x3984.AbsoluteSize.X - 20)
local _0x9AF4 = _0xF150:GetTextSize(_0xE8FA.Text, _0xE8FA.TextSize, _0xE8FA.Font, Vector2.new(_0xD08C, 1000))
_0xE8FA.Size = UDim2.new(1, -20, 0, math.max(18, _0x9AF4.Y))
_0x3984.Size = UDim2.new(1, 0, 0, math.max(52, _0x9AF4.Y + 34))
end
_0x560B:_connect(_0x3984:GetPropertyChangedSignal(string.char(65,98,115,111,108,117,116,101,83,105,122,101)), _0x3007)
_0x3007()
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0x3984,string.char(80,97,114,97,103,114,97,112,104))
function _0xF233:Set(_0x30D8)
_0xE8FA.Text = tostring(_0x30D8 or"")
_0x3007()
end
function _0xF233:Get()
return _0xE8FA.Text
end
function _0xF233:SetTitle(_0x30D8)
_0x5E4E.Text = tostring(_0x30D8 or"")
end
return _0xF233
end
function _0x988C:addSeparator()
local _0x560B = _0x2FB7.page.library
local _0xAD19 = _0x4A9B(string.char(70,114,97,109,101), _0x2FB7.container, {
Name =string.char(83,101,112,97,114,97,116,111,114),
BackgroundColor3 = _0x560B.Theme.LightContrast,
BorderSizePixel = 0,
Size = UDim2.new(1, 0, 0, 1),
})
_0x560B:_bindTheme(_0xAD19,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
local _0xF233 = _0x2FB7:_makeHandle(string.char(83,101,112,97,114,97,116,111,114), _0xAD19,string.char(83,101,112,97,114,97,116,111,114))
return _0xF233
end
function _0x988C:addButton(titleOrOptions, _0xBB8A)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(66,117,116,116,111,110))
_0xBB8A = _0xBB8A or _0x9EA0.callback
local _0x560B = _0x2FB7.page.librarylocal _0x6337 = _0x8F88(_0x2FB7.container,string.char(66,117,116,116,111,110), 30, _0x560B.Theme.DarkContrast)
_0x560B:_bindTheme(_0x6337,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0xC879 = _0xDBC3(_0x6337, _0x42D7, 12, _0x560B.Theme.TextColor, Enum.Font.Gotham)
_0xC879.Name =string.char(84,105,116,108,101)_0xC879.Size = UDim2.new(1, 0, 1, 0)
_0xC879.ZIndex = 3
_0xC879.TextTransparency = 0.1
_0xC879.TextXAlignment = Enum.TextXAlignment.Center
_0x560B:_bindTheme(_0xC879,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xFD89 = _0x9EA0.icon
local _0xF718 = _0x9EA0.icon ~= nil
if _0xFD89 == nil and _0x560B._assetSettings and _0x560B._assetSettings.ButtonIcons then
_0xFD89 = _0x560B._assetSettings.ButtonIcons[_0x42D7]
end
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0x6337,string.char(66,117,116,116,111,110))
_0xF233._callback = _0xBB8A
_0xF233._titleLabel = _0xC879
_0xF233._iconExplicit = _0xF718
if _0x9EA0.cooldown ~= nil then _0xF233.Options.cooldown = tonumber(_0x9EA0.cooldown) or 0 end
if _0xFD89 ~= nil then _0x560B:_setButtonIcon(_0xF233, _0xFD89) end
local _0x1B21 = false
function _0xF233:Press()
if _0x1B21 or _0x2FB7._destroyed or not _0x6337.Parent then return false end
_0x1B21 = true
_0x08B4(_0x6337, 10)local _0x5768 = _0x6337:FindFirstChild(string.char(80,114,101,115,115,71,108,111,119,83,116,114,111,107,101))
if not _0x5768 then
_0x5768 = _0x4A9B(string.char(85,73,83,116,114,111,107,101), _0x6337, {
Name =string.char(80,114,101,115,115,71,108,111,119,83,116,114,111,107,101),
Color = Color3.fromRGB(255, 255, 255),
Thickness = 1.5,
Transparency = 1,
ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
})
end
_0x5768.Color = Color3.fromRGB(255, 255, 255)
_0x5768.Transparency = 0
_0x405B(_0x5768, 0.35, { Transparency = 1 })
_0xC879.TextSize = 0
_0x405B(_0xC879, 0.2, { TextSize = 14 })
if type(_0x2FB7._callback) ==string.char(102,117,110,99,116,105,111,110)then _0xE4C3(_0x2FB7._callback) end
local _0xE733 = (type(_0x2FB7.Options) ==string.char(116,97,98,108,101)and tonumber(_0x2FB7.Options.cooldown)) or 0
task.delay(0.2, function()
if _0x6337.Parent then _0x405B(_0xC879, 0.2, { TextSize = 12 }) end
if _0xE733 <= 0.2 then _0x1B21 = false end
end)
if _0xE733 > 0.2 then
task.delay(_0xE733, function()
_0x1B21 = false
end)
end
return true
end
function _0xF233:Update(nextOptions)
nextOptions = nextOptions or {}
if nextOptions.title ~= nil then
_0xC879.Text = tostring(nextOptions.title)
_0x2FB7.Options.title = tostring(nextOptions.title)
if not _0x2FB7._iconExplicit then
local _0xC0D8 = _0x560B._assetSettings and _0x560B._assetSettings.ButtonIcons
and _0x560B._assetSettings.ButtonIcons[_0x2FB7.Options.title]
_0x560B:_setButtonIcon(_0x2FB7, _0xC0D8)
end
end
if nextOptions.callback ~= nil then _0x2FB7._callback = nextOptions.callback end
return _0x2FB7
end
_0xB87B(_0x560B, _0x6337, _0xF233)
_0xF233:_track(_0x6337.MouseButton1Click:Connect(function()
_0xF233:Press()
end))
return _0xF233
end
function _0x988C:addToggle(titleOrOptions, defaultValue, _0xBB8A)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(84,111,103,103,108,101))
if type(titleOrOptions) ==string.char(116,97,98,108,101)then
defaultValue = _0x9EA0.toggled
if defaultValue == nil then defaultValue = _0x9EA0.default end
_0xBB8A = _0x9EA0.callback
end
local _0x560B = _0x2FB7.page.library
local _0x30D8 = defaultValue == true
local _0x3984 = _0x8F88(_0x2FB7.container,string.char(84,111,103,103,108,101), 30, _0x560B.Theme.DarkContrast)
_0x560B:_bindTheme(_0x3984,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0xC879 = _0xDBC3(_0x3984, _0x42D7, 12, _0x560B.Theme.TextColor, Enum.Font.Gotham)
_0xC879.Name =string.char(84,105,116,108,101)_0xC879.AnchorPoint = Vector2.new(0, 0.5)
_0xC879.Position = UDim2.new(0, 10, 0.5, 1)
_0xC879.Size = UDim2.new(0.5, 0, 1, 0)
_0xC879.ZIndex = 3
_0xC879.TextTransparency = 0.1
_0xC879.TextXAlignment = Enum.TextXAlignment.Left
_0x560B:_bindTheme(_0xC879,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))local _0x73A0 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x3984, {
Name =string.char(66,117,116,116,111,110),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(1, -50, 0.5, -8),
Size = UDim2.new(0, 40, 0, 16),
ZIndex = 2,
Image = _0x8A23,
ImageColor3 = _0x560B.Theme.LightContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0xCFB2,
})
_0x560B:_bindTheme(_0x73A0,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
local _0xD0D2 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x73A0, {
Name =string.char(70,114,97,109,101),
BackgroundTransparency = 1,
BorderSizePixel = 0,Position = UDim2.new(0, 2, 0.5, -6),
Size = UDim2.new(1, -22, 1, -4),
ZIndex = 2,
Image = _0x8A23,
ImageColor3 = _0x560B.Theme.TextColor,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0xCFB2,
})
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0x3984,string.char(66,111,111,108,101,97,110), _0x9EA0)
_0xF233._callback = _0xBB8A
_0xF233._defaultValue = _0x30D8
local _0x9579 = 0
local function _0x398E(nextValue)
_0x9579 = _0x9579 + 1
local _0x08F8 = _0x9579
local _0xB6B6 = nextValue and UDim2.new(0, 20, 0.5, -6)
or UDim2.new(0, 2, 0.5, -6)local _0xC348 = Color3.fromRGB(255, 255, 255)
_0x405B(_0xD0D2, 0.2, {
Size = UDim2.new(1, -22, 1, -9),
Position = _0xB6B6 + UDim2.new(0, 0, 0, 2.5),
ImageColor3 = _0xC348,
})
task.delay(0.1, function()
if _0x08F8 ~= _0x9579 or not _0xD0D2.Parent then return end
_0x405B(_0xD0D2, 0.1, {
Size = UDim2.new(1, -22, 1, -4),
Position = _0xB6B6,
ImageColor3 = _0xC348,
})
end)
end
local function _0x3C77(nextTitle, nextValue)
if nextTitle ~= nil then _0xC879.Text = tostring(nextTitle) end
if nextValue ~= nil then
_0x30D8 = nextValue == true
_0x398E(_0x30D8)
end
end
function _0xF233:Get()
return _0x30D8
end
function _0xF233:Set(nextValue, silent)
_0x30D8 = nextValue == true
_0x398E(_0x30D8)
if not silent then _0xE4C3(_0x2FB7._callback, _0x30D8) end
return _0x30D8
end
function _0xF233:updateToggle(nextTitle, nextValue)
_0x3C77(nextTitle, nextValue)
return _0x2FB7
end
function _0xF233:Update(nextOptions)
nextOptions = nextOptions or {}
if nextOptions.title ~= nil then
_0xC879.Text = tostring(nextOptions.title)
_0x2FB7.Options.title = tostring(nextOptions.title)
end
if nextOptions.callback ~= nil then _0x2FB7._callback = nextOptions.callback end
if nextOptions.toggled ~= nil then
_0x2FB7:Set(nextOptions.toggled)
elseif nextOptions.value ~= nil then
_0x2FB7:Set(nextOptions.value)
end
return _0x2FB7
end_0xD0D2.Position = _0x30D8 and UDim2.new(0, 20, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
_0xD0D2.ImageColor3 = Color3.fromRGB(255, 255, 255)
_0xF233:_track(_0x3984.MouseButton1Click:Connect(function()
_0xF233:Set(not _0x30D8)
end))
return _0xF233
endfunction _0x988C:addMobileSupportToggle(titleOrOptions, defaultValue, _0xBB8A)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(77,111,98,105,108,101,32,83,117,112,112,111,114,116))
local _0x560B = _0x2FB7.page.library
if type(titleOrOptions) ==string.char(116,97,98,108,101)then
defaultValue = _0x9EA0.default
if defaultValue == nil then defaultValue = _0x9EA0.toggled end
_0xBB8A = _0x9EA0.callback
end
if defaultValue == nil then defaultValue = _0x560B._mobileEnabled == true end
_0x9EA0.title = _0x42D7
_0x9EA0.default = defaultValue
_0x9EA0.toggled = defaultValue
_0x9EA0.callback = function(enabled)
_0x560B:EnableMobileSupport(enabled)
_0xE4C3(_0xBB8A, enabled)
end
local _0xF233 = _0x2FB7:addToggle(_0x9EA0)
_0x560B:EnableMobileSupport(defaultValue == true)
return _0xF233
end
_0x988C.AddMobileSupportToggle = _0x988C.addMobileSupportToggle
function _0x988C:addTextbox(titleOrOptions, defaultValue, _0xBB8A)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(84,101,120,116,32,66,111,120))
if type(titleOrOptions) ==string.char(116,97,98,108,101)then
defaultValue = _0x9EA0.default or""_0xBB8A = _0x9EA0.callback
end
local _0x560B = _0x2FB7.page.library
local _0x30D8 = tostring(defaultValue or"")
local _0x3984 = _0x560B:_makePanel(_0x2FB7.container,string.char(84,101,120,116,98,111,120), 30)
local _0xC879 = _0xDBC3(_0x3984, _0x42D7, 11, _0x560B.Theme.TextColor)
_0xC879.Name =string.char(84,105,116,108,101)_0xC879.Position = UDim2.new(0, 10, 0, 0)
_0xC879.Size = UDim2.new(0.48, -10, 1, 0)
_0x560B:_bindTheme(_0xC879,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))_0xC879.TextTruncate = Enum.TextTruncate.AtEnd
local _0x3F11 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x3984, {
Name =string.char(73,110,112,117,116,83,117,114,102,97,99,101),
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -10, 0.5, 0),
Size = UDim2.new(0, 100, 0, 16),
BackgroundTransparency = 1,
ClipsDescendants = true,
Image = _0x8683.Module,
ImageColor3 = _0x560B.Theme.LightContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
ZIndex = 4,
})
_0x560B:_bindTheme(_0x3F11,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
local _0x3DDA = _0x4A9B(string.char(84,101,120,116,66,111,120), _0x3F11, {
Name =string.char(73,110,112,117,116),
Position = UDim2.new(0, 4, 0, 0),
Size = UDim2.new(1, -8, 1, 0),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ClearTextOnFocus = false,
Font = Enum.Font.Gotham,
Text = _0x30D8,
PlaceholderText =string.char(69,110,116,101,114,32,116,101,120,116,46,46,46),
TextColor3 = _0x560B.Theme.TextColor,
PlaceholderColor3 = _0xED25.Placeholder,
TextSize = 10,
TextWrapped = false,
TextTruncate = Enum.TextTruncate.AtEnd,
TextXAlignment = Enum.TextXAlignment.Center,
ZIndex = 5,
})
_0x560B:_bindTheme(_0x3DDA,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0x3984,string.char(83,116,114,105,110,103), _0x9EA0)
_0xF233._callback = _0xBB8A
_0xF233._defaultValue = _0x30D8
_0xF233._suppressTextCallback = false
function _0xF233:Get() return _0x3DDA.Text end
function _0xF233:Set(nextValue, silent)
_0x2FB7._suppressTextCallback = true
_0x3DDA.Text = tostring(nextValue or"")
_0x30D8 = _0x3DDA.Text
_0x2FB7._suppressTextCallback = false
if not silent then _0xE4C3(_0x2FB7._callback, _0x3DDA.Text) end
return _0x3DDA.Text
end
function _0xF233:Update(nextOptions)
nextOptions = nextOptions or {}
if nextOptions.title then _0xC879.Text = tostring(nextOptions.title) end
if nextOptions.callback then _0x2FB7._callback = nextOptions.callback end
if nextOptions.default ~= nil then _0x2FB7:Set(nextOptions.default, true) end
return _0x2FB7
end
_0xF233:_track(_0x3DDA.Focused:Connect(function()_0x405B(_0x3F11, 0.2, {
Size = UDim2.new(0, 200, 0, 16),
})
_0x3DDA.TextXAlignment = Enum.TextXAlignment.Left
end))
_0xF233:_track(_0x3DDA:GetPropertyChangedSignal(string.char(84,101,120,116)):Connect(function()
_0x30D8 = _0x3DDA.Text
if _0x3DDA:IsFocused() and not _0xF233._suppressTextCallback then _0xA88B(_0xF233._callback, _0x3DDA.Text) end
end))
_0xF233:_track(_0x3DDA.FocusLost:Connect(function(enterPressed)
_0x30D8 = _0x3DDA.Text
_0x3DDA.TextXAlignment = Enum.TextXAlignment.Center
_0x405B(_0x3F11, 0.2, {
Size = UDim2.new(0, 100, 0, 16),
})
_0xA88B(_0xF233._callback, _0x30D8, true)
end))
return _0xF233
end
function _0x988C:addKeybind(titleOrOptions, _0xA767, _0xBB8A, changedCallback)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(75,101,121,98,105,110,100))
local _0x2ECD = false
local _0x00D8 = false
local _0xBFF8 = 0.2
if type(titleOrOptions) ==string.char(116,97,98,108,101)then
_0xA767 = _0x9EA0.key or Enum.KeyCode.Unknown
_0xBB8A = _0x9EA0.callback
changedCallback = _0x9EA0.changedCallback
_0x2ECD = _0x9EA0.gameProcessedEvent == true
_0x00D8 = _0x9EA0.hold == true
_0xBFF8 = math.max(0.05, tonumber(_0x9EA0.holdThreshold) or 0.2)
end
local _0x560B = _0x2FB7.page.library
local _0xF417 = typeof(_0xA767) ==string.char(69,110,117,109,73,116,101,109)and _0xA767 or Enum.KeyCode.Unknown
local _0x3984 = _0x560B:_makePanel(_0x2FB7.container,string.char(75,101,121,98,105,110,100), 30)
local _0xC879 = _0xDBC3(_0x3984, _0x42D7, 11, _0x560B.Theme.TextColor)
_0xC879.Name =string.char(84,105,116,108,101)_0xC879.Position = UDim2.new(0, 10, 0, 0)
_0xC879.Size = UDim2.new(1, -120, 1, 0)
_0x560B:_bindTheme(_0xC879,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))_0xC879.TextTruncate = Enum.TextTruncate.AtEnd
local _0x6D53 = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0x3984, {
Name =string.char(75,101,121),
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -10, 0.5, 0),
Size = UDim2.new(0, 100, 0, 16),
BackgroundTransparency = 1,
BorderSizePixel = 0,
AutoButtonColor = false,
Font = Enum.Font.GothamSemibold,
Text = _0xF417 == Enum.KeyCode.Unknown andstring.char(78,111,110,101)or _0xF417.Name,
TextColor3 = _0x560B.Theme.TextColor,
TextSize = 10,
TextTruncate = Enum.TextTruncate.AtEnd,
ZIndex = 5,
})
local _0x0D8D = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x3984, {
Name =string.char(75,101,121,83,117,114,102,97,99,101),
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -10, 0.5, 0),
Size = UDim2.new(0, 100, 0, 16),
BackgroundTransparency = 1,
ClipsDescendants = true,
Image = _0x8683.Module,
ImageColor3 = _0x560B.Theme.LightContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
ZIndex = 4,
})
_0x560B:_bindTheme(_0x0D8D,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
_0x560B:_bindTheme(_0x6D53,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0x3984,string.char(75,101,121,67,111,100,101), _0x9EA0)
_0xF233._callback = _0xBB8A
_0xF233._defaultValue = _0xF417
_0xF233._changedCallback = changedCallback
_0xF233._gameProcessedEvent = _0x2ECD
_0xF233._holdMode = _0x00D8
_0xF233._holdThreshold = _0xBFF8
_0xF233._holding = false
_0xF233._holdToken = 0
function _0xF233:Get() return _0xF417 endlocal function _0x2C26(oldKey)
if oldKey and oldKey ~= Enum.KeyCode.Unknown and _0x560B._keybindMap then
local _0x3C45 = _0x560B._keybindMap[oldKey]
if _0x3C45 then
_0x3C45[_0xF233] = nil
if next(_0x3C45) == nil then _0x560B._keybindMap[oldKey] = nil end
end
end
end
local function _0x3DB7(newKey)
if newKey and newKey ~= Enum.KeyCode.Unknown and _0x560B._keybindMap then
local _0x3C45 = _0x560B._keybindMap[newKey]
if not _0x3C45 then
_0x3C45 = {}
_0x560B._keybindMap[newKey] = _0x3C45
end
_0x3C45[_0xF233] = true
end
end
function _0xF233:Set(nextKey, silent)
local _0x3579 = typeof(nextKey) ==string.char(69,110,117,109,73,116,101,109)and (nextKey.EnumType == Enum.KeyCode or nextKey.EnumType == Enum.UserInputType)
if not _0x3579 then nextKey = Enum.KeyCode.Unknown end
_0x2C26(_0xF417)
_0xF417 = nextKey
_0x3DB7(_0xF417)
_0x6D53.Text = _0xF417 == Enum.KeyCode.Unknown andstring.char(78,111,110,101)or _0xF417.Name
if not silent then _0xA88B(_0x2FB7._changedCallback, _0xF417) end
end
function _0xF233:Update(nextOptions)
nextOptions = nextOptions or {}
if nextOptions.title then _0xC879.Text = tostring(nextOptions.title) end
if nextOptions.callback then _0x2FB7._callback = nextOptions.callback end
if nextOptions.changedCallback then _0x2FB7._changedCallback = nextOptions.changedCallback end
if nextOptions.gameProcessedEvent ~= nil then
_0x2FB7._gameProcessedEvent = nextOptions.gameProcessedEvent == true
end
if nextOptions.key then _0x2FB7:Set(nextOptions.key, true) end
return _0x2FB7
end
_0xF233:_track(_0x6D53.Activated:Connect(function()
_0x560B._waitingKeybind = _0xF233
_0x6D53.Text =string.char(80,114,101,115,115,32,107,101,121,46,46,46)end))local _0x6A19 = _0xF233.Destroy
function _0xF233:Destroy()
_0x2C26(_0xF417)
for index = #_0x560B._keybinds, 1, -1 do
if _0x560B._keybinds[index] == _0x2FB7 then
table.remove(_0x560B._keybinds, index)
break
end
end
_0x6A19(_0x2FB7)
end
_0x3DB7(_0xF417)
table.insert(_0x560B._keybinds, _0xF233)
return _0xF233
end
local function _0x4999(_0x0FF8)
return string.format(string.char(35,37,48,50,88,37,48,50,88,37,48,50,88),
math.floor(_0x0FF8.R * 255 + 0.5),
math.floor(_0x0FF8.G * 255 + 0.5),
math.floor(_0x0FF8.B * 255 + 0.5))
end
local function _0x5CB7(_0xF999)
local _0xDCFE = tostring(_0xF999 or""):gsub(string.char(35),"")
if #_0xDCFE ~= 6 or not _0xDCFE:match(string.char(94,37,120,37,120,37,120,37,120,37,120,37,120,36)) then return nil end
return Color3.fromRGB(
tonumber(_0xDCFE:sub(1, 2), 16),
tonumber(_0xDCFE:sub(3, 4), 16),
tonumber(_0xDCFE:sub(5, 6), 16))
end
function _0x988C:addSlider(titleOrOptions, defaultValue, minValue, maxValue, _0xBB8A)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(83,108,105,100,101,114))
if type(titleOrOptions) ==string.char(116,97,98,108,101)then
minValue = _0x9EA0.min
maxValue = _0x9EA0.max
defaultValue = _0x9EA0.value
if defaultValue == nil then defaultValue = _0x9EA0.default end
_0xBB8A = _0x9EA0.callback
end
local _0xD7DF = tonumber(minValue) or 0
local _0x80B0 = tonumber(maxValue) or 100
if _0x80B0 <= _0xD7DF then _0x80B0 = _0xD7DF + 1 endlocal _0x891B = math.floor(math.max(0, math.min(6, tonumber(_0x9EA0.precision) or 0)))
local _0xAAB4 = math.max(tonumber(_0x9EA0.step) or (10 ^ -_0x891B), 0.000001)
local _0x560B = _0x2FB7.page.library
local _0x30D8 = math.clamp(tonumber(defaultValue) or _0xD7DF, _0xD7DF, _0x80B0)
local _0xB450 = _0x8F88(_0x2FB7.container,string.char(83,108,105,100,101,114), 50, _0x560B.Theme.DarkContrast)
_0x560B:_bindTheme(_0xB450,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0xC879 = _0xDBC3(_0xB450, _0x42D7, 12, _0x560B.Theme.TextColor, Enum.Font.Gotham)
_0xC879.Name =string.char(84,105,116,108,101)_0xC879.Position = UDim2.new(0, 10, 0, 6)
_0xC879.Size = UDim2.new(0.5, 0, 0, 16)
_0xC879.TextTransparency = 0.1
_0xC879.ZIndex = 3
_0x560B:_bindTheme(_0xC879,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x3964 = _0x4A9B(string.char(84,101,120,116,66,111,120), _0xB450, {
Name =string.char(84,101,120,116,66,111,120),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(1, -40, 0, 6),
Size = UDim2.new(0, 30, 0, 16),
ZIndex = 3,
ClearTextOnFocus = false,
Font = Enum.Font.GothamSemibold,
Text = tostring(_0x30D8),
TextColor3 = _0x560B.Theme.TextColor,
TextSize = 12,
TextXAlignment = Enum.TextXAlignment.Right,
})
_0x560B:_bindTheme(_0x3964,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x73A0 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0xB450, {
Name =string.char(66,97,114),
Active = true,
BackgroundTransparency = 1,
Position = UDim2.new(0, 10, 0, 28),
Size = UDim2.new(1, -20, 0, 16),
Image = _0x8683.Module,
ImageColor3 = _0x560B.Theme.LightContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
ZIndex = 3,
})
_0x560B:_bindTheme(_0x73A0,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
local _0x4E65 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x73A0, {
Name =string.char(70,105,108,108),
BackgroundTransparency = 1,
Size = UDim2.new(0, 0, 0, 4),
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 0, 0.5, 0),
Image = _0x8683.Module,
ImageColor3 = _0x560B.Theme.TextColor,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
ZIndex = 4,
})
_0x560B:_bindTheme(_0x4E65,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xA3A4 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x4E65, {
Name =string.char(67,105,114,99,108,101),
AnchorPoint = Vector2.new(0.5, 0.5),
BackgroundTransparency = 1,
Image = _0x8683.SliderCircle,
ImageColor3 = _0x560B.Theme.TextColor,
ImageTransparency = 1,
Position = UDim2.new(1, 0, 0.5, 0),
Size = UDim2.new(0, 10, 0, 10),
ZIndex = 5,
})
_0x560B:_bindTheme(_0xA3A4,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0xB450,string.char(78,117,109,98,101,114), _0x9EA0)
_0xF233._callback = _0xBB8A
_0xF233._defaultValue = _0x30D8
local _0x715E = false
local _0x8275
local _0x51CB
local function _0xFEB6(nextValue)
local _0xA8F7 = math.clamp(tonumber(nextValue) or _0xD7DF, _0xD7DF, _0x80B0)
local _0x4408 = _0xD7DF + math.floor(((_0xA8F7 - _0xD7DF) / _0xAAB4) + 0.5) * _0xAAB4
return math.clamp(_0x11C6(_0x4408), _0xD7DF, _0x80B0)
end
local function _0x398E(silent, animated)
local _0x79B5 = math.clamp((_0x30D8 - _0xD7DF) / (_0x80B0 - _0xD7DF), 0, 1)
_0x3964.Text = _0x7627(_0x30D8, _0x891B)
local _0x06C2 = animated == false and 0 or 0.1
_0x405B(_0x4E65, _0x06C2, { Size = UDim2.new(_0x79B5, 0, 0, 4) })
_0x405B(_0xA3A4, _0x06C2, { ImageTransparency = _0x715E and 0 or 1 })
if not silent then _0xE4C3(_0xF233._callback, _0x30D8) end
end
local function _0x6F0A(_0x0B46)
local _0xD08C = math.max(_0x73A0.AbsoluteSize.X, 1)
local _0x79B5 = math.clamp((_0x0B46 - _0x73A0.AbsolutePosition.X) / _0xD08C, 0, 1)
_0x30D8 = _0xFEB6(_0xD7DF + ((_0x80B0 - _0xD7DF) * _0x79B5))
_0x398E(false, true)
endlocal _0x88C9, _0xBDAE
local function _0xD13D()
_0x715E, _0x8275, _0x51CB = false, nil, nil
if _0x88C9 then _0x88C9:Disconnect(); _0x88C9 = nil end
if _0xBDAE then _0xBDAE:Disconnect(); _0xBDAE = nil end
end
local function _0x749A(nextType, touchObj, _0x0B46)
_0xD13D()
_0x715E, _0x8275, _0x51CB = true, nextType, touchObj
_0x6F0A(_0x0B46)
_0x405B(_0xA3A4, 0.1, { ImageTransparency = 0 })
_0x88C9 = _0x5BAE.InputChanged:Connect(function(changed)
if not _0x715E then return end
if _0x8275 ==string.char(77,111,117,115,101)and changed.UserInputType == Enum.UserInputType.MouseMovement then
_0x6F0A(changed.Position.X)
elseif _0x8275 ==string.char(84,111,117,99,104)and changed.UserInputType == Enum.UserInputType.Touch
and changed == _0x51CB then
_0x6F0A(changed.Position.X)
end
end)
_0xBDAE = _0x5BAE.InputEnded:Connect(function(ended)
local _0x0C49 = (_0x8275 ==string.char(77,111,117,115,101)and ended.UserInputType == Enum.UserInputType.MouseButton1)
or (_0x8275 ==string.char(84,111,117,99,104)and ended.UserInputType == Enum.UserInputType.Touch and ended == _0x51CB)
if _0x0C49 then
_0xD13D()
task.delay(0.5, function()
if _0xA3A4.Parent and not _0x715E then _0x405B(_0xA3A4, 0.2, { ImageTransparency = 1 }) end
end)
end
end)
end
_0xF233:_track(_0x73A0.InputBegan:Connect(function(inputObject)
if inputObject.UserInputType == Enum.UserInputType.MouseButton1 then
_0x749A(string.char(77,111,117,115,101), nil, inputObject.Position.X)
elseif inputObject.UserInputType == Enum.UserInputType.Touch then
_0x749A(string.char(84,111,117,99,104), inputObject, inputObject.Position.X)
end
end))
local _0xEE1F = _0xF233.Destroy
function _0xF233:Destroy()
_0xD13D()
_0xEE1F(_0x2FB7)
end
_0xF233:_track(_0x3964.FocusLost:Connect(function()
local _0x1FEB = tonumber(_0x3964.Text)
if _0x1FEB then
_0x30D8 = _0xFEB6(_0x1FEB)
_0x398E(false, true)
else
_0x398E(true, false)
end
end))
function _0xF233:Get() return _0x30D8 end
function _0xF233:Set(nextValue, silent)
_0x30D8 = _0xFEB6(nextValue)
_0x398E(silent == true, true)
return _0x30D8
end
function _0xF233:Update(nextOptions)
nextOptions = nextOptions or {}
if nextOptions.title then _0xC879.Text = tostring(nextOptions.title) end
if nextOptions.callback ~= nil then _0x2FB7._callback = nextOptions.callback end
if nextOptions.value ~= nil then _0x2FB7:Set(nextOptions.value) end
return _0x2FB7
end
_0x398E(true, false)
return _0xF233
end
_0x988C.addAnimatedSlider = _0x988C.addSlider
local function _0xC7B5(titleOrOptions, _0xC88D, defaultValue, _0xBB8A, multiple)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions, multiple andstring.char(77,117,108,116,105,32,68,114,111,112,100,111,119,110)orstring.char(68,114,111,112,100,111,119,110))
if type(titleOrOptions) ==string.char(116,97,98,108,101)then
_0xC88D = _0x9EA0.list or _0x9EA0.backuplist or {}
defaultValue = _0x9EA0.default
_0xBB8A = _0x9EA0.callback
multiple = _0x9EA0.multi == true or multiple
end
return _0x42D7, _0xC88D or {}, defaultValue, _0xBB8A, multiple
end
function _0x988C:_addDropdown(titleOrOptions, _0xC88D, defaultValue, _0xBB8A, multiple, searchable)
local _0x42D7, _0x5329, _0x5668, _0x9E99, _0xBB86 = _0xC7B5(titleOrOptions, _0xC88D, defaultValue, _0xBB8A, multiple)
multiple = _0xBB86
local _0x560B = _0x2FB7.page.library
local _0x7FC4 = {}
if multiple then
if type(_0x5668) ==string.char(116,97,98,108,101)then
for _0xEDF8, _0x30D8 in ipairs(_0x5668) do _0x7FC4[tostring(_0x30D8)] = _0x30D8 end
end
elseif _0x5668 ~= nil then
_0x7FC4[tostring(_0x5668)] = _0x5668
end
local _0x3984 = _0x4A9B(string.char(70,114,97,109,101), _0x2FB7.container, {
Name = multiple andstring.char(77,117,108,116,105,68,114,111,112,100,111,119,110)orstring.char(68,114,111,112,100,111,119,110),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.new(1, 0, 0, 30),
ClipsDescendants = true,
ZIndex = 2,
})
local _0x6236 = _0x4A9B(string.char(73,109,97,103,101,66,117,116,116,111,110), _0x3984, {
Name =string.char(83,101,97,114,99,104),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.new(1, 0, 0, 30),
Image = _0x8683.Module,
ImageColor3 = _0x560B.Theme.DarkContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
AutoButtonColor = false,
ZIndex = 3,
})
_0x560B:_bindTheme(_0x6236,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0x7EAD = _0x4A9B(string.char(84,101,120,116,76,97,98,101,108), _0x6236, {
Name =string.char(84,101,120,116,66,111,120),
BackgroundTransparency = 1,
Position = UDim2.new(0, 10, 0, 0),
Size = UDim2.new(1, -42, 1, 0),
Font = Enum.Font.Gotham,
Text = _0x42D7,
TextColor3 = _0x560B.Theme.TextColor,
TextSize = 12,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
ZIndex = 4,
})
_0x560B:_bindTheme(_0x7EAD,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xEB55 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x6236, {
Name =string.char(65,114,114,111,119),
BackgroundTransparency = 1,
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -10, 0.5, 0),
Size = UDim2.new(0, 10, 0, 10),
Image =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,53,48,49,50,53,51,57,52,48,51),
ImageColor3 = _0x560B.Theme.TextColor,
ZIndex = 4,
})
_0x560B:_bindTheme(_0xEB55,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x32F5 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x3984, {
Name =string.char(83,101,97,114,99,104,83,117,114,102,97,99,101),
BackgroundTransparency = 1,
Position = UDim2.new(0, 0, 0, 34),
Size = UDim2.new(1, 0, 0, 28),
Image = _0x8683.Module,
ImageColor3 = _0x560B.Theme.DarkContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
Visible = false,
ZIndex = 3,
})
_0x560B:_bindTheme(_0x32F5,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0xDB1B = _0x4A9B(string.char(84,101,120,116,66,111,120), _0x32F5, {
Name =string.char(70,105,108,116,101,114),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(0, 10, 0, 0),
Size = UDim2.new(1, -20, 1, 0),
ClearTextOnFocus = false,
Font = Enum.Font.Gotham,
Text ="",
PlaceholderText = searchable andstring.char(83,101,97,114,99,104,46,46,46)orstring.char(83,101,108,101,99,116,32,97,110,32,111,112,116,105,111,110,46,46,46),
TextColor3 = _0x560B.Theme.TextColor,
PlaceholderColor3 = _0xED25.Placeholder,
TextSize = 11,
ZIndex = 4,
})
_0x560B:_bindTheme(_0xDB1B,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x4AB6 = _0x4A9B(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101), _0x3984, {
Name =string.char(76,105,115,116),
Active = true,
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(0, 0, 0, 66),
Size = UDim2.new(1, 0, 0, 90),
CanvasSize = UDim2.new(0, 0, 0, 0),
ScrollBarThickness = 0,
Visible = false,
ZIndex = 3,
})
local _0x0184 = _0x4A9B(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0x4AB6, {
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, 4),
})local _0xF9CB = 32
local _0x40AB = false
local _0x0EDC = false
local _0xD7F2 = 0
local _0x98FA = {}
local _0xF042 = 0
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0x3984, multiple andstring.char(84,97,98,108,101)orstring.char(83,116,114,105,110,103), type(titleOrOptions) ==string.char(116,97,98,108,101)and titleOrOptions or nil)
_0xF233._callback = _0x9E99
local function _0x27EF()
local _0x9D45 = {}
for _0xEDF8, _0x9E34 in ipairs(_0x5329) do
local _0x30D8 = _0x7FC4[tostring(_0x9E34)]
if _0x30D8 ~= nil then table.insert(_0x9D45, _0x30D8) end
end
return _0x9D45
end
local function _0x27E5()
if multiple then
local _0x660A = _0x27EF()
if #_0x660A == 0 then returnstring.char(78,111,110,101)end
local _0x9D45 = {}
for index = 1, math.min(#_0x660A, 3) do
table.insert(_0x9D45, tostring(_0x660A[index]))
end
if #_0x660A > 3 then table.insert(_0x9D45,string.char(43).. tostring(#_0x660A - 3)) end
return table.concat(_0x9D45,string.char(44,32))
end
for _0xEDF8, _0x9E34 in ipairs(_0x5329) do
if _0x7FC4[tostring(_0x9E34)] ~= nil then return tostring(_0x9E34) end
end
returnstring.char(78,111,110,101)end
local function _0x3FF4()
_0x7EAD.Text = _0x42D7 ..string.char(32,32,124,32,32).. _0x27E5()
_0x405B(_0xEB55, 0.3, { Rotation = _0x0EDC and 180 or 0 })
end
local function _0x244C()
if multiple then _0xE4C3(_0xF233._callback, _0x27EF())
else _0xE4C3(_0xF233._callback, _0xF233:Get()) end
end
local _0x8372
local _0xFAB3
local function _0x1296(nextOpen)
_0x0EDC = nextOpen == true
_0xD7F2 = _0xD7F2 + 1
local _0x92B4 = _0xD7F2
_0x3FF4()
if _0x0EDC then
if _0xFAB3 then _0xFAB3() end
_0x32F5.Visible = searchable
if not searchable then
_0x32F5.Visible = true
_0xDB1B.PlaceholderText =string.char(67,104,111,111,115,101,32,97,110,32,111,112,116,105,111,110,46,46,46)end
_0x4AB6.Visible = true
_0x3984.Size = UDim2.new(1, 0, 0, 30)
_0x32F5.Position = UDim2.new(0, 0, 0, 39)
_0x4AB6.Position = UDim2.new(0, 0, 0, 69)
_0x8372()
local _0xDDD9 = math.min(_0xF042, 3)
_0x405B(_0x3984, 0.3, { Size = UDim2.new(1, 0, 0, 66 + _0xDDD9 * 34) })
_0x405B(_0x32F5, 0.3, { Position = UDim2.new(0, 0, 0, 34) })
_0x405B(_0x4AB6, 0.3, { Position = UDim2.new(0, 0, 0, 66) })
else
_0xDB1B:ReleaseFocus()
_0x405B(_0x3984, 0.3, { Size = UDim2.new(1, 0, 0, 30) })
task.delay(0.31, function()
if _0xD7F2 == _0x92B4 and not _0x0EDC and _0x3984.Parent then
_0x32F5.Visible = false
_0x4AB6.Visible = false
end
end)
end
endlocal _0x7DCB = {}
local _0x2B17 = _0xDBC3(_0x4AB6,string.char(78,111,32,114,101,115,117,108,116,115), 11, _0x560B.Theme.TextColor)
_0x2B17.Size = UDim2.new(1, -12, 0, 24)
_0x2B17.Position = UDim2.new(0, 8, 0, 0)
_0x2B17.LayoutOrder = 999999
_0x2B17.Visible = false
_0x560B:_bindTheme(_0x2B17,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local function _0x556F()
_0x1C10(_0x98FA)
for _0xEDF8, _0x91F6 in ipairs(_0x7DCB) do
if _0x91F6.button and _0x91F6.button.Parent then _0x91F6.button:Destroy() end
end
table.clear(_0x7DCB)
_0x40AB = false
end
local function _0x3473()
for _0xEDF8, _0x91F6 in ipairs(_0x7DCB) do
if _0x91F6.active then
local _0x8A36 = _0x7FC4[_0x91F6.textValue] ~= nil
local _0xFB5A = multiple and (_0x8A36 andstring.char(91,120,93,32)orstring.char(91,32,93,32)) or (_0x8A36 andstring.char(226,128,162,32)or"")
_0x91F6.label.Text = _0xFB5A .. _0x91F6.textValue
local _0xD886 = _0x8A36 andstring.char(76,105,103,104,116,67,111,110,116,114,97,115,116)orstring.char(68,97,114,107,67,111,110,116,114,97,115,116)if _0x91F6.themeKey ~= _0xD886 then
_0x91F6.themeKey = _0xD886
_0x91F6.button.ImageColor3 = _0x560B.Theme[_0xD886]
_0x560B:_bindTheme(_0x91F6.button,string.char(73,109,97,103,101,67,111,108,111,114,51), _0xD886)
end
end
end
end
local function _0x40BA(_0x91F6, index, _0x9E34)
local _0xF9D4 = tostring(_0x9E34)
local _0x8A36 = _0x7FC4[_0xF9D4] ~= nil
local _0xFB5A = multiple and (_0x8A36 andstring.char(91,120,93,32)orstring.char(91,32,93,32)) or (_0x8A36 andstring.char(226,128,162,32)or"")
local _0xD886 = _0x8A36 andstring.char(76,105,103,104,116,67,111,110,116,114,97,115,116)orstring.char(68,97,114,107,67,111,110,116,114,97,115,116)_0x91F6.option = _0x9E34
_0x91F6.textValue = _0xF9D4
_0x91F6.lowerText = _0xF9D4:lower()
_0x91F6.active = true
_0x91F6.button.LayoutOrder = index
_0x91F6.button.Visible = true
_0x91F6.label.Text = _0xFB5A .. _0xF9D4
if _0x91F6.themeKey ~= _0xD886 then
_0x91F6.themeKey = _0xD886
_0x91F6.button.ImageColor3 = _0x560B.Theme[_0xD886]
_0x560B:_bindTheme(_0x91F6.button,string.char(73,109,97,103,101,67,111,108,111,114,51), _0xD886)
end
end
local function _0xB380()
local _0xBD51 = #_0x5329
for index = 1, _0xBD51 do
local _0x9E34 = _0x5329[index]
local _0x91F6 = _0x7DCB[index]
if _0x91F6 then
_0x40BA(_0x91F6, index, _0x9E34)
else
local _0xF9D4 = tostring(_0x9E34)
local _0x8A36 = _0x7FC4[_0xF9D4] ~= nil
local _0xFB5A = multiple and (_0x8A36 andstring.char(91,120,93,32)orstring.char(91,32,93,32)) or (_0x8A36 andstring.char(226,128,162,32)or"")
local _0xD886 = _0x8A36 andstring.char(76,105,103,104,116,67,111,110,116,114,97,115,116)orstring.char(68,97,114,107,67,111,110,116,114,97,115,116)local _0x3082 = _0x4A9B(string.char(73,109,97,103,101,66,117,116,116,111,110), _0x4AB6, {
Name =string.char(79,112,116,105,111,110,95).. tostring(index),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.new(1, 0, 0, 30),
Image = _0x8683.Module,
ImageColor3 = _0x560B.Theme[_0xD886],
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
AutoButtonColor = false,
LayoutOrder = index,
ZIndex = 4,
})
_0x560B:_bindTheme(_0x3082,string.char(73,109,97,103,101,67,111,108,111,114,51), _0xD886)
local _0x1E1F = _0xDBC3(_0x3082, _0xFB5A .. _0xF9D4, 11, _0x560B.Theme.TextColor)
_0x1E1F.Position = UDim2.new(0, 10, 0, 0)
_0x1E1F.Size = UDim2.new(1, -20, 1, 0)
_0x1E1F.ZIndex = 5
_0x560B:_bindTheme(_0x1E1F,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x93B0 = {
_0x6337 = _0x3082,
_0xC879 = _0x1E1F,
_0xF9D4 = _0xF9D4,
lowerText = _0xF9D4:lower(),
_0x9E34 = _0x9E34,
_0xD886 = _0xD886,
_0xBFEC = true,
}
_0x7DCB[index] = _0x93B0
table.insert(_0x98FA, _0x3082.Activated:Connect(function()
if not _0x93B0.active then return end
local _0x8B48 = _0x93B0.textValue
local _0x025F = _0x93B0.option
if multiple then
if _0x7FC4[_0x8B48] ~= nil then _0x7FC4[_0x8B48] = nil else _0x7FC4[_0x8B48] = _0x025F end
_0x3FF4()
_0x3473()
_0x244C()
else
_0x7FC4 = { [_0x8B48] = _0x025F }
_0x3FF4()
_0x3473()
_0x1296(false)
_0x244C()
end
end))
end
endfor index = _0xBD51 + 1, #_0x7DCB do
local _0x91F6 = _0x7DCB[index]
_0x91F6.active = false
_0x91F6.button.Visible = false
end
_0x40AB = true
end
_0xFAB3 = function()
if not _0x40AB then _0xB380() end
end
if #_0x5329 <= _0xF9CB then _0xB380() end
_0x8372 = function()
local _0x15E2 = searchable and _0xDB1B.Text:lower() or""local _0xA21F = 0
for _0xEDF8, _0x91F6 in ipairs(_0x7DCB) do
if _0x91F6.active then
local _0x37C3 = (_0x15E2 =="") or (_0x91F6.lowerText:find(_0x15E2, 1, true) ~= nil)
_0x91F6.button.Visible = _0x37C3
if _0x37C3 then _0xA21F = _0xA21F + 1 end
else
_0x91F6.button.Visible = false
end
end
_0x2B17.Visible = (_0xA21F == 0)
_0xF042 = _0xA21F
_0x4AB6.CanvasSize = UDim2.new(0, 0, 0, _0xA21F * 34 + 4)
_0x4AB6.Size = UDim2.new(1, 0, 0, math.max(24, math.min(_0xA21F, 3) * 34))
if _0x0EDC then _0x405B(_0x3984, 0.3, { Size = UDim2.new(1, 0, 0, 66 + math.min(_0xA21F, 3) * 34) }) end
end
_0xF233:_track(_0x6236.Activated:Connect(function()
_0x1296(not _0x0EDC)
end))
local _0x42DF = 0
_0xF233:_track(_0xDB1B:GetPropertyChangedSignal(string.char(84,101,120,116)):Connect(function()
if not _0x0EDC then return end
_0x42DF += 1
local _0x08A0 = _0x42DF
task.delay(0.06, function()
if _0x08A0 == _0x42DF and _0x0EDC and not _0xF233._destroyed then
_0x8372()
end
end)
end))
function _0xF233:Get()
if multiple then return _0x27EF() end
for _0xEDF8, _0x9E34 in ipairs(_0x5329) do
if _0x7FC4[tostring(_0x9E34)] ~= nil then return _0x9E34 end
end
return nil
end
function _0xF233:Set(_0x30D8, silent)
_0x7FC4 = {}
if multiple then
if type(_0x30D8) ==string.char(116,97,98,108,101)then
for _0xEDF8, _0xF25B in ipairs(_0x30D8) do _0x7FC4[tostring(_0xF25B)] = _0xF25B end
end
elseif _0x30D8 ~= nil then
_0x7FC4[tostring(_0x30D8)] = _0x30D8
end
_0x3FF4()
_0x3473()
if _0x0EDC then _0x8372() end
if not silent then _0x244C() end
end
function _0xF233:Update(nextOptions)
nextOptions = nextOptions or {}
if nextOptions.title then _0x42D7 = tostring(nextOptions.title) end
if nextOptions.callback ~= nil then _0x2FB7._callback = nextOptions.callback end
if nextOptions.list then
_0x5329 = nextOptions.list
if _0x0EDC or _0x40AB or #_0x5329 <= _0xF9CB then _0xB380() end
end
if nextOptions.default ~= nil then _0x2FB7:Set(nextOptions.default, true) end
_0x3FF4()
if _0x0EDC then _0x8372() end
return _0x2FB7
end
function _0xF233:Open() _0x1296(true) end
function _0xF233:Close() _0x1296(false) end
local _0x6BA2 = _0xF233.Destroy
function _0xF233:Destroy()
_0x1C10(_0x98FA)
_0x6BA2(_0x2FB7)
end
_0x3FF4()
return _0xF233
end
function _0x988C:addDropdown(titleOrOptions, _0xC88D, defaultValue, _0xBB8A)
return _0x2FB7:_addDropdown(titleOrOptions, _0xC88D, defaultValue, _0xBB8A, false, true)
end
function _0x988C:addSearchDropdown(_0x42D7, _0xC88D, defaultValue, _0xBB8A)
return _0x2FB7:_addDropdown(_0x42D7, _0xC88D, defaultValue, _0xBB8A, false, true)
end
function _0x988C:addMultiDropdown(_0x42D7, _0xC88D, defaultValues, _0xBB8A)
return _0x2FB7:_addDropdown(_0x42D7, _0xC88D, defaultValues, _0xBB8A, true, true)
endfunction _0x988C:_flushResize()
_0x2FB7._resizeQueued = false
if _0x2FB7._destroyed or not _0x2FB7.outer or not _0x2FB7.outer.Parent or not _0x2FB7.layout then return end
local _0xBA6B = _0x2FB7.page
local _0x560B = _0xBA6B and _0xBA6B.library
if _0x560B and ((_0x560B._batchDepth and _0x560B._batchDepth > 0) or (_0x560B._collapsed and _0x560B._autoSleep) or (_0x560B.focusedPage and _0x560B.focusedPage ~= _0xBA6B and not _0xBA6B._isOverlay)) then
_0x2FB7._dirtyResize = true
return
end
_0x2FB7._dirtyResize = false
local _0x0B65 = _0x2FB7._collapsed and 20 or _0x2FB7.layout.AbsoluteContentSize.Y
_0x2FB7.container.Size = UDim2.new(1, -16, 0, _0x0B65)
_0x2FB7.outer.Size = UDim2.new(1, -10, 0, math.max(28, _0x0B65 + 16))
if _0xBA6B then _0xBA6B:Resize() end
end
function _0x988C:Resize(immediate)
if immediate then
_0x2FB7:_flushResize()
return
end
if _0x2FB7._resizeQueued then return end
_0x2FB7._resizeQueued = true
task.defer(function()
if not _0x2FB7._destroyed then _0x2FB7:_flushResize() end
end)
end
function _0x988C:getModule(_0x1F81)
for _0xEDF8, _0xF233 in ipairs(_0x2FB7._handles) do
if _0xF233 == _0x1F81 or _0xF233.Instance == _0x1F81 or _0xF233.ConfigKey == _0x1F81
or _0xF233.Options.title == _0x1F81 or (_0xF233.Instance and _0xF233.Instance.Name == _0x1F81) then
return _0xF233
end
end
for _0xEDF8, module in ipairs(_0x2FB7.modules) do
if module == _0x1F81 or module.Name == _0x1F81 then
for _0xEDF8, _0xF233 in ipairs(_0x2FB7._handles) do
if _0xF233.Instance == module then return _0xF233 end
end
end
end
error(string.char(78,111,32,109,111,100,117,108,101,32,102,111,117,110,100,32,117,110,100,101,114,32).. tostring(_0x1F81))
endfunction _0x988C:_resolveModule(moduleOrInfo)
if type(moduleOrInfo) ==string.char(116,97,98,108,101)and moduleOrInfo.Instance and moduleOrInfo.Update then
return moduleOrInfo
end
return _0x2FB7:getModule(moduleOrInfo)
end
function _0x988C:updateButton(moduleOrInfo, newOpts, ...)
local _0xF233 = _0x2FB7:_resolveModule(moduleOrInfo)
if _0xF233 and _0xF233.Update then
if newOpts ~= nil then
_0xF233:Update(newOpts, ...)
else
_0xF233:Update(_0xF233.Options)
end
end
return _0xF233
end
function _0x988C:updateToggle(moduleOrInfo, newOpts, ...)
local _0xF233 = _0x2FB7:_resolveModule(moduleOrInfo)
if _0xF233 and _0xF233.Update then
if newOpts ~= nil then
_0xF233:Update(newOpts, ...)
else
_0xF233:Update(_0xF233.Options)
end
end
return _0xF233
end
function _0x988C:updateTextbox(moduleOrInfo, newOpts, ...)
local _0xF233 = _0x2FB7:_resolveModule(moduleOrInfo)
if _0xF233 and _0xF233.Update then
if newOpts ~= nil then
_0xF233:Update(newOpts, ...)
else
_0xF233:Update(_0xF233.Options)
end
end
return _0xF233
end
function _0x988C:updateKeybind(moduleOrInfo, newOpts, ...)
local _0xF233 = _0x2FB7:_resolveModule(moduleOrInfo)
if _0xF233 and _0xF233.Update then
if newOpts ~= nil then
_0xF233:Update(newOpts, ...)
else
_0xF233:Update(_0xF233.Options)
end
end
return _0xF233
end
function _0x988C:updateColorPicker(moduleOrInfo, newOpts, ...)
local _0xF233 = _0x2FB7:_resolveModule(moduleOrInfo)
if _0xF233 and _0xF233.Update then
if newOpts ~= nil then
_0xF233:Update(newOpts, ...)
else
_0xF233:Update(_0xF233.Options)
end
end
return _0xF233
end
function _0x988C:updateSlider(moduleOrInfo, newOpts, ...)
local _0xF233 = _0x2FB7:_resolveModule(moduleOrInfo)
if _0xF233 and _0xF233.Update then
if newOpts ~= nil then
_0xF233:Update(newOpts, ...)
else
_0xF233:Update(_0xF233.Options)
end
end
return _0xF233
end
function _0x988C:updateDropdown(moduleOrInfo, newOpts, ...)
local _0xF233 = _0x2FB7:_resolveModule(moduleOrInfo)
if _0xF233 and _0xF233.Update then
if newOpts ~= nil then
_0xF233:Update(newOpts, ...)
else
_0xF233:Update(_0xF233.Options)
end
end
return _0xF233
endfunction _0x22B5:_flushResize()
_0x2FB7._resizeQueued = false
if _0x2FB7._destroyed or not _0x2FB7.container or not _0x2FB7.container.Parent or not _0x2FB7.layout then return end
local _0x560B = _0x2FB7.library
if _0x560B and ((_0x560B._batchDepth and _0x560B._batchDepth > 0) or (_0x560B._collapsed and _0x560B._autoSleep) or (_0x560B.focusedPage and _0x560B.focusedPage ~= _0x2FB7)) then
_0x2FB7._dirtyResize = true
return
end
_0x2FB7._dirtyResize = false
_0x2FB7.container.CanvasSize = UDim2.new(0, 0, 0, _0x2FB7.layout.AbsoluteContentSize.Y + 10)
end
function _0x22B5:Resize(immediate)
if immediate then
_0x2FB7:_flushResize()
return
end
if _0x2FB7._resizeQueued then return end
_0x2FB7._resizeQueued = true
task.defer(function()
if not _0x2FB7._destroyed then _0x2FB7:_flushResize() end
end)
endfunction _0xE6BA.new(_0x9EA0)
if type(_0x9EA0) ==string.char(115,116,114,105,110,103)then _0x9EA0 = { _0x42D7 = _0x9EA0 } end
_0x9EA0 = _0x9EA0 or {}
local _0xDBFF = _0x55FD.LocalPlayer
assert(_0xDBFF,string.char(86,101,110,121,120,46,110,101,119,32,109,117,115,116,32,98,101,32,99,97,108,108,101,100,32,102,114,111,109,32,97,32,99,108,105,101,110,116,47,99,108,105,101,110,116,32,101,120,101,99,117,116,111,114,32,99,111,110,116,101,120,116))local _0xEC6B = _0x9EA0.teardown ~= false
local _0x0B89 = type(getgenv) ==string.char(102,117,110,99,116,105,111,110)and getgenv() or _G
if _0xEC6B and typeof(_0x0B89._venyxTeardownEvent) ==string.char(73,110,115,116,97,110,99,101)then
pcall(function() _0x0B89._venyxTeardownEvent:Fire() end)
end
local _0x83D0 = os.clock()
local _0x42D7 = tostring(_0x9EA0.title orstring.char(86,101,110,121,120))
local _0x3B12 = tostring(_0x9EA0.performanceMode orstring.char(78,111,114,109,97,108))
local _0x4D76 = _0x3B12:lower()
local _0xFF14 = _0x4D76 ==string.char(117,108,116,114,97)andstring.char(85,108,116,114,97)or ((_0x4D76 ==string.char(112,101,114,102,111,114,109,97,110,99,101)or _0x4D76 ==string.char(112,101,114,102)) andstring.char(80,101,114,102,111,114,109,97,110,99,101)orstring.char(78,111,114,109,97,108))
local _0x2FB7 = setmetatable({
Version = _0xE6BA.Version,
Theme = table.clone(_0xB436),
_0x4565 = {},
focusedPage = nil,
_controls = {},
_controlIndex = 0,
_initStartClock = _0x83D0,
_initTime = nil,
_firstPaintTime = nil,
_firstPageTime = nil,
_fullBuildTime = 0,
_sourceBytes = tonumber(_0x9EA0.sourceBytes or _0xE6BA.SourceBytes) or 0,
_performanceMode = _0xFF14,
_frameBudgetMs = _0xFF14 ==string.char(85,108,116,114,97)and 8 or (_0xFF14 ==string.char(80,101,114,102,111,114,109,97,110,99,101)and 6 or 4),
_defaultVirtualized = false,_autoVirtualizeThreshold = tonumber(_0x9EA0.autoVirtualizeThreshold) or 30,
_virtualOverscan = _0xFF14 ==string.char(85,108,116,114,97)and 2 or (_0xFF14 ==string.char(80,101,114,102,111,114,109,97,110,99,101)and 3 or 4),
_chunkTasks = {},
_overlays = {},
_virtualSections = {},
_errors = {},
_connections = {},_themeObjects = setmetatable({}, { __mode =string.char(107)}),_themeBuckets = {},_dirtyThemeKeys = {},_autoSleep = _0x9EA0.autoSleep ~= false,_autoPrewarm = (_0x9EA0.autoPrewarm == true),_prewarmScheduled = false,
_prewarmRunning = false,
_prewarmHandle = nil,
_batchDepth = 0,_state = {},_stateListeners = {},
_pendingConfig = {},_keybinds = {},
_keybindMap = {},_waitingKeybind = nil,
_tweens = setmetatable({}, { __mode =string.char(107)}),_notifications = {},_lowGpu = _0x9EA0.lowGpu == true,_locale = tostring(_0x9EA0.locale orstring.char(101,110)),
_translations = type(_0x9EA0.translations) ==string.char(116,97,98,108,101)and _0x9EA0.translations or {},
_translator = type(_0x9EA0.translator) ==string.char(102,117,110,99,116,105,111,110)and _0x9EA0.translator or nil,
_minimised = false,
_maximised = false,
_configFolder = _0x9EA0.configuration and _0x9EA0.configuration.folder orstring.char(86,101,110,121,120,67,111,110,102,105,103,115),
_configFileName = _0x9EA0.configuration and _0x9EA0.configuration.fileName or nil,
_autoSave = _0x9EA0.configuration and _0x9EA0.configuration.autoSave == true or false,
_autoLoad = _0x9EA0.configuration and _0x9EA0.configuration.autoLoad == true or false,
_reducedMotion = _0x9EA0.reducedMotion == true,_saveDebounceToken = 0,
_lastSavedJson = nil,
_destroyed = false,
_mobileEnabled = _0x9EA0.mobileSupport == nil and _0x5BAE.TouchEnabled or _0x9EA0.mobileSupport == true,
_toggleKey = _0x9EA0.toggleKey ~= false and (_0x9EA0.toggleKey or Enum.KeyCode.RightShift) or nil,
_expandedPosition = _0x9EA0.position or UDim2.new(0.25, 0, 0.052435593, 0),
_collapsed = false,
_assetSettings = {
GridTexture = _0x9EA0.assets and _0x9EA0.assets.GridTexture or nil,
GridTransparency = _0x9EA0.assets and _0x9EA0.assets.GridTransparency or 0.965,
GridTileSize = _0x9EA0.assets and _0x9EA0.assets.GridTileSize or 36,
HeaderDecoration = _0x9EA0.assets and _0x9EA0.assets.HeaderDecoration or nil,
HeaderTransparency = _0x9EA0.assets and _0x9EA0.assets.HeaderTransparency or 0.94,
PageIcons = _0x9EA0.assets and _0x9EA0.assets.PageIcons or {},
ButtonIcons = _0x9EA0.assets and _0x9EA0.assets.ButtonIcons or {},
},
}, _0x84DE)
local _0x8B7C = _0xEED2(_0x9EA0.Parent or _0x9EA0.parent, {
Name = _0x9EA0.name or _0x42D7,
ResetOnSpawn = false,
IgnoreGuiInset = true,
DisplayOrder = _0x9EA0.displayOrder or 50,
ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
_0x2FB7._gui = _0x8B7C
if _0xEC6B then
local _0x5346 = Instance.new(string.char(66,105,110,100,97,98,108,101,69,118,101,110,116))
_0x5346.Name =string.char(86,101,110,121,120,77,111,100,100,101,100,84,101,97,114,100,111,119,110)_0x0B89._venyxTeardownEvent = _0x5346
_0x2FB7._teardownConn = _0x5346.Event:Connect(function()
_0x2FB7:Destroy()
if _0x0B89._venyxTeardownEvent == _0x5346 then _0x0B89._venyxTeardownEvent = nil end
pcall(function() _0x5346:Destroy() end)
end)
end
local _0xD6BB = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x8B7C, {
Name =string.char(77,97,105,110),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = _0x2FB7._expandedPosition,
Size = UDim2.new(0, 511, 0, 428),
Image = _0x8683.Main,
ImageColor3 = _0x2FB7.Theme.Background,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x3015,
ClipsDescendants = false,
ZIndex = 1,
})
_0x2FB7:_bindTheme(_0xD6BB,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(66,97,99,107,103,114,111,117,110,100))
_0x2FB7._main = _0xD6BB
_0x2FB7._scale = _0x4A9B(string.char(85,73,83,99,97,108,101), _0xD6BB, { Scale = 1 })
_0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0xD6BB, {
Name =string.char(71,108,111,119),
BackgroundTransparency = 1,
Position = UDim2.new(0, -15, 0, -15),
Size = UDim2.new(1, 30, 1, 30),
ZIndex = 0,
Image = _0x8683.Glow,
ImageColor3 = _0x2FB7.Theme.Glow,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = Rect.new(24, 24, 276, 276),
})
local _0x5110 = _0xD6BB.Glow
_0x2FB7._mainGlow = _0x5110
if _0x2FB7._performanceMode ==string.char(85,108,116,114,97)then
_0x2FB7._lowGpu = true
_0x2FB7._reducedMotion = true
elseif _0x2FB7._performanceMode ==string.char(80,101,114,102,111,114,109,97,110,99,101)then
_0x2FB7._lowGpu = true
end
if _0x2FB7._lowGpu then _0x5110.Visible = false end
_0x2FB7:_bindTheme(_0x5110,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(71,108,111,119))_0x2FB7._firstPaintTime = os.clock() - _0x2FB7._initStartClock
_0x2FB7._initTime = _0x2FB7._firstPaintTime
local _0xB838 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0xD6BB, {
Name =string.char(80,97,103,101,115),
BackgroundTransparency = 1,
ClipsDescendants = true,
Position = UDim2.new(0, 0, 0, 48),
Size = UDim2.new(0, 126, 1, -48),
ZIndex = 3,
Image = _0x8683.Pages,
ImageColor3 = _0x2FB7.Theme.DarkContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x3015,
})
_0x2FB7:_bindTheme(_0xB838,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
_0x2FB7._navRoot = _0xB838_0x2FB7:_refreshGridTexture()local _0x707B = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0xB838, {
Name =string.char(83,105,100,101,98,97,114,83,101,97,114,99,104),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(0, 6, 0, 8),
Size = UDim2.new(1, -12, 0, 22),
Image = _0x8683.Module,
ImageColor3 = _0x2FB7.Theme.LightContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
ZIndex = 5,
})
_0x2FB7:_bindTheme(_0x707B,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
local _0x6A90 = _0x4A9B(string.char(84,101,120,116,66,111,120), _0x707B, {
Name =string.char(83,101,97,114,99,104,73,110,112,117,116),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(0, 8, 0, 0),
Size = UDim2.new(1, -16, 1, 0),
ClearTextOnFocus = false,
Font = Enum.Font.Gotham,
PlaceholderText =string.char(83,101,97,114,99,104,46,46,46),
PlaceholderColor3 = _0xED25.Placeholder,
Text ="",
TextColor3 = _0x2FB7.Theme.TextColor,
TextSize = 10,
TextXAlignment = Enum.TextXAlignment.Left,
ZIndex = 6,
})
_0x2FB7:_bindTheme(_0x6A90,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0x2FB7._sidebarSearch = _0x6A90
_0x2FB7._searchDebounceToken = 0
_0x2FB7:_connect(_0x6A90:GetPropertyChangedSignal(string.char(84,101,120,116)), function()
_0x2FB7._searchDebounceToken += 1
local _0x08A0 = _0x2FB7._searchDebounceToken
task.delay(0.08, function()
if _0x08A0 == _0x2FB7._searchDebounceToken and not _0x2FB7._destroyed then
_0x2FB7:FilterCurrentPage(_0x6A90.Text)
end
end)
end)
local _0xF451 = _0x4A9B(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101), _0xB838, {
Name =string.char(80,97,103,101,115,95,67,111,110,116,97,105,110,101,114),
Active = true,
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(0, 0, 0, 36),
Size = UDim2.new(1, 0, 1, -46),
CanvasSize = UDim2.new(0, 0, 0, 0),
ScrollBarThickness = 2,
ScrollBarImageColor3 = _0x2FB7.Theme.LightContrast,
ScrollingEnabled = true,
ZIndex = 4,
})
local _0x5281 = _0x4A9B(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0xF451, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) })
local function _0x89E1()
_0xF451.CanvasSize = UDim2.new(0, 0, 0, _0x5281.AbsoluteContentSize.Y + 12)
end
_0x2FB7:_connect(_0x5281:GetPropertyChangedSignal(string.char(65,98,115,111,108,117,116,101,67,111,110,116,101,110,116,83,105,122,101)), _0x89E1)
_0x2FB7:_bindTheme(_0xF451,string.char(83,99,114,111,108,108,66,97,114,73,109,97,103,101,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
_0x2FB7._nav = _0xF451
local _0xD0DC = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0xD6BB, {
Name =string.char(84,111,112,66,97,114),
BackgroundTransparency = 1,
ClipsDescendants = true,
Size = UDim2.new(1, 0, 0, 48),
ZIndex = 5,
Image = _0x8683.TopBar,
ImageColor3 = _0x2FB7.Theme.Accent,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x3015,
})
_0x2FB7:_bindTheme(_0xD0DC,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(65,99,99,101,110,116))
_0x2FB7._topbar = _0xD0DC
local _0x502C = _0xDBC3(_0xD0DC, _0x42D7, 14, _0x2FB7.Theme.TextColor, Enum.Font.GothamBold, Enum.TextXAlignment.Left)
_0x502C.Name =string.char(84,105,116,108,101)_0x502C.Position = UDim2.new(0, 12, 0, 7)
_0x502C.Size = UDim2.new(1, -98, 0, 18)
_0x502C.TextYAlignment = Enum.TextYAlignment.Top
_0x502C.TextTruncate = Enum.TextTruncate.AtEnd
_0x502C.ZIndex = 7
_0x2FB7:_bindTheme(_0x502C,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0x2FB7._titleLabel = _0x502Clocal _0xAE05 = _0x9EA0.subtitle ~= nil and tostring(_0x9EA0.subtitle) or (string.char(70,97,115,116,66,111,111,116,32).. tostring(_0xE6BA.Version))
local _0x24EB = _0x9EA0.author ~= nil and tostring(_0x9EA0.author) orstring.char(98,121,32,86,101,110,121,120,32,77,111,100,100,101,100)local _0xE497 = _0xAE05
if _0x24EB ~=""then _0xE497 = (_0xE497 ~=""and (_0xE497 ..string.char(32,32,226,128,162,32,32)) or"") .. _0x24EB end
local _0xAF94 = _0xDBC3(_0xD0DC, _0xE497, 10, _0x2FB7.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0xAF94.Name =string.char(83,117,98,116,105,116,108,101)_0xAF94.Position = UDim2.new(0, 12, 0, 27)
_0xAF94.Size = UDim2.new(1, -98, 0, 15)
_0xAF94.TextYAlignment = Enum.TextYAlignment.Top
_0xAF94.TextTransparency = 0.25
_0xAF94.TextTruncate = Enum.TextTruncate.AtEnd
_0xAF94.ZIndex = 7
_0x2FB7:_bindTheme(_0xAF94,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0x2FB7._subtitleLabel = _0xAF94
_0x2FB7:_refreshHeaderDecoration()local function _0xDB7B(name, glyph, rightOffset, textSize)
local _0x6F00 = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0xD0DC, {
Name = name,
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, rightOffset, 0.5, 0),
Size = UDim2.new(0, 22, 0, 22),
BackgroundColor3 = _0x2FB7.Theme.LightContrast,
BackgroundTransparency = 0.35,
BorderSizePixel = 0,
AutoButtonColor = false,
Font = Enum.Font.GothamBold,
Text = glyph,
TextColor3 = _0x2FB7.Theme.TextColor,
TextSize = textSize or 12,
ZIndex = 9,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x6F00, { CornerRadius = UDim.new(0, 4) })
_0x2FB7:_bindTheme(_0x6F00,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
_0x2FB7:_bindTheme(_0x6F00,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
return _0x6F00
endlocal function _0x1FAC(_0x6F00, isClose)
_0x2FB7:_connect(_0x6F00.MouseEnter, function()
_0x405B(_0x6F00, 0.12, {
BackgroundColor3 = isClose and _0xED25.Danger or _0x2FB7.Theme.LightContrast,
BackgroundTransparency = isClose and 0.15 or 0.1,
}, nil, nil, _0x2FB7)
end)
_0x2FB7:_connect(_0x6F00.MouseLeave, function()
_0x405B(_0x6F00, 0.14, {
BackgroundColor3 = _0x2FB7.Theme.LightContrast,
BackgroundTransparency = 0.55,
}, nil, nil, _0x2FB7)
end)
end
local _0xE5AF = _0xDB7B(string.char(77,105,110,105,109,105,115,101,66,116,110),"", -60, 12)
_0xE5AF.BackgroundTransparency = 0.55
local _0x6EEC = _0x4A9B(string.char(70,114,97,109,101), _0xE5AF, {
Name =string.char(77,105,110,66,97,114),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 1),
Size = UDim2.new(0, 10, 0, 1.5),
BackgroundColor3 = _0x2FB7.Theme.TextColor,
BackgroundTransparency = 0.12,
BorderSizePixel = 0,
ZIndex = 10,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x6EEC, { CornerRadius = UDim.new(1, 0) })
_0x2FB7:_bindTheme(_0x6EEC,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0x1FAC(_0xE5AF, false)
local _0x72E8 = _0xDB7B(string.char(77,97,120,105,109,105,115,101,66,116,110),"", -34, 12)
_0x72E8.BackgroundTransparency = 0.55
local _0x8453 = _0x4A9B(string.char(70,114,97,109,101), _0x72E8, {
Name =string.char(77,97,120,66,111,120),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.new(0, 9, 0, 9),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = 10,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x8453, { CornerRadius = UDim.new(0, 2) })
local _0x576A = _0x4A9B(string.char(85,73,83,116,114,111,107,101), _0x8453, { Thickness = 1.25, Color = _0x2FB7.Theme.TextColor, Transparency = 0.15 })
_0x2FB7:_bindTheme(_0x576A,string.char(67,111,108,111,114),string.char(84,101,120,116,67,111,108,111,114))
_0x1FAC(_0x72E8, false)
local _0x3483 = _0xDB7B(string.char(67,108,111,115,101,66,116,110),"", -8, 12)
_0x3483.BackgroundTransparency = 0.55
for _0xEDF8, rot in ipairs({ 45, -45 }) do
local _0xA22F = _0x4A9B(string.char(70,114,97,109,101), _0x3483, {
Name = rot > 0 andstring.char(67,108,111,115,101,66,97,114,65)orstring.char(67,108,111,115,101,66,97,114,66),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.new(0, 10, 0, 1.5),
BackgroundColor3 = _0x2FB7.Theme.TextColor,
BackgroundTransparency = 0.1,
BorderSizePixel = 0,
Rotation = rot,
ZIndex = 10,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0xA22F, { CornerRadius = UDim.new(1, 0) })
_0x2FB7:_bindTheme(_0xA22F,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
end
_0x1FAC(_0x3483, true)
_0x2FB7._settingsIcon = nil
_0x2FB7._maxBtn = _0x72E8
_0x2FB7:_connect(_0xE5AF.Activated, function() _0x2FB7:ToggleMinimise() end)
_0x2FB7:_connect(_0x72E8.Activated, function() _0x2FB7:ToggleMaximise() end)
_0x2FB7:_connect(_0x3483.Activated, function() _0x2FB7:toggle(false) end)_0x2FB7._signatureLine = nil
local _0xEF32 = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0xD0DC, {
Name =string.char(68,114,97,103,65,114,101,97),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(0, 0, 0, 0),
Size = UDim2.fromScale(1, 1),
Text ="",
AutoButtonColor = false,
ZIndex = 6,
})
_0x502C.ZIndex = 7local _0x255E = _0x4A9B(string.char(70,114,97,109,101), _0x8B7C, {
Name =string.char(78,111,116,105,102,105,99,97,116,105,111,110,115),
AnchorPoint = Vector2.new(1, 1),
Position = UDim2.new(1, -14, 1, -14),
Size = UDim2.new(0, 300, 0, 410),
BackgroundTransparency = 1,
ZIndex = 20,
})
_0x2FB7._notificationHost = _0x255E
_0x4A9B(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0x255E, {
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, 7),
VerticalAlignment = Enum.VerticalAlignment.Bottom,
})
local _0xE14B = _0x4A9B(string.char(73,109,97,103,101,66,117,116,116,111,110), _0x8B7C, {
Name =string.char(82,101,111,112,101,110,86,101,110,121,120),
AnchorPoint = Vector2.new(1, 1),
Position = UDim2.new(1, -16, 1, -16),
Size = UDim2.new(0, 38, 0, 30),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Image = _0x8683.Module,
ImageColor3 = _0x2FB7.Theme.DarkContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
Visible = false,
ZIndex = 30,
})
local _0xC0C5 = _0xDBC3(_0xE14B,string.char(86), 13, _0x2FB7.Theme.TextColor, Enum.Font.GothamBold, Enum.TextXAlignment.Center)
_0xC0C5.Size = UDim2.fromScale(1, 1)
_0xC0C5.TextYAlignment = Enum.TextYAlignment.Center
_0xC0C5.ZIndex = 31
_0x2FB7:_bindTheme(_0xE14B,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
_0x2FB7:_bindTheme(_0xC0C5,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0x2FB7._reopenButton = _0xE14B
_0x2FB7._reopenLabel = _0xC0C5
_0x2FB7:_connect(_0xE14B.Activated, function() _0x2FB7:toggle(true) end)
local _0x715E = false
local _0x8275, _0x51CB, _0x6341, _0xF18E
_0x2FB7:_connect(_0xEF32.InputBegan, function(inputObject)
if inputObject.UserInputType == Enum.UserInputType.MouseButton1 then
_0x715E = true
_0x8275 =string.char(77,111,117,115,101)_0x6341 = inputObject.Position
_0xF18E = _0xD6BB.Position
elseif inputObject.UserInputType == Enum.UserInputType.Touch and _0x2FB7._mobileEnabled then
_0x715E = true
_0x8275 =string.char(84,111,117,99,104)_0x51CB = inputObject
_0x6341 = inputObject.Position
_0xF18E = _0xD6BB.Position
end
end)
_0x2FB7:_connect(_0x5BAE.InputChanged, function(inputObject)
if not _0x715E then return end
local _0x3579 = (_0x8275 ==string.char(77,111,117,115,101)and inputObject.UserInputType == Enum.UserInputType.MouseMovement)
or (_0x8275 ==string.char(84,111,117,99,104)and inputObject.UserInputType == Enum.UserInputType.Touch and inputObject == _0x51CB)
if _0x3579 then
local _0x570C = inputObject.Position - _0x6341
_0xD6BB.Position = UDim2.new(
_0xF18E.X.Scale, _0xF18E.X.Offset + _0x570C.X,
_0xF18E.Y.Scale, _0xF18E.Y.Offset + _0x570C.Y
)
end
end)
_0x2FB7:_connect(_0x5BAE.InputEnded, function(inputObject)
if _0x8275 ==string.char(77,111,117,115,101)and inputObject.UserInputType == Enum.UserInputType.MouseButton1 then
_0x715E, _0x8275 = false, nil
elseif _0x8275 ==string.char(84,111,117,99,104)and inputObject.UserInputType == Enum.UserInputType.Touch and inputObject == _0x51CB then
_0x715E, _0x8275, _0x51CB = false, nil, nil
end
end)local function _0xB3A9(bindEnum, processed)
local _0x3C45 = _0x2FB7._keybindMap[bindEnum]
if not _0x3C45 then return end
for _0xF233 in pairs(_0x3C45) do
if _0xF233 and not _0xF233._destroyed and (processed == (_0xF233._gameProcessedEvent == true)) then
if _0xF233._holdMode then
_0xF233._holdToken = (_0xF233._holdToken or 0) + 1
local _0x08A0 = _0xF233._holdToken
_0xF233._holding = false
task.delay(_0xF233._holdThreshold or 0.2, function()
if not _0xF233._destroyed and _0xF233._holdToken == _0x08A0 then
_0xF233._holding = true
_0xA88B(_0xF233._callback, true)
end
end)
else
_0xA88B(_0xF233._callback, bindEnum)
end
end
end
end
local function _0xDF15(bindEnum)
local _0x3C45 = _0x2FB7._keybindMap[bindEnum]
if not _0x3C45 then return end
for _0xF233 in pairs(_0x3C45) do
if _0xF233 and not _0xF233._destroyed and _0xF233._holdMode then
_0xF233._holdToken = (_0xF233._holdToken or 0) + 1
if _0xF233._holding then
_0xF233._holding = false
_0xA88B(_0xF233._callback, false)
end
end
end
end
_0x2FB7:_connect(_0x5BAE.InputBegan, function(inputObject, processed)
if _0x2FB7._waitingKeybind then
local _0x8D01 = _0x2FB7._waitingKeybind
if inputObject.UserInputType == Enum.UserInputType.Keyboard then
_0x2FB7._waitingKeybind = nil
if inputObject.KeyCode == Enum.KeyCode.Escape then
_0x8D01:Set(Enum.KeyCode.Unknown)
else
_0x8D01:Set(inputObject.KeyCode)
end
return
elseif inputObject.UserInputType == Enum.UserInputType.MouseButton1
or inputObject.UserInputType == Enum.UserInputType.MouseButton2
or inputObject.UserInputType == Enum.UserInputType.MouseButton3 then
_0x2FB7._waitingKeybind = nil
_0x8D01:Set(inputObject.UserInputType)
return
end
end
if _0x5BAE:GetFocusedTextBox() then return end
if inputObject.UserInputType == Enum.UserInputType.Keyboard then
if not processed and _0x2FB7._toggleKey and inputObject.KeyCode == _0x2FB7._toggleKey then
_0x2FB7:toggle()
return
end
_0xB3A9(inputObject.KeyCode, processed)
elseif inputObject.UserInputType == Enum.UserInputType.MouseButton1
or inputObject.UserInputType == Enum.UserInputType.MouseButton2
or inputObject.UserInputType == Enum.UserInputType.MouseButton3 then
_0xB3A9(inputObject.UserInputType, processed)
end
end)
_0x2FB7:_connect(_0x5BAE.InputEnded, function(inputObject)
if inputObject.UserInputType == Enum.UserInputType.Keyboard then
_0xDF15(inputObject.KeyCode)
elseif inputObject.UserInputType == Enum.UserInputType.MouseButton1
or inputObject.UserInputType == Enum.UserInputType.MouseButton2
or inputObject.UserInputType == Enum.UserInputType.MouseButton3 then
_0xDF15(inputObject.UserInputType)
end
end)
if _0x9EA0.theme then _0x2FB7:ChangeTheme(_0x9EA0.theme) end
if _0x9EA0.profile ~= false then _0x2FB7:SetProfile(_0x9EA0.profile) endif _0x9EA0.showName and _0x2FB7._reopenLabel then
local _0xAECD = _0x9EA0.showIconOnly and""or tostring(_0x9EA0.showName)
_0x2FB7._reopenLabel.Text = _0xAECD
_0x2FB7._reopenLabel.TextXAlignment = Enum.TextXAlignment.Center
if _0x2FB7._reopenButton and not _0x9EA0.showIconOnly and #_0xAECD > 2 then
local _0xBF86 = math.max(38, math.min(140, #_0xAECD * 8 + 20))
_0x2FB7._reopenButton.Size = UDim2.new(0, _0xBF86, 0, 30)
end
end
if _0x2FB7._autoLoad and _0x2FB7._configFileName then
local _0xEDF8, _0xBBE6 = _0x2FB7:GetConfigPath(_0x2FB7._configFileName, _0x2FB7._configFolder)
task.defer(function()
if not _0x2FB7._destroyed then _0x2FB7:LoadConfig(_0xBBE6) end
end)
end
_0x2FB7._statusBarName = _0x9EA0.showName or _0x9EA0.statusBarName or _0x42D7_0x2FB7:EnableMobileSupport(_0x2FB7._mobileEnabled)
if _0x9EA0.loadingScreen then
local _0x8B8D = type(_0x9EA0.loadingScreen) ==string.char(116,97,98,108,101)and _0x9EA0.loadingScreen or {}
if _0x2FB7._main then _0x2FB7._main.Visible = false end
_0x2FB7._loadingScreenHandle = _0x2FB7:ShowLoadingScreen(_0x8B8D)
end
if _0x9EA0.keySystem and type(_0x2FB7.ShowKeySystem) ==string.char(102,117,110,99,116,105,111,110)then
local _0x4029 = type(_0x9EA0.keySystem) ==string.char(116,97,98,108,101)and _0x9EA0.keySystem or {}
if _0x2FB7._main then _0x2FB7._main.Visible = false end
_0x2FB7:ShowKeySystem(_0x4029)
end
return _0x2FB7
endfunction _0x84DE:reorderPageButtons()
for index, _0xBA6B in ipairs(_0x2FB7.pages) do
if _0xBA6B.button then _0xBA6B.button.LayoutOrder = index end
end
end
function _0x22B5:setOrderPos(newPosition)
newPosition = math.floor(tonumber(newPosition) or 1)
local _0x4565 = _0x2FB7.library.pages
if newPosition < 1 or newPosition > #_0x4565 then return false end
local _0x1D77
for index, _0xBA6B in ipairs(_0x4565) do
if _0xBA6B == _0x2FB7 then _0x1D77 = index break end
end
if not _0x1D77 then return false end
table.remove(_0x4565, _0x1D77)
table.insert(_0x4565, newPosition, _0x2FB7)
_0x2FB7.library:reorderPageButtons()
return true
end
function _0x84DE:setTitle(_0x42D7)
_0x42D7 = tostring(_0x42D7 orstring.char(86,101,110,121,120))
_0x2FB7._titleLabel.Text = _0x42D7
if _0x2FB7._gui then _0x2FB7._gui.Name = _0x42D7 end
return _0x2FB7
end
function _0x84DE:GetTheme()
return table.clone(_0x2FB7.Theme)
endlocal function _0x628B(methodName, errMsg)
local _0xF233 = { _isNoop = true, _error = tostring(errMsg), _destroyed = true }
local _0xDDF5
_0xDDF5 = {
__index = function(_0xEDF8, _0xA767)
if _0xA767 ==string.char(71,101,116)or _0xA767 ==string.char(71,101,116,86,97,108,117,101)then
return function() return nil end
end
return function() return _0xF233 end
end,
}
setmetatable(_0xF233, _0xDDF5)
local _0x5F7F = os.clock()
if _0x5F7F - _0x3F13 >= 0.5 then
warn(string.char(91,86,101,110,121,120,93,32,83,107,105,112,112,101,100,32,98,114,111,107,101,110,32).. tostring(methodName) ..string.char(58,32).. tostring(errMsg))
_0x3F13 = _0x5F7F
end
return _0xF233
end
local _0xB465 = setmetatable({}, { __mode =string.char(107)})
local function _0xF125(tbl, _0xC879)
if type(tbl) ~=string.char(116,97,98,108,101)then return end
for _0xA767, _0xB19F in pairs(tbl) do
if type(_0xA767) ==string.char(115,116,114,105,110,103)and _0xA767:sub(1, 3):lower() ==string.char(97,100,100)and type(_0xB19F) ==string.char(102,117,110,99,116,105,111,110)and not _0xB465[_0xB19F] then
local _0x55BC
_0x55BC = function(_0x2FB7, ...)
if _0xC879 ==string.char(83,101,99,116,105,111,110)and _0x2FB7 and not _0x2FB7._isVirtualized and _0x2FB7._autoVirtualAllowed and type(_0x2FB7._enableVirtualized) ==string.char(102,117,110,99,116,105,111,110)then
local _0x56D4 = (_0x2FB7._handles and #_0x2FB7._handles) or 0
if _0x56D4 >= (_0x2FB7._autoVirtualThreshold or 30) then
pcall(_0x2FB7._enableVirtualized)
if _0x2FB7._isVirtualized and type(_0x2FB7[_0xA767]) ==string.char(102,117,110,99,116,105,111,110)then
local _0x8507, _0x021E = pcall(_0x2FB7[_0xA767], _0x2FB7, ...)
if not _0x8507 then
return _0x628B(_0xC879 ..string.char(58).. _0xA767, _0x021E)
end
return _0x021E
end
end
end
local _0x06CB, _0x5A71 = pcall(_0xB19F, _0x2FB7, ...)
if not _0x06CB then
local _0x7951 = (_0xC879 ==string.char(83,101,99,116,105,111,110)and _0x2FB7 and _0x2FB7.page and _0x2FB7.page.library) or (_0xC879 ==string.char(80,97,103,101)and _0x2FB7 and _0x2FB7.library) or nil
if _0x7951 and _0x7951._recordError then _0x7951:_recordError(_0xC879 ..string.char(58).. _0xA767, _0x5A71) end
return _0x628B(_0xC879 ..string.char(58).. _0xA767, _0x5A71)
end
return _0x5A71
end
_0xB465[_0x55BC] = true
tbl[_0xA767] = _0x55BC
end
end
end
_0xF125(_0x988C,string.char(83,101,99,116,105,111,110))
_0xF125(_0x22B5,string.char(80,97,103,101))_0xE6BA._ctx = {
_0x84DE = _0x84DE,
_0x22B5 = _0x22B5,
_0x988C = _0x988C,
_0x55FD = _0x55FD,
_0x5BAE = _0x5BAE,
_0xED25 = _0xED25,
_0x8303 = _0x8303,
_0x405B = _0x405B,
_0xE4C3 = _0xE4C3,
_0x4A9B = _0x4A9B,
_0x8A23 = _0x8A23,
_0xCFB2 = _0xCFB2,
_0x3BF7 = _0x3BF7,
_0xDBC3 = _0xDBC3,
_0x66B0 = _0x66B0,
_0xB87B = _0xB87B,
_0x8683 = _0x8683,
_0x56B2 = _0x56B2,
_0xA88B = _0xA88B,
_0xC373 = _0xC373,
_0x8F88 = _0x8F88,
_0xF150 = _0xF150,
_0x4EA8 = _0x4EA8,
_0x7727 = _0x7727,
_0xF11A = _0xF11A,
_0x3015 = _0x3015,
_0xE7AD = _0xE7AD,
_0xE950 = _0xE950,
_0xBDFC = _0xBDFC,
_0x0F15 = _0x0F15,
_0x68C4 = _0x68C4,
_0x6333 = _0x6333,
getAssetStats = function() return _0x68C4, _0x6333 end,
_0xEA53 = _0xEA53,
}
function _0xE6BA._applyGuards()
_0xF125(_0x988C,string.char(83,101,99,116,105,111,110))
_0xF125(_0x22B5,string.char(80,97,103,101))
endsetmetatable(_0xE6BA, {
__call = function(_0xEDF8, _0x9EA0)
return _0xE6BA.new(_0x9EA0)
end,
})
_0x84DE.Tab = _0x84DE.addPage
_0x84DE.Toggle = function(_0x2FB7, ...) return _0x2FB7:toggle(...) end
_0x84DE.Save = function(_0x2FB7, ...) return _0x2FB7:SaveConfig(...) end
_0x84DE.Load = function(_0x2FB7, ...) return _0x2FB7:LoadConfig(...) end
_0x84DE.Errors = function(_0x2FB7) return _0x2FB7:GetErrors() end
_0x22B5.Section = _0x22B5.addSection
function _0x22B5:Lazy(_0xB19F)
if type(_0x2FB7.setLazyBuilder) ==string.char(102,117,110,99,116,105,111,110)then
return _0x2FB7:setLazyBuilder(_0xB19F)
end
return _0x2FB7
end
_0x988C.Button = function(_0x2FB7, ...) return _0x2FB7:addButton(...) end
_0x988C.Toggle = function(_0x2FB7, ...) return _0x2FB7:addToggle(...) end
_0x988C.Slider = function(_0x2FB7, ...) return _0x2FB7:addSlider(...) end
_0x988C.Dropdown = function(_0x2FB7, ...) return _0x2FB7:addDropdown(...) end
_0x988C.Input = function(_0x2FB7, ...) return _0x2FB7:addTextbox(...) end
_0x988C.Color = function(_0x2FB7, ...) return _0x2FB7:addColorPicker(...) end
_0x988C.Keybind = function(_0x2FB7, ...) return _0x2FB7:addKeybind(...) end
_0x988C.Label = function(_0x2FB7, ...) return _0x2FB7:addLabel(...) end
_0x988C.Paragraph = function(_0x2FB7, ...) return _0x2FB7:addParagraph(...) end
_0x988C.Divider = function(_0x2FB7, ...) return _0x2FB7:addSeparator(...) end
_0x988C.Player = function(_0x2FB7, ...) return _0x2FB7:addPlayerPicker(...) enddo
local _0x2BDF = (function()return function(_0xE6BA, ctx)
ctx = ctx or _0xE6BA._ctx
local _0x84DE = ctx.UI
local _0x22B5 = ctx.Page
local _0x988C = ctx.Section
local _0x55FD = ctx.Players
local _0x5BAE = ctx.UserInputService
local _0xF150 = ctx.TextService
local _0x4EA8 = ctx.HttpService
local _0x66B0 = ctx.Workspace
local _0x7727 = ctx.RunService
local _0xED25 = ctx.SEMANTIC
local _0x8303 = ctx.applyHairlineStroke
local _0x405B = ctx.tween
local _0xF11A = ctx.THEME_PRESETS
local _0x8683 = ctx.CLASSIC_ASSETS
local _0x56B2 = ctx.CLASSIC_SLICE
local _0x3015 = ctx.CLASSIC_PANEL_SLICE
local _0xE7AD = ctx.VALID_THEME_KEYS
local _0xA88B = ctx.safeFire
local _0xE950 = ctx.TEXT_METRICS_ORDER
local _0xBDFC = ctx.TEXT_METRICS_HEAD
local _0xC373 = ctx.measureTextBounds
local _0x0F15 = ctx.ASSET_LRU_ORDER
local _0x68C4 = ctx.ASSET_CACHE_HITS
local _0x6333 = ctx.ASSET_CACHE_MISSES
local _0xEA53 = ctx.resolveAssetAsync
local _0xE4C3 = ctx.safeCall
local _0x4A9B = ctx.create
local _0x8A23 = ctx.VENYX_MODULE_IMAGE
local _0xCFB2 = ctx.VENYX_MODULE_SLICE
local _0xDBC3 = ctx.makeText
function _0x84DE:_disconnectTracked(_0x3B5E)
if not _0x3B5E then return end
pcall(function() _0x3B5E:Disconnect() end)
_0x2FB7._connections[_0x3B5E] = nil
end
function _0x84DE:EnableMobileSupport(enabled)
if _0x2FB7._destroyed then return false end
_0x2FB7._mobileEnabled = enabled == true
local function _0xFD46()
if not _0x2FB7._main or not _0x2FB7._main.Parent or not _0x2FB7._scale then return end
local _0xAEC1 = _0x66B0.CurrentCamera
if not _0xAEC1 then return end
if not _0x2FB7._mobileEnabled then
_0x2FB7._scale.Scale = 1
_0x2FB7._main.AnchorPoint = Vector2.new(0, 0)
if not _0x2FB7._collapsed then _0x2FB7._main.Position = _0x2FB7._expandedPosition end
return
end
local _0xB242 = _0xAEC1.ViewportSize
local _0x9EF7 = _0xB242.X < 420 and 8 or 20
local _0x5CDE = _0xB242.Y < 360 and 8 or 20
local _0xF216 = math.max(0.1, _0xB242.X - _0x9EF7) / 511
local _0x78CF = math.max(0.1, _0xB242.Y - _0x5CDE) / 428
_0x2FB7._scale.Scale = math.clamp(math.min(1, _0xF216, _0x78CF), 0.45, 1)
if _0xB242.X < 620 or _0xB242.Y < 500 then
_0x2FB7._main.AnchorPoint = Vector2.new(0.5, 0.5)
if not _0x2FB7._collapsed then _0x2FB7._main.Position = UDim2.fromScale(0.5, 0.5) end
else
_0x2FB7._main.AnchorPoint = Vector2.new(0, 0)
if not _0x2FB7._collapsed then _0x2FB7._main.Position = _0x2FB7._expandedPosition end
end
end
_0x2FB7:_disconnectTracked(_0x2FB7._viewportConnection)
_0x2FB7._viewportConnection = nil
_0x2FB7:_disconnectTracked(_0x2FB7._cameraConnection)
_0x2FB7._cameraConnection = nil
if _0x2FB7._mobileEnabled then
local function _0xE1CC()
_0x2FB7:_disconnectTracked(_0x2FB7._viewportConnection)
_0x2FB7._viewportConnection = nil
local _0xAEC1 = _0x66B0.CurrentCamera
if _0xAEC1 then
_0x2FB7._viewportConnection = _0xAEC1:GetPropertyChangedSignal(string.char(86,105,101,119,112,111,114,116,83,105,122,101)):Connect(_0xFD46)
_0x2FB7._connections[_0x2FB7._viewportConnection] = true
end
_0xFD46()
end
_0x2FB7._cameraConnection = _0x66B0:GetPropertyChangedSignal(string.char(67,117,114,114,101,110,116,67,97,109,101,114,97)):Connect(_0xE1CC)
_0x2FB7._connections[_0x2FB7._cameraConnection] = true
_0xE1CC()
else
_0xFD46()
end
return true
end
function _0x84DE:toggle(visible)
if _0x2FB7._destroyed or not _0x2FB7._main then return false end
if _0x2FB7._toggling then return _0x2FB7._collapsed end
_0x2FB7._toggling = true
if visible == nil then visible = _0x2FB7._collapsed end
if (visible == true and not _0x2FB7._collapsed) or (visible == false and _0x2FB7._collapsed) then
_0x2FB7._toggling = false
return not _0x2FB7._collapsed
end
if not visible then
if _0x2FB7._activeGearClose then pcall(_0x2FB7._activeGearClose); _0x2FB7._activeGearClose = nil end
end
if visible then
_0x2FB7._collapsed = false
_0x2FB7._main.Visible = true
_0x2FB7._reopenButton.Visible = false
_0x2FB7._main.ClipsDescendants = falseif next(_0x2FB7._dirtyThemeKeys) ~= nil then
for _0xD886 in pairs(_0x2FB7._dirtyThemeKeys) do
_0x2FB7:_applyThemeBucket(_0xD886, _0x2FB7.Theme[_0xD886])
end
table.clear(_0x2FB7._dirtyThemeKeys)
end
if _0x2FB7.focusedPage then
for _0xEDF8, sec in ipairs(_0x2FB7.focusedPage.sections) do
if sec._dirtyResize then sec:_flushResize() end
end
if _0x2FB7.focusedPage._dirtyResize then _0x2FB7.focusedPage:_flushResize() end
end
_0x405B(_0x2FB7._main, 0.2, {
Size = UDim2.new(0, 511, 0, 428),
Position = _0x2FB7._collapsedPosition or _0x2FB7._expandedPosition,
})
task.wait(0.2)
_0x405B(_0x2FB7._topbar, 0.2, { Size = UDim2.new(1, 0, 0, 48) })
_0x2FB7._collapsedPosition = nil
else
_0x2FB7._collapsedPosition = _0x2FB7._main.Position
_0x2FB7._main.ClipsDescendants = true
_0x405B(_0x2FB7._topbar, 0.2, { Size = UDim2.new(1, 0, 1, 0) })
task.wait(0.2)
_0x405B(_0x2FB7._main, 0.2, {
Size = UDim2.new(0, 511, 0, 0),
Position = _0x2FB7._collapsedPosition + UDim2.new(0, 0, 0, 428),
})
task.wait(0.2)
_0x2FB7._collapsed = true_0x2FB7._main.Visible = false
_0x2FB7._reopenButton.Visible = true
end
_0x2FB7._toggling = false
return not _0x2FB7._collapsed
end
_0x84DE.Toggle = _0x84DE.togglefunction _0x84DE:Notify(_0x9EA0, _0xF999, _0x06C2)
if _0x2FB7._destroyed then return nil end
if type(_0x9EA0) ~=string.char(116,97,98,108,101)then _0x9EA0 = { _0x42D7 = _0x9EA0, _0xF999 = _0xF999, _0x06C2 = _0x06C2 } end
_0x9EA0 = _0x9EA0 or {}
local _0x42D7 = tostring(_0x9EA0.title orstring.char(78,111,116,105,102,105,99,97,116,105,111,110))
local _0x4E05 = tostring(_0x9EA0.text or _0x9EA0.description or"")
local _0xBB8A = _0x9EA0.callback
local _0xB1DE = tonumber(_0x9EA0.duration)
if _0xB1DE == nil then _0xB1DE = 4 end
local _0x737E = _0x2FB7._notificationHost or _0x2FB7._gui
local _0xA19E = _0x2FB7._notifications
local _0x3302 = 6
while #_0xA19E >= _0x3302 do
local _0x868F = table.remove(_0xA19E, 1)
if _0x868F and _0x868F.close then pcall(_0x868F.close, false, false) end
end
local _0xD5B7 = _0xF150:GetTextSize(_0x4E05, 12, Enum.Font.Gotham, Vector2.new(260, 40))
local _0xA503 = math.clamp(_0xD5B7.X + 64, 220, 300)
local _0xEDAB = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x737E, {
Name =string.char(78,111,116,105,102,105,99,97,116,105,111,110),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.new(0, _0xA503, 0, 0),
Image = _0x8683.Module,
ImageColor3 = _0x2FB7.Theme.Background,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x3015,
ZIndex = 70,
ClipsDescendants = true,
})
_0x2FB7:_bindTheme(_0xEDAB,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(66,97,99,107,103,114,111,117,110,100))
if not _0x2FB7._lowGpu then
local _0x5110 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0xEDAB, {
Name =string.char(71,108,111,119),
BackgroundTransparency = 1,
Position = UDim2.new(0, -15, 0, -15),
Size = UDim2.new(1, 30, 1, 30),
Image = _0x8683.Glow,
ImageColor3 = _0x2FB7.Theme.Glow,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = Rect.new(24, 24, 276, 276),
ZIndex = 69,
})
_0x2FB7:_bindTheme(_0x5110,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(71,108,111,119))
end
local _0x5E4E = _0xDBC3(_0xEDAB, _0x42D7, 13, _0x2FB7.Theme.TextColor, Enum.Font.GothamSemibold)
_0x5E4E.Position = UDim2.new(0, 10, 0, 8)
_0x5E4E.Size = UDim2.new(1, -40, 0, 16)
_0x5E4E.ZIndex = 73
local _0xE8FA = _0xDBC3(_0xEDAB, _0x4E05, 11, _0x2FB7.Theme.TextColor, Enum.Font.Gotham)
_0xE8FA.Position = UDim2.new(0, 10, 0, 28)
_0xE8FA.Size = UDim2.new(1, -40, 0, 24)
_0xE8FA.TextWrapped = true
_0xE8FA.TextYAlignment = Enum.TextYAlignment.Top
_0xE8FA.ZIndex = 73
_0x2FB7:_bindTheme(_0x5E4E,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0x2FB7:_bindTheme(_0xE8FA,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x2998 = _0x4A9B(string.char(73,109,97,103,101,66,117,116,116,111,110), _0xEDAB, {
Name =string.char(65,99,99,101,112,116),
BackgroundTransparency = 1,
Position = UDim2.new(1, -26, 0, 8),
Size = UDim2.new(0, 16, 0, 16),
Image =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,53,48,49,50,53,51,56,50,53,57),
ImageColor3 = _0x2FB7.Theme.TextColor,
ZIndex = 74,
})
local _0x85DE = _0x4A9B(string.char(73,109,97,103,101,66,117,116,116,111,110), _0xEDAB, {
Name =string.char(68,101,99,108,105,110,101),
BackgroundTransparency = 1,
Position = UDim2.new(1, -26, 1, -24),
Size = UDim2.new(0, 16, 0, 16),
Image =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,53,48,49,50,53,51,56,53,56,51),
ImageColor3 = _0x2FB7.Theme.TextColor,
ZIndex = 74,
})
_0x2FB7:_bindTheme(_0x2998,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0x2FB7:_bindTheme(_0x85DE,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x91F6 = { instance = _0xEDAB }
table.insert(_0xA19E, _0x91F6)
local _0xBFEC = true
local _0xD8CD, _0x98D3
local function _0x8E5A(_0x9D45, callCallback)
if not _0xBFEC then return end
_0xBFEC = false
if _0xD8CD then _0xD8CD:Disconnect(); _0xD8CD = nil end
if _0x98D3 then _0x98D3:Disconnect(); _0x98D3 = nil end
for index = #_0xA19E, 1, -1 do
if _0xA19E[index] == _0x91F6 then
table.remove(_0xA19E, index)
break
end
end
if callCallback then _0xA88B(_0xBB8A, _0x9D45) end
if _0xEDAB.Parent then
_0x405B(_0xEDAB, 0.16, { Size = UDim2.new(0, _0xA503, 0, 0) })
task.delay(0.18, function()
if _0xEDAB.Parent then _0xEDAB:Destroy() end
end)
end
end
_0x91F6.close = _0x8E5A
_0xD8CD = _0x2998.Activated:Connect(function() _0x8E5A(true, true) end)
_0x98D3 = _0x85DE.Activated:Connect(function() _0x8E5A(false, true) end)
_0x2FB7._activeNotification = function() _0x8E5A(false, false) end
_0x405B(_0xEDAB, 0.18, { Size = UDim2.new(0, _0xA503, 0, 60) })
if _0xB1DE and _0xB1DE > 0 then
task.delay(_0xB1DE, function()
if _0xBFEC then _0x8E5A(nil, false) end
end)
end
return _0xEDAB
end
function _0x84DE:Confirm(_0x42D7, _0x4E05, _0xBB8A)
_0x2FB7._overlays = _0x2FB7._overlays or {}
local _0x8BD0 = _0x4A9B(string.char(70,114,97,109,101), _0x2FB7._gui, {
Name =string.char(86,101,110,121,120,67,111,110,102,105,114,109,79,118,101,114,108,97,121),
Active = true,
BackgroundColor3 = Color3.new(0, 0, 0),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.fromScale(1, 1),
ZIndex = 50,
})
local _0x126F = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x8BD0, {
Name =string.char(80,97,110,101,108),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.new(0, 320, 0, 158),
BackgroundTransparency = 1,
Image = _0x8683.Main,
ImageColor3 = _0x2FB7.Theme.Background,
ImageTransparency = 1,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x3015,
ZIndex = 51,
})
local _0x327F = _0x4A9B(string.char(85,73,83,99,97,108,101), _0x126F, { Scale = 0.92 })
_0x405B(_0x8BD0, 0.16, { BackgroundTransparency = 0.4 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, _0x2FB7)
_0x405B(_0x126F, 0.18, { ImageTransparency = 0 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, _0x2FB7)
_0x405B(_0x327F, 0.22, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out, _0x2FB7)
_0x2FB7:_bindTheme(_0x126F,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(66,97,99,107,103,114,111,117,110,100))
local _0x5E4E = _0xDBC3(_0x126F, _0x42D7 orstring.char(67,111,110,102,105,114,109), 14, _0x2FB7.Theme.TextColor, Enum.Font.GothamBold)
_0x5E4E.Position = UDim2.new(0, 14, 0, 12)
_0x5E4E.Size = UDim2.new(1, -28, 0, 22)
_0x5E4E.ZIndex = 52
local _0xE8FA = _0xDBC3(_0x126F, _0x4E05 orstring.char(65,114,101,32,121,111,117,32,115,117,114,101,63), 11, _0x2FB7.Theme.TextColor)
_0xE8FA.Position = UDim2.new(0, 14, 0, 40)
_0xE8FA.Size = UDim2.new(1, -28, 0, 56)
_0xE8FA.TextWrapped = true
_0xE8FA.TextYAlignment = Enum.TextYAlignment.Top
_0xE8FA.ZIndex = 52
_0x2FB7:_bindTheme(_0x5E4E,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0x2FB7:_bindTheme(_0xE8FA,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x71E8 = {}
local function _0xC4ED()
for i = #_0x71E8, 1, -1 do
local _0x5356 = _0x71E8[i]
_0x71E8[i] = nil
if _0x5356 then _0x2FB7:_disconnectTracked(_0x5356) end
end
end
local function _0x9FF2(_0xF999, _0x0B46, accepted)
local _0x6337 = _0x4A9B(string.char(73,109,97,103,101,66,117,116,116,111,110), _0x126F, {
Name = _0xF999,
Position = UDim2.new(0, _0x0B46, 1, -40),
Size = UDim2.new(0, 136, 0, 27),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Image = _0x8683.Module,
ImageColor3 = _0x2FB7.Theme.DarkContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
ZIndex = 52,
})
local _0x230A = _0xDBC3(_0x6337, _0xF999, 11, _0x2FB7.Theme.TextColor, Enum.Font.GothamSemibold, Enum.TextXAlignment.Center)
_0x230A.Size = UDim2.fromScale(1, 1)
_0x230A.TextYAlignment = Enum.TextYAlignment.Center
_0x230A.ZIndex = 53
_0x2FB7:_bindTheme(_0x6337,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
_0x2FB7:_bindTheme(_0x230A,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xF255
_0xF255 = _0x2FB7:_connect(_0x6337.Activated, function()
if _0x8BD0:GetAttribute(string.char(95,99,108,111,115,105,110,103)) then return end
_0x8BD0:SetAttribute(string.char(95,99,108,111,115,105,110,103), true)
_0xC4ED()
if _0x2FB7._overlays then _0x2FB7._overlays[_0x8BD0] = nil end
_0x405B(_0x8BD0, 0.12, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, _0x2FB7)
_0x405B(_0x126F, 0.12, { ImageTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, _0x2FB7)
_0x405B(_0x327F, 0.12, { Scale = 0.94 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, _0x2FB7)
_0xE4C3(_0xBB8A, accepted)
task.delay(0.14, function()
if _0x8BD0 and _0x8BD0.Parent then _0x8BD0:Destroy() end
end)
end)
_0x71E8[#_0x71E8 + 1] = _0xF255
return _0xF255
end
_0x2FB7._overlays[_0x8BD0] = true
_0x9FF2(string.char(67,111,110,102,105,114,109), 14, true)
_0x9FF2(string.char(67,97,110,99,101,108), 170, false)
return _0x8BD0
end
local function _0xD360(_0x30D8)
if typeof(_0x30D8) ==string.char(67,111,108,111,114,51)then
return { __venyxType =string.char(67,111,108,111,114,51), r = _0x30D8.R, g = _0x30D8.G, _0x2DBE = _0x30D8.B }
elseif typeof(_0x30D8) ==string.char(69,110,117,109,73,116,101,109)then
return { __venyxType =string.char(69,110,117,109,73,116,101,109), enum = tostring(_0x30D8.EnumType), name = _0x30D8.Name }
elseif type(_0x30D8) ==string.char(116,97,98,108,101)then
local _0xA0CF = {}
for _0xA767, _0xF25B in pairs(_0x30D8) do _0xA0CF[_0xA767] = _0xD360(_0xF25B) end
return _0xA0CF
end
return _0x30D8
end
local function _0xFAE6(_0x30D8)
if type(_0x30D8) ~=string.char(116,97,98,108,101)then return _0x30D8 end
if _0x30D8.__venyxType ==string.char(67,111,108,111,114,51)then
return Color3.new(_0x30D8.r or 1, _0x30D8.g or 1, _0x30D8.b or 1)
elseif _0x30D8.__venyxType ==string.char(69,110,117,109,73,116,101,109)and type(_0x30D8.name) ==string.char(115,116,114,105,110,103)then
local _0x6EEA = tostring(_0x30D8.enum or"")
if _0x6EEA ==string.char(75,101,121,67,111,100,101)or _0x6EEA ==string.char(69,110,117,109,46,75,101,121,67,111,100,101)then
local _0x06CB, _0xF25B = pcall(function() return Enum.KeyCode[_0x30D8.name] end)
if _0x06CB and _0xF25B then return _0xF25B end
elseif _0x6EEA ==string.char(85,115,101,114,73,110,112,117,116,84,121,112,101)or _0x6EEA ==string.char(69,110,117,109,46,85,115,101,114,73,110,112,117,116,84,121,112,101)then
local _0x06CB, _0xF25B = pcall(function() return Enum.UserInputType[_0x30D8.name] end)
if _0x06CB and _0xF25B then return _0xF25B end
end
return nil
end
local _0xA0CF = {}
for _0xA767, _0xF25B in pairs(_0x30D8) do _0xA0CF[_0xA767] = _0xFAE6(_0xF25B) end
return _0xA0CF
endfunction _0x84DE:_scheduleAutoSave()
if not _0x2FB7._autoSave or _0x2FB7._destroyed or _0x2FB7._importingConfig then return end
local _0xEDF8, _0xBBE6 = _0x2FB7:GetConfigPath(_0x2FB7._configFileName orstring.char(86,101,110,121,120,67,111,110,102,105,103), _0x2FB7._configFolder)
_0x2FB7:SaveConfigDebounced(_0xBBE6, 0.4)
endfunction _0x84DE:_onControlUserChanged(_0xA767, _0x30D8)
if _0x2FB7._destroyed or _0x2FB7._importingConfig then return end
local _0x875F = tostring(_0xA767 or"")
if _0x875F ~=""then
_0x2FB7._state[_0x875F] = _0x30D8
local _0xE2BA = _0x2FB7._stateListeners[_0x875F]
if _0xE2BA then
for cb in pairs(_0xE2BA) do _0xA88B(cb, _0x30D8) end
end
end
_0x2FB7:_scheduleAutoSave()
end
function _0x84DE:SetState(_0x8CA8, _0x30D8, silent)
local _0xA767 = tostring(_0x8CA8 or"")
if _0xA767 ==""then return _0x2FB7 end
_0x2FB7._state[_0xA767] = _0x30D8
_0x2FB7._inSetState = _0x2FB7._inSetState or {}
if not _0x2FB7._inSetState[_0xA767] then
_0x2FB7._inSetState[_0xA767] = true
local _0xF233 = _0x2FB7._controls[_0xA767]
if _0xF233 and not _0xF233._destroyed and type(_0xF233.Set) ==string.char(102,117,110,99,116,105,111,110)then
pcall(function() _0xF233:Set(_0x30D8, true) end)
end
_0x2FB7._inSetState[_0xA767] = nil
end
if not silent then
local _0xE2BA = _0x2FB7._stateListeners[_0xA767]
if _0xE2BA then
for cb in pairs(_0xE2BA) do
_0xA88B(cb, _0x30D8)
end
end
_0x2FB7:_scheduleAutoSave()
end
return _0x2FB7
end
function _0x84DE:GetState(_0x8CA8, fallback)
local _0xA767 = tostring(_0x8CA8 or"")
local _0x7EDC = _0x2FB7._state[_0xA767]
if _0x7EDC ~= nil then return _0x7EDC end
local _0xF233 = _0x2FB7._controls[_0xA767]
if _0xF233 and not _0xF233._destroyed and type(_0xF233.Get) ==string.char(102,117,110,99,116,105,111,110)then
local _0x06CB, _0x4A62 = pcall(function() return _0xF233:Get() end)
if _0x06CB and _0x4A62 ~= nil then return _0x4A62 end
end
return fallback
end
function _0x84DE:OnStateChanged(_0x8CA8, _0xBB8A)
local _0xA767 = tostring(_0x8CA8 or"")
if _0xA767 ==""or type(_0xBB8A) ~=string.char(102,117,110,99,116,105,111,110)then return function() end end
local _0x3C45 = _0x2FB7._stateListeners[_0xA767]
if not _0x3C45 then
_0x3C45 = {}
_0x2FB7._stateListeners[_0xA767] = _0x3C45
end
_0x3C45[_0xBB8A] = true
return function()
_0x3C45[_0xBB8A] = nil
end
end
local _0x303E = {
Label = true, Paragraph = true, Separator = true, Button = true,
Stat = true, Badge = true, Console = true, VirtualList = true, HoldButton = true,
}
local function _0xC404(_0xF233)
return _0xF233 and not _0xF233._destroyed
and not _0xF233._isSettingsControl
and not _0x303E[_0xF233._type]
end
function _0x84DE:ExportConfig()
local _0x024A = { Library =string.char(86,101,110,121,120,77,111,100,100,101,100), Version = _0x2FB7.Version or _0xE6BA.Version, Controls = {}, Sections = {}, PinnedTabs = {}, PinnedControls = {} }
for _0xEDF8, _0x5A54 in ipairs(_0x2FB7.pages) do
if not _0x5A54._parentPage and _0x5A54._pinned then
_0x024A.PinnedTabs[#_0x024A.PinnedTabs + 1] = tostring(_0x5A54.title)
end
end
for _0xA767, _0xF233 in pairs(_0x2FB7._controls) do
if _0xF233 and not _0xF233._destroyed and _0xF233._pinned then
_0x024A.PinnedControls[#_0x024A.PinnedControls + 1] = tostring(_0xA767)
end
end
for _0xEDF8, _0xBA6B in ipairs(_0x2FB7.pages) do
for _0xEDF8, sec in ipairs(_0xBA6B.sections) do
if sec._collapsible then
_0x024A.Sections[tostring(_0xBA6B.title) ..string.char(58,58).. tostring(sec.title)] = sec._collapsed == true
end
end
endfor _0xA767, _0x30D8 in pairs(_0x2FB7._pendingConfig) do
_0x024A.Controls[_0xA767] = _0xD360(_0x30D8)
end
for _0xA767, _0xF233 in pairs(_0x2FB7._controls) do
if _0xC404(_0xF233) and type(_0xF233.Get) ==string.char(102,117,110,99,116,105,111,110)then
local _0x06CB, _0x30D8 = pcall(function() return _0xF233:Get() end)
if _0x06CB then _0x024A.Controls[_0xA767] = _0xD360(_0x30D8) end
end
end
return _0x024A
end
function _0x84DE:ImportConfig(_0xB556)
if type(_0xB556) ~=string.char(116,97,98,108,101)or type(_0xB556.Controls) ~=string.char(116,97,98,108,101)then
return false,string.char(73,110,118,97,108,105,100,32,99,111,110,102,105,103,32,102,111,114,109,97,116)end
local _0x5AAA = _0x2FB7._importingConfig
_0x2FB7._importingConfig = true
local _0xA21F = 0
local _0x56F4, _0x43E8 = pcall(function()
for _0xA767, _0x30D8 in pairs(_0xB556.Controls) do
local _0xA062 = _0xFAE6(_0x30D8)
if _0xA062 ~= nil or _0x30D8 == nil then
local _0xF233 = _0x2FB7._controls[_0xA767]
if _0xF233 then
if _0xC404(_0xF233) and type(_0xF233.Set) ==string.char(102,117,110,99,116,105,111,110)then
local _0x6A99 = _0xF233._defaultValue
local _0xA12A = (_0x6A99 == nil) or (type(_0x6A99) ==string.char(116,97,98,108,101)) or (typeof(_0xA062) == typeof(_0x6A99))
if _0xA12A then
local _0x06CB = pcall(function() _0xF233:Set(_0xA062, false) end)
if _0x06CB then
_0x2FB7._state[_0xA767] = _0xA062
_0x2FB7._pendingConfig[_0xA767] = nil
_0xA21F = _0xA21F + 1
end
end
end
else_0x2FB7._pendingConfig[_0xA767] = _0xA062
_0x2FB7._state[_0xA767] = _0xA062
end
end
end
end)
if not _0x56F4 then
_0x2FB7._importingConfig = _0x5AAA
return false, tostring(_0x43E8)
end
if type(_0xB556.Sections) ==string.char(116,97,98,108,101)then
for _0xEDF8, _0xBA6B in ipairs(_0x2FB7.pages) do
for _0xEDF8, sec in ipairs(_0xBA6B.sections) do
local _0xB8AF = tostring(_0xBA6B.title) ..string.char(58,58).. tostring(sec.title)
if sec._collapsible and _0xB556.Sections[_0xB8AF] ~= nil then
sec:SetCollapsed(_0xB556.Sections[_0xB8AF] == true)
end
end
end
end
if type(_0xB556.PinnedTabs) ==string.char(116,97,98,108,101)then
local _0xF477 = {}
for _0xEDF8, name in ipairs(_0xB556.PinnedTabs) do _0xF477[tostring(name)] = true end
for _0xEDF8, _0x5A54 in ipairs(_0x2FB7.pages) do
if not _0x5A54._parentPage and _0x5A54.SetPinned then _0x5A54:SetPinned(_0xF477[tostring(_0x5A54.title)] == true) end
end
end
if type(_0xB556.PinnedControls) ==string.char(116,97,98,108,101)then
local _0x2BA7 = {}
for _0xEDF8, _0xA767 in ipairs(_0xB556.PinnedControls) do _0x2BA7[tostring(_0xA767)] = true end
for _0xA767, _0xF233 in pairs(_0x2FB7._controls) do
if _0xF233 and not _0xF233._destroyed and _0xF233.SetPinned then
_0xF233:SetPinned(_0x2BA7[tostring(_0xA767)] == true)
end
end
end
_0x2FB7._importingConfig = _0x5AAA
return true, _0xA21F
endfunction _0x84DE:SaveConfig(fileName, force)
local _0x553C = writefile
if type(_0x553C) ~=string.char(102,117,110,99,116,105,111,110)then return false,string.char(119,114,105,116,101,102,105,108,101,32,105,115,32,110,111,116,32,97,118,97,105,108,97,98,108,101,32,105,110,32,116,104,105,115,32,101,110,118,105,114,111,110,109,101,110,116)end
local _0x94B6, _0x9896 = pcall(function()
return _0x4EA8:JSONEncode(_0x2FB7:ExportConfig())
end)
if not _0x94B6 then return false, tostring(_0x9896) end
if not force and _0x9896 == _0x2FB7._lastSavedJson then return true,string.char(117,110,99,104,97,110,103,101,100)end
local _0xA92D = fileName
if _0xA92D == nil or _0xA92D ==""then
local _0xEDF8, _0xBBE6 = _0x2FB7:GetConfigPath(_0x2FB7._configFileName orstring.char(86,101,110,121,120,67,111,110,102,105,103), _0x2FB7._configFolder)
_0xA92D = _0xBBE6
end
_0xA92D = tostring(_0xA92D)
if type(makefolder) ==string.char(102,117,110,99,116,105,111,110)then
local _0x9048 = _0xA92D:gsub(string.char(92),string.char(47))
local _0x28AE = _0x9048:match(string.char(94,40,46,42,41,47,91,94,47,93,43,36))
if _0x28AE and _0x28AE ~=""then
local _0xB64D =""for part in _0x28AE:gmatch(string.char(91,94,47,93,43)) do
_0xB64D = _0xB64D ==""and part or (_0xB64D ..string.char(47).. part)
local _0xC87D = false
if type(isfolder) ==string.char(102,117,110,99,116,105,111,110)then
local _0x0CE6, _0x6D7E = pcall(isfolder, _0xB64D)
_0xC87D = _0x0CE6 and _0x6D7E == true
end
if not _0xC87D then pcall(makefolder, _0xB64D) end
end
end
end
local _0xFFE3, _0x9D45 = pcall(_0x553C, _0xA92D, _0x9896)
if not _0xFFE3 then return false, tostring(_0x9D45) end
_0x2FB7._lastSavedJson = _0x9896
return true
endfunction _0x84DE:SaveConfigDebounced(fileName, delaySeconds)
_0x2FB7._saveDebounceToken = (_0x2FB7._saveDebounceToken or 0) + 1
local _0x6719 = _0x2FB7._saveDebounceToken
local _0xDB04 = tonumber(delaySeconds) or 0.4
task.delay(_0xDB04, function()
if _0x2FB7._destroyed or _0x6719 ~= _0x2FB7._saveDebounceToken then return end
_0x2FB7:SaveConfig(fileName)
end)
return true
end
function _0x84DE:LoadConfig(fileName)
local _0xCE68 = readfile
if type(_0xCE68) ~=string.char(102,117,110,99,116,105,111,110)then return false,string.char(114,101,97,100,102,105,108,101,32,105,115,32,110,111,116,32,97,118,97,105,108,97,98,108,101,32,105,110,32,116,104,105,115,32,101,110,118,105,114,111,110,109,101,110,116)end
local _0xA92D = fileName
if _0xA92D == nil or _0xA92D ==""then
local _0xEDF8, _0xBBE6 = _0x2FB7:GetConfigPath(_0x2FB7._configFileName orstring.char(86,101,110,121,120,67,111,110,102,105,103), _0x2FB7._configFolder)
_0xA92D = _0xBBE6
end
local _0x0AB1, _0xCF1B = pcall(_0xCE68, tostring(_0xA92D))
if not _0x0AB1 then return false, tostring(_0xCF1B) end
local _0xB441, _0xB556 = pcall(function() return _0x4EA8:JSONDecode(_0xCF1B) end)
if not _0xB441 then return false, tostring(_0xB556) end
return _0x2FB7:ImportConfig(_0xB556)
end
function _0x84DE:Destroy()
if _0x2FB7._destroyed then return end
_0x2FB7._destroyed = true
if _0x2FB7._controls then
local _0x8864 = {}
for _0xEDF8, _0xF233 in pairs(_0x2FB7._controls) do
_0x8864[#_0x8864 + 1] = _0xF233
end
for i = 1, #_0x8864 do
local _0xFBE2 = _0x8864[i]
if _0xFBE2 and not _0xFBE2._destroyed and type(_0xFBE2.Destroy) ==string.char(102,117,110,99,116,105,111,110)then
pcall(_0xFBE2.Destroy, _0xFBE2)
end
end
end
if _0x2FB7._activeNotification then
pcall(_0x2FB7._activeNotification)
_0x2FB7._activeNotification = nil
end
_0x2FB7._prewarmRunning = false
_0x2FB7._prewarmScheduled = false
_0x2FB7._prewarmHandle = nil
if _0x2FB7._chunkTasks then
for taskHandle in pairs(_0x2FB7._chunkTasks) do
pcall(function() taskHandle:Cancel() end)
end
table.clear(_0x2FB7._chunkTasks)
end
if _0x2FB7._overlays then
for ov in pairs(_0x2FB7._overlays) do
pcall(function() if ov and ov.Parent then ov:Destroy() end end)
end
table.clear(_0x2FB7._overlays)
endfor _0x3B5E in pairs(_0x2FB7._connections) do
pcall(function() _0x3B5E:Disconnect() end)
end
table.clear(_0x2FB7._connections)
for _0x5DB4 in pairs(_0x2FB7._tweens) do
pcall(function() _0x5DB4:Cancel() end)
end
table.clear(_0x2FB7._tweens)
_0x2FB7._saveDebounceToken = (_0x2FB7._saveDebounceToken or 0) + 1
for index = #_0x2FB7._notifications, 1, -1 do
local _0x91F6 = _0x2FB7._notifications[index]
if _0x91F6 and _0x91F6.close then pcall(_0x91F6.close, false, false) end
end
table.clear(_0x2FB7._notifications)
table.clear(_0x2FB7._keybinds)
table.clear(_0x2FB7._keybindMap)
table.clear(_0x2FB7._themeObjects)
table.clear(_0x2FB7._themeBuckets)
table.clear(_0x2FB7._dirtyThemeKeys)
table.clear(_0x2FB7._state)
table.clear(_0x2FB7._stateListeners)
table.clear(_0x2FB7._pendingConfig)
if _0x2FB7._errors then table.clear(_0x2FB7._errors) end
if _0x2FB7._statusBarConn then
pcall(function() _0x2FB7._statusBarConn:Disconnect() end)
_0x2FB7._statusBarConn = nil
end
if _0x2FB7._viewportConnection then
pcall(function() _0x2FB7._viewportConnection:Disconnect() end)
_0x2FB7._viewportConnection = nil
end
if _0x2FB7._cameraConnection then
pcall(function() _0x2FB7._cameraConnection:Disconnect() end)
_0x2FB7._cameraConnection = nil
end
_0x2FB7._activeGearClose = nil
if _0x2FB7._teardownConn then
pcall(function() _0x2FB7._teardownConn:Disconnect() end)
_0x2FB7._teardownConn = nil
end
if _0x2FB7._gui and _0x2FB7._gui.Parent then _0x2FB7._gui:Destroy() end
_0x2FB7._controls = {}
_0x2FB7.pages = {}
endfunction _0x84DE:SetLowGpu(enabled)
_0x2FB7._lowGpu = enabled == true
if _0x2FB7._mainGlow and _0x2FB7._mainGlow.Parent then _0x2FB7._mainGlow.Visible = not _0x2FB7._lowGpu end
return _0x2FB7._lowGpu
endfunction _0x84DE:SetReducedMotion(enabled)
_0x2FB7._reducedMotion = enabled == true
return _0x2FB7._reducedMotion
endfunction _0x84DE:SetPerformanceMode(mode)
local _0xA105 = tostring(mode orstring.char(78,111,114,109,97,108))
local _0xA83A = _0xA105:lower()
if _0xA83A ==string.char(117,108,116,114,97)then
_0x2FB7._performanceMode =string.char(85,108,116,114,97)_0x2FB7:SetLowGpu(true)
_0x2FB7:SetReducedMotion(true)
_0x2FB7._frameBudgetMs = 8
_0x2FB7._virtualOverscan = 2
elseif _0xA83A ==string.char(112,101,114,102,111,114,109,97,110,99,101)or _0xA83A ==string.char(112,101,114,102)then
_0x2FB7._performanceMode =string.char(80,101,114,102,111,114,109,97,110,99,101)_0x2FB7:SetLowGpu(true)
_0x2FB7:SetReducedMotion(false)
_0x2FB7._frameBudgetMs = 6
_0x2FB7._virtualOverscan = 3
else
_0x2FB7._performanceMode =string.char(78,111,114,109,97,108)_0x2FB7:SetLowGpu(false)
_0x2FB7:SetReducedMotion(false)
_0x2FB7._frameBudgetMs = 4
_0x2FB7._virtualOverscan = 4
end
return _0x2FB7._performanceMode
end
function _0x84DE:GetPerformanceMode()
return _0x2FB7._performanceMode orstring.char(78,111,114,109,97,108)end
function _0x84DE:_recordError(sourceLabel, _0xE841)
if not _0x2FB7._errors then _0x2FB7._errors = {} end
_0x2FB7._errors[#_0x2FB7._errors + 1] = {
time = os.clock(),
source = tostring(sourceLabel orstring.char(85,73)),
_0x4E05 = tostring(_0xE841 orstring.char(85,110,107,110,111,119,110,32,101,114,114,111,114)),
}
if #_0x2FB7._errors > 50 then
table.remove(_0x2FB7._errors, 1)
end
end
function _0x84DE:GetErrors()
return _0x2FB7._errors and table.clone(_0x2FB7._errors) or {}
end
function _0x84DE:ClearErrors()
if _0x2FB7._errors then table.clear(_0x2FB7._errors) end
return _0x2FB7
endfunction _0x84DE:BeginBatch()
_0x2FB7._batchDepth = (_0x2FB7._batchDepth or 0) + 1
return _0x2FB7
end
function _0x84DE:EndBatch()
_0x2FB7._batchDepth = math.max(0, (_0x2FB7._batchDepth or 1) - 1)
if _0x2FB7._batchDepth == 0 and not (_0x2FB7._collapsed and _0x2FB7._autoSleep) and _0x2FB7.focusedPage then
for _0xEDF8, sec in ipairs(_0x2FB7.focusedPage.sections) do
if sec._vRefreshPending and sec._queueVirtualRefresh then sec:_queueVirtualRefresh() end
if sec._dirtyResize then sec:_flushResize() end
end
if _0x2FB7.focusedPage._dirtyResize then _0x2FB7.focusedPage:_flushResize() end
end
return _0x2FB7
endfunction _0x84DE:SetAutoSleep(enabled)
_0x2FB7._autoSleep = enabled == true
return _0x2FB7._autoSleep
endfunction _0x84DE:BuildChunked(_0x1148, budgetMs, onDone)
if type(_0x1148) ~=string.char(116,97,98,108,101)then return nil end
local _0x4A4C = (tonumber(budgetMs) or _0x2FB7._frameBudgetMs or 4) / 1000
local _0xFE27 = false
local _0x43EA = false
local _0xF233 = {
Cancel = function() _0xFE27 = true end,
cancel = function() _0xFE27 = true end,
IsCancelled = function() return _0xFE27 end,
IsDone = function() return _0x43EA end,
}
_0x2FB7._chunkTasks = _0x2FB7._chunkTasks or {}
_0x2FB7._chunkTasks[_0xF233] = true
local _0x526B = #_0x1148
local _0x6949 = os.clock()
task.spawn(function()
local _0x7793 = os.clock()
_0x2FB7:BeginBatch()
for i = 1, _0x526B do
if _0x2FB7._destroyed or _0xFE27 then break end
if type(_0x1148[i]) ==string.char(102,117,110,99,116,105,111,110)then _0xE4C3(_0x1148[i], i) end
if i < _0x526B and (os.clock() - _0x7793) >= _0x4A4C then
_0x2FB7:EndBatch()
_0x7727.Heartbeat:Wait()
if _0x2FB7._destroyed or _0xFE27 then
_0x2FB7._chunkTasks[_0xF233] = nil
_0x43EA = true
return
end
_0x2FB7:BeginBatch()
_0x7793 = os.clock()
end
end
_0x2FB7:EndBatch()
_0x2FB7._chunkTasks[_0xF233] = nil
_0x43EA = true
_0x2FB7._fullBuildTime = os.clock() - _0x6949
if not _0x2FB7._destroyed and not _0xFE27 and type(onDone) ==string.char(102,117,110,99,116,105,111,110)then
_0xE4C3(onDone, _0x2FB7._fullBuildTime)
end
end)
return _0xF233
endfunction _0x84DE:PrewarmLazyPages(budgetMs, onDone)
if _0x2FB7._destroyed then return nil end
if _0x2FB7._prewarmRunning and _0x2FB7._prewarmHandle and _0x2FB7._prewarmHandle.Cancel then
_0x2FB7._prewarmHandle:Cancel()
end
local _0x1148 = {}
for _0xEDF8, _0xBA6B in ipairs(_0x2FB7.pages) do
if _0xBA6B and not _0xBA6B._destroyed and not _0xBA6B._built and _0xBA6B._ensureBuilt then
_0x1148[#_0x1148 + 1] = function()
if not _0x2FB7._destroyed and not _0xBA6B._destroyed and not _0xBA6B._built then
_0xBA6B:_ensureBuilt()
end
end
end
end
if #_0x1148 == 0 then
_0x2FB7._prewarmRunning = false
if type(onDone) ==string.char(102,117,110,99,116,105,111,110)then _0xE4C3(onDone, 0) end
return nil
end
_0x2FB7._prewarmRunning = true
local _0xF233
_0xF233 = _0x2FB7:BuildChunked(_0x1148, budgetMs or _0x2FB7._frameBudgetMs or 4, function(_0x843D)
_0x2FB7._prewarmRunning = false
if _0x2FB7._prewarmHandle == _0xF233 then _0x2FB7._prewarmHandle = nil endlocal _0xBA4B = false
for _0xEDF8, _0x5A54 in ipairs(_0x2FB7.pages) do
if _0x5A54 and not _0x5A54._destroyed and not _0x5A54._built then
_0xBA4B = true
break
end
end
if _0xBA4B and _0x2FB7._autoPrewarm and not _0x2FB7._destroyed then
_0x2FB7:_schedulePrewarm()
elseif type(onDone) ==string.char(102,117,110,99,116,105,111,110)then
_0xE4C3(onDone, _0x843D)
end
end)
_0x2FB7._prewarmHandle = _0xF233
return _0xF233
end
function _0x84DE:_schedulePrewarm()
if _0x2FB7._destroyed or _0x2FB7._prewarmScheduled or not _0x2FB7._autoPrewarm then return end
_0x2FB7._prewarmScheduled = truetask.defer(function()
if _0x2FB7._destroyed then return end
_0x7727.Heartbeat:Wait()
_0x2FB7._prewarmScheduled = false
if _0x2FB7._destroyed or not _0x2FB7._autoPrewarm then return end
_0x2FB7:PrewarmLazyPages(_0x2FB7._frameBudgetMs or 4)
end)
endfunction _0x84DE:PreloadAssetsAsync(assetMap, onDone, timeoutSeconds)
if type(assetMap) ~=string.char(116,97,98,108,101)then return false end
local _0xD60A = {}
for _0xA767, url in pairs(assetMap) do
_0xD60A[#_0xD60A + 1] = { _0xA767 = tostring(_0xA767), url = url }
end
local _0x526B = #_0xD60A
if _0x526B == 0 then
if not _0x2FB7._destroyed and type(onDone) ==string.char(102,117,110,99,116,105,111,110)then
_0xE4C3(onDone, { _0x526B = 0, _0x2663 = 0, _0x59B3 = 0, timedOut = false })
end
return true
end
local _0x2051 = tonumber(timeoutSeconds) or 8
local _0xBAEC = _0x526B
local _0x2663 = 0
local _0x59B3 = 0
local _0x5713 = false
local function _0x78F8(timedOut)
if _0x5713 then return end
_0x5713 = true
if type(getgenv) ==string.char(102,117,110,99,116,105,111,110)then
pcall(function() getgenv()._venyxAssetCached = true end)
end
if not _0x2FB7._destroyed and type(onDone) ==string.char(102,117,110,99,116,105,111,110)then
_0xE4C3(onDone, {
_0x526B = _0x526B,
_0x2663 = _0x2663,
_0x59B3 = _0x59B3,
timedOut = timedOut == true,
})
end
end
task.spawn(function()
local _0x4976 = os.clock() + _0x2051
for i = 1, _0x526B do
if _0x2FB7._destroyed then break end
local _0x91F6 = _0xD60A[i]
_0xEA53(_0x91F6.key, _0x91F6.url, nil, nil, function(_0x7043)
if _0x7043 then _0x2663 += 1 else _0x59B3 += 1 end
_0xBAEC -= 1
if _0xBAEC <= 0 then _0x78F8(false) end
end)
end
while not _0x5713 and _0xBAEC > 0 and not _0x2FB7._destroyed do
if os.clock() >= _0x4976 then
_0x78F8(true)
break
end
task.wait(0.05)
end
if _0xBAEC <= 0 and not _0x5713 then _0x78F8(false) end
end)
return true
end
function _0x84DE:MeasureText(_0xF999, fontSize, fontEnum, maxWidth)
return _0xC373(_0xF999, fontSize, fontEnum, maxWidth)
endfunction _0x84DE:ChangeTheme(nameOrTable)
local _0xB9F8 = nameOrTable
if type(nameOrTable) ==string.char(115,116,114,105,110,103)then _0xB9F8 = _0xF11A[nameOrTable:lower()] end
if type(_0xB9F8) ~=string.char(116,97,98,108,101)then return false,string.char(85,110,107,110,111,119,110,32,116,104,101,109,101)end
for _0x875F, _0x0FF8 in pairs(_0xB9F8) do
if _0xE7AD[_0x875F] and typeof(_0x0FF8) ==string.char(67,111,108,111,114,51)then _0x2FB7:setTheme(_0x875F, _0x0FF8) end
end
return true
endfunction _0x84DE:RegisterTranslations(tables)
if type(tables) ~=string.char(116,97,98,108,101)then return _0x2FB7 end
_0x2FB7._translations = _0x2FB7._translations or {}
for localeId, _0x7B1E in pairs(tables) do
if type(_0x7B1E) ==string.char(116,97,98,108,101)then _0x2FB7._translations[localeId] = _0x7B1E end
end
return _0x2FB7
end
function _0x84DE:SetTranslator(_0xB19F)
if type(_0xB19F) ==string.char(102,117,110,99,116,105,111,110)or _0xB19F == nil then _0x2FB7._translator = _0xB19F end
return _0x2FB7
end
function _0x84DE:SetLocale(localeId)
_0x2FB7._locale = tostring(localeId orstring.char(101,110))
return _0x2FB7
end
function _0x84DE:Translate(_0xA767, fallback)
local _0x875F = tostring(_0xA767 or"")
if type(_0x2FB7._translator) ==string.char(102,117,110,99,116,105,111,110)then
local _0x06CB, _0x5A71 = pcall(_0x2FB7._translator, _0x875F, _0x2FB7._locale)
if _0x06CB and _0x5A71 ~= nil then return tostring(_0x5A71) end
end
local _0x7B1E = _0x2FB7._translations and _0x2FB7._translations[_0x2FB7._locale]
if _0x7B1E and _0x7B1E[_0x875F] ~= nil then return tostring(_0x7B1E[_0x875F]) end
return fallback ~= nil and tostring(fallback) or _0x875F
endfunction _0x84DE:ToggleMinimise()
if _0x2FB7._destroyed or not _0x2FB7._main then return false end
_0x2FB7._minimised = not _0x2FB7._minimised
if _0x2FB7._minimised then
_0x2FB7._maximised = false
if _0x2FB7._maxBtn then _0x2FB7._maxBtn.Text =""end
_0x2FB7._preMinSize = _0x2FB7._main.Size
_0x2FB7._preMinPos = _0x2FB7._main.Position
_0x2FB7._main.ClipsDescendants = true
_0x405B(_0x2FB7._main, 0.2, { Size = UDim2.new(0, _0x2FB7._main.Size.X.Offset, 0, 48) })
else
_0x2FB7._main.ClipsDescendants = false
_0x405B(_0x2FB7._main, 0.2, { Size = _0x2FB7._preMinSize or UDim2.new(0, 511, 0, 428) })
end
return _0x2FB7._minimised
endfunction _0x84DE:ToggleMaximise()
if _0x2FB7._destroyed or not _0x2FB7._main then return false end
local _0x513E = _0x2FB7._minimised == true
_0x2FB7._maximised = not _0x2FB7._maximised
if _0x513E then
_0x2FB7._minimised = false
_0x2FB7._main.ClipsDescendants = false
end
if _0x2FB7._maximised then
if _0x513E then
_0x2FB7._restoreSize = _0x2FB7._preMinSize or UDim2.new(0, 511, 0, 428)
_0x2FB7._restorePos = _0x2FB7._preMinPos or _0x2FB7._expandedPosition
else
_0x2FB7._restoreSize = _0x2FB7._main.Size
_0x2FB7._restorePos = _0x2FB7._main.Position
end
local _0x67AE = _0x66B0.CurrentCamera
local _0xAAEE = _0x67AE and _0x67AE.ViewportSize or Vector2.new(1280, 720)
local _0xAC87 = math.clamp(math.floor(_0xAAEE.X * 0.9), math.min(511, math.floor(_0xAAEE.X - 16)), math.max(180, math.floor(_0xAAEE.X - 8)))
local _0x7B74 = math.clamp(math.floor(_0xAAEE.Y * 0.84), math.min(428, math.floor(_0xAAEE.Y - 16)), math.floor(_0xAAEE.Y - 8))
local _0x8F03 = math.max(0, math.floor((_0xAAEE.X - _0xAC87) * 0.5))
local _0x5FCA = math.max(0, math.floor((_0xAAEE.Y - _0x7B74) * 0.5))
if _0x2FB7._maxBtn then _0x2FB7._maxBtn.Text =""end
_0x405B(_0x2FB7._main, 0.2, {
Size = UDim2.new(0, _0xAC87, 0, _0x7B74),
Position = UDim2.new(0, _0x8F03, 0, _0x5FCA),
})
else
if _0x2FB7._maxBtn then _0x2FB7._maxBtn.Text =""end
_0x405B(_0x2FB7._main, 0.2, {
Size = _0x2FB7._restoreSize or UDim2.new(0, 511, 0, 428),
Position = _0x2FB7._restorePos or _0x2FB7._expandedPosition,
})
end
return _0x2FB7._maximised
endfunction _0x84DE:CloseSettings()
if not _0x2FB7._settingsOverlayOpen then return false end
_0x2FB7._settingsOverlayOpen = false
_0x2FB7._settingsAnimToken = (_0x2FB7._settingsAnimToken or 0) + 1
local _0x08A0 = _0x2FB7._settingsAnimToken
if _0x2FB7._settingsIcon then
_0x405B(_0x2FB7._settingsIcon, 0.22, { Rotation = 0 })
end
if _0x2FB7._settingsOverlayContainer then
if _0x2FB7._settingsOverlayPage then
for _0xEDF8, sec in ipairs(_0x2FB7._settingsOverlayPage.sections) do
if sec.outer then _0x405B(sec.outer, 0.14, { ImageTransparency = 1 }) end
if sec.titleLabel then _0x405B(sec.titleLabel, 0.14, { TextTransparency = 1 }) end
end
end
_0x405B(_0x2FB7._settingsOverlayContainer, 0.18, {
Position = UDim2.new(0, 134, 0, 74),
})
task.delay(0.19, function()
if _0x08A0 == _0x2FB7._settingsAnimToken and not _0x2FB7._settingsOverlayOpen and _0x2FB7._settingsOverlayContainer then
_0x2FB7._settingsOverlayContainer.Visible = false
end
end)
end
if _0x2FB7.focusedPage and _0x2FB7.focusedPage.container then _0x2FB7.focusedPage.container.Visible = true end
return true
end
function _0x84DE:OpenSettings()
if _0x2FB7._destroyed or not _0x2FB7._main then return nil endif _0x2FB7._settingsOverlayOpen then
_0x2FB7:CloseSettings()
return _0x2FB7._settingsOverlayPage
end
if not _0x2FB7._settingsOverlayContainer then
local _0xCF1B = _0x4A9B(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101), _0x2FB7._main, {
Name =string.char(67,108,105,101,110,116,83,101,116,116,105,110,103,115,79,118,101,114,108,97,121),
Active = true,
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(0, 134, 0, 56),
Size = UDim2.new(1, -142, 1, -66),
CanvasSize = UDim2.new(0, 0, 0, 0),
ScrollBarThickness = 3,
ScrollBarImageColor3 = _0x2FB7.Theme.DarkContrast,
Visible = false,
ZIndex = 6,
})
_0x2FB7:_bindTheme(_0xCF1B,string.char(83,99,114,111,108,108,66,97,114,73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0xC88D = _0x4A9B(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0xCF1B, {
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, 10),
})
local _0x90C3 = setmetatable({
library = _0x2FB7,
_0x42D7 =string.char(67,108,105,101,110,116,32,83,101,116,116,105,110,103,115),
sections = {},
_0xD926 = _0xCF1B,
_0x5877 = _0xC88D,
_destroyed = false,
_built = true,
_isOverlay = true,
}, _0x22B5)
_0x2FB7:_connect(_0xC88D:GetPropertyChangedSignal(string.char(65,98,115,111,108,117,116,101,67,111,110,116,101,110,116,83,105,122,101)), function()
_0xCF1B.CanvasSize = UDim2.new(0, 0, 0, _0xC88D.AbsoluteContentSize.Y + 12)
end)
_0x2FB7._settingsOverlayContainer = _0xCF1B
_0x2FB7._settingsOverlayPage = _0x90C3
_0x2FB7:BeginBatch()
local _0xF9AB = _0x90C3:addSection({ _0x42D7 =string.char(67,108,105,101,110,116,32,83,101,116,116,105,110,103,115,32,40,79,118,101,114,108,97,121,41), _0x422D = false , virtualized = false })
_0xF9AB:addButton(string.char(60,32,66,97,99,107,32,116,111,32,67,117,114,114,101,110,116,32,84,97,98), function() _0x2FB7:CloseSettings() end)
local _0xA0B9 = _0x90C3:addSection({ _0x42D7 =string.char(80,101,114,102,111,114,109,97,110,99,101), _0x422D = true , virtualized = false })
_0xA0B9:addToggle(string.char(76,111,119,32,71,80,85,32,77,111,100,101,32,40,72,105,100,101,32,71,108,111,119,41), _0x2FB7._lowGpu == true, function(_0x16B3) _0x2FB7:SetLowGpu(_0x16B3) end)
_0xA0B9:addDropdown(string.char(80,101,114,102,111,114,109,97,110,99,101,32,77,111,100,101), {string.char(78,111,114,109,97,108),string.char(80,101,114,102,111,114,109,97,110,99,101),string.char(85,108,116,114,97)}, _0x2FB7:GetPerformanceMode(), function(mode)
_0x2FB7:SetPerformanceMode(mode)
end)
_0xA0B9:addToggle(string.char(82,101,100,117,99,101,100,32,77,111,116,105,111,110,32,40,83,110,97,112,32,84,119,101,101,110,115,41), _0x2FB7._reducedMotion == true, function(_0x16B3) _0x2FB7:SetReducedMotion(_0x16B3) end)
_0xA0B9:addToggle(string.char(65,117,116,111,32,83,108,101,101,112,32,87,104,101,110,32,72,105,100,100,101,110), _0x2FB7._autoSleep == true, function(_0x16B3) _0x2FB7:SetAutoSleep(_0x16B3) end)
_0xA0B9:addToggle(string.char(77,111,98,105,108,101,32,83,117,112,112,111,114,116), _0x2FB7._mobileEnabled == true, function(_0x16B3) _0x2FB7:EnableMobileSupport(_0x16B3) end)
_0xA0B9:addButton(string.char(83,104,111,119,32,80,101,114,102,32,83,116,97,116,115), function()
local _0xB61F = _0x2FB7:GetPerfStats()
print(string.format(string.char(91,86,101,110,121,120,32,70,97,115,116,66,111,111,116,32).. tostring(_0xE6BA.Version) ..string.char(93,32,77,111,100,101,61,37,115,32,124,32,73,110,115,116,61,37,100,32,124,32,80,111,111,108,61,37,100,32,124,32,86,105,114,116,61,37,100,32,124,32,67,111,110,110,61,37,100,32,124,32,76,97,122,121,61,37,100,32,124,32,70,105,114,115,116,80,97,105,110,116,61,37,46,52,102,115),
_0xB61F.PerformanceMode, _0xB61F.InstanceCount, _0xB61F.RecycledInstanceCount,
_0xB61F.VirtualizedControls, _0xB61F.ActiveConnections, _0xB61F.lazyPagesPending, _0xB61F.FirstPaintTime
))
_0x2FB7:Notify({
_0x42D7 =string.char(80,101,114,102,32,83,116,97,116,115),
_0xF999 = string.format(string.char(73,110,115,116,58,37,100,32,124,32,80,111,111,108,58,37,100,32,124,32,86,105,114,116,58,37,100,32,124,32,67,111,110,110,58,37,100,32,124,32,37,115),
_0xB61F.InstanceCount, _0xB61F.RecycledInstanceCount, _0xB61F.VirtualizedControls, _0xB61F.ActiveConnections, _0xB61F.PerformanceMode),
_0x06C2 = 3.5,
})
end)
local _0x5964 = _0x90C3:addSection({ _0x42D7 =string.char(84,104,101,109,101,32,38,32,68,105,115,112,108,97,121), _0x422D = true , virtualized = false })
_0x5964:addDropdown(string.char(84,104,101,109,101,32,80,114,101,115,101,116), {string.char(100,101,102,97,117,108,116),string.char(99,111,98,97,108,116),string.char(101,109,98,101,114),string.char(97,109,101,116,104,121,115,116),string.char(102,114,111,115,116),string.char(114,111,115,101)},string.char(100,101,102,97,117,108,116), function(name)
_0x2FB7:ChangeTheme(name)
end)
_0x5964:addButton(string.char(77,105,110,105,109,105,115,101,32,47,32,82,101,115,116,111,114,101,32,84,111,112,66,97,114), function() _0x2FB7:ToggleMinimise() end)
_0x5964:addButton(string.char(77,97,120,105,109,105,115,101,32,47,32,82,101,115,116,111,114,101,32,87,105,110,100,111,119), function() _0x2FB7:ToggleMaximise() end)
_0x5964:addToggle(string.char(83,116,97,116,117,115,32,66,97,114,32,40,70,80,83,32,47,32,80,105,110,103,32,47,32,84,105,109,101,41), _0x2FB7._statusBarEnabled == true, function(_0x16B3)
_0x2FB7:SetStatusBar(_0x16B3)
end)
local _0x4307 = _0x90C3:addSection({ _0x42D7 =string.char(67,111,110,102,105,103,32,80,114,111,102,105,108,101,115), _0x422D = true , virtualized = false })
local _0x317A = _0x2FB7._configFileName orstring.char(86,101,110,121,120,67,111,110,102,105,103)_0x4307:addTextbox(string.char(80,114,111,102,105,108,101,32,78,97,109,101), _0x317A, function(txt)
if txt ~=""then _0x317A = txt end
end)
_0x4307:addButton(string.char(83,97,118,101,32,67,111,110,102,105,103), function()
local _0xEDF8, _0x5A54 = _0x2FB7:GetConfigPath(_0x317A)
local _0x06CB, _0x5A71 = _0x2FB7:SaveConfig(_0x5A54, true)
if _0x06CB then
_0x2FB7:Toast({ _0x42D7 = (_0x5A71 ==string.char(117,110,99,104,97,110,103,101,100)) andstring.char(67,111,110,102,105,103,32,85,110,99,104,97,110,103,101,100)orstring.char(67,111,110,102,105,103,32,83,97,118,101,100), _0x8170 = _0x5A54, _0x06C2 = 2.5 })
else
_0x2FB7:Toast({ _0x42D7 =string.char(83,97,118,101,32,70,97,105,108,101,100), _0x8170 = tostring(_0x5A71), _0x06C2 = 3 })
end
end)
_0x4307:addButton(string.char(76,111,97,100,32,67,111,110,102,105,103), function()
local _0xEDF8, _0x5A54 = _0x2FB7:GetConfigPath(_0x317A)
local _0x06CB, _0x5A71 = _0x2FB7:LoadConfig(_0x5A54)
_0x2FB7:Toast({ _0x42D7 =string.char(76,111,97,100,32,67,111,110,102,105,103), _0x8170 = _0x06CB and (string.char(76,111,97,100,101,100,32).. tostring(_0x5A71)) or tostring(_0x5A71), _0x06C2 = 2.5 })
end)
_0x4307:addButton(string.char(76,105,115,116,32,83,97,118,101,100,32,80,114,111,102,105,108,101,115), function()
local _0xA46A = _0x2FB7:ListConfigs()
_0x2FB7:Toast({ _0x42D7 =string.char(80,114,111,102,105,108,101,115), _0x8170 = #_0xA46A > 0 and table.concat(_0xA46A,string.char(44,32)) orstring.char(40,101,109,112,116,121,41), _0x06C2 = 3 })
end)
_0x4307:addButton(string.char(68,101,108,101,116,101,32,65,99,116,105,118,101,32,80,114,111,102,105,108,101), function()
local _0x06CB, _0xE841 = _0x2FB7:DeleteConfig(_0x317A)
_0x2FB7:Toast({ _0x42D7 =string.char(68,101,108,101,116,101,32,67,111,110,102,105,103), _0x8170 = _0x06CB and (string.char(68,101,108,101,116,101,100,32).. _0x317A) or tostring(_0xE841), _0x06C2 = 2.5 })
end)
_0x4307:addButton(string.char(82,101,115,101,116,32,65,108,108,32,68,101,102,97,117,108,116,115), function()
_0x2FB7:ResetDefaults()
_0x2FB7:Toast({ _0x42D7 =string.char(82,101,115,101,116), _0x8170 =string.char(82,101,115,116,111,114,101,100,32,100,101,102,97,117,108,116,115,32,38,32,101,120,112,97,110,100,101,100,32,115,101,99,116,105,111,110,115,46), _0x06C2 = 2.5 })
end)
local _0xCCDF = _0x90C3:addSection({ _0x42D7 =string.char(83,121,115,116,101,109), _0x422D = true , virtualized = false })
_0xCCDF:addButton(string.char(68,101,115,116,114,111,121,32,85,73,32,67,108,101,97,110,108,121), function()
_0x2FB7:Popup({
_0x42D7 =string.char(68,101,115,116,114,111,121,32,86,101,110,121,120,32,85,73,63),
_0xCF1B =string.char(84,104,105,115,32,119,105,108,108,32,99,108,111,115,101,32,116,104,101,32,119,105,110,100,111,119,32,97,110,100,32,100,105,115,99,111,110,110,101,99,116,32,97,108,108,32,97,99,116,105,118,101,32,108,105,115,116,101,110,101,114,115,46),
_0x9EA0 = {
{ _0xF999 =string.char(67,97,110,99,101,108), _0x07E8 =string.char(110,101,117,116,114,97,108)},
{ _0xF999 =string.char(68,101,115,116,114,111,121), _0x07E8 =string.char(100,97,110,103,101,114), _0xBB8A = function() _0x2FB7:Destroy() end },
},
})
end)
_0x2FB7:EndBatch()
for _0xEDF8, sec in ipairs(_0x90C3.sections) do
if sec.outer then sec.outer.ImageTransparency = 0 end
if sec.titleLabel then sec.titleLabel.TextTransparency = 0 end
sec:Resize(true)
end
_0xCF1B.CanvasSize = UDim2.new(0, 0, 0, _0xC88D.AbsoluteContentSize.Y + 12)
end
if _0x2FB7.focusedPage and _0x2FB7.focusedPage.container then _0x2FB7.focusedPage.container.Visible = false end
if _0x2FB7._settingsOverlayPage then
for _0xEDF8, sec in ipairs(_0x2FB7._settingsOverlayPage.sections) do
if sec.outer then
sec.outer.ImageTransparency = 0.65
_0x405B(sec.outer, 0.22, { ImageTransparency = 0 })
end
if sec.titleLabel then
sec.titleLabel.TextTransparency = 0.65
_0x405B(sec.titleLabel, 0.22, { TextTransparency = 0 })
end
sec:Resize(true)
end
if _0x2FB7._settingsOverlayContainer and _0x2FB7._settingsOverlayPage.layout then
_0x2FB7._settingsOverlayContainer.CanvasSize = UDim2.new(0, 0, 0, _0x2FB7._settingsOverlayPage.layout.AbsoluteContentSize.Y + 12)
end
end
_0x2FB7._settingsOverlayOpen = true
_0x2FB7._settingsAnimToken = (_0x2FB7._settingsAnimToken or 0) + 1
if _0x2FB7._settingsIcon then
_0x405B(_0x2FB7._settingsIcon, 0.26, { Rotation = 90 })
end
_0x2FB7._settingsOverlayContainer.Position = UDim2.new(0, 134, 0, 76)
_0x2FB7._settingsOverlayContainer.Visible = true
_0x405B(_0x2FB7._settingsOverlayContainer, 0.24, {
Position = UDim2.new(0, 134, 0, 56),
})
return _0x2FB7._settingsOverlayPage
endfunction _0x84DE:FilterCurrentPage(_0x15E2)
local _0xB879 = tostring(_0x15E2 or""):lower():gsub(string.char(94,37,115,43),""):gsub(string.char(37,115,43,36),"")
local _0x5A19 = {}
if _0xB879 ~=""then
for _0x08A0 in _0xB879:gmatch(string.char(37,83,43)) do
_0x5A19[#_0x5A19 + 1] = _0x08A0
end
end
local function _0x0397(haystack)
if #_0x5A19 == 0 then return true end
for i = 1, #_0x5A19 do
if not haystack:find(_0x5A19[i], 1, true) then return false end
end
return true
end
local _0xFB3B = _0x2FB7._settingsOverlayOpen and _0x2FB7._settingsOverlayPage or _0x2FB7.focusedPage
local _0x0FF6 = 0
local _0xD0E8 = nillocal _0xAE2E = _0x2FB7._settingsOverlayOpen and { _0x2FB7._settingsOverlayPage } or _0x2FB7.pages
for _0xEDF8, _0xBA6B in ipairs(_0xAE2E) do
local _0x016C = _0xBA6B.title or""if _0xBA6B._searchRawTitle ~= _0x016C then
_0xBA6B._searchRawTitle = _0x016C
_0xBA6B._searchLower = tostring(_0x016C):lower()
end
local _0x0A7B = _0xBA6B._searchLower
local _0x3CD8 = _0x0397(_0x0A7B)
local _0x5FF5 = 0
for _0xEDF8, sec in ipairs(_0xBA6B.sections or {}) do
if not sec._destroyed and sec.outer then
local _0x3811 = sec.title or""if sec._searchRawTitle ~= _0x3811 then
sec._searchRawTitle = _0x3811
sec._searchLower = tostring(_0x3811):lower()
end
local _0xD67C = sec._searchLower
local _0x8BB3 = (#_0x5A19 == 0) or _0x0397(_0x0A7B ..string.char(32).. _0xD67C)
local _0xB81A = false
for _0xEDF8, _0xFBE2 in ipairs(sec._handles or {}) do
if _0xFBE2 and _0xFBE2.Instance then
local _0x65CF = (_0xFBE2.Options and _0xFBE2.Options.title) or _0xFBE2.Instance.Name or""if _0xFBE2._searchRawTitle ~= _0x65CF then
_0xFBE2._searchRawTitle = _0x65CF
_0xFBE2._searchLower = tostring(_0x65CF):lower()
end
local _0x6C6F = (#_0x5A19 == 0) or _0x8BB3 or _0x0397(_0xFBE2._searchLower)
_0xFBE2._searchHidden = (#_0x5A19 > 0) and not _0x6C6F
local _0x6B51 = _0x6C6F and not sec._collapsed
if _0xFBE2.Instance.Visible ~= _0x6B51 then _0xFBE2.Instance.Visible = _0x6B51 end
if _0x6C6F then
_0xB81A = true
_0x5FF5 += 1
end
end
end
sec.outer.Visible = (#_0x5A19 == 0) or _0x8BB3 or _0xB81A
sec:Resize(true)
end
end
if _0xBA6B == _0xFB3B then _0x0FF6 = _0x5FF5 + (_0x3CD8 and 1 or 0) end
local _0xF398 = (#_0x5A19 == 0) or _0x3CD8 or (_0x5FF5 > 0)
if _0xF398 and not _0xD0E8 then _0xD0E8 = _0xBA6B end
if _0xBA6B.button and not _0x2FB7._settingsOverlayOpen then
if #_0x5A19 == 0 then
_0xBA6B.button.Visible = not _0xBA6B._parentPage or (_0xBA6B._parentPage._subExpanded ~= false)
else
_0xBA6B.button.Visible = _0xF398
if _0xF398 and _0xBA6B._parentPage and _0xBA6B._parentPage.button then
_0xBA6B._parentPage.button.Visible = true
end
end
end
endif not _0x2FB7._settingsOverlayOpen and #_0x5A19 > 0 and _0x0FF6 == 0 and _0xD0E8 and _0xD0E8 ~= _0xFB3B then
_0x2FB7:SelectPage(_0xD0E8)
end
endfunction _0x84DE:CreateTag(_0x9EA0)
if _0x2FB7._destroyed or not _0x2FB7._topbar then return nil end
_0x9EA0 = type(_0x9EA0) ==string.char(115,116,114,105,110,103)and { _0xF999 = _0x9EA0 } or (_0x9EA0 or {})
local _0xF999 = tostring(_0x9EA0.text orstring.char(84,97,103))
local _0x8851 = tostring(_0x9EA0.alignment orstring.char(114,105,103,104,116)):lower()
if not _0x2FB7._tagContainer then
_0x2FB7._tagContainer = _0x4A9B(string.char(70,114,97,109,101), _0x2FB7._topbar, {
Name =string.char(84,111,112,84,97,103,115),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(0, 12, 0, 0),
Size = UDim2.new(1, -118, 1, 0),
ZIndex = 7,
})
_0x4A9B(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0x2FB7._tagContainer, {
FillDirection = Enum.FillDirection.Horizontal,
HorizontalAlignment = _0x8851 ==string.char(108,101,102,116)and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Right,
VerticalAlignment = Enum.VerticalAlignment.Center,
Padding = UDim.new(0, 6),
SortOrder = Enum.SortOrder.LayoutOrder,
})
end
local _0xE92D = _0x4A9B(string.char(84,101,120,116,76,97,98,101,108), _0x2FB7._tagContainer, {
Name =string.char(84,97,103,95).. _0xF999,
AutomaticSize = Enum.AutomaticSize.X,
Size = UDim2.new(0, 0, 0, 18),
BackgroundColor3 = _0x9EA0.color or _0x2FB7.Theme.LightContrast,
BackgroundTransparency = 0.15,
BorderSizePixel = 0,
Font = Enum.Font.GothamSemibold,
Text =string.char(32,32).. _0xF999 ..string.char(32,32),
TextColor3 = _0x2FB7.Theme.TextColor,
TextSize = 10,
ZIndex = 8,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0xE92D, { CornerRadius = UDim.new(0, 4) })
_0x2FB7:_bindTheme(_0xE92D,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
if not _0x9EA0.color then _0x2FB7:_bindTheme(_0xE92D,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116)) end
local _0xF233 = { Instance = _0xE92D }
function _0xF233:SetText(nextText) _0xE92D.Text =string.char(32,32).. tostring(nextText or"") ..string.char(32,32); return _0x2FB7 end
function _0xF233:SetColor(nextColor) _0xE92D.BackgroundColor3 = nextColor; return _0x2FB7 end
function _0xF233:Destroy() if _0xE92D and _0xE92D.Parent then _0xE92D:Destroy() end end
return _0xF233
endfunction _0x84DE:SetProfile(_0x8170)
if _0x2FB7._destroyed or not _0x2FB7._navRoot then return nil end
local _0xDBFF = _0x55FD.LocalPlayer
if _0x8170 == false then
if _0x2FB7._profileCard and _0x2FB7._profileCard.Parent then _0x2FB7._profileCard:Destroy() end
_0x2FB7._profileCard = nil
if _0x2FB7._nav then _0x2FB7._nav.Size = UDim2.new(1, 0, 1, -46) end
return nil
end
if not _0x2FB7._profileCard then
if _0x2FB7._nav then _0x2FB7._nav.Size = UDim2.new(1, 0, 1, -96) end
local _0xF051 = _0x4A9B(string.char(70,114,97,109,101), _0x2FB7._navRoot, {
Name =string.char(80,114,111,102,105,108,101,70,111,111,116,101,114),
BackgroundColor3 = _0x2FB7.Theme.Accent,
BackgroundTransparency = 0.25,
BorderSizePixel = 0,
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.new(0, 4, 1, -4),
Size = UDim2.new(1, -8, 0, 50),
ZIndex = 4,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0xF051, { CornerRadius = UDim.new(0, 4) })
_0x2FB7:_bindTheme(_0xF051,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(65,99,99,101,110,116))
local _0x54DB = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0xF051, {
Name =string.char(65,118,97,116,97,114),
BackgroundTransparency = 1,
Position = UDim2.new(0, 5, 0.5, -14),
Size = UDim2.new(0, 28, 0, 28),
Image = _0xDBFF and (string.char(114,98,120,116,104,117,109,98,58,47,47,116,121,112,101,61,65,118,97,116,97,114,72,101,97,100,83,104,111,116,38,105,100,61).. tostring(_0xDBFF.UserId) ..string.char(38,119,61,52,56,38,104,61,52,56)) or"",
ZIndex = 5,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x54DB, { CornerRadius = UDim.new(1, 0) })
local _0x2D6D = _0xDBC3(_0xF051, _0xDBFF and _0xDBFF.DisplayName orstring.char(80,108,97,121,101,114), 10, _0x2FB7.Theme.TextColor, Enum.Font.GothamSemibold)
_0x2D6D.Position = UDim2.new(0, 38, 0, 4)
_0x2D6D.Size = UDim2.new(1, -42, 0, 13)
_0x2D6D.TextTruncate = Enum.TextTruncate.AtEnd
_0x2D6D.ZIndex = 5
_0x2FB7:_bindTheme(_0x2D6D,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x11DC = _0xDBC3(_0xF051,"", 9, _0x2FB7.Theme.TextColor, Enum.Font.Gotham)
_0x11DC.Position = UDim2.new(0, 38, 0, 18)
_0x11DC.Size = UDim2.new(1, -42, 0, 12)
_0x11DC.TextTransparency = 0.25
_0x11DC.TextTruncate = Enum.TextTruncate.AtEnd
_0x11DC.ZIndex = 5
_0x2FB7:_bindTheme(_0x11DC,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))local _0xC89F = _0xDBC3(_0xF051, _0xDBFF and (string.char(73,68,58,32).. tostring(_0xDBFF.UserId)) orstring.char(73,68,58,32,45), 9, _0x2FB7.Theme.TextColor, Enum.Font.Gotham)
_0xC89F.TextTransparency = 0.35
_0xC89F.Position = UDim2.new(0, 38, 0, 31)
_0xC89F.Size = UDim2.new(1, -42, 0, 12)
_0xC89F.TextTruncate = Enum.TextTruncate.AtEnd
_0xC89F.ZIndex = 5
_0x2FB7:_bindTheme(_0xC89F,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0x2FB7._profileCard = _0xF051
_0x2FB7._profileSub = _0x11DC
_0x2FB7._profileId = _0xC89F
end
_0x2FB7._profileSub.Text = _0x8170 and tostring(_0x8170) or (_0xDBFF and (string.char(64).. _0xDBFF.Name) or"")
return _0x2FB7._profileCard
endfunction _0x84DE:Toast(_0x9EA0)
if _0x2FB7._destroyed or not _0x2FB7._gui then return nil end
_0x9EA0 = type(_0x9EA0) ==string.char(115,116,114,105,110,103)and { _0x42D7 = _0x9EA0 } or (_0x9EA0 or {})
local _0x42D7 = tostring(_0x9EA0.title orstring.char(78,111,116,105,99,101))
local _0x8170 = _0x9EA0.subtitle and tostring(_0x9EA0.subtitle) or nil
local _0x06C2 = tonumber(_0x9EA0.duration) or math.clamp(#_0x42D7 * 0.08 + 2.5, 3, 9)
local _0x0C76 = tostring(_0x9EA0.position orstring.char(84,111,112)):lower() ==string.char(98,111,116,116,111,109)local _0xF5AF = _0x8170 and 46 or 34
local _0x1740 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x2FB7._gui, {
Name =string.char(86,101,110,121,120,84,111,97,115,116),
AnchorPoint = Vector2.new(0.5, _0x0C76 and 1 or 0),
Position = UDim2.new(0.5, 0, _0x0C76 and 1 or 0, _0x0C76 and (_0xF5AF + 16) or -(_0xF5AF + 16)),
Size = UDim2.new(0, 290, 0, _0xF5AF),
BackgroundTransparency = 1,
Image = _0x8683.Module,
ImageColor3 = _0x2FB7.Theme.DarkContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
ZIndex = 120,
})
_0x2FB7:_bindTheme(_0x1740,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0x1F31 = _0x4A9B(string.char(70,114,97,109,101), _0x1740, {
BackgroundColor3 = _0x2FB7.Theme.ModernAccent,
BorderSizePixel = 0,
Size = UDim2.new(0, 3, 1, -8),
Position = UDim2.new(0, 4, 0, 4),
ZIndex = 121,
})
_0x2FB7:_bindTheme(_0x1F31,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(77,111,100,101,114,110,65,99,99,101,110,116))
local _0xE6DE = _0xDBC3(_0x1740, _0x42D7, 12, _0x2FB7.Theme.TextColor, Enum.Font.GothamSemibold)
_0xE6DE.Position = UDim2.new(0, 14, 0, _0x8170 and 6 or 0)
_0xE6DE.Size = UDim2.new(1, -24, 0, _0x8170 and 16 or _0xF5AF)
_0xE6DE.ZIndex = 121
_0x2FB7:_bindTheme(_0xE6DE,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
if _0x8170 then
local _0x8870 = _0xDBC3(_0x1740, _0x8170, 10, _0x2FB7.Theme.TextColor, Enum.Font.Gotham)
_0x8870.TextTransparency = 0.25
_0x8870.Position = UDim2.new(0, 14, 0, 23)
_0x8870.Size = UDim2.new(1, -24, 0, 16)
_0x8870.ZIndex = 121
_0x2FB7:_bindTheme(_0x8870,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
end
local _0x5FCA = _0x0C76 and -18 or 18
_0x405B(_0x1740, 0.22, { Position = UDim2.new(0.5, 0, _0x0C76 and 1 or 0, _0x5FCA) })
local _0x1D71 = false
local function _0x5A55()
if _0x1D71 then return end
_0x1D71 = true
if _0x1740 and _0x1740.Parent then
_0x405B(_0x1740, 0.18, { Position = UDim2.new(0.5, 0, _0x0C76 and 1 or 0, _0x0C76 and (_0xF5AF + 16) or -(_0xF5AF + 16)) })
task.delay(0.2, function()
if _0x1740 and _0x1740.Parent then _0x1740:Destroy() end
end)
end
end
task.delay(_0x06C2, _0x5A55)
return { Close = _0x5A55, Instance = _0x1740 }
endfunction _0x84DE:Popup(_0x9EA0)
if _0x2FB7._destroyed or not _0x2FB7._gui then return nil end
_0x9EA0 = _0x9EA0 or {}
local _0x42D7 = tostring(_0x9EA0.title orstring.char(78,111,116,105,99,101))
local _0xCF1B = _0x9EA0.content and tostring(_0x9EA0.content) or nil
local _0xDD0A = type(_0x9EA0.boxes) ==string.char(116,97,98,108,101)and _0x9EA0.boxes or nil
local _0xA479 = type(_0x9EA0.options) ==string.char(116,97,98,108,101)and _0x9EA0.options or { { _0xF999 =string.char(67,108,111,115,101), _0x07E8 =string.char(112,114,105,109,97,114,121)} }
local _0x8A3B = _0x9EA0.dismissable ~= false
local _0x6AD5 = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0x2FB7._gui, {
Name =string.char(86,101,110,121,120,80,111,112,117,112,66,97,99,107,100,114,111,112),
BackgroundColor3 = Color3.new(0, 0, 0),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.fromScale(1, 1),
Text ="",
AutoButtonColor = false,
ZIndex = 140,
})
local _0xF051 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x6AD5, {
Name =string.char(67,97,114,100),
Active = true,
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.new(0, 340, 0, 220),
BackgroundTransparency = 1,
Image = _0x8683.Main,
ImageColor3 = _0x2FB7.Theme.Background,
ImageTransparency = 1,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x3015,
ZIndex = 141,
})
local _0xB25E = _0x4A9B(string.char(85,73,83,99,97,108,101), _0xF051, { Scale = 0.92 })
_0x405B(_0x6AD5, 0.16, { BackgroundTransparency = 0.45 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, _0x2FB7)
_0x405B(_0xF051, 0.18, { ImageTransparency = 0 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, _0x2FB7)
_0x405B(_0xB25E, 0.22, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out, _0x2FB7)
_0x2FB7:_bindTheme(_0xF051,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(66,97,99,107,103,114,111,117,110,100))
local _0x5E4E = _0xDBC3(_0xF051, _0x42D7, 14, _0x2FB7.Theme.TextColor, Enum.Font.GothamBold)
_0x5E4E.Position = UDim2.new(0, 14, 0, 10)
_0x5E4E.Size = UDim2.new(1, -28, 0, 22)
_0x5E4E.ZIndex = 142
_0x2FB7:_bindTheme(_0x5E4E,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x3E44 = _0x4A9B(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101), _0xF051, {
Name =string.char(66,111,100,121),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(0, 14, 0, 36),
Size = UDim2.new(1, -28, 1, -86),
CanvasSize = UDim2.new(0, 0, 0, 0),
ScrollBarThickness = 2,
ZIndex = 142,
})
local _0xB910 = _0x4A9B(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0x3E44, {
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, 6),
})
if _0xDD0A and #_0xDD0A > 0 then
for i, _0x2DBE in ipairs(_0xDD0A) do
local _0x3DDA = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x3E44, {
Size = UDim2.new(1, -4, 0, _0x2DBE.description and 44 or 28),
BackgroundTransparency = 1,
Image = _0x8683.Module,
ImageColor3 = _0x2FB7.Theme.LightContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
LayoutOrder = i,
ZIndex = 143,
})
local _0x0B8E = _0xDBC3(_0x3DDA, tostring(_0x2DBE.title or""), 11, _0x2FB7.Theme.TextColor, Enum.Font.GothamSemibold)
_0x0B8E.Position = UDim2.new(0, 10, 0, _0x2DBE.description and 4 or 0)
_0x0B8E.Size = UDim2.new(1, -20, 0, _0x2DBE.description and 16 or 28)
_0x0B8E.ZIndex = 144
if _0x2DBE.description then
local _0x11E0 = _0xDBC3(_0x3DDA, tostring(_0x2DBE.description), 10, _0x2FB7.Theme.TextColor, Enum.Font.Gotham)
_0x11E0.TextTransparency = 0.25
_0x11E0.TextWrapped = true
_0x11E0.Position = UDim2.new(0, 10, 0, 20)
_0x11E0.Size = UDim2.new(1, -20, 0, 20)
_0x11E0.ZIndex = 144
end
end
elseif _0xCF1B then
local _0x7FE8 = _0xDBC3(_0x3E44, _0xCF1B, 11, _0x2FB7.Theme.TextColor, Enum.Font.Gotham)
_0x7FE8.TextWrapped = true
_0x7FE8.AutomaticSize = Enum.AutomaticSize.Y
_0x7FE8.Size = UDim2.new(1, -6, 0, 0)
_0x7FE8.ZIndex = 143
end
_0x3E44.CanvasSize = UDim2.new(0, 0, 0, _0xB910.AbsoluteContentSize.Y + 4)
local _0xC109 = _0x4A9B(string.char(70,114,97,109,101), _0xF051, {
Name =string.char(70,111,111,116,101,114),
BackgroundTransparency = 1,
BorderSizePixel = 0,
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.new(0, 14, 1, -12),
Size = UDim2.new(1, -28, 0, 28),
ZIndex = 142,
})
_0x4A9B(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0xC109, {
FillDirection = Enum.FillDirection.Horizontal,
HorizontalAlignment = Enum.HorizontalAlignment.Right,
Padding = UDim.new(0, 8),
SortOrder = Enum.SortOrder.LayoutOrder,
})
local _0x1D71 = false
local _0x99BF
local function _0x8E5A()
if _0x1D71 then return end
_0x1D71 = true
if _0x99BF then pcall(function() _0x99BF:Disconnect() end) end
_0x405B(_0x6AD5, 0.12, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, _0x2FB7)
_0x405B(_0xF051, 0.12, { ImageTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, _0x2FB7)
_0x405B(_0xB25E, 0.12, { Scale = 0.94 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, _0x2FB7)
task.delay(0.14, function()
if _0x6AD5 and _0x6AD5.Parent then _0x6AD5:Destroy() end
end)
end
for i, opt in ipairs(_0xA479) do
local _0x07E8 = tostring(opt.style orstring.char(110,101,117,116,114,97,108)):lower()
local _0x637A = _0x07E8 ==string.char(112,114,105,109,97,114,121)and _0x2FB7.Theme.ModernAccent
or _0x07E8 ==string.char(100,97,110,103,101,114)and Color3.fromRGB(190, 62, 62)
or _0x2FB7.Theme.LightContrast
local _0x6F00 = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0xC109, {
Size = UDim2.new(0, 88, 1, 0),
BackgroundColor3 = _0x637A,
BorderSizePixel = 0,
AutoButtonColor = false,
Font = Enum.Font.GothamSemibold,
Text = tostring(opt.text orstring.char(79,75)),
TextColor3 = _0x2FB7.Theme.TextColor,
TextSize = 11,
LayoutOrder = i,
ZIndex = 143,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x6F00, { CornerRadius = UDim.new(0, 4) })
_0x6F00.Activated:Connect(function()
if type(opt.callback) ==string.char(102,117,110,99,116,105,111,110)then _0xE4C3(opt.callback) end
_0x8E5A()
end)
end
if _0x8A3B then
_0x2FB7:_connect(_0x6AD5.Activated, _0x8E5A)
_0x99BF = _0x2FB7:_connect(_0x5BAE.InputBegan, function(inp)
if inp.UserInputType == Enum.UserInputType.Keyboard and inp.KeyCode == Enum.KeyCode.Escape then
_0x8E5A()
end
end)
end
return { Close = _0x8E5A, Instance = _0x6AD5 }
endfunction _0x84DE:GetConfigPath(name, folder)
local _0x27BD = tostring(folder or _0x2FB7._configFolder orstring.char(86,101,110,121,120,67,111,110,102,105,103,115))
local _0x8560 = tostring(name or _0x2FB7._configFileName orstring.char(86,101,110,121,120,67,111,110,102,105,103))
if not _0x8560:match(string.char(37,46,106,115,111,110,36)) then _0x8560 = _0x8560 ..string.char(46,106,115,111,110)end
return _0x27BD, _0x27BD ..string.char(47).. _0x8560
end
function _0x84DE:ListConfigs(folder)
local _0x27BD = tostring(folder or _0x2FB7._configFolder orstring.char(86,101,110,121,120,67,111,110,102,105,103,115))
if type(listfiles) ~=string.char(102,117,110,99,116,105,111,110)then return {} end
if type(isfolder) ==string.char(102,117,110,99,116,105,111,110)then
local _0x06CB, _0xC87D = pcall(isfolder, _0x27BD)
if not _0x06CB or not _0xC87D then return {} end
end
local _0x06CB, _0x545A = pcall(listfiles, _0x27BD)
if not _0x06CB or type(_0x545A) ~=string.char(116,97,98,108,101)then return {} end
local _0x3C84 = {}
for _0xEDF8, _0x5A54 in ipairs(_0x545A) do
local _0x48A3 = tostring(_0x5A54):match(string.char(40,91,94,47,92,93,43,41,37,46,106,115,111,110,36))
if _0x48A3 then _0x3C84[#_0x3C84 + 1] = _0x48A3 end
end
return _0x3C84
end
function _0x84DE:DeleteConfig(name, folder)
if type(delfile) ~=string.char(102,117,110,99,116,105,111,110)then return false,string.char(100,101,108,102,105,108,101,32,105,115,32,110,111,116,32,97,118,97,105,108,97,98,108,101)end
local _0xEDF8, _0x847B = _0x2FB7:GetConfigPath(name, folder)
local _0x06CB, _0xE841 = pcall(delfile, _0x847B)
return _0x06CB, _0xE841
end
function _0x84DE:ResetDefaults()
local _0xA21F = 0
for _0xEDF8, _0xF233 in pairs(_0x2FB7._controls) do
if _0xF233 and not _0xF233._destroyed and _0xF233._defaultValue ~= nil and type(_0xF233.Set) ==string.char(102,117,110,99,116,105,111,110)then
if pcall(function() _0xF233:Set(_0xF233._defaultValue, false) end) then _0xA21F += 1 end
end
end
for _0xEDF8, _0xBA6B in ipairs(_0x2FB7.pages) do
for _0xEDF8, sec in ipairs(_0xBA6B.sections) do
if sec._collapsible and sec._collapsed then sec:SetCollapsed(false) end
end
end
return true, _0xA21F
endfunction _0x84DE:SetStatusBar(_enabled)_0x2FB7._statusBarEnabled = false
if _0x2FB7._statusBarConn then
pcall(function() _0x2FB7._statusBarConn:Disconnect() end)
_0x2FB7._statusBarConn = nil
end
if _0x2FB7._statusBar and _0x2FB7._statusBar.Parent then
_0x2FB7._statusBar.Visible = false
end
return false
end
function _0x84DE:GetPerfStats()
local _0xCBF3, _0x3971, _0xF692, _0x2595, _0x8C19, _0xFAA2 = 0, 0, 0, 0, 0, 0
local _0x9E32, _0x186F, _0x7848 = 0, 0, 0
for _0xEDF8 in pairs(_0x2FB7._connections) do _0xCBF3 += 1 end
for _0xEDF8 in pairs(_0x2FB7._themeObjects) do _0x3971 += 1 end
for _0xEDF8 in pairs(_0x2FB7._controls) do _0xF692 += 1 end
for _0xEDF8 in pairs(_0x2FB7._keybindMap) do _0x2595 += 1 end
for _0xEDF8 in pairs(_0x2FB7._tweens) do _0x8C19 += 1 end
for _0xEDF8, _0xBA6B in ipairs(_0x2FB7.pages) do
for _0xEDF8, sec in ipairs(_0xBA6B.sections) do
if sec._dirtyResize then _0xFAA2 += 1 end
if sec._isVirtualized then
_0x7848 += #(sec._vItems or {})
_0x9E32 += (sec._vActiveCount or 0)
_0x186F += #(sec._vPool or {})
end
end
end
local _0xFA6C, _0x3D09 = 0, 0
for _0xEDF8, _0xBA6B in ipairs(_0x2FB7.pages) do
if not _0xBA6B._built then _0xFA6C += 1 end
end
for _0xEDF8 in pairs(_0x2FB7._pendingConfig) do _0x3D09 += 1 end
local _0xDE8B = 0
if _0x2FB7._gui and _0x2FB7._gui.Parent then
local _0x06CB, _0xD4E1 = pcall(function() return #_0x2FB7._gui:GetDescendants() end)
if _0x06CB and type(_0xD4E1) ==string.char(110,117,109,98,101,114)then _0xDE8B = _0xD4E1 end
end
return {SourceBytes = _0x2FB7._sourceBytes or _0xE6BA.SourceBytes or 0,
InitTime = _0x2FB7._initTime or 0,
FirstPaintTime = _0x2FB7._firstPaintTime or 0,
FirstPageTime = _0x2FB7._firstPageTime or 0,
FullBuildTime = _0x2FB7._fullBuildTime or 0,
InstanceCount = _0xDE8B,
ActiveVirtualRows = _0x9E32,
RecycledInstanceCount = _0x186F,
RegisteredControls = _0xF692,
VirtualizedControls = _0x7848,
ActiveConnections = _0xCBF3,
AssetCacheHits = _0x68C4,
AssetCacheMisses = _0x6333,
PerformanceMode = _0x2FB7._performanceMode orstring.char(78,111,114,109,97,108),
AutoPrewarm = _0x2FB7._autoPrewarm == true,
PrewarmRunning = _0x2FB7._prewarmRunning == true,activeConnections = _0xCBF3,
activeKeybinds = #_0x2FB7._keybinds,
keybindMapKeys = _0x2595,
activeNotifications = #_0x2FB7._notifications,
activeTweens = _0x8C19,
themeObjects = _0x3971,
controls = _0xF692,
_0x4565 = #_0x2FB7.pages,
lazyPagesPending = _0xFA6C,
pendingConfigKeys = _0x3D09,
textCacheEntries = #_0xE950 - _0xBDFC + 1,
assetCacheEntries = #_0x0F15,
pendingResizes = _0xFAA2,
isHidden = _0x2FB7._collapsed == true,
isSleeping = (_0x2FB7._collapsed == true) and (_0x2FB7._autoSleep == true),
mobileEnabled = _0x2FB7._mobileEnabled == true,
lowGpu = _0x2FB7._lowGpu == true,
reducedMotion = _0x2FB7._reducedMotion == true,
}
end
function _0x84DE:ShowLoadingScreen(_0x9EA0)
if _0x2FB7._destroyed or not _0x2FB7._gui then return nil end
_0x9EA0 = type(_0x9EA0) ==string.char(116,97,98,108,101)and _0x9EA0 or {}
local _0x36F5 = tostring(_0x9EA0.title or _0x2FB7._title orstring.char(86,101,110,121,120,32,72,117,98))
local _0xAF12 = tostring(_0x9EA0.subtitle or (string.char(70,97,115,116,66,111,111,116,32).. tostring(_0xE6BA.Version)))
local _0x06C2 = tonumber(_0x9EA0.duration) or 1.4
local _0xF759 = type(_0x9EA0.steps) ==string.char(116,97,98,108,101)and _0x9EA0.steps or {string.char(73,110,105,116,105,97,108,105,122,105,110,103,32,85,73,32,101,110,103,105,110,101,46,46,46),string.char(76,111,97,100,105,110,103,32,116,104,101,109,101,115,32,38,32,105,99,111,110,115,46,46,46),string.char(80,114,101,112,97,114,105,110,103,32,99,111,109,112,111,110,101,110,116,115,46,46,46),string.char(82,101,97,100,121,33),
}
local _0x6AD5 = _0x4A9B(string.char(70,114,97,109,101), _0x2FB7._gui, {
Name =string.char(86,101,110,121,120,76,111,97,100,105,110,103,83,99,114,101,101,110),
BackgroundColor3 = Color3.fromRGB(0, 0, 0),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.new(1, 0, 1, 0),
ZIndex = 90,
})
local _0xF051 = _0x4A9B(string.char(70,114,97,109,101), _0x6AD5, {
Name =string.char(76,111,97,100,105,110,103,67,97,114,100),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
Size = UDim2.new(0, 290, 0, 118),
BackgroundColor3 = _0x2FB7.Theme.DarkContrast,
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = 91,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0xF051, { CornerRadius = UDim.new(0, 10) })
local _0x382B = _0x8303(_0xF051, 1, _0xED25.Hairline)
local _0xB25E = _0x4A9B(string.char(85,73,83,99,97,108,101), _0xF051, { Scale = 0.94 })
local _0x55A2 = _0xDBC3(_0xF051, _0x36F5, 18, Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, Enum.TextXAlignment.Left)
_0x55A2.Position = UDim2.new(0, 22, 0, 20)
_0x55A2.Size = UDim2.new(1, -78, 0, 22)
_0x55A2.TextTransparency = 1
_0x55A2.ZIndex = 92
local _0xB6FB = _0xDBC3(_0xF051,string.char(48,37), 12, Color3.fromRGB(255, 255, 255), Enum.Font.GothamSemibold, Enum.TextXAlignment.Right)
_0xB6FB.Position = UDim2.new(1, -64, 0, 22)
_0xB6FB.Size = UDim2.new(0, 42, 0, 18)
_0xB6FB.TextTransparency = 1
_0xB6FB.ZIndex = 92
local _0x11DC = _0xDBC3(_0xF051, _0xAF12, 11, Color3.fromRGB(175, 175, 182), Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0x11DC.Position = UDim2.new(0, 22, 0, 42)
_0x11DC.Size = UDim2.new(1, -44, 0, 16)
_0x11DC.TextTransparency = 1
_0x11DC.ZIndex = 92
local _0x1097 = _0x4A9B(string.char(70,114,97,109,101), _0xF051, {
Name =string.char(66,97,114,66,103),
Position = UDim2.new(0, 22, 0, 72),
Size = UDim2.new(1, -44, 0, 4),
BackgroundColor3 = Color3.fromRGB(48, 48, 54),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ClipsDescendants = true,
ZIndex = 92,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x1097, { CornerRadius = UDim.new(1, 0) })
local _0xFE9C = _0x4A9B(string.char(70,114,97,109,101), _0x1097, {
Name =string.char(66,97,114,70,105,108,108),
Size = UDim2.new(0, 0, 1, 0),
BackgroundColor3 = Color3.fromRGB(255, 255, 255),
BorderSizePixel = 0,
ZIndex = 93,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0xFE9C, { CornerRadius = UDim.new(1, 0) })
local _0x5CF6 = _0xDBC3(_0xF051, _0xF759[1] orstring.char(76,111,97,100,105,110,103,46,46,46), 10, Color3.fromRGB(155, 155, 162), Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0x5CF6.Position = UDim2.new(0, 22, 0, 84)
_0x5CF6.Size = UDim2.new(1, -44, 0, 14)
_0x5CF6.TextTransparency = 1
_0x5CF6.ZIndex = 92_0x405B(_0x6AD5, 0.25, { BackgroundTransparency = 0.5 }, nil, nil, _0x2FB7)
_0x405B(_0xF051, 0.28, { BackgroundTransparency = 0.04 }, nil, nil, _0x2FB7)
_0x405B(_0x382B, 0.28, { Transparency = 0.9 }, nil, nil, _0x2FB7)
_0x405B(_0xB25E, 0.3, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out, _0x2FB7)
local _0xBD4D = _0x2FB7
_0x405B(_0x55A2, 0.28, { TextTransparency = 0 }, nil, nil, _0xBD4D)
_0x405B(_0x11DC, 0.28, { TextTransparency = 0.3 }, nil, nil, _0xBD4D)
_0x405B(_0x1097, 0.28, { BackgroundTransparency = 0 }, nil, nil, _0xBD4D)
_0x405B(_0x5CF6, 0.28, { TextTransparency = 0.2 }, nil, nil, _0xBD4D)
_0x405B(_0xB6FB, 0.28, { TextTransparency = 0.2 }, nil, nil, _0xBD4D)
local _0x1D71 = false
local _0x46D1 = {}
function _0x46D1:Update(percent, _0xF999)
if _0x1D71 or not _0x6AD5.Parent then return end
local _0x5A54 = math.clamp(tonumber(percent) or 0, 0, 1)
_0x405B(_0xFE9C, 0.22, { Size = UDim2.new(_0x5A54, 0, 1, 0) }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, _0xBD4D)
_0xB6FB.Text = tostring(math.floor(_0x5A54 * 100 + 0.5)) ..string.char(37)if _0xF999 ~= nil then _0x5CF6.Text = tostring(_0xF999) end
end
function _0x46D1:Close()
if _0x1D71 then return end
_0x1D71 = true
_0x405B(_0xB25E, 0.24, { Scale = 0.94 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, _0xBD4D)
_0x405B(_0xF051, 0.22, { BackgroundTransparency = 1 }, nil, nil, _0xBD4D)
_0x405B(_0x382B, 0.22, { Transparency = 1 }, nil, nil, _0xBD4D)
_0x405B(_0x55A2, 0.2, { TextTransparency = 1 }, nil, nil, _0xBD4D)
_0x405B(_0x11DC, 0.2, { TextTransparency = 1 }, nil, nil, _0xBD4D)
_0x405B(_0x1097, 0.2, { BackgroundTransparency = 1 }, nil, nil, _0xBD4D)
_0x405B(_0xFE9C, 0.2, { BackgroundTransparency = 1 }, nil, nil, _0xBD4D)
_0x405B(_0x5CF6, 0.2, { TextTransparency = 1 }, nil, nil, _0xBD4D)
_0x405B(_0xB6FB, 0.2, { TextTransparency = 1 }, nil, nil, _0xBD4D)
_0x405B(_0x6AD5, 0.28, { BackgroundTransparency = 1 }, nil, nil, _0xBD4D)
if _0xBD4D._main and not _0xBD4D._destroyed and not _0xBD4D._collapsed then
_0xBD4D._main.Visible = true
end
task.delay(0.3, function()
if _0x6AD5 and _0x6AD5.Parent then _0x6AD5:Destroy() end
end)
if type(_0x9EA0.onComplete) ==string.char(102,117,110,99,116,105,111,110)then _0xE4C3(_0x9EA0.onComplete) end
end
if _0x9EA0.autoClose ~= false then
task.spawn(function()
local _0xA21F = math.max(1, #_0xF759)
local _0x2BD0 = math.max(0.12, _0x06C2 / _0xA21F)
for i, _0x96F9 in ipairs(_0xF759) do
if _0x1D71 or _0x2FB7._destroyed then return end
_0x46D1:Update(i / _0xA21F, _0x96F9)
task.wait(_0x2BD0)
end
task.wait(0.15)
_0x46D1:Close()
end)
end
return _0x46D1
end_0x84DE.AddPage = _0x84DE.addPagefunction _0x84DE:addHomeTab(_0x9EA0)
_0x9EA0 = type(_0x9EA0) ==string.char(116,97,98,108,101)and _0x9EA0 or {}
local _0x42D7 = tostring(_0x9EA0.title orstring.char(72,111,109,101))
local _0xBA6B = _0x2FB7:addPage({ _0x42D7 = _0x42D7, icon = nil })
_0xBA6B._isHomeTab = true
local _0x6710 = _0x55FD.LocalPlayer
local _0x69A6 = _0x6710 and _0x6710.DisplayName orstring.char(80,108,97,121,101,114)local _0x300B = _0x6710 and _0x6710.Name orstring.char(85,110,107,110,111,119,110)local _0xFB33 = _0x6710 and _0x6710.UserId or 1
local _0xD926 = _0x4A9B(string.char(70,114,97,109,101), _0xBA6B.container, {
Name =string.char(72,111,109,101,68,97,115,104,98,111,97,114,100),
BackgroundTransparency = 1,
Size = UDim2.new(1, -10, 0, 340),
LayoutOrder = 1,
ZIndex = 2,
})local _0x6004 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0xD926, {
Name =string.char(71,114,101,101,116,105,110,103,67,97,114,100),
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 68),
Image = _0x8A23,
ImageColor3 = _0x2FB7.Theme.DarkContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0xCFB2,
ZIndex = 2,
})
_0x2FB7:_bindTheme(_0x6004,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0x54DB = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x6004, {
Name =string.char(65,118,97,116,97,114),
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 12, 0.5, 0),
Size = UDim2.new(0, 44, 0, 44),
BackgroundColor3 = _0x2FB7.Theme.LightContrast,
BorderSizePixel = 0,
Image =string.char(114,98,120,116,104,117,109,98,58,47,47,116,121,112,101,61,65,118,97,116,97,114,72,101,97,100,83,104,111,116,38,105,100,61).. tostring(_0xFB33) ..string.char(38,119,61,49,48,48,38,104,61,49,48,48),
ZIndex = 3,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x54DB, { CornerRadius = UDim.new(0, 8) })
_0x2FB7:_bindTheme(_0x54DB,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
local _0xABF9 = _0xDBC3(_0x6004,string.char(72,101,108,108,111,44,32).. _0x69A6, 16, _0x2FB7.Theme.TextColor, Enum.Font.GothamBold, Enum.TextXAlignment.Left)
_0xABF9.Position = UDim2.new(0, 68, 0, 14)
_0xABF9.Size = UDim2.new(1, -80, 0, 22)
_0xABF9.ZIndex = 3
_0x2FB7:_bindTheme(_0xABF9,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xDD84 = _0xDBC3(_0x6004, _0x300B ..string.char(32,32,226,128,162,32,32).. tostring(_0x9EA0.subtitle or _0x2FB7._title orstring.char(86,101,110,121,120,32,72,117,98)), 11, _0x2FB7.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0xDD84.TextTransparency = 0.25
_0xDD84.Position = UDim2.new(0, 68, 0, 36)
_0xDD84.Size = UDim2.new(1, -80, 0, 16)
_0xDD84.ZIndex = 3
_0x2FB7:_bindTheme(_0xDD84,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))local function _0xE6B1(name, pos, _0x7E46, cardTitle, cardDesc)
local _0xF051 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0xD926, {
Name = name,
BackgroundTransparency = 1,
Position = pos,
Size = _0x7E46,
Image = _0x8A23,
ImageColor3 = _0x2FB7.Theme.DarkContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0xCFB2,
ZIndex = 2,
})
_0x2FB7:_bindTheme(_0xF051,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0x5604 = _0xDBC3(_0xF051, cardTitle, 13, _0x2FB7.Theme.TextColor, Enum.Font.GothamBold, Enum.TextXAlignment.Left)
_0x5604.Position = UDim2.new(0, 12, 0, 10)
_0x5604.Size = UDim2.new(1, -24, 0, 18)
_0x5604.ZIndex = 3
_0x2FB7:_bindTheme(_0x5604,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
if cardDesc then
local _0x1E21 = _0xDBC3(_0xF051, cardDesc, 10, _0x2FB7.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0x1E21.TextTransparency = 0.35
_0x1E21.TextWrapped = true
_0x1E21.TextYAlignment = Enum.TextYAlignment.Top
_0x1E21.Position = UDim2.new(0, 12, 0, 30)
_0x1E21.Size = UDim2.new(1, -24, 0, 44)
_0x1E21.ZIndex = 3
_0x2FB7:_bindTheme(_0x1E21,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
end
return _0xF051
end
local function _0x8ED0(parent, labelText, valueText, pos, _0x7E46, onClick)
local _0x4E2E = _0x4A9B(onClick andstring.char(84,101,120,116,66,117,116,116,111,110)orstring.char(70,114,97,109,101), parent, {
BackgroundColor3 = _0x2FB7.Theme.LightContrast,
BackgroundTransparency = 0.35,
BorderSizePixel = 0,
Position = pos,
Size = _0x7E46,
ZIndex = 3,
})
if onClick then
_0x4E2E.AutoButtonColor = false
_0x4E2E.Text =""_0x2FB7:_connect(_0x4E2E.MouseButton1Click, onClick)
end
_0x4E2E.ClipsDescendants = true
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x4E2E, { CornerRadius = UDim.new(0, 5) })
_0x2FB7:_bindTheme(_0x4E2E,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
local _0xE6DE = _0xDBC3(_0x4E2E, labelText, 10, _0x2FB7.Theme.TextColor, Enum.Font.GothamSemibold, Enum.TextXAlignment.Left)
_0xE6DE.Position = UDim2.new(0, 8, 0, 6)
_0xE6DE.Size = UDim2.new(1, -16, 0, 13)
_0xE6DE.TextTruncate = Enum.TextTruncate.AtEnd
_0xE6DE.ZIndex = 4
_0x2FB7:_bindTheme(_0xE6DE,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xD801 = _0xDBC3(_0x4E2E, valueText, 10, _0x2FB7.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0xD801.TextTransparency = 0.25
_0xD801.Position = UDim2.new(0, 8, 0, 20)
_0xD801.Size = UDim2.new(1, -16, 0, 13)
_0xD801.TextTruncate = Enum.TextTruncate.AtEnd
_0xD801.ZIndex = 4
_0x2FB7:_bindTheme(_0xD801,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
return _0x4E2E, _0xD801
endlocal _0x252C = _0xE6B1(string.char(83,101,114,118,101,114,67,97,114,100), UDim2.new(0, 0, 0, 78), UDim2.new(0.5, -5, 0, 192),string.char(83,101,114,118,101,114),string.char(73,110,102,111,114,109,97,116,105,111,110,32,111,110,32,116,104,101,32,115,101,115,115,105,111,110,32,121,111,117,39,114,101,32,99,117,114,114,101,110,116,108,121,32,105,110,46))
local _0xEDF8, _0xDC81 = _0x8ED0(_0x252C,string.char(80,108,97,121,101,114,115), tostring(#_0x55FD:GetPlayers()) ..string.char(32,112,108,97,121,105,110,103),
UDim2.new(0, 10, 0, 62), UDim2.new(0.5, -13, 0, 38))
local _0xEDF8, _0xF8B6 = _0x8ED0(_0x252C,string.char(77,97,120,32,80,108,97,121,101,114,115), tostring(_0x55FD.MaxPlayers or 0) ..string.char(32,115,108,111,116,115),
UDim2.new(0.5, 3, 0, 62), UDim2.new(0.5, -13, 0, 38))
local _0xEDF8, _0xD1F3 = _0x8ED0(_0x252C,string.char(76,97,116,101,110,99,121),string.char(45,45,32,109,115),
UDim2.new(0, 10, 0, 105), UDim2.new(0.5, -13, 0, 38))
local _0xEDF8, _0x05CE = _0x8ED0(_0x252C,string.char(85,112,116,105,109,101),string.char(48,109,32,48,115),
UDim2.new(0.5, 3, 0, 105), UDim2.new(0.5, -13, 0, 38))
_0x8ED0(_0x252C,string.char(74,111,98,73,100),string.char(84,97,112,32,116,111,32,99,111,112,121),
UDim2.new(0, 10, 0, 148), UDim2.new(0.5, -13, 0, 36), function()
if type(setclipboard) ==string.char(102,117,110,99,116,105,111,110)then
pcall(setclipboard, tostring(game.JobId or""))
_0x2FB7:Toast({ _0x42D7 =string.char(67,111,112,105,101,100,32,74,111,98,73,100), _0x8170 = tostring(game.JobId or""), _0x06C2 = 2 })
else
_0x2FB7:Toast({ _0x42D7 =string.char(67,108,105,112,98,111,97,114,100,32,85,110,97,118,97,105,108,97,98,108,101), _0x8170 = tostring(game.JobId or""), _0x06C2 = 2.5 })
end
end)
_0x8ED0(_0x252C,string.char(80,108,97,99,101,73,100), tostring(game.PlaceId or 0),
UDim2.new(0.5, 3, 0, 148), UDim2.new(0.5, -13, 0, 36), function()
if type(setclipboard) ==string.char(102,117,110,99,116,105,111,110)then
pcall(setclipboard, tostring(game.PlaceId or 0))
_0x2FB7:Toast({ _0x42D7 =string.char(67,111,112,105,101,100,32,80,108,97,99,101,73,100), _0x8170 = tostring(game.PlaceId or 0), _0x06C2 = 2 })
else
_0x2FB7:Toast({ _0x42D7 =string.char(80,108,97,99,101,73,100), _0x8170 = tostring(game.PlaceId or 0), _0x06C2 = 2.5 })
end
end)local _0xE3BD = type(_0x9EA0.banner) ==string.char(116,97,98,108,101)and _0x9EA0.banner or {}
local _0x078B = tostring(_0xE3BD.title or _0x9EA0.discordTitle orstring.char(68,105,115,99,111,114,100))
local _0xE492 = tostring(_0xE3BD.subtitle or (_0x9EA0.discord andstring.char(84,97,112,32,116,111,32,99,111,112,121,32,105,110,118,105,116,101,32,108,105,110,107,46)orstring.char(84,97,112,32,116,111,32,99,111,112,121,32,104,117,98,32,105,110,102,111,46)))
local _0x2A0D = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0xD926, {
Name =string.char(65,99,116,105,111,110,66,97,110,110,101,114),
Position = UDim2.new(0, 0, 0, 278),
Size = UDim2.new(0.5, -5, 0, 56),
BackgroundColor3 = _0xE3BD.color or _0xED25.BannerBlue,
BackgroundTransparency = 0.2,
BorderSizePixel = 0,
AutoButtonColor = false,
Text ="",
ZIndex = 2,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x2A0D, { CornerRadius = UDim.new(0, 6) })
local _0x4278 = _0xDBC3(_0x2A0D, _0x078B, 15, Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, Enum.TextXAlignment.Left)
_0x4278.Position = UDim2.new(0, 14, 0, 10)
_0x4278.Size = UDim2.new(1, -28, 0, 20)
_0x4278.ZIndex = 3
local _0xB75C = _0xDBC3(_0x2A0D, _0xE492, 11, Color3.fromRGB(240, 242, 255), Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0xB75C.TextTransparency = 0.15
_0xB75C.Position = UDim2.new(0, 14, 0, 32)
_0xB75C.Size = UDim2.new(1, -28, 0, 16)
_0xB75C.ZIndex = 3
_0x2FB7:_connect(_0x2A0D.MouseButton1Click, function()
if type(_0xE3BD.callback) ==string.char(102,117,110,99,116,105,111,110)then
_0xE4C3(_0xE3BD.callback)
elseif _0x9EA0.discord then
if type(setclipboard) ==string.char(102,117,110,99,116,105,111,110)then
pcall(setclipboard, tostring(_0x9EA0.discord))
_0x2FB7:Toast({ _0x42D7 = _0x078B, _0x8170 =string.char(67,111,112,105,101,100,32,105,110,118,105,116,101,32,108,105,110,107,33), _0x06C2 = 2 })
else
_0x2FB7:Toast({ _0x42D7 = _0x078B, _0x8170 = tostring(_0x9EA0.discord), _0x06C2 = 3 })
end
else
_0x2FB7:Toast({ _0x42D7 = _0x2FB7._title orstring.char(86,101,110,121,120,32,72,117,98), _0x8170 =string.char(86,101,114,115,105,111,110,32).. tostring(_0xE6BA.Version), _0x06C2 = 2 })
end
end)local _0xD9DC =string.char(85,110,107,110,111,119,110,32,69,120,101,99,117,116,111,114)if type(identifyexecutor) ==string.char(102,117,110,99,116,105,111,110)then
local _0x06CB, _0xD51E = pcall(identifyexecutor)
if _0x06CB and _0xD51E then _0xD9DC = tostring(_0xD51E) end
end
local _0x5F51 = _0xE6B1(string.char(69,120,101,99,117,116,111,114,67,97,114,100), UDim2.new(0.5, 5, 0, 78), UDim2.new(0.5, -5, 0, 86),
tostring(_0x9EA0.executorTitle or _0xD9DC),
tostring(_0x9EA0.executorDesc or (string.char(82,117,110,110,105,110,103,32,86,101,110,121,120,32,70,97,115,116,66,111,111,116,32).. tostring(_0xE6BA.Version) ..string.char(32,119,105,116,104,32,118,105,114,116,117,97,108,105,122,101,100,32,114,101,110,100,101,114,105,110,103,32,38,32,67,108,97,115,115,105,99,32,86,101,110,121,120,32,116,104,101,109,101,46))))local _0x1269 = _0xE6B1(string.char(70,114,105,101,110,100,115,67,97,114,100), UDim2.new(0.5, 5, 0, 174), UDim2.new(0.5, -5, 0, 152),string.char(70,114,105,101,110,100,115),string.char(79,118,101,114,118,105,101,119,32,111,102,32,102,114,105,101,110,100,115,32,105,110,32,116,104,105,115,32,115,101,114,118,101,114,32,97,110,100,32,111,110,108,105,110,101,46))
local _0xEDF8, _0x2EF4 = _0x8ED0(_0x1269,string.char(73,110,32,83,101,114,118,101,114),string.char(48,32,102,114,105,101,110,100,115), UDim2.new(0, 10, 0, 58), UDim2.new(0.5, -13, 0, 38))
local _0xEDF8, _0x218E = _0x8ED0(_0x1269,string.char(79,110,108,105,110,101),string.char(45,45), UDim2.new(0.5, 3, 0, 58), UDim2.new(0.5, -13, 0, 38))
local _0xEDF8, _0xD9A1 = _0x8ED0(_0x1269,string.char(79,102,102,108,105,110,101),string.char(45,45), UDim2.new(0, 10, 0, 102), UDim2.new(0.5, -13, 0, 38))
local _0xEDF8, _0x7F16 = _0x8ED0(_0x1269,string.char(65,108,108),string.char(45,45), UDim2.new(0.5, 3, 0, 102), UDim2.new(0.5, -13, 0, 38))local _0x1DB3 = os.clock()
task.spawn(function()
while not _0x2FB7._destroyed and _0xD926.Parent do
_0xDC81.Text = tostring(#_0x55FD:GetPlayers()) ..string.char(32,112,108,97,121,105,110,103)local _0x843D = math.floor(os.clock() - _0x1DB3)
_0x05CE.Text = string.format(string.char(37,100,109,32,37,100,115), math.floor(_0x843D / 60), _0x843D % 60)
pcall(function()
local _0x08A4 = game:GetService(string.char(83,116,97,116,115))
local _0xF25B = _0x08A4 and _0x08A4.Network and _0x08A4.Network.ServerStatsItem
if _0xF25B and _0xF25B[string.char(68,97,116,97,32,80,105,110,103)] then
_0xD1F3.Text = tostring(math.floor(_0xF25B[string.char(68,97,116,97,32,80,105,110,103)]:GetValue() + 0.5)) ..string.char(32,109,115)end
end)
if _0x6710 then
local _0xC8E8 = 0
for _0xEDF8, _0xC99F in ipairs(_0x55FD:GetPlayers()) do
if _0xC99F ~= _0x6710 then
local _0x7512, _0x5267 = pcall(function() return _0x6710:IsFriendsWith(_0xC99F.UserId) end)
if _0x7512 and _0x5267 then _0xC8E8 += 1 end
end
end
_0x2EF4.Text = tostring(_0xC8E8) ..string.char(32,102,114,105,101,110,100,115)end
task.wait(2.5)
end
end)task.spawn(function()
if not _0x6710 or not _0x6710.GetFriendsOnline then return end
local _0xDBFD, _0x1E11 = pcall(function() return _0x6710:GetFriendsOnline(50) end)
local _0x35EE, _0xCA83 = pcall(function() return _0x55FD:GetFriendsAsync(_0xFB33) end)
if not _0x2FB7._destroyed and _0x218E.Parent then
local _0xA44B = (_0xDBFD and type(_0x1E11) ==string.char(116,97,98,108,101)) and #_0x1E11 or nil
local _0xC9D6 = nil
if _0x35EE and _0xCA83 then
local _0xA21F = 0
while true do
local _0xBEF7, _0x64F1 = pcall(function() return _0xCA83:GetCurrentPage() end)
if _0xBEF7 and type(_0x64F1) ==string.char(116,97,98,108,101)then _0xA21F += #_0x64F1 end
if _0xCA83.IsFinished then break end
local _0xE10E = pcall(function() _0xCA83:AdvanceToNextPageAsync() end)
if not _0xE10E then break end
if _0xA21F > 500 then break end
end
_0xC9D6 = _0xA21F
end
if _0xA44B ~= nil then _0x218E.Text = tostring(_0xA44B) ..string.char(32,102,114,105,101,110,100,115)end
if _0xC9D6 ~= nil then
_0x7F16.Text = tostring(_0xC9D6) ..string.char(32,102,114,105,101,110,100,115)if _0xA44B ~= nil then
_0xD9A1.Text = tostring(math.max(0, _0xC9D6 - _0xA44B)) ..string.char(32,102,114,105,101,110,100,115)end
end
end
end)
return _0xBA6B
end
_0x84DE.CreateHomeTab = _0x84DE.addHomeTab
_0x84DE.SetAssets = _0x84DE.setAssets
_0x22B5.AddSection = _0x22B5.addSection
_0x988C.AddLabel = _0x988C.addLabel
_0x988C.AddParagraph = _0x988C.addParagraph
_0x988C.AddSeparator = _0x988C.addSeparator
_0x988C.AddButton = _0x988C.addButton
_0x988C.AddToggle = _0x988C.addToggle
_0x988C.AddMobileSupportToggle = _0x988C.addMobileSupportToggle
_0x988C.AddTextbox = _0x988C.addTextbox
_0x988C.AddKeybind = _0x988C.addKeybind
_0x988C.AddSlider = _0x988C.addSlider
_0x988C.AddAnimatedSlider = _0x988C.addAnimatedSlider
_0x988C.AddDropdown = _0x988C.addDropdown
_0x988C.AddSearchDropdown = _0x988C.addSearchDropdown
_0x988C.AddMultiDropdown = _0x988C.addMultiDropdown
_0x988C.AddRadioGroup = _0x988C.addRadioGroup
_0x988C.AddNumberInput = _0x988C.addNumberInput
_0x988C.AddStat = _0x988C.addStat
_0x988C.AddBadge = _0x988C.addBadge
_0x988C.AddPlayerPicker = _0x988C.addPlayerPicker
_0x988C.AddHoldButton = _0x988C.addHoldButton
_0x988C.UpdateButton = _0x988C.updateButton
_0x988C.UpdateToggle = _0x988C.updateToggle
_0x988C.UpdateTextbox = _0x988C.updateTextbox
_0x988C.UpdateKeybind = _0x988C.updateKeybind
_0x988C.UpdateColorPicker = _0x988C.updateColorPicker
_0x988C.UpdateSlider = _0x988C.updateSlider
_0x988C.UpdateDropdown = _0x988C.updateDropdown
_0xE6BA.API = {string.char(110,101,119),string.char(97,100,100,80,97,103,101),string.char(83,101,108,101,99,116,80,97,103,101),string.char(97,100,100,83,101,99,116,105,111,110),string.char(97,100,100,76,97,98,101,108),string.char(97,100,100,80,97,114,97,103,114,97,112,104),string.char(97,100,100,83,101,112,97,114,97,116,111,114),string.char(97,100,100,66,117,116,116,111,110),string.char(97,100,100,84,111,103,103,108,101),string.char(97,100,100,77,111,98,105,108,101,83,117,112,112,111,114,116,84,111,103,103,108,101),string.char(97,100,100,84,101,120,116,98,111,120),string.char(97,100,100,75,101,121,98,105,110,100),string.char(97,100,100,67,111,108,111,114,80,105,99,107,101,114),string.char(97,100,100,83,108,105,100,101,114),string.char(97,100,100,65,110,105,109,97,116,101,100,83,108,105,100,101,114),string.char(97,100,100,68,114,111,112,100,111,119,110),string.char(97,100,100,83,101,97,114,99,104,68,114,111,112,100,111,119,110),string.char(97,100,100,77,117,108,116,105,68,114,111,112,100,111,119,110),string.char(97,100,100,80,114,111,103,114,101,115,115,66,97,114),string.char(115,101,116,84,104,101,109,101),string.char(114,101,115,101,116,84,104,101,109,101),string.char(115,101,116,65,115,115,101,116,115),string.char(69,110,97,98,108,101,77,111,98,105,108,101,83,117,112,112,111,114,116),string.char(116,111,103,103,108,101),string.char(78,111,116,105,102,121),string.char(67,111,110,102,105,114,109),string.char(69,120,112,111,114,116,67,111,110,102,105,103),string.char(73,109,112,111,114,116,67,111,110,102,105,103),string.char(83,97,118,101,67,111,110,102,105,103),string.char(76,111,97,100,67,111,110,102,105,103),string.char(68,101,115,116,114,111,121),string.char(114,101,111,114,100,101,114,80,97,103,101,66,117,116,116,111,110,115),string.char(115,101,116,79,114,100,101,114,80,111,115),string.char(103,101,116,77,111,100,117,108,101),string.char(117,112,100,97,116,101,66,117,116,116,111,110),string.char(117,112,100,97,116,101,84,111,103,103,108,101),string.char(117,112,100,97,116,101,84,101,120,116,98,111,120),string.char(117,112,100,97,116,101,75,101,121,98,105,110,100),string.char(117,112,100,97,116,101,67,111,108,111,114,80,105,99,107,101,114),string.char(117,112,100,97,116,101,83,108,105,100,101,114),string.char(117,112,100,97,116,101,68,114,111,112,100,111,119,110),
}
_0x84DE.addPageClassic = _0x84DE.addPage
_0x22B5.addSectionClassic = _0x22B5.addSection
end
end)()
if type(_0x2BDF) ==string.char(102,117,110,99,116,105,111,110)then _0x2BDF(_0xE6BA, _0xE6BA._ctx) end
enddo
local _0x2BB8 = (function()return function(_0xE6BA, ctx)
ctx = ctx or _0xE6BA._ctx
local _0x55FD = ctx.Players
local _0x5BAE = ctx.UserInputService
local _0xED25 = ctx.SEMANTIC
local _0x8303 = ctx.applyHairlineStroke
local _0x405B = ctx.tween
local _0xE4C3 = ctx.safeCall
local _0x4A9B = ctx.create
local _0x8A23 = ctx.VENYX_MODULE_IMAGE
local _0xCFB2 = ctx.VENYX_MODULE_SLICE
local _0x3BF7 = ctx.normalizeTitle
local _0xDBC3 = ctx.makeText
_0xE6BA._installVirtual = function(_0x050E, _0x560B, _0xCF1B, _0x6DB1, _0x42D7, _0x9EA0)
if _0x050E._isVirtualized then return end
_0x9EA0 = _0x9EA0 or {}
_0x050E._isVirtualized = true
_0x050E._vItems = {}
_0x050E._vTotalHeight = 0
_0x050E._vGap = tonumber(_0x9EA0.padding) or 4
local _0x9C3B = tonumber(_0x9EA0.viewportHeight or _0x9EA0.height)
_0x050E._vExplicitHeight = _0x9C3B ~= nil
_0x050E._vMaxViewportHeight = math.max(120, _0x9C3B or 280)
_0x050E._vViewportHeight = _0x9C3B and math.max(120, _0x9C3B) or 32
_0x050E._vActive = {}_0x050E._vParked = {}_0x050E._vParkedOrder = {}
_0x050E._vParkedMax = 40
_0x050E._vActiveCount = 0
_0x050E._vUpdateQueued = false
_0x050E._vCanvasDirty = false
_0x050E._vExpandedIdx = nil
local _0xF6FF = _0x4A9B(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101), _0xCF1B, {
Name =string.char(86,105,114,116,117,97,108,86,105,101,119,112,111,114,116),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.new(1, 0, 0, _0x050E._vViewportHeight),
CanvasSize = UDim2.new(0, 0, 0, 0),
ScrollBarThickness = 3,
ScrollBarImageColor3 = _0x560B.Theme.LightContrast,
ClipsDescendants = true,
LayoutOrder = 1,
ZIndex = 2,
})
_0x560B:_bindTheme(_0xF6FF,string.char(83,99,114,111,108,108,66,97,114,73,109,97,103,101,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
_0x050E._vViewport = _0xF6FF
_0x560B._virtualSections[_0x050E] = true
local function _0x08F5(kind)
local _0x875F = tostring(kind or""):lower()
if _0x875F ==string.char(115,101,112,97,114,97,116,111,114)then return 10
elseif _0x875F ==string.char(108,97,98,101,108)then return 20
elseif _0x875F ==string.char(115,108,105,100,101,114)or _0x875F ==string.char(97,110,105,109,97,116,101,100,115,108,105,100,101,114)or _0x875F ==string.char(114,97,110,103,101,115,108,105,100,101,114)then return 50
elseif _0x875F ==string.char(112,97,114,97,103,114,97,112,104)then return 52
elseif _0x875F ==string.char(112,114,111,103,114,101,115,115,98,97,114)then return 42
elseif _0x875F ==string.char(120,121,112,97,100)then return 120
elseif _0x875F ==string.char(99,111,110,115,111,108,101)then return 120
elseif _0x875F ==string.char(118,105,114,116,117,97,108,108,105,115,116)then return 140
elseif _0x875F ==string.char(114,97,100,105,111,103,114,111,117,112)then return 96
elseif _0x875F ==string.char(112,108,97,121,101,114,112,105,99,107,101,114)then return 64
elseif _0x875F ==string.char(99,111,108,111,114,112,105,99,107,101,114)then return 30
end
return 30
end
local function _0x8FAE(_0x5329, _0x5FCA)
local _0xCF08, _0xAB29, _0x2AA0 = 1, #_0x5329, #_0x5329 + 1
while _0xCF08 <= _0xAB29 do
local _0xB0CC = math.floor((_0xCF08 + _0xAB29) * 0.5)
local _0x1135 = _0x5329[_0xB0CC]
if (_0x1135.yOffset + _0x1135.height) >= _0x5FCA then
_0x2AA0 = _0xB0CC
_0xAB29 = _0xB0CC - 1
else
_0xCF08 = _0xB0CC + 1
end
end
return _0x2AA0
end
local function _0xC6A5(_0x846F)
if not _0x846F then return end
if _0x846F.sizeConn then pcall(function() _0x846F.sizeConn:Disconnect() end); _0x846F.sizeConn = nil end
if _0x846F.dragConn then pcall(function() _0x846F.dragConn:Disconnect() end); _0x846F.dragConn = nil end
if _0x846F.endConn then pcall(function() _0x846F.endConn:Disconnect() end); _0x846F.endConn = nil end
local _0xFBE2 = _0x846F.handle
if _0xFBE2 and not _0xFBE2._destroyed and type(_0xFBE2.Destroy) ==string.char(102,117,110,99,116,105,111,110)then
pcall(_0xFBE2.Destroy, _0xFBE2)
end
if _0x846F.wrapper and _0x846F.wrapper.Parent then
_0x846F.wrapper:Destroy()
end
end
local function _0xBF4F(_0x2248)
local _0x846F = _0x050E._vActive[_0x2248]
if not _0x846F then return end
_0x050E._vActive[_0x2248] = nil
_0x050E._vActiveCount = math.max(0, _0x050E._vActiveCount - 1)
if _0x050E._vExpandedIdx == _0x2248 then _0x050E._vExpandedIdx = nil end
local _0xFBE2 = _0x846F.handle
local _0x1135 = _0x846F.item
if _0xFBE2 and not _0xFBE2._destroyed and type(_0xFBE2.Get) ==string.char(102,117,110,99,116,105,111,110)then
local _0x06CB, _0x9188 = pcall(_0xFBE2.Get, _0xFBE2)
if _0x06CB and _0x9188 ~= nil then
_0x1135.value = _0x9188
if _0x1135.flag then _0x560B._state[_0x1135.flag] = _0x9188 end
end
end
if _0x846F.wrapper and _0x846F.wrapper.Parent then
_0x846F.wrapper.Visible = false
end
_0x050E._vParked[_0x2248] = _0x846F
_0x050E._vParkedOrder[#_0x050E._vParkedOrder + 1] = _0x2248while #_0x050E._vParkedOrder > _0x050E._vParkedMax do
local _0x7A74 = table.remove(_0x050E._vParkedOrder, 1)
local _0xD3F5 = _0x050E._vParked[_0x7A74]
if _0xD3F5 then
_0x050E._vParked[_0x7A74] = nil
_0xC6A5(_0xD3F5)
end
end
end
local function _0xADF5(_0x2248)
local _0x846F = _0x050E._vActive[_0x2248]
if _0x846F then
_0x050E._vActive[_0x2248] = nil
_0x050E._vActiveCount = math.max(0, _0x050E._vActiveCount - 1)
if _0x050E._vExpandedIdx == _0x2248 then _0x050E._vExpandedIdx = nil end
_0xC6A5(_0x846F)
end
local _0xA5AA = _0x050E._vParked[_0x2248]
if _0xA5AA then
_0x050E._vParked[_0x2248] = nil
_0xC6A5(_0xA5AA)
end
end
local function _0x74D0(_0x2248, _0x1135)local _0x1D8E = _0x050E._vParked[_0x2248]
if _0x1D8E and _0x1D8E.wrapper and _0x1D8E.wrapper.Parent and _0x1D8E.handle and not _0x1D8E.handle._destroyed then
_0x050E._vParked[_0x2248] = nil
_0x1D8E.wrapper.Position = UDim2.new(0, 0, 0, _0x1135.yOffset)
_0x1D8E.wrapper.Visible = true
if _0x1135.value ~= nil and type(_0x1D8E.handle.Set) ==string.char(102,117,110,99,116,105,111,110)then
pcall(_0x1D8E.handle.Set, _0x1D8E.handle, _0x1135.value, true)
end
_0x050E._vActive[_0x2248] = _0x1D8E
_0x050E._vActiveCount += 1
return _0x1D8E
end
local _0x96C3 = ctx and ctx.Section
local _0x5FEB = _0x96C3 and _0x96C3[_0x1135.methodName]
if type(_0x5FEB) ~=string.char(102,117,110,99,116,105,111,110)then return nil end
local _0xF263 = _0x4A9B(string.char(70,114,97,109,101), _0xF6FF, {
Name =string.char(86,82,101,97,108,95).. tostring(_0x2248),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(0, 0, 0, _0x1135.yOffset),
Size = UDim2.new(1, -6, 0, _0x1135.height),
ClipsDescendants = false,
ZIndex = 3,
})local _0x1101 = setmetatable({
_0xD926 = _0xF263,
_handles = {},
modules = {},
_0xBA6B = _0x050E.page,
_0x42D7 = _0x050E.title,
_isVirtualized = false,
_autoVirtualAllowed = false,
}, { __index = _0x96C3 })
local _0x4317 = {}
for a = 1, _0x1135.argCount do _0x4317[a] = _0x1135.args[a] end
if type(_0x4317[1]) ==string.char(116,97,98,108,101)then
local _0x0BBA = table.clone(_0x4317[1])
if _0x1135.value ~= nil then
local _0x904F = tostring(_0x1135.kind):lower()
if _0x904F ==string.char(116,111,103,103,108,101)then
_0x0BBA.default = _0x1135.value == true
_0x0BBA.toggled = _0x1135.value == true
elseif _0x904F ==string.char(115,108,105,100,101,114)or _0x904F ==string.char(97,110,105,109,97,116,101,100,115,108,105,100,101,114)or _0x904F ==string.char(110,117,109,98,101,114,105,110,112,117,116)or _0x904F ==string.char(115,116,101,112,112,101,114)or _0x904F ==string.char(112,114,111,103,114,101,115,115,98,97,114)then
_0x0BBA.default = _0x1135.value
_0x0BBA.value = _0x1135.value
elseif _0x904F ==string.char(107,101,121,98,105,110,100)then
_0x0BBA.key = _0x1135.value
_0x0BBA.default = _0x1135.value
else
_0x0BBA.default = _0x1135.value
end
end
local _0x03CA = _0x0BBA.callback
_0x0BBA.callback = function(...)
local _0x051C = ...
if _0x051C ~= nil then
_0x1135.value = _0x051C
if _0x1135.flag and _0x560B._onControlUserChanged then
_0x560B:_onControlUserChanged(_0x1135.flag, _0x051C)
end
end
if type(_0x03CA) ==string.char(102,117,110,99,116,105,111,110)then
return _0x03CA(...)
end
end
_0x4317[1] = _0x0BBA
end
local _0x06CB, _0xDB66 = pcall(_0x5FEB, _0x1101, table.unpack(_0x4317, 1, _0x1135.argCount))
if not _0x06CB or not _0xDB66 then
_0xF263:Destroy()
if not _0x06CB then warn(string.char(91,86,101,110,121,120,32,86,105,114,116,117,97,108,93,32,70,97,105,108,101,100,32,116,111,32,109,111,117,110,116,32).. tostring(_0x1135.methodName) ..string.char(58,32).. tostring(_0xDB66)) end
return nil
endlocal _0xCE60
local _0xFD2B = _0xDB66.Instance
if _0xFD2B and _0xFD2B:IsA(string.char(71,117,105,79,98,106,101,99,116)) then
if type(_0x4317[1]) ~=string.char(116,97,98,108,101)and type(_0xDB66._callback) ==string.char(102,117,110,99,116,105,111,110)then
local _0x03CA = _0xDB66._callback
_0xDB66._callback = function(...)
local _0x051C = ...
if _0x051C ~= nil then
_0x1135.value = _0x051C
if _0x1135.flag and _0x560B._onControlUserChanged then
_0x560B:_onControlUserChanged(_0x1135.flag, _0x051C)
end
end
return _0x03CA(...)
end
end
_0xCE60 = _0xFD2B:GetPropertyChangedSignal(string.char(83,105,122,101)):Connect(function()
local _0x45AD = _0xFD2B.Size.Y.Offset
local _0x4C4B = _0x45AD > (_0x1135.height + 6)
_0xF263.ZIndex = _0x4C4B and 30 or 3
if _0x4C4B then
_0x050E._vExpandedIdx = _0x2248
elseif _0x050E._vExpandedIdx == _0x2248 then
_0x050E._vExpandedIdx = nil
end
end)
end
if _0x1135.flag and _0x1135._handle then
_0x560B._controls[_0x1135.flag] = _0x1135._handle
end
local _0xD5BA, _0xD667
local _0x6F85 = tostring(_0x1135.kind or""):lower()
if _0xFD2B and _0xFD2B:IsA(string.char(71,117,105,79,98,106,101,99,116)) and (_0x6F85 ==string.char(115,108,105,100,101,114)or _0x6F85 ==string.char(97,110,105,109,97,116,101,100,115,108,105,100,101,114)or _0x6F85 ==string.char(114,97,110,103,101,115,108,105,100,101,114)or _0x6F85 ==string.char(120,121,112,97,100)) then
_0xD5BA = _0xFD2B.InputBegan:Connect(function(inp)
if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then
_0xF6FF.ScrollingEnabled = false
end
end)
_0xD667 = _0x5BAE.InputEnded:Connect(function(inp)
if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then
_0xF6FF.ScrollingEnabled = true
end
end)
end
local _0x846F = {
_0xF263 = _0xF263,
_0xF233 = _0xDB66,
_0xF25B = _0x1135,
_0xCE60 = _0xCE60,
_0xD5BA = _0xD5BA,
_0xD667 = _0xD667,
}
_0x050E._vActive[_0x2248] = _0x846F
_0x050E._vActiveCount += 1
return _0x846F
end
function _0x050E:_refreshVirtual()
_0x2FB7._vUpdateQueued = false
if _0x2FB7._destroyed or _0x560B._destroyed then return end
if _0x2FB7._vCanvasDirty then
_0x2FB7._vCanvasDirty = false
_0xF6FF.CanvasSize = UDim2.new(0, 0, 0, math.max(0, _0x2FB7._vTotalHeight))
if not _0x2FB7._vExplicitHeight then
local _0xA3DA = math.clamp(_0x2FB7._vTotalHeight, 32, _0x2FB7._vMaxViewportHeight)
if _0xA3DA ~= _0x2FB7._vViewportHeight then
_0x2FB7._vViewportHeight = _0xA3DA
_0xF6FF.Size = UDim2.new(1, 0, 0, _0xA3DA)
end
end
end
local _0x5329 = _0x2FB7._vItems
local _0xA21F = #_0x5329
if _0xA21F == 0 then return end
local _0xD6CB = _0x2FB7._vViewportHeight
local _0x6C98 = _0xF6FF.CanvasPosition.Y
local _0xC8FF = (_0x560B._virtualOverscan or 3) * 34
local _0x8F60 = math.max(0, _0x6C98 - _0xC8FF)
local _0x5B5B = _0x6C98 + _0xD6CB + _0xC8FF
local _0x50DF = _0x8FAE(_0x5329, _0x8F60)
local _0x5763 = {}
for i = _0x50DF, _0xA21F do
local _0x1135 = _0x5329[i]
if _0x1135.yOffset > _0x5B5B then break end
_0x5763[i] = true
end
if _0x2FB7._vExpandedIdx and _0x2FB7._vActive[_0x2FB7._vExpandedIdx] then
_0x5763[_0x2FB7._vExpandedIdx] = true
end
for _0x2248 in pairs(_0x2FB7._vActive) do
if not _0x5763[_0x2248] then
_0xBF4F(_0x2248)
end
end
for _0x2248 in pairs(_0x5763) do
if not _0x2FB7._vActive[_0x2248] then
_0x74D0(_0x2248, _0x5329[_0x2248])
end
end
end
function _0x050E:_queueVirtualRefresh()
if _0x560B._batchDepth and _0x560B._batchDepth > 0 then
_0x2FB7._vRefreshPending = true
return
end
if _0x2FB7._vUpdateQueued then return end
_0x2FB7._vRefreshPending = false
_0x2FB7._vUpdateQueued = true
task.defer(function()
if not _0x2FB7._destroyed then _0x2FB7:_refreshVirtual() end
end)
end
function _0x050E:_addVirtualItem(methodName, kind, ...)
local _0x224F = select(string.char(35), ...)
local _0x0E3C = { ... }
local _0x50DF = _0x0E3C[1]
local _0x3EF6 = type(_0x50DF) ==string.char(116,97,98,108,101)and _0x50DF or {}
local _0xAD8C = type(_0x50DF) ==string.char(116,97,98,108,101)and tostring(_0x50DF.title or _0x50DF.name or _0x50DF.text or kind) or tostring(_0x50DF or kind)
local _0xFBE2 = tonumber(_0x3EF6.height) or _0x08F5(kind)
local _0x4F0B = _0x2FB7._vTotalHeight
_0x2FB7._vTotalHeight = _0x4F0B + _0xFBE2 + _0x2FB7._vGap
local _0x7EDC = _0x3EF6.default
if _0x7EDC == nil then _0x7EDC = _0x3EF6.toggled end
if _0x7EDC == nil then _0x7EDC = _0x3EF6.value end
local _0x904F = tostring(kind):lower()
if _0x904F ==string.char(116,111,103,103,108,101)then
_0x7EDC = (type(_0x50DF) ==string.char(116,97,98,108,101)and (_0x3EF6.default == true or _0x3EF6.toggled == true)) or (type(_0x50DF) ~=string.char(116,97,98,108,101)and _0x0E3C[2] == true)
elseif _0x904F ==string.char(115,108,105,100,101,114)or _0x904F ==string.char(97,110,105,109,97,116,101,100,115,108,105,100,101,114)then
_0x7EDC = (type(_0x50DF) ==string.char(116,97,98,108,101)and (tonumber(_0x3EF6.default or _0x3EF6.value) or tonumber(_0x3EF6.min) or 0))
or (tonumber(_0x0E3C[2]) or tonumber(_0x0E3C[3]) or 0)
elseif _0x904F ==string.char(100,114,111,112,100,111,119,110)or _0x904F ==string.char(115,101,97,114,99,104,100,114,111,112,100,111,119,110)then
local _0x12C4 = (type(_0x50DF) ==string.char(116,97,98,108,101)and (_0x3EF6.list or _0x3EF6.items or _0x3EF6.options)) or _0x0E3C[2] or {}
_0x7EDC = _0x7EDC ~= nil and _0x7EDC or (type(_0x50DF) ~=string.char(116,97,98,108,101)and _0x0E3C[3]) or (type(_0x12C4) ==string.char(116,97,98,108,101)and _0x12C4[1]) or nil
elseif _0x904F ==string.char(107,101,121,98,105,110,100)then
_0x7EDC = _0x3EF6.key or (type(_0x50DF) ~=string.char(116,97,98,108,101)and _0x0E3C[2]) or Enum.KeyCode.Unknown
end
local _0x8CA8 = _0x3EF6.flag or _0x3EF6.Flag
if _0x8CA8 and _0x560B._pendingConfig and _0x560B._pendingConfig[_0x8CA8] ~= nil then
_0x7EDC = _0x560B._pendingConfig[_0x8CA8]
_0x560B._pendingConfig[_0x8CA8] = nil
end
local _0x2248 = #_0x2FB7._vItems + 1
local _0xF25B = {
id = _0x2248,
methodName = methodName,
kind = kind,
_0x42D7 = _0xAD8C,
_0x0E3C = _0x0E3C,
_0x224F = _0x224F,
_0x30D8 = _0x7EDC,
_0x8CA8 = _0x8CA8,
_0xBB8A = _0x3EF6.callback or _0x3EF6.Callback,
_0xF5AF = _0xFBE2,
yOffset = _0x4F0B,
}
_0x2FB7._vItems[_0x2248] = _0xF25B
_0x2FB7._vCanvasDirty = true
local _0xF233 = {
_0x988C = _0x2FB7,
Options = _0x3EF6,
Kind = kind,
ConfigKey = _0x8CA8,
_defaultValue = _0x7EDC,
Get = function() return _0xF25B.value end,
Set = function(_0xEDF8, newVal, silent)
_0xF25B.value = newVal
if _0x8CA8 then _0x560B._state[_0x8CA8] = newVal end
local _0x846F = _0x2FB7._vActive[_0xF25B.id]
if _0x846F and _0x846F.handle and not _0x846F.handle._destroyed and type(_0x846F.handle.Set) ==string.char(102,117,110,99,116,105,111,110)then
pcall(_0x846F.handle.Set, _0x846F.handle, newVal, silent)
elseif not silent and type(_0xF25B.callback) ==string.char(102,117,110,99,116,105,111,110)then
_0xE4C3(_0xF25B.callback, newVal)
end
if not silent and _0x560B._scheduleAutoSave then _0x560B:_scheduleAutoSave() end
end,
Destroy = function(selfH)
selfH._destroyed = true
_0xADF5(_0xF25B.id)
if _0x8CA8 and _0x560B._controls[_0x8CA8] == selfH then _0x560B._controls[_0x8CA8] = nil end
end,
}
_0xF25B._handle = _0xF233
if _0x8CA8 then
_0x560B._controls[_0x8CA8] = _0xF233
_0x560B._state[_0x8CA8] = _0x7EDC
else
_0x560B._controlIndex += 1
end
_0x2FB7._handles[#_0x2FB7._handles + 1] = _0xF233
_0x2FB7:_queueVirtualRefresh()
return _0xF233
end
local _0x7B49 = {string.char(76,97,98,101,108),string.char(80,97,114,97,103,114,97,112,104),string.char(83,101,112,97,114,97,116,111,114),string.char(66,117,116,116,111,110),string.char(84,111,103,103,108,101),string.char(77,111,98,105,108,101,83,117,112,112,111,114,116,84,111,103,103,108,101),string.char(84,101,120,116,98,111,120),string.char(75,101,121,98,105,110,100),string.char(67,111,108,111,114,80,105,99,107,101,114),string.char(83,108,105,100,101,114),string.char(65,110,105,109,97,116,101,100,83,108,105,100,101,114),string.char(68,114,111,112,100,111,119,110),string.char(83,101,97,114,99,104,68,114,111,112,100,111,119,110),string.char(77,117,108,116,105,68,114,111,112,100,111,119,110),string.char(80,114,111,103,114,101,115,115,66,97,114),string.char(67,111,110,115,111,108,101),string.char(86,105,114,116,117,97,108,76,105,115,116),string.char(82,97,110,103,101,83,108,105,100,101,114),string.char(83,101,103,109,101,110,116,101,100,67,111,110,116,114,111,108),string.char(83,116,101,112,112,101,114),string.char(88,89,80,97,100),string.char(82,97,100,105,111,71,114,111,117,112),string.char(78,117,109,98,101,114,73,110,112,117,116),string.char(83,116,97,116),string.char(66,97,100,103,101),string.char(80,108,97,121,101,114,80,105,99,107,101,114),string.char(72,111,108,100,66,117,116,116,111,110),
}
for _0xEDF8, _0x6EFE in ipairs(_0x7B49) do
local _0x0EE8 =string.char(97,100,100).. _0x6EFE
local _0xB19F = function(selfRef, ...)
return selfRef:_addVirtualItem(_0x0EE8, _0x6EFE, ...)
end
_0x050E[string.char(97,100,100).. _0x6EFE] = _0xB19F
_0x050E[string.char(65,100,100).. _0x6EFE] = _0xB19F
end
function _0x050E:ClearVirtual()
for _0x2248 in pairs(_0x2FB7._vActive) do
_0xADF5(_0x2248)
end
for _0x2248, _0xA5AA in pairs(_0x2FB7._vParked) do
_0x2FB7._vParked[_0x2248] = nil
_0xC6A5(_0xA5AA)
end
table.clear(_0x2FB7._vParkedOrder)
_0x2FB7._vActiveCount = 0
_0x2FB7._vExpandedIdx = nil
if _0x2FB7._handles then
for i = #_0x2FB7._handles, 1, -1 do
local _0xFBE2 = _0x2FB7._handles[i]
if _0xFBE2 and _0xFBE2.ConfigKey and _0x560B._controls[_0xFBE2.ConfigKey] == _0xFBE2 then
_0x560B._controls[_0xFBE2.ConfigKey] = nil
end
if _0xFBE2 then _0xFBE2._destroyed = true end
_0x2FB7._handles[i] = nil
end
end
table.clear(_0x2FB7._vItems)
_0x2FB7._vTotalHeight = 0
_0xF6FF.CanvasSize = UDim2.new(0, 0, 0, 0)
_0xF6FF.CanvasPosition = Vector2.new(0, 0)
if not _0x2FB7._vExplicitHeight then
_0x2FB7._vViewportHeight = 32
_0xF6FF.Size = UDim2.new(1, 0, 0, 32)
end
end
_0x560B:_connect(_0xF6FF:GetPropertyChangedSignal(string.char(67,97,110,118,97,115,80,111,115,105,116,105,111,110)), function()
if not _0x050E._destroyed then _0x050E:_queueVirtualRefresh() end
end)
end
end
end)()
if type(_0x2BB8) ==string.char(102,117,110,99,116,105,111,110)then _0x2BB8(_0xE6BA, _0xE6BA._ctx) end
enddo
local _0x52A3 = (function()return function(_0xE6BA, ctx)
ctx = ctx or _0xE6BA._ctx
local _0x84DE = ctx.UI
local _0x22B5 = ctx.Page
local _0x988C = ctx.Section
local _0x55FD = ctx.Players
local _0x5BAE = ctx.UserInputService
local _0x66B0 = ctx.Workspace
local _0xED25 = ctx.SEMANTIC
local _0x8303 = ctx.applyHairlineStroke
local _0x405B = ctx.tween
local _0xB87B = ctx.bindSubtleHover
local _0x8683 = ctx.CLASSIC_ASSETS
local _0x56B2 = ctx.CLASSIC_SLICE
local _0xA88B = ctx.safeFire
local _0xC373 = ctx.measureTextBounds
local _0xE4C3 = ctx.safeCall
local _0x4A9B = ctx.create
local _0x8A23 = ctx.VENYX_MODULE_IMAGE
local _0xCFB2 = ctx.VENYX_MODULE_SLICE
local _0x8F88 = ctx.createVenyxModule
local _0x3BF7 = ctx.normalizeTitle
local _0xDBC3 = ctx.makeText
function _0x988C:addColorPicker(titleOrOptions, defaultColor, _0xBB8A)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(67,111,108,111,114,32,80,105,99,107,101,114))
if type(titleOrOptions) ==string.char(116,97,98,108,101)then
defaultColor = _0x9EA0.default or Color3.fromRGB(255, 150, 150)
_0xBB8A = _0x9EA0.callback
end
local _0x560B = _0x2FB7.page.library
local _0x30D8 = typeof(defaultColor) ==string.char(67,111,108,111,114,51)and defaultColor or Color3.fromRGB(255, 150, 150)
local _0x755D, _0xBFAE, _0x1FE1 = Color3.toHSV(_0x30D8)
local _0x0F34 = {
r = math.floor(_0x30D8.R * 255 + 0.5),
g = math.floor(_0x30D8.G * 255 + 0.5),
_0x2DBE = math.floor(_0x30D8.B * 255 + 0.5),
}local _0x3984 = _0x8F88(_0x2FB7.container,string.char(67,111,108,111,114,80,105,99,107,101,114), 30, _0x560B.Theme.DarkContrast)
_0x560B:_bindTheme(_0x3984,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0xC879 = _0xDBC3(_0x3984, _0x42D7, 12, _0x560B.Theme.TextColor, Enum.Font.Gotham)
_0xC879.Name =string.char(84,105,116,108,101)_0xC879.AnchorPoint = Vector2.new(0, 0.5)
_0xC879.Position = UDim2.new(0, 10, 0.5, 1)
_0xC879.Size = UDim2.new(0.5, 0, 1, 0)
_0xC879.TextTransparency = 0.1
_0xC879.ZIndex = 3
_0x560B:_bindTheme(_0xC879,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x231A = _0x4A9B(string.char(73,109,97,103,101,66,117,116,116,111,110), _0x3984, {
Name =string.char(66,117,116,116,111,110),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(1, -50, 0.5, -7),
Size = UDim2.new(0, 40, 0, 14),
ZIndex = 3,
Image = _0x8683.Module,
ImageColor3 = _0x30D8,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
AutoButtonColor = false,
})
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0x3984,string.char(67,111,108,111,114,51), _0x9EA0)
_0xF233._callback = _0xBB8A
_0xF233._defaultValue = _0x30D8
_0xF233.Popup = nil
local _0xCC02, _0xD92F, _0x42AC, _0xA76D, _0x0C91, _0x4327, _0xD071
local _0xE9D0 = false
local _0xEC57 = nil
local _0x51CB = nil
local _0xD9EE = nil
local _0xA62F, _0x5914
local function _0x7C8C()
_0xEC57, _0x51CB = nil, nil
if _0xA62F then _0xA62F:Disconnect(); _0xA62F = nil end
if _0x5914 then _0x5914:Disconnect(); _0x5914 = nil end
end
local function _0x84CA()
_0x231A.ImageColor3 = _0x30D8
if not _0xCC02 then return end
_0x42AC.ImageColor3 = Color3.fromHSV(_0x755D, 1, 1)
_0xA76D.Position = UDim2.new(_0xBFAE, 0, 1 - _0x1FE1, 0)
_0x4327.Position = UDim2.new(_0x755D, 0, 0, 0)
for channel, _0x3DDA in pairs(_0xD071) do
if _0x5BAE:GetFocusedTextBox() ~= _0x3DDA then _0x3DDA.Text = tostring(_0x0F34[channel]) end
end
end
local function _0x6E1F(nextColor, silent)
if typeof(nextColor) ~=string.char(67,111,108,111,114,51)then return false end
_0x30D8 = nextColor
_0x755D, _0xBFAE, _0x1FE1 = Color3.toHSV(_0x30D8)
_0x0F34.r = math.floor(_0x30D8.R * 255 + 0.5)
_0x0F34.g = math.floor(_0x30D8.G * 255 + 0.5)
_0x0F34.b = math.floor(_0x30D8.B * 255 + 0.5)
_0x84CA()
if not silent then _0xA88B(_0xF233._callback, _0x30D8) end
return true
end
local function _0x9D4B()
if not _0xE9D0 then return end
_0xE9D0 = false
_0x7C8C()
if _0x560B._activePicker == _0xF233 then _0x560B._activePicker = nil end
if _0xD9EE then pcall(function() _0xD9EE:Cancel() end) end
if _0xCC02 and _0xCC02.Parent then
_0xD9EE = _0x405B(_0xCC02, 0.2, { Size = UDim2.new(0, 0, 0, 0) })
task.delay(0.22, function()
if not _0xE9D0 and _0xCC02 and _0xCC02.Parent then _0xCC02.Visible = false end
end)
end
end
local function _0xC8B6(position)
if not _0x42AC or _0x42AC.AbsoluteSize.X <= 0 or _0x42AC.AbsoluteSize.Y <= 0 then return end
_0xBFAE = math.clamp((position.X - _0x42AC.AbsolutePosition.X) / _0x42AC.AbsoluteSize.X, 0, 1)
_0x1FE1 = 1 - math.clamp((position.Y - _0x42AC.AbsolutePosition.Y) / _0x42AC.AbsoluteSize.Y, 0, 1)
_0x30D8 = Color3.fromHSV(_0x755D, _0xBFAE, _0x1FE1)
_0x0F34.r = math.floor(_0x30D8.R * 255 + 0.5)
_0x0F34.g = math.floor(_0x30D8.G * 255 + 0.5)
_0x0F34.b = math.floor(_0x30D8.B * 255 + 0.5)
_0x84CA()
_0xA88B(_0xF233._callback, _0x30D8)
end
local function _0x2D4D(position)
if not _0x0C91 or _0x0C91.AbsoluteSize.X <= 0 then return end
_0x755D = math.clamp((position.X - _0x0C91.AbsolutePosition.X) / _0x0C91.AbsoluteSize.X, 0, 1)
_0x30D8 = Color3.fromHSV(_0x755D, _0xBFAE, _0x1FE1)
_0x0F34.r = math.floor(_0x30D8.R * 255 + 0.5)
_0x0F34.g = math.floor(_0x30D8.G * 255 + 0.5)
_0x0F34.b = math.floor(_0x30D8.B * 255 + 0.5)
_0x84CA()
_0xA88B(_0xF233._callback, _0x30D8)
endlocal function _0x297F(mode, inputObject)
_0x7C8C()
_0xEC57 = mode
if inputObject.UserInputType == Enum.UserInputType.Touch then _0x51CB = inputObject end
if mode ==string.char(67,97,110,118,97,115)then
_0xC8B6(inputObject.Position)
else
_0x2D4D(inputObject.Position)
end
_0xA62F = _0x5BAE.InputChanged:Connect(function(changed)
if not _0xEC57 then return end
if changed.UserInputType == Enum.UserInputType.MouseMovement
or (changed.UserInputType == Enum.UserInputType.Touch and changed == _0x51CB) then
if _0xEC57 ==string.char(67,97,110,118,97,115)then _0xC8B6(changed.Position) else _0x2D4D(changed.Position) end
end
end)
_0x5914 = _0x5BAE.InputEnded:Connect(function(ended)
if ended.UserInputType == Enum.UserInputType.MouseButton1
or (ended.UserInputType == Enum.UserInputType.Touch and ended == _0x51CB) then
_0x7C8C()
end
end)
endlocal function _0xD514()
if _0xCC02 and _0xCC02.Parent then return end
_0xCC02 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x560B._gui, {
Name =string.char(67,111,108,111,114,80,105,99,107,101,114),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.75, 0, 0.4, 0),
Size = UDim2.new(0, 162, 0, 169),
BackgroundTransparency = 1,
Image = _0x8683.Module,
ImageColor3 = _0x560B.Theme.Background,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
Visible = false,
ZIndex = 40,
ClipsDescendants = true,
})
_0x560B:_bindTheme(_0xCC02,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(66,97,99,107,103,114,111,117,110,100))
local _0x5110 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0xCC02, {
Name =string.char(71,108,111,119),
BackgroundTransparency = 1,
Position = UDim2.new(0, -15, 0, -15),
Size = UDim2.new(1, 30, 1, 30),
ZIndex = 0,
Image = _0x8683.Glow,
ImageColor3 = _0x560B.Theme.Glow,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = Rect.new(22, 22, 278, 278),
Visible = not _0x560B._lowGpu,
})
_0x560B:_bindTheme(_0x5110,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(71,108,111,119))
_0xD92F = _0xDBC3(_0xCC02, _0xF233.Options.title, 14, _0x560B.Theme.TextColor, Enum.Font.GothamSemibold)
_0xD92F.Position = UDim2.new(0, 10, 0, 8)
_0xD92F.Size = UDim2.new(1, -40, 0, 16)
_0xD92F.ZIndex = 42
_0x560B:_bindTheme(_0xD92F,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x8E5A = _0x4A9B(string.char(73,109,97,103,101,66,117,116,116,111,110), _0xCC02, {
Name =string.char(67,108,111,115,101),
BackgroundTransparency = 1,
Position = UDim2.new(1, -26, 0, 8),
Size = UDim2.new(0, 16, 0, 16),
Image =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,53,48,49,50,53,51,56,53,56,51),
ImageColor3 = _0x560B.Theme.TextColor,
ZIndex = 42,
})
_0x560B:_bindTheme(_0x8E5A,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xCF1B = _0x4A9B(string.char(70,114,97,109,101), _0xCC02, {
Name =string.char(67,111,110,116,97,105,110,101,114),
BackgroundTransparency = 1,
Position = UDim2.new(0, 8, 0, 32),
Size = UDim2.new(1, -18, 1, -40),
ZIndex = 41,
})
_0x4A9B(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0xCF1B, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) })
_0x42AC = _0x4A9B(string.char(73,109,97,103,101,66,117,116,116,111,110), _0xCF1B, {
Name =string.char(67,97,110,118,97,115),
BackgroundTransparency = 1,
BorderColor3 = _0x560B.Theme.LightContrast,
Size = UDim2.new(1, 0, 0, 60),
AutoButtonColor = false,
Image =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,53,49,48,56,53,51,53,51,50,48),
ImageColor3 = Color3.fromHSV(_0x755D, 1, 1),
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
ZIndex = 42,
})
_0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x42AC, {
Name =string.char(87,104,105,116,101,95,79,118,101,114,108,97,121),
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 60),
Image =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,53,49,48,55,49,53,50,51,53,49),
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
ZIndex = 43,
})
_0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x42AC, {
Name =string.char(66,108,97,99,107,95,79,118,101,114,108,97,121),
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 60),
Image =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,53,49,48,55,49,53,50,48,57,53),
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
ZIndex = 44,
})
_0xA76D = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x42AC, {
Name =string.char(67,117,114,115,111,114),
AnchorPoint = Vector2.new(0.5, 0.5),
BackgroundTransparency = 1,
Size = UDim2.new(0, 10, 0, 10),
Image =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,53,49,48,48,49,49,53,57,54,50),
Position = UDim2.new(_0xBFAE, 0, 1 - _0x1FE1, 0),
ZIndex = 45,
})
_0x0C91 = _0x4A9B(string.char(73,109,97,103,101,66,117,116,116,111,110), _0xCF1B, {
Name =string.char(67,111,108,111,114),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(0, 0, 0, 4),
Size = UDim2.new(1, 0, 0, 16),
ZIndex = 42,
AutoButtonColor = false,
Image = _0x8683.Module,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
})
_0x4327 = _0x4A9B(string.char(70,114,97,109,101), _0x0C91, {
Name =string.char(83,101,108,101,99,116),
BackgroundColor3 = _0x560B.Theme.TextColor,
BorderSizePixel = 1,
Position = UDim2.new(_0x755D, 0, 0, 0),
Size = UDim2.new(0, 2, 1, 0),
ZIndex = 43,
})
_0x560B:_bindTheme(_0x4327,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0x4A9B(string.char(85,73,71,114,97,100,105,101,110,116), _0x0C91, {
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
ColorSequenceKeypoint.new(0.66, Color3.fromRGB(0, 0, 255)),
ColorSequenceKeypoint.new(0.82, Color3.fromRGB(255, 0, 255)),
ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
}),
})
local _0x62EB = _0x4A9B(string.char(70,114,97,109,101), _0xCF1B, {
Name =string.char(73,110,112,117,116,115),
BackgroundTransparency = 1,
Position = UDim2.new(0, 10, 0, 158),
Size = UDim2.new(1, 0, 0, 16),
ZIndex = 42,
})
_0x4A9B(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0x62EB, {
FillDirection = Enum.FillDirection.Horizontal,
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, 6),
})
_0xD071 = {}
for _0xEDF8, channel in ipairs({string.char(82),string.char(71),string.char(66)}) do
local _0xB66D = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x62EB, {
Name = channel,
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.new(0.305, 0, 1, 0),
Image = _0x8683.Module,
ImageColor3 = _0x560B.Theme.DarkContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
ZIndex = 42,
})
_0x560B:_bindTheme(_0xB66D,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0x2D0C = _0xDBC3(_0xB66D, channel ..string.char(58), 10, _0x560B.Theme.TextColor)
_0x2D0C.Size = UDim2.new(0.4, 0, 1, 0)
_0x2D0C.ZIndex = 43
local _0x6B70 = _0x4A9B(string.char(84,101,120,116,66,111,120), _0xB66D, {
Name =string.char(84,101,120,116,98,111,120),
BackgroundTransparency = 1,
Position = UDim2.new(0.3, 0, 0, 0),
Size = UDim2.new(0.6, 0, 1, 0),
Font = Enum.Font.Gotham,
Text = tostring(_0x0F34[channel:lower()]),
TextColor3 = _0x560B.Theme.TextColor,
TextSize = 10,
ClearTextOnFocus = false,
ZIndex = 43,
})
_0x560B:_bindTheme(_0x6B70,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0xD071[channel:lower()] = _0x6B70
end
local _0x7EB8 = _0x8F88(_0xCF1B,string.char(83,117,98,109,105,116), 20, _0x560B.Theme.DarkContrast)
_0x7EB8.LayoutOrder = 5
_0x7EB8.ZIndex = 42
local _0x1332 = _0xDBC3(_0x7EB8,string.char(83,117,98,109,105,116), 11, _0x560B.Theme.TextColor, Enum.Font.Gotham)
_0x1332.Size = UDim2.fromScale(1, 1)
_0x1332.ZIndex = 43
_0x560B:_bindTheme(_0x7EB8,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
_0x560B:_bindTheme(_0x1332,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0xF233.Popup = _0xCC02
_0xF233:_track(_0x42AC.InputBegan:Connect(function(inputObject)
if inputObject.UserInputType == Enum.UserInputType.MouseButton1 or inputObject.UserInputType == Enum.UserInputType.Touch then
_0x297F(string.char(67,97,110,118,97,115), inputObject)
end
end))
_0xF233:_track(_0x0C91.InputBegan:Connect(function(inputObject)
if inputObject.UserInputType == Enum.UserInputType.MouseButton1 or inputObject.UserInputType == Enum.UserInputType.Touch then
_0x297F(string.char(72,117,101), inputObject)
end
end))
for channel, _0x3DDA in pairs(_0xD071) do
_0xF233:_track(_0x3DDA.FocusLost:Connect(function()
local _0x1FEB = tonumber(_0x3DDA.Text)
if _0x1FEB == nil then
_0x84CA()
return
end
_0x0F34[channel] = math.clamp(math.floor(_0x1FEB + 0.5), 0, 255)
_0x30D8 = Color3.fromRGB(_0x0F34.r, _0x0F34.g, _0x0F34.b)
_0x755D, _0xBFAE, _0x1FE1 = Color3.toHSV(_0x30D8)
_0x84CA()
_0xA88B(_0xF233._callback, _0x30D8)
end))
end
_0xF233:_track(_0x8E5A.Activated:Connect(_0x9D4B))
_0xF233:_track(_0x7EB8.Activated:Connect(function()
_0xA88B(_0xF233._callback, _0x30D8)
_0x9D4B()
end))
_0x84CA()
end
local function _0x5C0F()
if _0xE9D0 then return end
_0xD514()
if _0x560B._activePicker and _0x560B._activePicker ~= _0xF233 then _0x560B._activePicker:Close() end
_0xE9D0 = true
_0x560B._activePicker = _0xF233
if _0xD9EE then pcall(function() _0xD9EE:Cancel() end) end
local _0x5627 = _0x231A.AbsolutePosition
local _0xAEC1 = _0x66B0.CurrentCamera
local _0xB242 = _0xAEC1 and _0xAEC1.ViewportSize or Vector2.new(800, 600)
local _0x8F03 = math.clamp(_0x5627.X + 90, 90, _0xB242.X - 90)
local _0x5FCA = math.clamp(_0x5627.Y + 90, 90, _0xB242.Y - 90)
_0xCC02.Position = UDim2.fromOffset(_0x8F03, _0x5FCA)
_0xCC02.Size = UDim2.new(0, 0, 0, 0)
_0xCC02.Visible = true
_0xD9EE = _0x405B(_0xCC02, 0.2, { Size = UDim2.new(0, 162, 0, 169) })
end
_0xF233.Get = function() return _0x30D8 end
_0xF233.Set = function(_0xEDF8, nextColor, silent) return _0x6E1F(nextColor, silent) end
function _0xF233:Update(nextOptions)
nextOptions = nextOptions or {}
if nextOptions.title ~= nil then
_0xC879.Text = tostring(nextOptions.title)
if _0xD92F then _0xD92F.Text = tostring(nextOptions.title) end
_0x2FB7.Options.title = tostring(nextOptions.title)
end
if nextOptions.callback ~= nil then _0x2FB7._callback = nextOptions.callback end
if nextOptions.default ~= nil then _0x6E1F(nextOptions.default, true) end
return _0x2FB7
end
function _0xF233:Open() _0x5C0F() return _0x2FB7 end
function _0xF233:Close() _0x9D4B() return _0x2FB7 end
function _0xF233:Toggle() if _0xE9D0 then _0x9D4B() else _0x5C0F() end return _0x2FB7 end
local _0xCCF6 = _0xF233.Destroy
function _0xF233:Destroy()
_0x7C8C()
_0x9D4B()
if _0xCC02 and _0xCC02.Parent then _0xCC02:Destroy() end
_0xCC02 = nil
_0xF233.Popup = nil
_0xCCF6(_0x2FB7)
end
_0xF233:_track(_0x231A.Activated:Connect(function()
_0xF233:Toggle()
end))
_0x84CA()
return _0xF233
end
_0x988C.AddColorPicker = _0x988C.addColorPicker
function _0x988C:addConsole(titleOrOptions)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(67,111,110,115,111,108,101))
local _0x1685 = math.max(10, math.floor(tonumber(_0x9EA0.maxLines) or 200))
local _0xF5AF = math.max(80, math.floor(tonumber(_0x9EA0.height) or 140))
local _0x560B = _0x2FB7.page.library
local _0x3984 = _0x8F88(_0x2FB7.container,string.char(67,111,110,115,111,108,101), _0xF5AF, _0x560B.Theme.DarkContrast)
_0x560B:_bindTheme(_0x3984,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0x6236 = _0xDBC3(_0x3984, _0x42D7, 12, _0x560B.Theme.TextColor, Enum.Font.GothamSemibold)
_0x6236.Position = UDim2.new(0, 10, 0, 4)
_0x6236.Size = UDim2.new(1, -20, 0, 18)
_0x6236.ZIndex = 3
_0x560B:_bindTheme(_0x6236,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xD048 = _0x4A9B(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101), _0x3984, {
Name =string.char(76,105,110,101,115),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(0, 8, 0, 24),
Size = UDim2.new(1, -16, 1, -30),
CanvasSize = UDim2.new(0, 0, 0, 0),
ScrollBarThickness = 2,
ScrollBarImageColor3 = _0x560B.Theme.LightContrast,
ZIndex = 3,
})
_0x560B:_bindTheme(_0xD048,string.char(83,99,114,111,108,108,66,97,114,73,109,97,103,101,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
_0x4A9B(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0xD048, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2) })
local _0xAF9E = {}
local _0xF281 = {}
local _0x4A6D = 0
local _0xAEE4 = 0
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0x3984,string.char(67,111,110,115,111,108,101))
function _0xF233:Log(_0x4E05, _0x0FF8)
local _0xF999 = tostring(_0x4E05 or"")
_0xAEE4 += 1
_0x4A6D = (_0x4A6D % _0x1685) + 1
_0xF281[_0x4A6D] = _0xF999
local _0x0207 = _0xAF9E[_0x4A6D]
if not _0x0207 then
_0x0207 = _0xDBC3(_0xD048, _0xF999, 11, _0x0FF8 or _0x560B.Theme.TextColor, Enum.Font.Code)
_0x0207.Size = UDim2.new(1, -4, 0, 14)
_0x0207.TextWrapped = false
_0x0207.TextTruncate = Enum.TextTruncate.AtEnd
_0x0207.ZIndex = 4
_0xAF9E[_0x4A6D] = _0x0207
else
_0x0207.Text = _0xF999
_0x0207.TextColor3 = _0x0FF8 or _0x560B.Theme.TextColor
end
_0x0207.LayoutOrder = _0xAEE4
local _0xA21F = math.min(_0xAEE4, _0x1685)
_0xD048.CanvasSize = UDim2.new(0, 0, 0, _0xA21F * 16)
_0xD048.CanvasPosition = Vector2.new(0, math.max(0, _0xA21F * 16 - _0xD048.AbsoluteSize.Y))
return _0x2FB7
end
function _0xF233:Clear()
_0x4A6D = 0
_0xAEE4 = 0
table.clear(_0xF281)
for i = 1, #_0xAF9E do
_0xAF9E[i].Text =""_0xAF9E[i].LayoutOrder = 0
end
_0xD048.CanvasSize = UDim2.new(0, 0, 0, 0)
return _0x2FB7
end
function _0xF233:GetLines()
local _0x8AE5 = {}
local _0xA21F = math.min(_0xAEE4, _0x1685)
for i = 1, _0xA21F do
local _0x2248 = ((_0x4A6D - _0xA21F + i - 1) % _0x1685) + 1
if _0xF281[_0x2248] ~= nil then _0x8AE5[#_0x8AE5 + 1] = _0xF281[_0x2248] end
end
return _0x8AE5
end
return _0xF233
end
_0x988C.AddConsole = _0x988C.addConsolefunction _0x988C:addVirtualList(titleOrOptions, _0x5329, rowHeight, renderRow)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(76,105,115,116))
local _0x98F8 = type(_0x5329) ==string.char(116,97,98,108,101)and _0x5329 or (type(_0x9EA0.items) ==string.char(116,97,98,108,101)and _0x9EA0.items or {})
local _0x5B9E = math.max(18, math.floor(tonumber(rowHeight or _0x9EA0.rowHeight) or 24))
local _0xA9CE = math.max(60, math.floor(tonumber(_0x9EA0.height) or 140))
local _0x540A = type(renderRow) ==string.char(102,117,110,99,116,105,111,110)and renderRow or _0x9EA0.renderRow
local _0x560B = _0x2FB7.page.library
local _0x3984 = _0x8F88(_0x2FB7.container,string.char(86,105,114,116,117,97,108,76,105,115,116), _0xA9CE + 28, _0x560B.Theme.DarkContrast)
_0x560B:_bindTheme(_0x3984,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0x6236 = _0xDBC3(_0x3984, _0x42D7, 12, _0x560B.Theme.TextColor, Enum.Font.GothamSemibold)
_0x6236.Position = UDim2.new(0, 10, 0, 4)
_0x6236.Size = UDim2.new(1, -20, 0, 18)
_0x6236.ZIndex = 3
_0x560B:_bindTheme(_0x6236,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xD048 = _0x4A9B(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101), _0x3984, {
Name =string.char(86,105,101,119,112,111,114,116),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(0, 8, 0, 24),
Size = UDim2.new(1, -16, 0, _0xA9CE),
CanvasSize = UDim2.new(0, 0, 0, #_0x98F8 * _0x5B9E),
ScrollBarThickness = 2,
ScrollBarImageColor3 = _0x560B.Theme.LightContrast,
ZIndex = 3,
})
_0x560B:_bindTheme(_0xD048,string.char(83,99,114,111,108,108,66,97,114,73,109,97,103,101,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
local _0xAC2B = math.ceil(_0xA9CE / _0x5B9E) + 2
local _0xBF25 = {}
for i = 1, _0xAC2B do
local _0x846F = _0xDBC3(_0xD048,"", 11, _0x560B.Theme.TextColor)
_0x846F.Size = UDim2.new(1, -6, 0, _0x5B9E - 2)
_0x846F.Position = UDim2.new(0, 2, 0, 0)
_0x846F.Visible = false
_0x846F.ZIndex = 4
_0x560B:_bindTheme(_0x846F,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0xBF25[i] = _0x846F
end
local function _0x18CA()
local _0x4331 = _0xD048.CanvasPosition.Y
local _0x9833 = math.max(1, math.floor(_0x4331 / _0x5B9E) + 1)
for i = 1, _0xAC2B do
local _0x158B = _0x9833 + i - 1
local _0x846F = _0xBF25[i]
local _0xF25B = _0x98F8[_0x158B]
if _0xF25B ~= nil then
_0x846F.Visible = true
_0x846F.Position = UDim2.new(0, 2, 0, (_0x158B - 1) * _0x5B9E)
if _0x540A then
_0xE4C3(_0x540A, _0x846F, _0xF25B, _0x158B)
else
_0x846F.Text = tostring(_0xF25B)
end
else
_0x846F.Visible = false
end
end
end
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0x3984,string.char(86,105,114,116,117,97,108,76,105,115,116))
_0xF233:_track(_0xD048:GetPropertyChangedSignal(string.char(67,97,110,118,97,115,80,111,115,105,116,105,111,110)):Connect(_0x18CA))
function _0xF233:SetItems(nextItems)
_0x98F8 = type(nextItems) ==string.char(116,97,98,108,101)and nextItems or {}
_0xD048.CanvasSize = UDim2.new(0, 0, 0, #_0x98F8 * _0x5B9E)
_0x18CA()
return _0x2FB7
end
function _0xF233:GetItems()
return _0x98F8
end
_0x18CA()
return _0xF233
end
_0x988C.AddVirtualList = _0x988C.addVirtualList
function _0x988C:addProgressBar(titleOrOptions, initialValue, _0xBB8A)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(80,114,111,103,114,101,115,115))
if type(titleOrOptions) ==string.char(116,97,98,108,101)then
initialValue = _0x9EA0.value or _0x9EA0.default or 0
_0xBB8A = _0x9EA0.callback
end
local _0x560B = _0x2FB7.page.library
local _0x30D8 = math.clamp(tonumber(initialValue) or 0, 0, 100)
local _0x3984 = _0x560B:_makePanel(_0x2FB7.container,string.char(80,114,111,103,114,101,115,115,66,97,114), 43)
local _0xC879 = _0xDBC3(_0x3984, _0x42D7, 11, _0x560B.Theme.TextColor)
_0xC879.Name =string.char(84,105,116,108,101)_0xC879.Position = UDim2.new(0, 10, 0, 4)
_0xC879.Size = UDim2.new(1, -65, 0, 15)
local _0x6D2C = _0xDBC3(_0x3984, tostring(math.floor(_0x30D8 + 0.5)) ..string.char(37), 11, _0x560B.Theme.TextColor, Enum.Font.GothamSemibold, Enum.TextXAlignment.Right)
_0x6D2C.Position = UDim2.new(1, -52, 0, 4)
_0x6D2C.Size = UDim2.new(0, 42, 0, 15)
local _0x73A0 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x3984, {
Name =string.char(84,114,97,99,107), BackgroundTransparency = 1,
Position = UDim2.new(0, 10, 0, 25), Size = UDim2.new(1, -20, 0, 6),
Image = _0x8683.Module, ImageColor3 = _0x560B.Theme.LightContrast,
ScaleType = Enum.ScaleType.Slice, SliceCenter = _0x56B2,
ZIndex = 3,
})
local _0x4E65 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x73A0, {
Name =string.char(70,105,108,108), BackgroundTransparency = 1,
Size = UDim2.new(_0x30D8 / 100, 0, 1, 0),
Image = _0x8683.Module, ImageColor3 = _0x560B.Theme.TextColor,
ScaleType = Enum.ScaleType.Slice, SliceCenter = _0x56B2,
ZIndex = 4,
})
_0x560B:_bindTheme(_0xC879,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0x560B:_bindTheme(_0x6D2C,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0x560B:_bindTheme(_0x73A0,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
_0x560B:_bindTheme(_0x4E65,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0x3984,string.char(78,117,109,98,101,114), _0x9EA0)
_0xF233._callback = _0xBB8A
_0xF233._defaultValue = _0x30D8
function _0xF233:Set(nextValue, silent)
_0x30D8 = math.clamp(tonumber(nextValue) or 0, 0, 100)
_0x405B(_0x4E65, 0.2, { Size = UDim2.new(_0x30D8 / 100, 0, 1, 0) })
_0x6D2C.Text = tostring(math.floor(_0x30D8 + 0.5)) ..string.char(37)if not silent then _0xE4C3(_0x2FB7._callback, _0x30D8) end
return _0x30D8
end
function _0xF233:Get() return _0x30D8 end
function _0xF233:Update(nextOptions)
nextOptions = nextOptions or {}
if nextOptions.title then _0xC879.Text = tostring(nextOptions.title) end
if nextOptions.callback ~= nil then _0x2FB7._callback = nextOptions.callback end
if nextOptions.value ~= nil then _0x2FB7:Set(nextOptions.value) end
return _0x2FB7
end
return _0xF233
end_0x988C.AddProgressBar = _0x988C.addProgressBar
function _0x988C:addRangeSlider(titleOrOptions, defaultMin, defaultMax, minValue, maxValue, _0xBB8A)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(82,97,110,103,101))
if type(titleOrOptions) ~=string.char(116,97,98,108,101)then
_0x9EA0.defaultMin = defaultMin
_0x9EA0.defaultMax = defaultMax
_0x9EA0.min = minValue
_0x9EA0.max = maxValue
_0x9EA0.callback = _0xBB8A
end
local _0x560B = _0x2FB7.page.library
local _0xBF08 = tonumber(_0x9EA0.min) or 0
local _0xD899 = tonumber(_0x9EA0.max) or 100
if _0xD899 <= _0xBF08 then _0xD899 = _0xBF08 + 100 end
local _0xAAB4 = tonumber(_0x9EA0.step) or 1
local _0xC441 = math.clamp(tonumber(_0x9EA0.defaultMin) or _0xBF08, _0xBF08, _0xD899)
local _0xB533 = math.clamp(tonumber(_0x9EA0.defaultMax) or _0xD899, _0xC441, _0xD899)
local _0xAB2E = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x2FB7.container, {
Name =string.char(82,97,110,103,101,83,108,105,100,101,114,95).. _0x42D7,
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.new(1, 0, 0, 48),
Image = _0x8A23,
ImageColor3 = _0x560B.Theme.DarkContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0xCFB2,
ZIndex = 2,
})
_0x560B:_bindTheme(_0xAB2E,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0xC879 = _0xDBC3(_0xAB2E, _0x42D7, 12, _0x560B.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0xC879.Position = UDim2.new(0, 10, 0, 6)
_0xC879.Size = UDim2.new(1, -120, 0, 18)
_0xC879.TextTruncate = Enum.TextTruncate.AtEnd
_0xC879.ZIndex = 3
_0x560B:_bindTheme(_0xC879,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xF547 = _0xDBC3(_0xAB2E, tostring(_0xC441) ..string.char(32,226,128,147,32).. tostring(_0xB533), 11, _0x560B.Theme.TextColor, Enum.Font.GothamSemibold, Enum.TextXAlignment.Right)
_0xF547.AnchorPoint = Vector2.new(1, 0)
_0xF547.Position = UDim2.new(1, -10, 0, 6)
_0xF547.Size = UDim2.new(0, 100, 0, 18)
_0xF547.ZIndex = 3
_0x560B:_bindTheme(_0xF547,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x73A0 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0xAB2E, {
Name =string.char(84,114,97,99,107),
Position = UDim2.new(0, 12, 1, -16),
Size = UDim2.new(1, -24, 0, 6),
BackgroundTransparency = 1,
Image = _0x8A23,
ImageColor3 = _0x560B.Theme.LightContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0xCFB2,
ZIndex = 3,
})
_0x560B:_bindTheme(_0x73A0,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
local _0x4E65 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x73A0, {
Name =string.char(65,99,116,105,118,101,82,97,110,103,101),
BackgroundTransparency = 1,
Image = _0x8A23,
ImageColor3 = _0x560B.Theme.ModernAccent,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0xCFB2,
ZIndex = 4,
})
_0x560B:_bindTheme(_0x4E65,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(77,111,100,101,114,110,65,99,99,101,110,116))
local function _0xD63B(name)
local _0x7CB5 = _0x4A9B(string.char(73,109,97,103,101,66,117,116,116,111,110), _0x73A0, {
Name = name,
AnchorPoint = Vector2.new(0.5, 0.5),
Size = UDim2.new(0, 12, 0, 12),
BackgroundColor3 = Color3.fromRGB(255, 255, 255),
BorderSizePixel = 0,
AutoButtonColor = false,
Image ="",
ZIndex = 5,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x7CB5, { CornerRadius = UDim.new(1, 0) })
return _0x7CB5
end
local _0x0208 = _0xD63B(string.char(77,105,110,84,104,117,109,98))
local _0x1A0E = _0xD63B(string.char(77,97,120,84,104,117,109,98))
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0xAB2E,string.char(82,97,110,103,101), _0x9EA0)
_0xF233._callback = _0x9EA0.callback
_0xF233._defaultValue = { min = _0xC441, max = _0xB533 }
_0xF233._titleLabel = _0xC879
local function _0x7E93()
local _0xA35B = _0xD899 - _0xBF08
local _0xC917 = math.clamp((_0xC441 - _0xBF08) / _0xA35B, 0, 1)
local _0xE6EB = math.clamp((_0xB533 - _0xBF08) / _0xA35B, 0, 1)
_0x0208.Position = UDim2.new(_0xC917, 0, 0.5, 0)
_0x1A0E.Position = UDim2.new(_0xE6EB, 0, 0.5, 0)
_0x4E65.Position = UDim2.new(_0xC917, 0, 0, 0)
_0x4E65.Size = UDim2.new(math.max(0.01, _0xE6EB - _0xC917), 0, 1, 0)
_0xF547.Text = tostring(_0xC441) ..string.char(32,226,128,147,32).. tostring(_0xB533)
end
_0x7E93()
function _0xF233:Set(newMin, newMax, silent)
if type(newMin) ==string.char(116,97,98,108,101)then
silent = newMax
newMax = newMin.max or newMin[2]
newMin = newMin.min or newMin[1]
end
_0xC441 = math.clamp(tonumber(newMin) or _0xC441, _0xBF08, _0xD899)
_0xB533 = math.clamp(tonumber(newMax) or _0xB533, _0xC441, _0xD899)
_0x7E93()
if not silent then _0xE4C3(_0x2FB7._callback, _0xC441, _0xB533) end
return _0xC441, _0xB533
end
function _0xF233:Get() return { min = _0xC441, max = _0xB533 } end
local function _0x3E95(thumb, isMax)
_0xF233:_track(thumb.InputBegan:Connect(function(inp)
if inp.UserInputType ~= Enum.UserInputType.MouseButton1 and inp.UserInputType ~= Enum.UserInputType.Touch then return end
local _0x6A3C, _0xD667
local function _0xDA45(px)
local _0xBF86 = math.max(1, _0x73A0.AbsoluteSize.X)
local _0x31CF = math.clamp((px - _0x73A0.AbsolutePosition.X) / _0xBF86, 0, 1)
local _0xB879 = _0xBF08 + (_0xD899 - _0xBF08) * _0x31CF
local _0x4408 = math.clamp(math.floor(_0xB879 / _0xAAB4 + 0.5) * _0xAAB4, _0xBF08, _0xD899)
if isMax then
_0xB533 = math.max(_0xC441, _0x4408)
else
_0xC441 = math.min(_0xB533, _0x4408)
end
_0x7E93()
_0xE4C3(_0xF233._callback, _0xC441, _0xB533)
end
_0xDA45(inp.Position.X)
_0x6A3C = _0x560B:_connect(_0x5BAE.InputChanged, function(mInp)
if mInp.UserInputType == Enum.UserInputType.MouseMovement or mInp.UserInputType == Enum.UserInputType.Touch then
_0xDA45(mInp.Position.X)
end
end)
_0xD667 = _0x560B:_connect(_0x5BAE.InputEnded, function(eInp)
if eInp.UserInputType == Enum.UserInputType.MouseButton1 or eInp.UserInputType == Enum.UserInputType.Touch then
if _0x6A3C then _0x560B:_disconnectTracked(_0x6A3C); _0x6A3C = nil end
if _0xD667 then _0x560B:_disconnectTracked(_0xD667); _0xD667 = nil end
end
end)
end))
end
_0x3E95(_0x0208, false)
_0x3E95(_0x1A0E, true)
if _0x9EA0.flag then _0x560B._controls[_0x9EA0.flag] = _0xF233 end
if _0x9EA0.info then _0xF233:AddInfo(_0x9EA0.info) end
return _0xF233
end
_0x988C.AddRangeSlider = _0x988C.addRangeSliderfunction _0x988C:addSegmentedControl(titleOrOptions, _0x5329, defaultValue, _0xBB8A)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(77,111,100,101))
if type(titleOrOptions) ~=string.char(116,97,98,108,101)then
_0x9EA0.items = _0x5329
_0x9EA0.default = defaultValue
_0x9EA0.callback = _0xBB8A
end
local _0x560B = _0x2FB7.page.library
local _0xC88D = _0x9EA0.items or _0x9EA0.list or {string.char(76,111,119),string.char(77,105,100),string.char(72,105,103,104)}
local _0xA21F = math.max(1, #_0xC88D)
local _0x7FC4 = _0x9EA0.default ~= nil and _0x9EA0.default or _0xC88D[1]
local _0xAB2E = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x2FB7.container, {
Name =string.char(83,101,103,109,101,110,116,101,100,95).. _0x42D7,
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.new(1, 0, 0, 50),
Image = _0x8A23,
ImageColor3 = _0x560B.Theme.DarkContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0xCFB2,
ZIndex = 2,
})
_0x560B:_bindTheme(_0xAB2E,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0xC879 = _0xDBC3(_0xAB2E, _0x42D7, 12, _0x560B.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0xC879.Position = UDim2.new(0, 10, 0, 5)
_0xC879.Size = UDim2.new(1, -20, 0, 16)
_0xC879.ZIndex = 3
_0x560B:_bindTheme(_0xC879,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x7619 = _0x4A9B(string.char(70,114,97,109,101), _0xAB2E, {
Name =string.char(83,101,103,109,101,110,116,66,97,114),
Position = UDim2.new(0, 8, 0, 24),
Size = UDim2.new(1, -16, 0, 20),
BackgroundColor3 = _0x560B.Theme.LightContrast,
BorderSizePixel = 0,
ZIndex = 3,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x7619, { CornerRadius = UDim.new(0, 4) })
_0x560B:_bindTheme(_0x7619,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
local _0x1BA4 = _0x4A9B(string.char(70,114,97,109,101), _0x7619, {
Name =string.char(65,99,116,105,118,101,80,105,108,108),
Size = UDim2.new(1 / _0xA21F, -2, 1, -2),
Position = UDim2.new(0, 1, 0, 1),
BackgroundColor3 = Color3.fromRGB(58, 62, 72),
BorderSizePixel = 0,
ZIndex = 4,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x1BA4, { CornerRadius = UDim.new(0, 3) })
_0x8303(_0x1BA4, 0.82, _0xED25.Hairline)
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0xAB2E,string.char(83,101,103,109,101,110,116,101,100), _0x9EA0)
_0xF233._callback = _0x9EA0.callback
_0xF233._defaultValue = _0x7FC4
_0xF233._titleLabel = _0xC879
local _0xA479 = {}
local function _0x9093(_0x7EDC, silent)
local _0x2248 = 1
for i = 1, #_0xC88D do
if _0xC88D[i] == _0x7EDC then _0x2248 = i; break end
end
_0x7FC4 = _0xC88D[_0x2248]
_0x405B(_0x1BA4, 0.18, { Position = UDim2.new((_0x2248 - 1) / _0xA21F, 1, 0, 1) }, nil, nil, _0x560B)
for i, _0x6F00 in ipairs(_0xA479) do
_0x6F00.TextColor3 = (i == _0x2248) and Color3.fromRGB(255, 255, 255) or _0x560B.Theme.TextColor
_0x6F00.TextTransparency = (i == _0x2248) and 0 or 0.35
end
if not silent then _0xE4C3(_0xF233._callback, _0x7FC4) end
end
for i, opt in ipairs(_0xC88D) do
local _0x2DBE = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0x7619, {
Name =string.char(79,112,116,95).. tostring(opt),
Position = UDim2.new((i - 1) / _0xA21F, 0, 0, 0),
Size = UDim2.new(1 / _0xA21F, 0, 1, 0),
BackgroundTransparency = 1,
AutoButtonColor = false,
Font = Enum.Font.GothamSemibold,
Text = tostring(opt),
TextSize = 10,
TextColor3 = _0x560B.Theme.TextColor,
ZIndex = 5,
})
_0xA479[i] = _0x2DBE
_0xF233:_track(_0x2DBE.Activated:Connect(function()
_0x9093(opt, false)
end))
end
_0x9093(_0x7FC4, true)
function _0xF233:Set(v, silent) _0x9093(v, silent); return _0x7FC4 end
function _0xF233:Get() return _0x7FC4 end
if _0x9EA0.flag then _0x560B._controls[_0x9EA0.flag] = _0xF233 end
if _0x9EA0.info then _0xF233:AddInfo(_0x9EA0.info) end
return _0xF233
end
_0x988C.AddSegmentedControl = _0x988C.addSegmentedControlfunction _0x988C:addStepper(titleOrOptions, defaultValue, minValue, maxValue, stepValue, _0xBB8A)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(83,116,101,112,112,101,114))
if type(titleOrOptions) ~=string.char(116,97,98,108,101)then
_0x9EA0.default = defaultValue
_0x9EA0.min = minValue
_0x9EA0.max = maxValue
_0x9EA0.step = stepValue
_0x9EA0.callback = _0xBB8A
end
local _0x560B = _0x2FB7.page.library
local _0xBF08 = tonumber(_0x9EA0.min) or 0
local _0xD899 = tonumber(_0x9EA0.max) or 100
local _0xAAB4 = tonumber(_0x9EA0.step) or 1
local _0x7EDC = math.clamp(tonumber(_0x9EA0.default) or _0xBF08, _0xBF08, _0xD899)
local _0xAB2E = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x2FB7.container, {
Name =string.char(83,116,101,112,112,101,114,95).. _0x42D7,
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.new(1, 0, 0, 30),
Image = _0x8A23,
ImageColor3 = _0x560B.Theme.DarkContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0xCFB2,
ZIndex = 2,
})
_0x560B:_bindTheme(_0xAB2E,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0xC879 = _0xDBC3(_0xAB2E, _0x42D7, 12, _0x560B.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0xC879.Position = UDim2.new(0, 10, 0, 0)
_0xC879.Size = UDim2.new(1, -120, 1, 0)
_0xC879.TextTruncate = Enum.TextTruncate.AtEnd
_0xC879.ZIndex = 3
_0x560B:_bindTheme(_0xC879,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x3DDA = _0x4A9B(string.char(70,114,97,109,101), _0xAB2E, {
Name =string.char(83,116,101,112,112,101,114,66,111,120),
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -10, 0.5, 0),
Size = UDim2.new(0, 92, 0, 20),
BackgroundColor3 = _0x560B.Theme.LightContrast,
BorderSizePixel = 0,
ZIndex = 3,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x3DDA, { CornerRadius = UDim.new(0, 4) })
_0x560B:_bindTheme(_0x3DDA,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
local _0x36CD = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0x3DDA, {
Size = UDim2.new(0, 22, 1, 0),
BackgroundTransparency = 1,
Font = Enum.Font.GothamBold,
Text =string.char(226,128,147),
TextColor3 = _0x560B.Theme.TextColor,
TextSize = 13,
ZIndex = 4,
})
local _0x1DD0 = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0x3DDA, {
AnchorPoint = Vector2.new(1, 0),
Position = UDim2.new(1, 0, 0, 0),
Size = UDim2.new(0, 22, 1, 0),
BackgroundTransparency = 1,
Font = Enum.Font.GothamBold,
Text =string.char(43),
TextColor3 = _0x560B.Theme.TextColor,
TextSize = 13,
ZIndex = 4,
})
local _0xC8C1 = _0xDBC3(_0x3DDA, tostring(_0x7EDC), 11, _0x560B.Theme.TextColor, Enum.Font.GothamSemibold, Enum.TextXAlignment.Center)
_0xC8C1.Position = UDim2.new(0, 22, 0, 0)
_0xC8C1.Size = UDim2.new(1, -44, 1, 0)
_0xC8C1.ZIndex = 4
_0x560B:_bindTheme(_0x36CD,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0x560B:_bindTheme(_0x1DD0,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
_0x560B:_bindTheme(_0xC8C1,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0xAB2E,string.char(83,116,101,112,112,101,114), _0x9EA0)
_0xF233._callback = _0x9EA0.callback
_0xF233._defaultValue = _0x7EDC
_0xF233._titleLabel = _0xC879
local function _0x1ED0(nextV, silent)
_0x7EDC = math.clamp(math.floor((tonumber(nextV) or _0x7EDC) / _0xAAB4 + 0.5) * _0xAAB4, _0xBF08, _0xD899)
_0xC8C1.Text = tostring(_0x7EDC)
if not silent then _0xE4C3(_0xF233._callback, _0x7EDC) end
return _0x7EDC
end
_0xF233:_track(_0x36CD.Activated:Connect(function() _0x1ED0(_0x7EDC - _0xAAB4, false) end))
_0xF233:_track(_0x1DD0.Activated:Connect(function() _0x1ED0(_0x7EDC + _0xAAB4, false) end))
function _0xF233:Set(v, silent) return _0x1ED0(v, silent) end
function _0xF233:Get() return _0x7EDC end
if _0x9EA0.flag then _0x560B._controls[_0x9EA0.flag] = _0xF233 end
if _0x9EA0.info then _0xF233:AddInfo(_0x9EA0.info) end
return _0xF233
end
_0x988C.AddStepper = _0x988C.addStepperfunction _0x988C:addXYPad(titleOrOptions, defaultX, defaultY, _0xBB8A)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(88,89,32,79,102,102,115,101,116))
if type(titleOrOptions) ~=string.char(116,97,98,108,101)then
_0x9EA0.defaultX = defaultX
_0x9EA0.defaultY = defaultY
_0x9EA0.callback = _0xBB8A
end
local _0x560B = _0x2FB7.page.library
local _0x66BB = math.clamp(tonumber(_0x9EA0.defaultX) or 0, -1, 1)
local _0xECA7 = math.clamp(tonumber(_0x9EA0.defaultY) or 0, -1, 1)
local _0xAB2E = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x2FB7.container, {
Name =string.char(88,89,80,97,100,95).. _0x42D7,
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.new(1, 0, 0, 118),
Image = _0x8A23,
ImageColor3 = _0x560B.Theme.DarkContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0xCFB2,
ZIndex = 2,
})
_0x560B:_bindTheme(_0xAB2E,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0xC879 = _0xDBC3(_0xAB2E, _0x42D7, 12, _0x560B.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0xC879.Position = UDim2.new(0, 10, 0, 5)
_0xC879.Size = UDim2.new(1, -110, 0, 16)
_0xC879.ZIndex = 3
_0x560B:_bindTheme(_0xC879,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xC0A8 = _0xDBC3(_0xAB2E, string.format(string.char(37,46,50,102,44,32,37,46,50,102), _0x66BB, _0xECA7), 10, _0x560B.Theme.ModernAccent, Enum.Font.GothamSemibold, Enum.TextXAlignment.Right)
_0xC0A8.AnchorPoint = Vector2.new(1, 0)
_0xC0A8.Position = UDim2.new(1, -10, 0, 5)
_0xC0A8.Size = UDim2.new(0, 96, 0, 16)
_0xC0A8.ZIndex = 3
_0x560B:_bindTheme(_0xC0A8,string.char(84,101,120,116,67,111,108,111,114,51),string.char(77,111,100,101,114,110,65,99,99,101,110,116))
local _0xDFD1 = _0x4A9B(string.char(70,114,97,109,101), _0xAB2E, {
Name =string.char(80,97,100,65,114,101,97),
Position = UDim2.new(0, 10, 0, 26),
Size = UDim2.new(1, -20, 0, 82),
BackgroundColor3 = _0x560B.Theme.LightContrast,
BorderSizePixel = 0,
ClipsDescendants = true,
ZIndex = 3,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0xDFD1, { CornerRadius = UDim.new(0, 5) })
_0x560B:_bindTheme(_0xDFD1,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))_0x4A9B(string.char(70,114,97,109,101), _0xDFD1, { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0), Size = UDim2.new(0, 1, 1, 0), BackgroundColor3 = _0x560B.Theme.TextColor, BackgroundTransparency = 0.85, BorderSizePixel = 0, ZIndex = 4 })
_0x4A9B(string.char(70,114,97,109,101), _0xDFD1, { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = _0x560B.Theme.TextColor, BackgroundTransparency = 0.85, BorderSizePixel = 0, ZIndex = 4 })
local _0x1105 = _0x4A9B(string.char(70,114,97,109,101), _0xDFD1, {
Name =string.char(68,111,116),
AnchorPoint = Vector2.new(0.5, 0.5),
Size = UDim2.new(0, 10, 0, 10),
BackgroundColor3 = _0x560B.Theme.ModernAccent,
BorderSizePixel = 0,
ZIndex = 5,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x1105, { CornerRadius = UDim.new(1, 0) })
_0x560B:_bindTheme(_0x1105,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(77,111,100,101,114,110,65,99,99,101,110,116))
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0xAB2E,string.char(88,89,80,97,100), _0x9EA0)
_0xF233._callback = _0x9EA0.callback
_0xF233._defaultValue = { _0x0B46 = _0x66BB, _0x4F0B = _0xECA7 }
_0xF233._titleLabel = _0xC879
local function _0x7E93()
_0x1105.Position = UDim2.fromScale((_0x66BB + 1) * 0.5, (_0xECA7 + 1) * 0.5)
_0xC0A8.Text = string.format(string.char(37,46,50,102,44,32,37,46,50,102), _0x66BB, _0xECA7)
end
_0x7E93()
_0xF233:_track(_0xDFD1.InputBegan:Connect(function(inp)
if inp.UserInputType ~= Enum.UserInputType.MouseButton1 and inp.UserInputType ~= Enum.UserInputType.Touch then return end
local _0x6A3C, _0xD667
local function _0x3535(pos)
local _0x051E = math.clamp((pos.X - _0xDFD1.AbsolutePosition.X) / math.max(1, _0xDFD1.AbsoluteSize.X), 0, 1)
local _0x0FC1 = math.clamp((pos.Y - _0xDFD1.AbsolutePosition.Y) / math.max(1, _0xDFD1.AbsoluteSize.Y), 0, 1)
_0x66BB = math.floor((_0x051E * 2 - 1) * 100 + 0.5) / 100
_0xECA7 = math.floor((_0x0FC1 * 2 - 1) * 100 + 0.5) / 100
_0x7E93()
_0xE4C3(_0xF233._callback, _0x66BB, _0xECA7)
end
_0x3535(inp.Position)
_0x6A3C = _0x560B:_connect(_0x5BAE.InputChanged, function(mInp)
if mInp.UserInputType == Enum.UserInputType.MouseMovement or mInp.UserInputType == Enum.UserInputType.Touch then
_0x3535(mInp.Position)
end
end)
_0xD667 = _0x560B:_connect(_0x5BAE.InputEnded, function(eInp)
if eInp.UserInputType == Enum.UserInputType.MouseButton1 or eInp.UserInputType == Enum.UserInputType.Touch then
if _0x6A3C then _0x560B:_disconnectTracked(_0x6A3C); _0x6A3C = nil end
if _0xD667 then _0x560B:_disconnectTracked(_0xD667); _0xD667 = nil end
end
end)
end))
function _0xF233:Set(_0x0B46, _0x4F0B, silent)
if type(_0x0B46) ==string.char(116,97,98,108,101)then silent, _0x0B46, _0x4F0B = _0x4F0B, _0x0B46.x, _0x0B46.y end
_0x66BB = math.clamp(tonumber(_0x0B46) or _0x66BB, -1, 1)
_0xECA7 = math.clamp(tonumber(_0x4F0B) or _0xECA7, -1, 1)
_0x7E93()
if not silent then _0xE4C3(_0x2FB7._callback, _0x66BB, _0xECA7) end
return _0x66BB, _0xECA7
end
function _0xF233:Get() return { _0x0B46 = _0x66BB, _0x4F0B = _0xECA7 } end
if _0x9EA0.flag then _0x560B._controls[_0x9EA0.flag] = _0xF233 end
if _0x9EA0.info then _0xF233:AddInfo(_0x9EA0.info) end
return _0xF233
end
_0x988C.AddXYPad = _0x988C.addXYPadfunction _0x988C:addRadioGroup(titleOrOptions, _0x5329, defaultValue, _0xBB8A)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(82,97,100,105,111,32,71,114,111,117,112))
if type(titleOrOptions) ~=string.char(116,97,98,108,101)then
_0x9EA0.items = _0x5329
_0x9EA0.default = defaultValue
_0x9EA0.callback = _0xBB8A
end
local _0x560B = _0x2FB7.page.library
local _0x3715 = _0x9EA0.items or _0x9EA0.options or {}
local _0x9048 = {}
for i, _0x91F6 in ipairs(_0x3715) do
if type(_0x91F6) ==string.char(116,97,98,108,101)then
_0x9048[i] = {
_0x42D7 = tostring(_0x91F6.title or _0x91F6.name or _0x91F6.value or (string.char(79,112,116,105,111,110,32).. i)),
_0xD4E1 = _0x91F6.desc or _0x91F6.description,
_0x30D8 = _0x91F6.value ~= nil and _0x91F6.value or tostring(_0x91F6.title or _0x91F6.name or (string.char(79,112,116,105,111,110,32).. i)),
}
else
_0x9048[i] = { _0x42D7 = tostring(_0x91F6), _0xD4E1 = nil, _0x30D8 = _0x91F6 }
end
end
local _0x7FC4 = _0x9EA0.default
if _0x7FC4 == nil and #_0x9048 > 0 then _0x7FC4 = _0x9048[1].value end
local _0xAB2E = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x2FB7.container, {
Name =string.char(82,97,100,105,111,71,114,111,117,112,95).. _0x42D7,
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.new(1, 0, 0, 26),
Image = _0x8A23,
ImageColor3 = _0x560B.Theme.DarkContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0xCFB2,
ZIndex = 2,
})
_0x560B:_bindTheme(_0xAB2E,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0x6236 = _0xDBC3(_0xAB2E, _0x42D7, 12, _0x560B.Theme.TextColor, Enum.Font.GothamSemibold, Enum.TextXAlignment.Left)
_0x6236.Name =string.char(84,105,116,108,101)_0x6236.Position = UDim2.new(0, 10, 0, 4)
_0x6236.Size = UDim2.new(1, -20, 0, 18)
_0x6236.ZIndex = 3
_0x560B:_bindTheme(_0x6236,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xC0CE = _0x4A9B(string.char(70,114,97,109,101), _0xAB2E, {
Name =string.char(79,112,116,105,111,110,115),
BackgroundTransparency = 1,
Position = UDim2.new(0, 8, 0, 24),
Size = UDim2.new(1, -16, 0, 0),
ZIndex = 3,
})
local _0x73A7 = _0x4A9B(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0xC0CE, {
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, 3),
})
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0xAB2E,string.char(83,116,114,105,110,103), _0x9EA0)
_0xF233._callback = _0x9EA0.callback
_0xF233._titleLabel = _0x6236
_0xF233._defaultValue = _0x7FC4
local _0xE62A = {}
local function _0xAB05()
for _0xEDF8, r in ipairs(_0xE62A) do
local _0xBFEC = (r.value == _0x7FC4)
_0x405B(r.dot, 0.16, {
Size = _0xBFEC and UDim2.new(0, 8, 0, 8) or UDim2.new(0, 0, 0, 0),
BackgroundTransparency = _0xBFEC and 0 or 1,
}, nil, nil, _0x560B)
_0x405B(r.ringStroke, 0.16, {
Color = _0xBFEC and _0x560B.Theme.ModernAccent or _0xED25.RingIdle,
}, nil, nil, _0x560B)
r.label.TextTransparency = _0xBFEC and 0 or 0.25
end
end
local _0x468B = {}
local function _0xFAA6()
for i = #_0x468B, 1, -1 do
local _0xF255 = _0x468B[i]
_0x468B[i] = nil
if _0xF255 then
_0xF233._connections[_0xF255] = nil
_0x560B._connections[_0xF255] = nil
pcall(function() _0xF255:Disconnect() end)
end
end
end
local function _0x7D30(nextList)
_0xFAA6()
for _0xEDF8, r in ipairs(_0xE62A) do
if r.btn then r.btn:Destroy() end
end
table.clear(_0xE62A)
local _0x337C = 0
for i, _0xF25B in ipairs(nextList) do
local _0x6A11 = _0xF25B.desc and 36 or 24
local _0x6F00 = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0xC0CE, {
Name =string.char(79,112,116,95).. i,
BackgroundColor3 = _0x560B.Theme.LightContrast,
BackgroundTransparency = 0.65,
BorderSizePixel = 0,
AutoButtonColor = false,
LayoutOrder = i,
Size = UDim2.new(1, 0, 0, _0x6A11),
Text ="",
ZIndex = 3,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x6F00, { CornerRadius = UDim.new(0, 4) })
_0x560B:_bindTheme(_0x6F00,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
local _0xEDC9 = _0x4A9B(string.char(70,114,97,109,101), _0x6F00, {
Name =string.char(82,105,110,103),
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 8, 0.5, 0),
Size = UDim2.new(0, 14, 0, 14),
BackgroundTransparency = 1,
ZIndex = 4,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0xEDC9, { CornerRadius = UDim.new(1, 0) })
local _0x22B9 = _0x4A9B(string.char(85,73,83,116,114,111,107,101), _0xEDC9, { Color = _0xED25.RingIdle, Thickness = 1.4 })
local _0x1105 = _0x4A9B(string.char(70,114,97,109,101), _0xEDC9, {
Name =string.char(68,111,116),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
Size = UDim2.new(0, 0, 0, 0),
BackgroundColor3 = _0x560B.Theme.ModernAccent,
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = 5,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x1105, { CornerRadius = UDim.new(1, 0) })
_0x560B:_bindTheme(_0x1105,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(77,111,100,101,114,110,65,99,99,101,110,116))
local _0x0207 = _0xDBC3(_0x6F00, _0xF25B.title, 11, _0x560B.Theme.TextColor, Enum.Font.GothamMedium, Enum.TextXAlignment.Left)
_0x0207.Position = UDim2.new(0, 28, 0, _0xF25B.desc and 3 or 0)
_0x0207.Size = UDim2.new(1, -34, 0, _0xF25B.desc and 15 or _0x6A11)
_0x0207.ZIndex = 4
_0x560B:_bindTheme(_0x0207,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
if _0xF25B.desc then
local _0x6739 = _0xDBC3(_0x6F00, tostring(_0xF25B.desc), 10, _0x560B.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0x6739.TextTransparency = 0.4
_0x6739.Position = UDim2.new(0, 28, 0, 18)
_0x6739.Size = UDim2.new(1, -34, 0, 14)
_0x6739.ZIndex = 4
_0x560B:_bindTheme(_0x6739,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
end
_0xE62A[#_0xE62A + 1] = { _0x6F00 = _0x6F00, _0x1105 = _0x1105, _0x22B9 = _0x22B9, _0xC879 = _0x0207, _0x30D8 = _0xF25B.value }
local _0x52DE = _0x6F00.MouseButton1Click:Connect(function()
_0xF233:Set(_0xF25B.value, false)
end)
_0x468B[#_0x468B + 1] = _0x52DE
_0xF233:_track(_0x52DE)
_0x337C += _0x6A11 + (i > 1 and 3 or 0)
end
_0xC0CE.Size = UDim2.new(1, -16, 0, _0x337C)
_0xAB2E.Size = UDim2.new(1, 0, 0, _0x337C + 32)
_0xAB05()
if _0x2FB7.Resize then _0x2FB7:Resize() end
end
function _0xF233:Get() return _0x7FC4 end
function _0xF233:Set(_0x7EDC, silent)
_0x7FC4 = _0x7EDC
_0xAB05()
if not silent then
_0xE4C3(_0x2FB7._callback, _0x7FC4)
if _0x560B._scheduleAutoSave then _0x560B:_scheduleAutoSave() end
end
return _0x7FC4
end
function _0xF233:Refresh(newItems)
local _0x3125 = {}
for i, _0x91F6 in ipairs(newItems or {}) do
if type(_0x91F6) ==string.char(116,97,98,108,101)then
_0x3125[i] = {
_0x42D7 = tostring(_0x91F6.title or _0x91F6.name or _0x91F6.value or (string.char(79,112,116,105,111,110,32).. i)),
_0xD4E1 = _0x91F6.desc or _0x91F6.description,
_0x30D8 = _0x91F6.value ~= nil and _0x91F6.value or tostring(_0x91F6.title or _0x91F6.name or (string.char(79,112,116,105,111,110,32).. i)),
}
else
_0x3125[i] = { _0x42D7 = tostring(_0x91F6), _0xD4E1 = nil, _0x30D8 = _0x91F6 }
end
end
_0x9048 = _0x3125
_0x7D30(_0x9048)
return _0x2FB7
end
_0x7D30(_0x9048)
if _0x9EA0.info then _0xF233:AddInfo(_0x9EA0.info) end
return _0xF233
end
_0x988C.AddRadioGroup = _0x988C.addRadioGroupfunction _0x988C:addNumberInput(titleOrOptions, defaultValue, minValue, maxValue, _0xBB8A)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(78,117,109,98,101,114,32,73,110,112,117,116))
if type(titleOrOptions) ~=string.char(116,97,98,108,101)then
_0x9EA0.default = defaultValue
_0x9EA0.min = minValue
_0x9EA0.max = maxValue
_0x9EA0.callback = _0xBB8A
end
local _0x560B = _0x2FB7.page.library
local _0xBF08 = tonumber(_0x9EA0.min) or 0
local _0xD899 = tonumber(_0x9EA0.max) or 100
if _0xD899 < _0xBF08 then _0xBF08, _0xD899 = _0xD899, _0xBF08 end
local _0xAAB4 = tonumber(_0x9EA0.step)
local _0x891B = tonumber(_0x9EA0.precision)
local _0x6230 = type(_0x9EA0.units) ==string.char(116,97,98,108,101)and _0x9EA0.units or (_0x9EA0.unit and { tostring(_0x9EA0.unit) } or nil)
local _0x3E68 = 1
local function _0xA0FF(v)
local _0xD51E = tonumber(v)
if not _0xD51E then return nil end
_0xD51E = math.clamp(_0xD51E, _0xBF08, _0xD899)
if _0xAAB4 and _0xAAB4 > 0 then
_0xD51E = _0xBF08 + math.floor(((_0xD51E - _0xBF08) / _0xAAB4) + 0.5) * _0xAAB4
_0xD51E = math.clamp(_0xD51E, _0xBF08, _0xD899)
end
if _0x891B ~= nil then
local _0xDFB5 = 10 ^ math.max(0, _0x891B)
_0xD51E = math.floor(_0xD51E * _0xDFB5 + 0.5) / _0xDFB5
end
return _0xD51E
end
local _0x30D8 = _0xA0FF(_0x9EA0.default) or _0xBF08
local _0x3984 = _0x560B:_makePanel(_0x2FB7.container,string.char(78,117,109,98,101,114,73,110,112,117,116), 30)
local _0xC879 = _0xDBC3(_0x3984, _0x42D7, 12, _0x560B.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0xC879.Name =string.char(84,105,116,108,101)_0xC879.Position = UDim2.new(0, 10, 0, 0)
_0xC879.Size = UDim2.new(0.5, -10, 1, 0)
_0xC879.TextTruncate = Enum.TextTruncate.AtEnd
_0xC879.ZIndex = 3
_0x560B:_bindTheme(_0xC879,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xFA43 = _0x6230 and #_0x6230 > 0
local _0x3C87 = _0xFA43 and 34 or 0
local _0xFA2A
if _0xFA43 then
_0xFA2A = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0x3984, {
Name =string.char(85,110,105,116,66,116,110),
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -10, 0.5, 0),
Size = UDim2.new(0, _0x3C87, 0, 18),
BackgroundColor3 = _0x560B.Theme.LightContrast,
BorderSizePixel = 0,
AutoButtonColor = false,
Font = Enum.Font.GothamSemibold,
Text = tostring(_0x6230[_0x3E68]),
TextSize = 10,
TextColor3 = _0x560B.Theme.ModernAccent,
ZIndex = 5,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0xFA2A, { CornerRadius = UDim.new(0, 4) })
_0x560B:_bindTheme(_0xFA2A,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
_0x560B:_bindTheme(_0xFA2A,string.char(84,101,120,116,67,111,108,111,114,51),string.char(77,111,100,101,114,110,65,99,99,101,110,116))
end
local _0x1D5D = _0xFA43 and (-14 - _0x3C87) or -10
local _0xB66D = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x3984, {
Name =string.char(73,110,112,117,116,83,117,114,102,97,99,101),
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, _0x1D5D, 0.5, 0),
Size = UDim2.new(0, 74, 0, 18),
BackgroundTransparency = 1,
Image = _0x8683.Module,
ImageColor3 = _0x560B.Theme.LightContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0x56B2,
ZIndex = 3,
})
_0x560B:_bindTheme(_0xB66D,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
local _0x3DDA = _0x4A9B(string.char(84,101,120,116,66,111,120), _0xB66D, {
Name =string.char(66,111,120),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(0, 4, 0, 0),
Size = UDim2.new(1, -8, 1, 0),
ClearTextOnFocus = false,
Font = Enum.Font.GothamSemibold,
Text = tostring(_0x30D8),
PlaceholderText = tostring(_0xBF08) ..string.char(226,128,147).. tostring(_0xD899),
PlaceholderColor3 = _0xED25.Placeholder,
TextColor3 = _0x560B.Theme.TextColor,
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Center,
ZIndex = 4,
})
_0x560B:_bindTheme(_0x3DDA,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0x3984,string.char(78,117,109,98,101,114), _0x9EA0)
_0xF233._callback = _0x9EA0.callback
_0xF233._titleLabel = _0xC879
_0xF233._defaultValue = _0x30D8
function _0xF233:Get() return _0x30D8 end
function _0xF233:GetUnit() return _0xFA43 and tostring(_0x6230[_0x3E68]) or nil end
function _0xF233:SetUnit(u)
if not _0xFA43 then return _0x2FB7 end
for i, name in ipairs(_0x6230) do
if tostring(name) == tostring(u) then
_0x3E68 = i
if _0xFA2A then _0xFA2A.Text = tostring(_0x6230[_0x3E68]) end
break
end
end
return _0x2FB7
end
function _0xF233:Set(nextVal, silent)
local _0x5356 = _0xA0FF(nextVal)
if _0x5356 == nil then
_0x3DDA.Text = tostring(_0x30D8)
return _0x30D8
end
_0x30D8 = _0x5356
_0x3DDA.Text = tostring(_0x30D8)
if not silent then
_0xE4C3(_0x2FB7._callback, _0x30D8, _0x2FB7:GetUnit())
if _0x560B._scheduleAutoSave then _0x560B:_scheduleAutoSave() end
end
return _0x30D8
end
_0xF233:_track(_0x3DDA.FocusLost:Connect(function()
_0xF233:Set(_0x3DDA.Text, false)
end))
if _0xFA2A and #_0x6230 > 1 then
_0xF233:_track(_0xFA2A.MouseButton1Click:Connect(function()
_0x3E68 = (_0x3E68 % #_0x6230) + 1
_0xFA2A.Text = tostring(_0x6230[_0x3E68])
_0xE4C3(_0xF233._callback, _0x30D8, _0xF233:GetUnit())
end))
end
if _0x9EA0.info then _0xF233:AddInfo(_0x9EA0.info) end
return _0xF233
end
_0x988C.AddNumberInput = _0x988C.addNumberInputfunction _0x988C:addStat(titleOrOptions, initialValue, valueColor)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(83,116,97,116))
if type(titleOrOptions) ~=string.char(116,97,98,108,101)then
_0x9EA0.value = initialValue
_0x9EA0.color = valueColor
end
local _0x560B = _0x2FB7.page.library
local _0xCC48 = tostring(_0x9EA0.value ~= nil and _0x9EA0.value orstring.char(48))
local _0x3984 = _0x560B:_makePanel(_0x2FB7.container,string.char(83,116,97,116), 26)
local _0xC879 = _0xDBC3(_0x3984, _0x42D7, 12, _0x560B.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0xC879.Name =string.char(84,105,116,108,101)_0xC879.TextTransparency = 0.2
_0xC879.Position = UDim2.new(0, 10, 0, 0)
_0xC879.Size = UDim2.new(0.55, -10, 1, 0)
_0xC879.TextTruncate = Enum.TextTruncate.AtEnd
_0xC879.ZIndex = 3
_0x560B:_bindTheme(_0xC879,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xF547 = _0xDBC3(_0x3984, _0xCC48, 12, _0x9EA0.color or _0x560B.Theme.TextColor, Enum.Font.GothamSemibold, Enum.TextXAlignment.Right)
_0xF547.Name =string.char(83,116,97,116,86,97,108,117,101)_0xF547.AnchorPoint = Vector2.new(1, 0.5)
_0xF547.Position = UDim2.new(1, -10, 0.5, 0)
_0xF547.Size = UDim2.new(0.45, -10, 1, 0)
_0xF547.TextTruncate = Enum.TextTruncate.AtEnd
_0xF547.ZIndex = 3
if not _0x9EA0.color then _0x560B:_bindTheme(_0xF547,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114)) end
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0x3984,string.char(83,116,97,116), _0x9EA0)
_0xF233._titleLabel = _0xC879
function _0xF233:Get() return _0xCC48 end
function _0xF233:Set(nextVal, nextColor)
_0xCC48 = tostring(nextVal ~= nil and nextVal or"")
_0xF547.Text = _0xCC48
if typeof(nextColor) ==string.char(67,111,108,111,114,51)then _0xF547.TextColor3 = nextColor end
return _0x2FB7
end
if _0x9EA0.info then _0xF233:AddInfo(_0x9EA0.info) end
return _0xF233
end
_0x988C.AddStat = _0x988C.addStatlocal _0xF726 = {
_0x06CB = _0xED25.Success,
online = _0xED25.Success,
running = _0xED25.Success,
warn = _0xED25.Warn,
paused = _0xED25.Warn,
error = _0xED25.Danger,
offline = _0xED25.Danger,
idle = _0xED25.Idle,
_0x1F81 = _0xED25.Info,
}
function _0x988C:addBadge(titleOrOptions, badgeText, statusOrColor, actionCallback)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(83,116,97,116,117,115))
if type(titleOrOptions) ~=string.char(116,97,98,108,101)then
_0x9EA0.text = badgeText
_0x9EA0.status = statusOrColor
_0x9EA0.callback = actionCallback
end
local _0x560B = _0x2FB7.page.library
local _0x8B48 = tostring(_0x9EA0.text orstring.char(73,100,108,101))
local function _0x0C90(_0x5356)
if typeof(_0x5356) ==string.char(67,111,108,111,114,51)then return _0x5356 end
if type(_0x5356) ==string.char(115,116,114,105,110,103)then return _0xF726[_0x5356:lower()] or _0x560B.Theme.ModernAccent end
return _0xF726.idle
end
local _0xF06A = _0x0C90(_0x9EA0.status or _0x9EA0.color)
local _0x3984 = _0x560B:_makePanel(_0x2FB7.container,string.char(66,97,100,103,101), 28)
local _0xC879 = _0xDBC3(_0x3984, _0x42D7, 12, _0x560B.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0xC879.Name =string.char(84,105,116,108,101)_0xC879.Position = UDim2.new(0, 10, 0, 0)
_0xC879.Size = UDim2.new(0.58, -10, 1, 0)
_0xC879.TextTruncate = Enum.TextTruncate.AtEnd
_0xC879.ZIndex = 3
_0x560B:_bindTheme(_0xC879,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x4D5E = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0x3984, {
Name =string.char(66,97,100,103,101,80,105,108,108),
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -10, 0.5, 0),
Size = UDim2.new(0, 82, 0, 18),
BackgroundColor3 = _0xF06A,
BackgroundTransparency = 0.82,
BorderSizePixel = 0,
AutoButtonColor = false,
Text ="",
ZIndex = 4,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x4D5E, { CornerRadius = UDim.new(1, 0) })
local _0xC731 = _0x4A9B(string.char(85,73,83,116,114,111,107,101), _0x4D5E, { Color = _0xF06A, Thickness = 1, Transparency = 0.45 })
local _0x1105 = _0x4A9B(string.char(70,114,97,109,101), _0x4D5E, {
Name =string.char(68,111,116),
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 7, 0.5, 0),
Size = UDim2.new(0, 6, 0, 6),
BackgroundColor3 = _0xF06A,
BorderSizePixel = 0,
ZIndex = 5,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x1105, { CornerRadius = UDim.new(1, 0) })
local _0xBDF6 = _0xDBC3(_0x4D5E, _0x8B48, 10, Color3.fromRGB(255, 255, 255), Enum.Font.GothamSemibold, Enum.TextXAlignment.Center)
_0xBDF6.Position = UDim2.new(0, 14, 0, 0)
_0xBDF6.Size = UDim2.new(1, -18, 1, 0)
_0xBDF6.TextTruncate = Enum.TextTruncate.AtEnd
_0xBDF6.ZIndex = 5
local function _0x0606()
local _0xBF86 = math.clamp(_0xC373(_0x8B48, 10, Enum.Font.GothamSemibold).X + 28, 54, 140)
_0x4D5E.Size = UDim2.new(0, _0xBF86, 0, 18)
end
_0x0606()
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0x3984,string.char(66,97,100,103,101), _0x9EA0)
_0xF233._callback = _0x9EA0.callback
_0xF233._titleLabel = _0xC879
function _0xF233:Get() return _0x8B48 end
function _0xF233:Set(nextText, nextStatusOrColor)
if nextText ~= nil then
_0x8B48 = tostring(nextText)
_0xBDF6.Text = _0x8B48
_0x0606()
end
if nextStatusOrColor ~= nil then
_0xF06A = _0x0C90(nextStatusOrColor)
_0x405B(_0x4D5E, 0.16, { BackgroundColor3 = _0xF06A }, nil, nil, _0x560B)
_0x405B(_0xC731, 0.16, { Color = _0xF06A }, nil, nil, _0x560B)
_0x405B(_0x1105, 0.16, { BackgroundColor3 = _0xF06A }, nil, nil, _0x560B)
end
return _0x2FB7
end
_0xF233:_track(_0x4D5E.MouseButton1Click:Connect(function()
if type(_0xF233._callback) ==string.char(102,117,110,99,116,105,111,110)then _0xE4C3(_0xF233._callback, _0x8B48) end
end))
if _0x9EA0.info then _0xF233:AddInfo(_0x9EA0.info) end
return _0xF233
end
_0x988C.AddBadge = _0x988C.addBadgefunction _0x988C:addPlayerPicker(titleOrOptions, defaultPlayer, _0xBB8A)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(80,108,97,121,101,114,32,80,105,99,107,101,114))
if type(titleOrOptions) ~=string.char(116,97,98,108,101)then
_0x9EA0.default = defaultPlayer
_0x9EA0.callback = _0xBB8A
end
local _0x560B = _0x2FB7.page.library
local _0xE9B4 = _0x9EA0.excludeLocal == true
local _0x6710 = _0x55FD.LocalPlayer
local _0x9445 = type(_0x9EA0.default) ==string.char(115,116,114,105,110,103)and _0x9EA0.default
or (typeof(_0x9EA0.default) ==string.char(73,110,115,116,97,110,99,101)and _0x9EA0.default:IsA(string.char(80,108,97,121,101,114)) and _0x9EA0.default.Name or nil)
local _0x0EDC = false
local _0xAB2E = _0x4A9B(string.char(70,114,97,109,101), _0x2FB7.container, {
Name =string.char(80,108,97,121,101,114,80,105,99,107,101,114,95).. _0x42D7,
BackgroundTransparency = 1,
BorderSizePixel = 0,
ClipsDescendants = true,
Size = UDim2.new(1, 0, 0, 32),
ZIndex = 2,
})
local _0x8EDE = _0x4A9B(string.char(73,109,97,103,101,66,117,116,116,111,110), _0xAB2E, {
Name =string.char(72,101,97,100,101,114),
BackgroundTransparency = 1,
BorderSizePixel = 0,
AutoButtonColor = false,
Size = UDim2.new(1, 0, 0, 32),
Image = _0x8A23,
ImageColor3 = _0x560B.Theme.DarkContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0xCFB2,
ZIndex = 3,
})
_0x560B:_bindTheme(_0x8EDE,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0x7E3A = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x8EDE, {
Name =string.char(83,101,108,101,99,116,101,100,65,118,97,116,97,114),
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 8, 0.5, 0),
Size = UDim2.new(0, 20, 0, 20),
BackgroundColor3 = _0x560B.Theme.LightContrast,
BorderSizePixel = 0,
Image ="",
ZIndex = 4,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x7E3A, { CornerRadius = UDim.new(1, 0) })
_0x560B:_bindTheme(_0x7E3A,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
local _0x55A2 = _0xDBC3(_0x8EDE, _0x42D7, 12, _0x560B.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0x55A2.Name =string.char(84,105,116,108,101)_0x55A2.Position = UDim2.new(0, 34, 0, 0)
_0x55A2.Size = UDim2.new(0.45, -34, 1, 0)
_0x55A2.TextTruncate = Enum.TextTruncate.AtEnd
_0x55A2.ZIndex = 4
_0x560B:_bindTheme(_0x55A2,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xF5C1 = _0xDBC3(_0x8EDE, _0x9445 orstring.char(83,101,108,101,99,116,32,112,108,97,121,101,114,46,46,46), 11, _0x560B.Theme.TextColor, Enum.Font.GothamMedium, Enum.TextXAlignment.Right)
_0xF5C1.TextTransparency = 0.25
_0xF5C1.AnchorPoint = Vector2.new(1, 0.5)
_0xF5C1.Position = UDim2.new(1, -24, 0.5, 0)
_0xF5C1.Size = UDim2.new(0.48, 0, 1, 0)
_0xF5C1.TextTruncate = Enum.TextTruncate.AtEnd
_0xF5C1.ZIndex = 4
_0x560B:_bindTheme(_0xF5C1,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xEB55 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x8EDE, {
Name =string.char(65,114,114,111,119),
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -8, 0.5, 0),
Size = UDim2.new(0, 10, 0, 10),
BackgroundTransparency = 1,
Image =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,53,48,49,50,53,51,57,52,48,51),
ImageColor3 = _0x560B.Theme.TextColor,
ZIndex = 4,
})
_0x560B:_bindTheme(_0xEB55,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x1AF7 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0xAB2E, {
Name =string.char(68,114,97,119,101,114),
BackgroundTransparency = 1,
Position = UDim2.new(0, 0, 0, 35),
Size = UDim2.new(1, 0, 0, 148),
Image = _0x8A23,
ImageColor3 = _0x560B.Theme.DarkContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0xCFB2,
ZIndex = 3,
})
_0x560B:_bindTheme(_0x1AF7,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0x8DDF = _0x4A9B(string.char(84,101,120,116,66,111,120), _0x1AF7, {
Name =string.char(83,101,97,114,99,104),
Position = UDim2.new(0, 8, 0, 6),
Size = UDim2.new(1, -16, 0, 22),
BackgroundColor3 = _0x560B.Theme.LightContrast,
BorderSizePixel = 0,
ClearTextOnFocus = false,
Font = Enum.Font.Gotham,
PlaceholderText =string.char(83,101,97,114,99,104,32,112,108,97,121,101,114,46,46,46),
PlaceholderColor3 = _0xED25.Placeholder,
Text ="",
TextColor3 = _0x560B.Theme.TextColor,
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Left,
ZIndex = 4,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x8DDF, { CornerRadius = UDim.new(0, 4) })
_0x4A9B(string.char(85,73,80,97,100,100,105,110,103), _0x8DDF, { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) })
_0x560B:_bindTheme(_0x8DDF,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
_0x560B:_bindTheme(_0x8DDF,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x5C2D = _0x4A9B(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101), _0x1AF7, {
Name =string.char(80,108,97,121,101,114,76,105,115,116),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.new(0, 6, 0, 32),
Size = UDim2.new(1, -12, 1, -38),
CanvasSize = UDim2.new(0, 0, 0, 0),
ScrollBarThickness = 2,
ScrollBarImageColor3 = _0x560B.Theme.LightContrast,
ZIndex = 4,
})
local _0x71AA = _0x4A9B(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0x5C2D, {
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, 3),
})
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0xAB2E,string.char(83,116,114,105,110,103), _0x9EA0)
_0xF233._callback = _0x9EA0.callback
_0xF233._titleLabel = _0x55A2
_0xF233._defaultValue = _0x9445 or""local function _0x68EF()
local _0xC99F = _0x9445 and _0x55FD:FindFirstChild(_0x9445) or nil
if _0xC99F then
_0xF5C1.Text = _0xC99F.DisplayName ~= _0xC99F.Name and (_0xC99F.DisplayName ..string.char(32,40,64).. _0xC99F.Name ..string.char(41)) or _0xC99F.Name
_0x7E3A.Image =string.char(114,98,120,116,104,117,109,98,58,47,47,116,121,112,101,61,65,118,97,116,97,114,72,101,97,100,83,104,111,116,38,105,100,61).. tostring(_0xC99F.UserId) ..string.char(38,119,61,52,56,38,104,61,52,56)elseif _0x9445 and _0x9445 ~=""then
_0xF5C1.Text = _0x9445
_0x7E3A.Image =""else
_0xF5C1.Text =string.char(83,101,108,101,99,116,32,112,108,97,121,101,114,46,46,46)_0x7E3A.Image =""end
end
local _0x3C74 = {}
local function _0x7FA7(_0xFB33)
local _0x91F6 = _0x3C74[_0xFB33]
if not _0x91F6 then return end
_0x3C74[_0xFB33] = nil
if _0x91F6.conn then
_0xF233._connections[_0x91F6.conn] = nil
_0x560B._connections[_0x91F6.conn] = nil
pcall(function() _0x91F6.conn:Disconnect() end)
end
if _0x91F6.btn and _0x91F6.btn.Parent then _0x91F6.btn:Destroy() end
end
local function _0x6656()
local _0x33E1 = _0x8DDF.Text:lower()
local _0x9F68 = {}
local _0xECF5 = 0
for _0xEDF8, _0xC99F in ipairs(_0x55FD:GetPlayers()) do
if _0xE9B4 and _0xC99F == _0x6710 then continue end
local _0xC210 = _0xC99F.UserId
_0x9F68[_0xC210] = true
local _0x91F6 = _0x3C74[_0xC210]
if not _0x91F6 then
local _0x9802 = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0x5C2D, {
Name =string.char(80,108,114,95).. _0xC99F.Name,
LayoutOrder = 0,
Size = UDim2.new(1, -4, 0, 30),
BackgroundColor3 = _0x560B.Theme.LightContrast,
BackgroundTransparency = 0.72,
BorderSizePixel = 0,
AutoButtonColor = false,
Text ="",
ZIndex = 4,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x9802, { CornerRadius = UDim.new(0, 4) })
_0x560B:_bindTheme(_0x9802,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51),string.char(76,105,103,104,116,67,111,110,116,114,97,115,116))
local _0x4B79 = _0x4A9B(string.char(73,109,97,103,101,76,97,98,101,108), _0x9802, {
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 6, 0.5, 0),
Size = UDim2.new(0, 20, 0, 20),
BackgroundColor3 = _0x560B.Theme.DarkContrast,
BorderSizePixel = 0,
Image =string.char(114,98,120,116,104,117,109,98,58,47,47,116,121,112,101,61,65,118,97,116,97,114,72,101,97,100,83,104,111,116,38,105,100,61).. tostring(_0xC210) ..string.char(38,119,61,52,56,38,104,61,52,56),
ZIndex = 5,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x4B79, { CornerRadius = UDim.new(1, 0) })
local _0x2D6D = _0xDBC3(_0x9802, _0xC99F.DisplayName, 11, _0x560B.Theme.TextColor, Enum.Font.GothamMedium, Enum.TextXAlignment.Left)
_0x2D6D.Position = UDim2.new(0, 32, 0, 2)
_0x2D6D.Size = UDim2.new(1, -38, 0, 13)
_0x2D6D.ZIndex = 5
_0x560B:_bindTheme(_0x2D6D,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x11DC = _0xDBC3(_0x9802,string.char(64).. _0xC99F.Name ..string.char(32,226,128,162,32).. tostring(_0xC210), 9, _0x560B.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0x11DC.TextTransparency = 0.45
_0x11DC.Position = UDim2.new(0, 32, 0, 15)
_0x11DC.Size = UDim2.new(1, -38, 0, 12)
_0x11DC.ZIndex = 5
_0x560B:_bindTheme(_0x11DC,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0x52DE = _0x9802.MouseButton1Click:Connect(function()
_0xF233:Set(_0xC99F.Name, false)
_0x0EDC = false
_0x405B(_0xAB2E, 0.18, { Size = UDim2.new(1, 0, 0, 32) }, nil, nil, _0x560B)
_0x405B(_0xEB55, 0.16, { Rotation = 0 }, nil, nil, _0x560B)
task.delay(0.19, function() if _0x2FB7.Resize then _0x2FB7:Resize() end end)
end)
_0xF233:_track(_0x52DE)
_0x91F6 = {
_0x6F00 = _0x9802,
_0xF255 = _0x52DE,
nameLower = _0xC99F.Name:lower(),
displayLower = _0xC99F.DisplayName:lower(),
name = _0xC99F.Name,
}
_0x3C74[_0xC210] = _0x91F6
end
local _0x6C6F = (_0x33E1 =="") or (_0x91F6.nameLower:find(_0x33E1, 1, true) ~= nil) or (_0x91F6.displayLower:find(_0x33E1, 1, true) ~= nil)
if _0x91F6.btn.Visible ~= _0x6C6F then _0x91F6.btn.Visible = _0x6C6F end
if _0x6C6F then
_0xECF5 += 1
_0x91F6.btn.LayoutOrder = _0xECF5
local _0xD21D = (_0x9445 == _0x91F6.name) and 0.25 or 0.72
if _0x91F6.btn.BackgroundTransparency ~= _0xD21D then
_0x91F6.btn.BackgroundTransparency = _0xD21D
end
end
end
for _0xC210 in pairs(_0x3C74) do
if not _0x9F68[_0xC210] then _0x7FA7(_0xC210) end
end
_0x5C2D.CanvasSize = UDim2.new(0, 0, 0, _0xECF5 * 33)
end
function _0xF233:Get() return _0x9445 end
function _0xF233:GetPlayer() return _0x9445 and _0x55FD:FindFirstChild(_0x9445) or nil end
function _0xF233:Set(_0x7EDC, silent)
if typeof(_0x7EDC) ==string.char(73,110,115,116,97,110,99,101)and _0x7EDC:IsA(string.char(80,108,97,121,101,114)) then
_0x9445 = _0x7EDC.Name
else
_0x9445 = tostring(_0x7EDC or"")
end
_0x68EF()
_0x6656()
if not silent then
_0xE4C3(_0x2FB7._callback, _0x2FB7:GetPlayer() or _0x9445, _0x9445)
if _0x560B._scheduleAutoSave then _0x560B:_scheduleAutoSave() end
end
return _0x9445
end
function _0xF233:Refresh()
_0x68EF()
_0x6656()
return _0x2FB7
end
_0xF233:_track(_0x8EDE.MouseButton1Click:Connect(function()
_0x0EDC = not _0x0EDC
if _0x0EDC then _0x6656() end
_0x405B(_0xAB2E, 0.2, { Size = UDim2.new(1, 0, 0, _0x0EDC and 184 or 32) }, nil, nil, _0x560B)
_0x405B(_0xEB55, 0.18, { Rotation = _0x0EDC and 180 or 0 }, nil, nil, _0x560B)
task.delay(0.21, function() if _0x2FB7.Resize then _0x2FB7:Resize() end end)
end))
local _0x63EC = 0
_0xF233:_track(_0x8DDF:GetPropertyChangedSignal(string.char(84,101,120,116)):Connect(function()
if not _0x0EDC then return end
_0x63EC += 1
local _0x08A0 = _0x63EC
task.delay(0.08, function()
if _0x08A0 == _0x63EC and _0x0EDC and not _0xF233._destroyed then
_0x6656()
end
end)
end))
_0xF233:_track(_0x55FD.PlayerAdded:Connect(function() if _0x0EDC then _0x6656() end end))
_0xF233:_track(_0x55FD.PlayerRemoving:Connect(function(_0xC99F)
if _0x9445 == _0xC99F.Name then _0x68EF() end
if _0x0EDC then _0x6656() end
end))
_0x68EF()
if _0x9EA0.info then _0xF233:AddInfo(_0x9EA0.info) end
return _0xF233
end
_0x988C.AddPlayerPicker = _0x988C.addPlayerPickerfunction _0x988C:addHoldButton(titleOrOptions, durationOrCallback, _0xBB8A)
local _0x42D7, _0x9EA0 = _0x3BF7(titleOrOptions,string.char(72,111,108,100,32,116,111,32,67,111,110,102,105,114,109))
if type(titleOrOptions) ~=string.char(116,97,98,108,101)then
if type(durationOrCallback) ==string.char(102,117,110,99,116,105,111,110)then
_0x9EA0.duration = 0.8
_0x9EA0.callback = durationOrCallback
else
_0x9EA0.duration = tonumber(durationOrCallback) or 0.8
_0x9EA0.callback = _0xBB8A
end
end
local _0x560B = _0x2FB7.page.library
local _0x06C2 = math.max(0.2, tonumber(_0x9EA0.duration) or 0.8)
local _0x7D4F = tostring(_0x9EA0.confirmText or (string.char(72,111,108,100,32).. string.format(string.char(37,46,49,102,115), _0x06C2) ..string.char(46,46,46)))
local _0x4F15 = _0x9EA0.color or _0xED25.Danger
local _0x6F00 = _0x4A9B(string.char(73,109,97,103,101,66,117,116,116,111,110), _0x2FB7.container, {
Name =string.char(72,111,108,100,66,117,116,116,111,110,95).. _0x42D7,
BackgroundTransparency = 1,
BorderSizePixel = 0,
AutoButtonColor = false,
ClipsDescendants = true,
Size = UDim2.new(1, 0, 0, 30),
Image = _0x8A23,
ImageColor3 = _0x560B.Theme.DarkContrast,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = _0xCFB2,
ZIndex = 2,
})
_0x560B:_bindTheme(_0x6F00,string.char(73,109,97,103,101,67,111,108,111,114,51),string.char(68,97,114,107,67,111,110,116,114,97,115,116))
local _0x4E65 = _0x4A9B(string.char(70,114,97,109,101), _0x6F00, {
Name =string.char(72,111,108,100,70,105,108,108),
BackgroundColor3 = _0x4F15,
BackgroundTransparency = 0.72,
BorderSizePixel = 0,
Size = UDim2.new(0, 0, 1, 0),
ZIndex = 3,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x4E65, { CornerRadius = UDim.new(0, 5) })
local _0xC879 = _0xDBC3(_0x6F00, _0x42D7, 12, _0x560B.Theme.TextColor, Enum.Font.GothamMedium, Enum.TextXAlignment.Center)
_0xC879.Name =string.char(84,105,116,108,101)_0xC879.Size = UDim2.new(1, -16, 1, 0)
_0xC879.Position = UDim2.new(0, 8, 0, 0)
_0xC879.ZIndex = 4
_0x560B:_bindTheme(_0xC879,string.char(84,101,120,116,67,111,108,111,114,51),string.char(84,101,120,116,67,111,108,111,114))
local _0xF233 = _0x2FB7:_makeHandle(_0x42D7, _0x6F00,string.char(72,111,108,100,66,117,116,116,111,110), _0x9EA0)
_0xF233._callback = _0x9EA0.callback
_0xF233._titleLabel = _0xC879
local _0xB2E2 = false
local _0xD9D4 = 0
local _0x51CB = nil
local _0xD667 = nil
local function _0x3E14()
if not _0xB2E2 then return end
_0xB2E2 = false
_0xD9D4 += 1
_0x51CB = nil
if _0xD667 then _0xD667:Disconnect(); _0xD667 = nil end
_0x405B(_0x4E65, 0.18, { Size = UDim2.new(0, 0, 1, 0) }, nil, nil, _0x560B)
_0xC879.Text = _0xF233.Options.title or _0x42D7
end
local function _0x56D1(inputObject)
if _0xB2E2 or _0xF233._destroyed then return end
_0xB2E2 = true
_0xD9D4 += 1
local _0x08A0 = _0xD9D4
if inputObject.UserInputType == Enum.UserInputType.Touch then _0x51CB = inputObject end
_0xC879.Text = _0x7D4F
_0x4E65.BackgroundColor3 = _0x4F15
_0x4E65.Size = UDim2.new(0, 0, 1, 0)
_0x405B(_0x4E65, _0x06C2, { Size = UDim2.new(1, 0, 1, 0) }, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, _0x560B)
_0xD667 = _0x5BAE.InputEnded:Connect(function(ended)
local _0x0C49 = (ended.UserInputType == Enum.UserInputType.MouseButton1)
or (ended.UserInputType == Enum.UserInputType.Touch and ended == _0x51CB)
if _0x0C49 then _0x3E14() end
end)
task.delay(_0x06C2, function()
if _0x08A0 ~= _0xD9D4 or not _0xB2E2 or _0xF233._destroyed then return end
_0xB2E2 = false
_0x51CB = nil
if _0xD667 then _0xD667:Disconnect(); _0xD667 = nil end
_0x4E65.BackgroundColor3 = _0xED25.Success
_0xC879.Text = tostring(_0x9EA0.doneText orstring.char(67,111,110,102,105,114,109,101,100,33))
if type(_0xF233._callback) ==string.char(102,117,110,99,116,105,111,110)then _0xE4C3(_0xF233._callback) end
task.delay(0.45, function()
if _0x6F00.Parent and not _0xB2E2 then
_0x405B(_0x4E65, 0.25, { Size = UDim2.new(0, 0, 1, 0) }, nil, nil, _0x560B)
_0xC879.Text = _0xF233.Options.title or _0x42D7
end
end)
end)
end
_0xB87B(_0x560B, _0x6F00, _0xF233)
_0xF233:_track(_0x6F00.InputBegan:Connect(function(inputObject)
if inputObject.UserInputType == Enum.UserInputType.MouseButton1 or inputObject.UserInputType == Enum.UserInputType.Touch then
_0x56D1(inputObject)
end
end))
local _0x1CDC = _0xF233.Destroy
function _0xF233:Destroy()
_0x3E14()
_0x1CDC(_0x2FB7)
end
if _0x9EA0.info then _0xF233:AddInfo(_0x9EA0.info) end
return _0xF233
end
_0x988C.AddHoldButton = _0x988C.addHoldButtonend
end)()
if type(_0x52A3) ==string.char(102,117,110,99,116,105,111,110)then _0x52A3(_0xE6BA, _0xE6BA._ctx) end
end
if type(_0xE6BA._applyGuards) ==string.char(102,117,110,99,116,105,111,110)then _0xE6BA._applyGuards() endfunction _0x84DE:ShowKeySystem(_0x9EA0)
if _0x2FB7._destroyed or not _0x2FB7._gui then return nil end
_0x9EA0 = type(_0x9EA0) ==string.char(116,97,98,108,101)and _0x9EA0 or {}
local _0x42D7 = tostring(_0x9EA0.title or (_0x2FB7._title orstring.char(86,101,110,121,120)) ..string.char(32,226,128,162,32,75,101,121,32,83,121,115,116,101,109))
local _0x8170 = tostring(_0x9EA0.subtitle orstring.char(71,101,116,32,97,32,107,101,121,32,102,114,111,109,32,116,104,101,32,108,105,110,107,32,98,101,108,111,119,32,97,110,100,32,99,111,110,102,105,114,109,32,116,111,32,117,110,108,111,99,107,46))
local _0xA7DB = _0x9EA0.getKeyUrl or _0x9EA0.link or""local _0xBA59 = _0x9EA0.keyUrl or _0x9EA0.verifyUrl
local _0xB31B = type(_0x9EA0.key) ==string.char(115,116,114,105,110,103)and _0x9EA0.key or nil
local _0x7A7E = type(_0x9EA0.keys) ==string.char(116,97,98,108,101)and _0x9EA0.keys or nil
local _0xB341 = type(_0x9EA0.validator) ==string.char(102,117,110,99,116,105,111,110)and _0x9EA0.validator or nil
local _0x9D8B = _0x9EA0.remember ~= false
local _0xE8E0 = tostring(_0x9EA0.folder or _0x2FB7._configFolder orstring.char(86,101,110,121,120,70,97,115,116,66,111,111,116,76,97,98))
local _0xDB10 = _0xE8E0 ..string.char(47).. tostring(_0x9EA0.fileName orstring.char(115,97,118,101,100,95,107,101,121,46,116,120,116))
local _0x9DB7 = _0x9EA0.revealMain ~= false
local _0x054E = _0x9EA0.toggleKey or Enum.KeyCode.RightShift
local _0x1261 = _0x9EA0.showToggleButton ~= false
local _0x5B03 = type(_0x9EA0.onSuccess) ==string.char(102,117,110,99,116,105,111,110)and _0x9EA0.onSuccess or nil
local _0x4F70 = type(_0x9EA0.onFail) ==string.char(102,117,110,99,116,105,111,110)and _0x9EA0.onFail or nillocal _0xDCEA = Color3.fromRGB(16, 16, 16)
local _0x17CF = Color3.fromRGB(28, 28, 28)
local _0x3EA2 = Color3.fromRGB(40, 40, 40)
local _0xF3D6 = Color3.fromRGB(255, 255, 255)
local _0xCEC2 = Color3.fromRGB(165, 165, 165)
local _0x2C7A = Color3.fromRGB(14, 14, 14)
local function _0x791F(str)
return (tostring(str or""):gsub(string.char(94,37,115,43),""):gsub(string.char(37,115,43,36),""))
end
local function _0x715B(rawKey)
local _0x875F = _0x791F(rawKey)
if _0x875F ==""then return false,string.char(80,108,101,97,115,101,32,101,110,116,101,114,32,97,32,107,101,121,32,102,105,114,115,116,46)end
if _0xB341 then
local _0x06CB, _0x5A71, _0x96F9 = pcall(_0xB341, _0x875F)
if _0x06CB and _0x5A71 == true then return true, _0x96F9 orstring.char(75,101,121,32,118,101,114,105,102,105,101,100,33)end
return false, _0x96F9 orstring.char(73,110,118,97,108,105,100,32,107,101,121,46)end
if _0xB31B and _0x791F(_0xB31B) ~=""and _0x791F(_0xB31B) == _0x875F then
return true,string.char(75,101,121,32,118,101,114,105,102,105,101,100,33)end
if _0x7A7E then
for _0xEDF8, _0xF25B in ipairs(_0x7A7E) do
if _0x791F(_0xF25B) == _0x875F then return true,string.char(75,101,121,32,118,101,114,105,102,105,101,100,33)end
end
end
if type(_0xBA59) ==string.char(115,116,114,105,110,103)and _0xBA59 ~=""then
local _0x4720 = _0xBA59:find(string.char(63), 1, true) andstring.char(38)orstring.char(63)local _0xFF0E, _0xE8FA = pcall(function()
return game:HttpGet(_0xBA59 .. _0x4720 ..string.char(116,61).. tostring(os.time()))
end)
if not _0xFF0E or type(_0xE8FA) ~=string.char(115,116,114,105,110,103)then
return false,string.char(67,111,117,108,100,32,110,111,116,32,114,101,97,99,104,32,107,101,121,32,115,101,114,118,101,114,46)end
if _0x791F(_0xE8FA) == _0x875F then return true,string.char(75,101,121,32,118,101,114,105,102,105,101,100,33)end
for _0xAD19 in _0xE8FA:gmatch(string.char(91,94,13,10,93,43)) do
if _0x791F(_0xAD19) == _0x875F then return true,string.char(75,101,121,32,118,101,114,105,102,105,101,100,33)end
end
return false,string.char(75,101,121,32,110,111,116,32,102,111,117,110,100,32,111,110,32,115,101,114,118,101,114,46)end
if (not _0xB31B or _0x791F(_0xB31B) =="") and not _0x7A7E and (not _0xBA59 or _0xBA59 =="") and not _0xB341 then
return false,string.char(78,111,32,107,101,121,32,118,97,108,105,100,97,116,111,114,32,99,111,110,102,105,103,117,114,101,100,46)end
return false,string.char(73,110,118,97,108,105,100,32,107,101,121,46,32,80,108,101,97,115,101,32,99,104,101,99,107,32,97,110,100,32,116,114,121,32,97,103,97,105,110,46)end
local function _0x47FA(_0x875F)
if not _0x9D8B or type(writefile) ~=string.char(102,117,110,99,116,105,111,110)then return end
pcall(function()
if type(makefolder) ==string.char(102,117,110,99,116,105,111,110)and type(isfolder) ==string.char(102,117,110,99,116,105,111,110)and not isfolder(_0xE8E0) then
makefolder(_0xE8E0)
end
writefile(_0xDB10, _0x875F)
end)
end
local function _0x08B2()
if not _0x9D8B or type(readfile) ~=string.char(102,117,110,99,116,105,111,110)or type(isfile) ~=string.char(102,117,110,99,116,105,111,110)then return nil end
if not isfile(_0xDB10) then return nil end
local _0x06CB, _0x98F8 = pcall(readfile, _0xDB10)
if _0x06CB and type(_0x98F8) ==string.char(115,116,114,105,110,103)and _0x791F(_0x98F8) ~=""then
return _0x791F(_0x98F8)
end
return nil
end
local function _0x0C81(verifiedKey)
if _0x9DB7 and _0x2FB7._main then
_0x2FB7._main.Visible = true
_0x2FB7._collapsed = false
end
if _0x5B03 then _0xE4C3(_0x5B03, verifiedKey) end
endlocal _0xEC31 = _0x08B2()
if _0xEC31 and _0x715B(_0xEC31) then
_0x0C81(_0xEC31)
return { Verified = true, Key = _0xEC31, Auto = true }
end_0x2FB7._overlays = _0x2FB7._overlays or {}
local _0x6AD5 = _0x4A9B(string.char(70,114,97,109,101), _0x2FB7._gui, {
Name =string.char(86,101,110,121,120,75,101,121,83,121,115,116,101,109,66,97,99,107,100,114,111,112),
Active = false,
BackgroundColor3 = Color3.new(0, 0, 0),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.fromScale(1, 1),
ZIndex = 90,
})
_0x2FB7._overlays[_0x6AD5] = truelocal _0x96FF
if _0x1261 then
_0x96FF = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0x2FB7._gui, {
Name =string.char(86,101,110,121,120,75,101,121,84,111,103,103,108,101,80,105,108,108),
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.new(0, 16, 1, -16),
Size = UDim2.new(0, 74, 0, 30),
BackgroundColor3 = _0xDCEA,
BorderSizePixel = 0,
AutoButtonColor = false,
Font = Enum.Font.GothamBold,
Text =string.char(75,69,89),
TextColor3 = _0xF3D6,
TextSize = 11,
Visible = false,
ZIndex = 95,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x96FF, { CornerRadius = UDim.new(0, 8) })
_0x2FB7._overlays[_0x96FF] = true
endlocal _0xF051 = _0x4A9B(string.char(70,114,97,109,101), _0x6AD5, {
Name =string.char(75,101,121,67,97,114,100),
Active = true,
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.new(0, 368, 0, 204),
BackgroundColor3 = _0xDCEA,
BorderSizePixel = 0,
ZIndex = 91,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0xF051, { CornerRadius = UDim.new(0, 10) })
local _0xB25E = _0x4A9B(string.char(85,73,83,99,97,108,101), _0xF051, { Scale = 0.9 })local _0x46F6 = _0x4A9B(string.char(70,114,97,109,101), _0xF051, {
Name =string.char(68,114,97,103,72,101,97,100,101,114),
Active = true,
BackgroundTransparency = 1,
Position = UDim2.new(0, 0, 0, 0),
Size = UDim2.new(1, 0, 0, 62),
ZIndex = 92,
})
local _0x55A2 = _0xDBC3(_0x46F6, _0x42D7, 15, _0xF3D6, Enum.Font.GothamBold, Enum.TextXAlignment.Left)
_0x55A2.Position = UDim2.new(0, 20, 0, 18)
_0x55A2.Size = UDim2.new(1, -66, 0, 20)
_0x55A2.ZIndex = 93
local _0x11DC = _0xDBC3(_0x46F6, _0x8170, 11, _0xCEC2, Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0x11DC.Position = UDim2.new(0, 20, 0, 39)
_0x11DC.Size = UDim2.new(1, -40, 0, 16)
_0x11DC.TextTruncate = Enum.TextTruncate.AtEnd
_0x11DC.ZIndex = 93local _0x623C = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0xF051, {
Name =string.char(72,105,100,101,75,101,121,80,111,112,117,112),
AnchorPoint = Vector2.new(1, 0),
Position = UDim2.new(1, -14, 0, 14),
Size = UDim2.new(0, 26, 0, 26),
BackgroundColor3 = _0x17CF,
BorderSizePixel = 0,
AutoButtonColor = false,
Font = Enum.Font.GothamBold,
Text =string.char(45),
TextColor3 = _0xF3D6,
TextSize = 14,
ZIndex = 94,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x623C, { CornerRadius = UDim.new(0, 6) })local _0x9EF5 = _0x4A9B(string.char(70,114,97,109,101), _0xF051, {
BackgroundColor3 = _0x17CF,
BorderSizePixel = 0,
Position = UDim2.new(0, 20, 0, 72),
Size = UDim2.new(1, -40, 0, 38),
ZIndex = 92,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x9EF5, { CornerRadius = UDim.new(0, 7) })
local _0x94E3 = _0x4A9B(string.char(84,101,120,116,66,111,120), _0x9EF5, {
Name =string.char(75,101,121,73,110,112,117,116),
BackgroundTransparency = 1,
Position = UDim2.new(0, 12, 0, 0),
Size = UDim2.new(1, -24, 1, 0),
ClearTextOnFocus = false,
Font = Enum.Font.Gotham,
PlaceholderText =string.char(80,97,115,116,101,32,121,111,117,114,32,107,101,121,32,104,101,114,101,46,46,46),
PlaceholderColor3 = Color3.fromRGB(115, 115, 115),
Text ="",
TextColor3 = _0xF3D6,
TextSize = 12,
TextXAlignment = Enum.TextXAlignment.Left,
ZIndex = 93,
})local _0x5CF6 = _0xDBC3(_0xF051,string.char(87,97,105,116,105,110,103,32,102,111,114,32,107,101,121,46,46,46), 11, _0xCEC2, Enum.Font.Gotham, Enum.TextXAlignment.Left)
_0x5CF6.Position = UDim2.new(0, 22, 0, 117)
_0x5CF6.Size = UDim2.new(1, -44, 0, 16)
_0x5CF6.ZIndex = 92
local function _0x727D(_0x96F9, _0x0FF8)
_0x5CF6.Text = tostring(_0x96F9 or"")
if _0x0FF8 then _0x405B(_0x5CF6, 0.14, { TextColor3 = _0x0FF8 }, nil, nil, _0x2FB7) end
endlocal _0x1DA8 = _0x4A9B(string.char(70,114,97,109,101), _0xF051, {
BackgroundTransparency = 1,
Position = UDim2.new(0, 20, 1, -54),
Size = UDim2.new(1, -40, 0, 36),
ZIndex = 92,
})
local _0x6C0D = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0x1DA8, {
Name =string.char(71,101,116,75,101,121,66,117,116,116,111,110),
Position = UDim2.new(0, 0, 0, 0),
Size = UDim2.new(0.47, 0, 1, 0),
BackgroundColor3 = _0x17CF,
BorderSizePixel = 0,
AutoButtonColor = false,
Font = Enum.Font.GothamSemibold,
Text =string.char(71,101,116,32,75,101,121),
TextColor3 = _0xF3D6,
TextSize = 12,
ZIndex = 93,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x6C0D, { CornerRadius = UDim.new(0, 7) })
local _0x8CBB = _0x4A9B(string.char(84,101,120,116,66,117,116,116,111,110), _0x1DA8, {
Name =string.char(67,111,110,102,105,114,109,66,117,116,116,111,110),
AnchorPoint = Vector2.new(1, 0),
Position = UDim2.new(1, 0, 0, 0),
Size = UDim2.new(0.5, 0, 1, 0),
BackgroundColor3 = _0xF3D6,
BorderSizePixel = 0,
AutoButtonColor = false,
Font = Enum.Font.GothamBold,
Text =string.char(67,111,110,102,105,114,109),
TextColor3 = _0x2C7A,
TextSize = 12,
ZIndex = 93,
})
_0x4A9B(string.char(85,73,67,111,114,110,101,114), _0x8CBB, { CornerRadius = UDim.new(0, 7) })
local _0x1D71 = false
local _0x3D0C = true
local _0xF5E2 = false
local function _0x1482(_0x6B51)
if _0x1D71 then return end
_0x3D0C = _0x6B51 == true
if _0x3D0C then
_0x6AD5.Visible = true
_0xF051.Visible = true
if _0x96FF then _0x96FF.Visible = false end
_0x405B(_0x6AD5, 0.2, { BackgroundTransparency = 0.45 }, nil, nil, _0x2FB7)
_0x405B(_0xB25E, 0.2, { Scale = 1 }, nil, nil, _0x2FB7)
else
_0x405B(_0xB25E, 0.14, { Scale = 0.92 }, nil, nil, _0x2FB7)
_0x405B(_0x6AD5, 0.16, { BackgroundTransparency = 1 }, nil, nil, _0x2FB7)
task.delay(0.17, function()
if not _0x1D71 and not _0x3D0C then
_0x6AD5.Visible = false
_0xF051.Visible = false
if _0x96FF then _0x96FF.Visible = true end
end
end)
end
end
local function _0x373C(verifiedKey)
if _0x1D71 then return end
_0x1D71 = true
_0x2FB7._overlays[_0x6AD5] = nil
if _0x96FF then
_0x2FB7._overlays[_0x96FF] = nil
if _0x96FF.Parent then _0x96FF:Destroy() end
end
_0x405B(_0xB25E, 0.15, { Scale = 0.9 }, nil, nil, _0x2FB7)
_0x405B(_0x6AD5, 0.18, { BackgroundTransparency = 1 }, nil, nil, _0x2FB7)
task.delay(0.19, function()
if _0x6AD5 and _0x6AD5.Parent then _0x6AD5:Destroy() end
if verifiedKey then _0x0C81(verifiedKey) end
end)
end
local function _0x5CF3()
local _0x3175 = _0xF051.Position
for _0xEDF8, ox in ipairs({ -8, 8, -5, 5, 0 }) do
if _0x1D71 or not _0xF051.Parent then break end
_0x405B(_0xF051, 0.04, { Position = UDim2.new(_0x3175.X.Scale, _0x3175.X.Offset + ox, _0x3175.Y.Scale, _0x3175.Y.Offset) }, nil, nil, _0x2FB7)
task.wait(0.045)
end
if not _0x1D71 and _0xF051.Parent then _0xF051.Position = _0x3175 end
endlocal _0x715E = false
local _0x6341, _0xAD57
_0x2FB7:_connect(_0x46F6.InputBegan, function(inp)
if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
_0x715E = true
_0x6341 = inp.Position
_0xAD57 = _0xF051.Position
end
end)
_0x2FB7:_connect(_0x5BAE.InputChanged, function(inp)
if _0x715E and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
local _0x570C = inp.Position - _0x6341
_0xF051.Position = UDim2.new(_0xAD57.X.Scale, _0xAD57.X.Offset + _0x570C.X, _0xAD57.Y.Scale, _0xAD57.Y.Offset + _0x570C.Y)
end
end)
_0x2FB7:_connect(_0x5BAE.InputEnded, function(inp)
if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
_0x715E = false
end
end)_0x2FB7:_connect(_0x623C.Activated, function() _0x1482(false) end)
_0x2FB7:_connect(_0x623C.MouseEnter, function() _0x405B(_0x623C, 0.12, { BackgroundColor3 = _0x3EA2 }, nil, nil, _0x2FB7) end)
_0x2FB7:_connect(_0x623C.MouseLeave, function() _0x405B(_0x623C, 0.12, { BackgroundColor3 = _0x17CF }, nil, nil, _0x2FB7) end)
if _0x96FF then
_0x2FB7:_connect(_0x96FF.Activated, function() _0x1482(true) end)
end
if typeof(_0x054E) ==string.char(69,110,117,109,73,116,101,109)then
_0x2FB7:_connect(_0x5BAE.InputBegan, function(inp, gp)
if gp or _0x1D71 then return end
if inp.UserInputType == Enum.UserInputType.Keyboard and inp.KeyCode == _0x054E then
_0x1482(not _0x3D0C)
end
end)
end_0x2FB7:_connect(_0x94E3.Focused, function()
_0x405B(_0x9EF5, 0.14, { BackgroundColor3 = _0x3EA2 }, nil, nil, _0x2FB7)
end)
_0x2FB7:_connect(_0x94E3.FocusLost, function()
_0x405B(_0x9EF5, 0.14, { BackgroundColor3 = _0x17CF }, nil, nil, _0x2FB7)
end)_0x2FB7:_connect(_0x6C0D.MouseEnter, function()
_0x405B(_0x6C0D, 0.12, { BackgroundColor3 = _0x3EA2 }, nil, nil, _0x2FB7)
end)
_0x2FB7:_connect(_0x6C0D.MouseLeave, function()
_0x405B(_0x6C0D, 0.12, { BackgroundColor3 = _0x17CF }, nil, nil, _0x2FB7)
end)
_0x2FB7:_connect(_0x8CBB.MouseEnter, function()
_0x405B(_0x8CBB, 0.12, { BackgroundTransparency = 0.15 }, nil, nil, _0x2FB7)
end)
_0x2FB7:_connect(_0x8CBB.MouseLeave, function()
_0x405B(_0x8CBB, 0.12, { BackgroundTransparency = 0 }, nil, nil, _0x2FB7)
end)_0x2FB7:_connect(_0x6C0D.Activated, function()
_0x6C0D.TextSize = 13
_0x405B(_0x6C0D, 0.14, { TextSize = 12 }, nil, nil, _0x2FB7)
if type(_0xA7DB) ~=string.char(115,116,114,105,110,103)or _0xA7DB ==""then
_0x727D(string.char(78,111,32,71,101,116,32,75,101,121,32,108,105,110,107,32,99,111,110,102,105,103,117,114,101,100,46), _0xCEC2)
return
end
local _0xF3FB = (type(setclipboard) ==string.char(102,117,110,99,116,105,111,110)and setclipboard)
or (type(toclipboard) ==string.char(102,117,110,99,116,105,111,110)and toclipboard)
if _0xF3FB then
pcall(_0xF3FB, _0xA7DB)
_0x727D(string.char(76,105,110,107,32,99,111,112,105,101,100,33,32,79,112,101,110,32,105,116,32,105,110,32,121,111,117,114,32,98,114,111,119,115,101,114,46), _0xF3D6)
else
_0x94E3.Text = _0xA7DB
_0x727D(string.char(67,111,112,121,32,108,105,110,107,32,97,98,111,118,101,32,116,111,32,111,112,101,110,32,105,110,32,98,114,111,119,115,101,114,46), _0xF3D6)
end
end)local function _0xF2E7()
if _0xF5E2 or _0x1D71 then return end
_0xF5E2 = true
_0x8CBB.Text =string.char(67,104,101,99,107,105,110,103,46,46,46)_0x727D(string.char(86,101,114,105,102,121,105,110,103,32,107,101,121,46,46,46), _0xCEC2)
task.spawn(function()
local _0x06CB, _0x96F9 = _0x715B(_0x94E3.Text)
if _0x1D71 then return end
if _0x06CB then
local _0x0F53 = _0x791F(_0x94E3.Text)
_0x47FA(_0x0F53)
_0x8CBB.Text =string.char(86,101,114,105,102,105,101,100)_0x405B(_0x8CBB, 0.16, { BackgroundColor3 = Color3.fromRGB(68, 214, 118), TextColor3 = Color3.fromRGB(12, 12, 12) }, nil, nil, _0x2FB7)
_0x727D(_0x96F9 orstring.char(75,101,121,32,118,101,114,105,102,105,101,100,33,32,79,112,101,110,105,110,103,32,85,73,46,46,46), Color3.fromRGB(68, 214, 118))
task.wait(0.38)
_0x373C(_0x0F53)
else
_0xF5E2 = false
_0x8CBB.Text =string.char(67,111,110,102,105,114,109)_0x727D(_0x96F9 orstring.char(73,110,118,97,108,105,100,32,107,101,121,46), Color3.fromRGB(235, 87, 87))
if _0x4F70 then _0xE4C3(_0x4F70, _0x96F9) end
_0x5CF3()
end
end)
end
_0x2FB7:_connect(_0x8CBB.Activated, _0xF2E7)
_0x2FB7:_connect(_0x94E3.FocusLost, function(enterPressed)
if enterPressed then _0xF2E7() end
end)_0x405B(_0x6AD5, 0.2, { BackgroundTransparency = 0.45 }, nil, nil, _0x2FB7)
_0x405B(_0xB25E, 0.22, { Scale = 1 }, nil, nil, _0x2FB7)
return {
Instance = _0x6AD5,
Toggle = function() _0x1482(not _0x3D0C) end,
SetVisible = _0x1482,
Close = function() _0x373C(nil) end,
SetStatus = _0x727D,
}
end
return _0xE6BA
