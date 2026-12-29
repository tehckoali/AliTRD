local _0x2148 = game:GetService("HttpService")
local _0x1B9C = game:GetService("Players")
local _0x13E9 = game:GetService("ReplicatedStorage")
local _0xEBE5 = game:GetService("RunService")
local _0x075E = game:GetService("SoundService")
local _0xE8EF = game:GetService("StarterGui")
local _0xF573 = game:GetService("Teams")
local _0x7262 = game:GetService("TextChatService")
local _0x160B = game:GetService("UserInputService")
local _0x9B43 = game:GetService("Workspace")if _G.AliTRDCleanup then
pcall(_G.AliTRDCleanup)
end
local _0x0FB9 = _0x1B9C.LocalPlayerlocal _0xCD81 ="29 Dec 18:08"local _0x8C95 = {
{ _0xCC99 ="Statue", _0x59CC ="Statue", _0xEF26 = true },
{ _0xCC99 ="Bag", _0x59CC ="Bag", _0xEF26 = true },
{ _0xCC99 ="Obby Finish", obby = true },
}type Shape = { _0x265F: { [string]: boolean }, _0x9409: _0x3033, _0x69E0: string }
type Match = { _0x3844: CFrame, _0x6A33: Vector3, _0x69E0: string, _0x2D5E: string, _0x4A85: _0x3033, _0x535C: boolean?, _0xD786: Instance? }
local _0x1D37 = 0.6
local _0x422A: { [string]: Shape } = {}local function _0x522B(instance_name: string, _0x78F6: string): boolean
local _0xD71F = instance_name:gsub("(%l)(%u)","%1 %2")
for _0xC201 in _0xD71F:gmatch("%a+") do
if _0xC201:lower() == _0x78F6 then
return true
end
end
return false
end
local function _0xE9D6(_0xD786: Instance): boolean
return _0xD786:IsA("Model") or _0xD786:IsA("BasePart")
end
local function _0x5C97(_0xD786: Instance): string?
for _0x5CD3, _0xA163 in _0x1B9C:GetPlayers() do
local _0x8F43 = _0xA163.Character
if _0x8F43 and (_0xD786 == _0x8F43 or _0xD786:IsDescendantOf(_0x8F43)) then
return _0xA163.DisplayName
end
end
return nil
end
local function _0xDE3B(_0xD786: Instance): (CFrame?, Vector3?)
if _0xD786:IsA("BasePart") then
return _0xD786.CFrame, _0xD786.Size
end
if _0xD786:IsA("Model") and _0xD786:FindFirstChildWhichIsA("BasePart", true) then
return _0xD786:GetBoundingBox()
end
return nil, nil
end
local function _0x7218(_0xD786: Instance): boolean
return _0xD786:FindFirstChildWhichIsA("ProximityPrompt", true) ~= nil
or _0xD786:FindFirstChildWhichIsA("ClickDetector", true) ~= nil
or _0xD786:FindFirstChildWhichIsA("TouchTransmitter", true) ~= nil
or _0xD786:FindFirstChild("Hit", true) ~= nil
endlocal function _0x9FF4(_0xD786: Instance): string?
if _0xD786:IsA("MeshPart") or _0xD786:IsA("SpecialMesh") then
local _0x53C4 = _0xD786.MeshId:match("%d+")
if _0x53C4 then
return"mesh:".. _0x53C4
end
end
if _0xD786:IsA("BasePart") then
local _0x3EDD = { _0xD786.Size.X, _0xD786.Size.Y, _0xD786.Size.Z }
table.sort(_0x3EDD)
return string.format("size:%.1f:%.1f:%.1f", _0x3EDD[1], _0x3EDD[2], _0x3EDD[3])
end
return nil
end
local function _0xCBAB(_0x8DC9: Instance): ({ [string]: boolean }, _0x3033, _0x3033)
local _0x265F: { [string]: boolean } = {}
local _0x9409, _0x3852 = 0, 0
local function _0x6259(_0xD786: Instance)
local _0x372C = _0x9FF4(_0xD786)
if _0x372C and not _0x265F[_0x372C] then
_0x265F[_0x372C] = true
_0x9409 += 1
if _0x372C:sub(1, 5) =="mesh:"then
_0x3852 += 1
end
end
end
_0x6259(_0x8DC9)
for _0x5CD3, descendant in _0x8DC9:GetDescendants() do
_0x6259(descendant)
end
return _0x265F, _0x9409, _0x3852
endlocal function _0x7188(target_name: string): Shape?
if _0x422A[target_name] then
return _0x422A[target_name]
end
local _0x78F6 = target_name:lower()
local _0x5FCC: Shape? = nil
for _0x5CD3, container in { _0x0FB9:FindFirstChild("PlayerGui"), _0xE8EF } do
for _0x5CD3, _0xD786 in container:GetDescendants() do
if _0xD786.Name:lower() ~= _0x78F6 or not _0xE9D6(_0xD786) then
continue
end
if not _0xD786:FindFirstAncestorWhichIsA("ViewportFrame") then
continue
end
local _0x265F, _0x9409, _0x3852 = _0xCBAB(_0xD786)local _0xC5C0 = _0x3852 > 0 or _0x9409 >= 3
if _0xC5C0 and (not _0x5FCC or _0x9409 > _0x5FCC.total) then
_0x5FCC = { _0x265F = _0x265F, _0x9409 = _0x9409, _0x69E0 = _0xD786:GetFullName() }
end
end
end
if _0x5FCC then
_0x422A[target_name] = _0x5FCC
end
return _0x5FCC
endlocal function _0xADA9(_0xD786: Instance, _0x202F: Shape): _0x3033
local _0x265F, _0x9409 = _0xCBAB(_0xD786)
if _0x9409 == 0 then
return 0
end
local _0x1ED9 = 0
for _0x372C in _0x265F do
if _0x202F.tokens[_0x372C] then
_0x1ED9 += 1
end
end
return 2 * _0x1ED9 / (_0x9409 + _0x202F.total)
endlocal _0x69B4: { [string]: { [Instance]: boolean } } = {}
local function _0xFE37(target_name: string, _0xAA4C: boolean): { [Instance]: boolean }
local _0x78F6 = target_name:lower()
local _0x202F = _0x7188(target_name)
local _0xF092: { [Instance]: boolean } = {}
local _0xC72D = os.clock()
for _0x3033, _0xD786 in _0x9B43:GetDescendants() do
if _0xAA4C and _0x3033 % 50 == 0 and os.clock() - _0xC72D > 0.002 then
task.wait()
_0xC72D = os.clock()
end
if _0xE9D6(_0xD786) and _0x522B(_0xD786.Name, _0x78F6) then
_0xF092[_0xD786] = true
end
local _0x372C = _0x202F and _0x9FF4(_0xD786)
if _0x202F and _0x372C and _0x202F.tokens[_0x372C] then
local _0x17F5: Instance? = _0xD786
while _0x17F5 and _0x17F5 ~= _0x9B43 do
if _0xE9D6(_0x17F5) then
_0xF092[_0x17F5] = true
end
_0x17F5 = _0x17F5.Parent
end
end
end
_0x69B4[target_name] = _0xF092
return _0xF092
endlocal function _0x2F37(target_name: string, _0x0909: Vector3, _0x3B92: ((Instance) -> boolean)?, is_cached: boolean?): Match?
local _0x78F6 = target_name:lower()
local _0x202F = _0x7188(target_name)
local _0xF092 = (is_cached and _0x69B4[target_name]) or _0xFE37(target_name, false)
local _0x5FCC: Match? = nil
local _0x14C3 = math.huge
for _0xD786 in _0xF092 do
if not _0xD786:IsDescendantOf(_0x9B43) or _0x5C97(_0xD786) or _0xD786:FindFirstAncestorWhichIsA("Accessory") or (_0x3B92 and _0x3B92(_0xD786)) then
continue
end
local _0x0507 = _0xD786.Name:lower() == _0x78F6
local _0x622A = _0x0507 or _0x522B(_0xD786.Name, _0x78F6)
local _0xFBA5 = _0x202F and _0xADA9(_0xD786, _0x202F) or 0
local _0xA974 = _0xFBA5 >= _0x1D37
if not _0x622A and not _0xA974 then
continue
end
local _0x3844, _0x6A33 = _0xDE3B(_0xD786)
if not _0x3844 or not _0x6A33 or _0x3844.Position.Y <= _0x9B43.FallenPartsDestroyHeight then
continue
end
local _0x4A85 = (_0x0507 and 100 or _0x622A and 50 or 0)
+ (_0xA974 and 120 * _0xFBA5 or 0)
+ (_0x7218(_0xD786) and 25 or 0)
+ (_0xD786:IsA("Model") and 5 or 0)
local _0x9516 = (_0x3844.Position - _0x0909).Magnitude
if not _0x5FCC or _0x4A85 > _0x5FCC.score or (_0x4A85 == _0x5FCC.score and _0x9516 < _0x14C3) then
local _0x2D05 = {}
if _0x622A then
table.insert(_0x2D05,"name")
end
if _0xA974 then
table.insert(_0x2D05, string.format("shape %d%%", math.floor(_0xFBA5 * 100 + 0.5)))
end
_0x14C3 = _0x9516
_0x5FCC = {
_0x3844 = _0x3844,
_0x6A33 = _0x6A33,
_0x69E0 = _0xD786:GetFullName(),
_0x2D5E = table.concat(_0x2D05," + "),
_0x4A85 = _0x4A85,
_0xD786 = _0xD786,
}
end
end
return _0x5FCC
endlocal function _0xB90D(target_name: string): string
local _0x78F6 = target_name:lower()
for _0x5CD3, _0xA163 in _0x1B9C:GetPlayers() do
for _0x5CD3, container in { _0xA163.Character or false, _0xA163:FindFirstChildOfClass("Backpack") or false } do
if not container then
continue
end
for _0x5CD3, _0xD786 in (container :: Instance):GetDescendants() do
if _0xE9D6(_0xD786) and _0x522B(_0xD786.Name, _0x78F6)
and not _0xD786:FindFirstAncestorWhichIsA("Accessory") and not _0xD786:IsA("Accessory") then
return"Carried by ".. _0xA163.DisplayName
end
end
end
end
for _0x5CD3, _0xD786 in _0x13E9:GetDescendants() do
if _0xE9D6(_0xD786) and _0x522B(_0xD786.Name, _0x78F6) then
return"Not spawned: ".. _0xD786:GetFullName()
end
end
if _0x422A[target_name] then
return"Only the menu icon exists right now"end
return"Nothing with that name or shape is loaded"endlocal function _0xA93B(): (Instance?, string, string)
local _0x191C = _0x9B43:FindFirstChild("Assets")
local _0x9FA9 = _0x191C and _0x191C:FindFirstChild("Challenge")
if not _0x9FA9 then
return nil,"",""end
local _0xFDB8 = _0x9FA9:FindFirstChild("Values")
local function _0xF149(_0x59CC: string): string
local _0x0260 = _0xFDB8 and _0xFDB8:FindFirstChild(_0x59CC)
return if _0x0260 then tostring((_0x0260 :: any).Value) else""end
return _0x9FA9:FindFirstChild("Challenge"), _0xF149("name"), _0xF149("Type")
endlocal function _0xA359(_0xD786: Instance): boolean
local _0x17F5: Instance? = _0xD786
while _0x17F5 and _0x17F5 ~= _0x9B43 do
if _0x17F5.Name =="ResetBricks"or _0x17F5.Name =="ResetTp"or _0x17F5.Name =="HealResetTp"then
return true
end
_0x17F5 = _0x17F5.Parent
end
return false
endlocal _0x56DB = {"obby","obstacle","parkour"}
local _0xED1F = {"finish","winner","victory","win","end","goal","trophy"}
local _0x4380 = {"kill","lava","death","spawn","checkpoint","coin","gem","start"}
local _0xBF7F = 75
local _0x256C = 30
local _0xABBD: { [Instance]: boolean } = {}
local _0x169B = 0local function _0x01C7(instance_name: string, _0x2D20: { string }): boolean
local _0xA218 = instance_name:lower():gsub("lobby","")
for _0x5CD3, _0xC201 in _0x2D20 do
if _0x522B(instance_name, _0xC201) or (#_0xC201 >= 4 and _0xA218:find(_0xC201, 1, true)) then
return true
end
end
return false
end
local function _0x7500(_0x5582: Color3): boolean
local _0x606D, _0x0577, _0x0260 = _0x5582:ToHSV()
return _0x606D >= 0.1 and _0x606D <= 0.19 and _0x0577 >= 0.45 and _0x0260 >= 0.5
end
local function _0xDE8E(_0x628C: BasePart, _0xBB50: Instance?): (_0x3033, string)
if _0x01C7(_0x628C.Name, _0x4380) or _0xA359(_0x628C) or _0x628C:FindFirstAncestor("Spinners") then
return 0,""end
local _0x4A85 = 0
local _0x2D05 = {}
local function _0x6259(_0x20AC: _0x3033, _0x2D5E: string)
_0x4A85 += _0x20AC
table.insert(_0x2D05, _0x2D5E)
end
local _0xF017 = _0x01C7(_0x628C.Name, _0x56DB)
local _0xFDD7 = false
local _0x17F5 = _0x628C.Parent
while _0x17F5 and _0x17F5 ~= _0x9B43 do
_0xF017 = _0xF017 or _0x01C7(_0x17F5.Name, _0x56DB)
_0xFDD7 = _0xFDD7 or _0x01C7(_0x17F5.Name, _0xED1F)
_0x17F5 = _0x17F5.Parent
end
if _0x01C7(_0x628C.Name, _0xED1F) then
_0x6259(60,"finish name")
elseif _0xFDD7 then
_0x6259(30,"finish model")
end
if _0x7500(_0x628C.Color) then
_0x6259(40,"yellow")
end
if _0xF017 then
_0x6259(40,"in obby")
end
if _0x628C:FindFirstChildWhichIsA("TouchTransmitter") then
_0x6259(35,"touch trigger")if _0xBB50 and _0x628C:IsDescendantOf(_0xBB50) then
_0x6259(40,"in challenge")
end
end
return _0x4A85, table.concat(_0x2D05," + ")
endlocal function _0xA90C(_0x628C: BasePart): Instance
local _0xECDA = _0x628C.Parent
if _0xECDA and _0xECDA ~= _0x9B43 and _0xECDA:IsA("Model") and #_0xECDA:GetDescendants() <= 30 then
return _0xECDA
end
return _0x628C
endlocal function _0x3F61(_0x0909: Vector3): Match?
if os.clock() - _0x169B > _0x256C then
table.clear(_0xABBD)
end
local _0xBB50 = _0xA93B()
local function _0x8A04(): (Match?, Instance?)
local _0x5FCC: Match? = nil
local _0x8DFC: Instance? = nil
local _0x14C3 = math.huge
for _0x5CD3, _0x628C in _0x9B43:GetDescendants() do
if not _0x628C:IsA("BasePart") or _0x628C.Position.Y <= _0x9B43.FallenPartsDestroyHeight then
continue
end
local _0x4A85, _0x2D5E = _0xDE8E(_0x628C, _0xBB50)
if _0x4A85 < _0xBF7F or _0x5C97(_0x628C) then
continue
end
local _0x988A = _0xA90C(_0x628C)
if _0xABBD[_0x988A] then
continue
end
local _0x9516 = (_0x628C.Position - _0x0909).Magnitude
if not _0x5FCC or _0x4A85 > _0x5FCC.score or (_0x4A85 == _0x5FCC.score and _0x9516 < _0x14C3) then
_0x8DFC, _0x14C3 = _0x988A, _0x9516
_0x5FCC = {
_0x3844 = _0x628C.CFrame,
_0x6A33 = _0x628C.Size,
_0x69E0 = _0x628C:GetFullName(),
_0x2D5E = _0x2D5E,
_0x4A85 = _0x4A85,
_0x535C = not _0x628C.CanCollide,
}
end
end
return _0x5FCC, _0x8DFC
end
local _0x6F23, _0x988A = _0x8A04()
if not _0x6F23 and next(_0xABBD) then
table.clear(_0xABBD)
_0x6F23, _0x988A = _0x8A04()
end
if _0x6F23 and _0x988A then
_0xABBD[_0x988A] = true
_0x169B = os.clock()
end
return _0x6F23
endlocal function _0x8D84(_0x7C16: any): (boolean, string, string)
local _0x8F43 = _0x0FB9.Character
local _0x19C1 = _0x8F43 and _0x8F43:FindFirstChildOfClass("Humanoid")
local _0x8DC9 = _0x8F43 and _0x8F43:FindFirstChild("HumanoidRootPart")
if not _0x8F43 or not _0x19C1 or not _0x8DC9 or _0x19C1.Health <= 0 then
return false,"Character not ready","Wait until you respawn"end
local _0x6F23 = if _0x7C16.obby then _0x3F61(_0x8DC9.Position) else _0x2F37(_0x7C16.name, _0x8DC9.Position)
if not _0x6F23 then
local _0x1CFF = if _0x7C16.obby
then"No yellow or finish object is loaded"else _0xB90D(_0x7C16.name)
return false, _0x7C16.label .." not found", _0x1CFF
end
local _0x3844, _0x6A33 = _0x6F23.cframe, _0x6F23.size
if _0x19C1.Sit then
_0x19C1.Sit = false
task.wait(0.1)
endlocal _0xFCDF = (
math.abs(_0x3844.RightVector.Y) * _0x6A33.X
+ math.abs(_0x3844.UpVector.Y) * _0x6A33.Y
+ math.abs(_0x3844.LookVector.Y) * _0x6A33.Z
) / 2local _0x4FB7 = if _0x6F23.inside then 0 else _0xFCDF + 3.5
local _0x54ED = _0x3844.Position + Vector3.new(0, _0x4FB7, 0)
_0x8F43:PivotTo(CFrame.new(_0x54ED) * _0x8DC9.CFrame.Rotation)
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
return true,"Teleported to ".. _0x7C16.label, _0x6F23.path .."  [".. _0x6F23.reason .."]"endlocal _0xADF8 = 2.5
local _0x547B = 0.4
local function _0xC58C(target_name: string): boolean
local _0x78F6 = target_name:lower()
for _0x5CD3, container in { _0x0FB9.Character or false, _0x0FB9:FindFirstChildOfClass("Backpack") or false } do
if not container then
continue
end
for _0x5CD3, _0xD786 in (container :: Instance):GetDescendants() do
if (_0xE9D6(_0xD786) or _0xD786:IsA("Tool")) and _0x522B(_0xD786.Name, _0x78F6)
and not _0xD786:FindFirstAncestorWhichIsA("Accessory") then
return true
end
end
end
return false
end
local function _0xF799(_0x83B8: Instance): { BasePart }
local _0xBC6B = {}
if _0x83B8:IsA("BasePart") then
table.insert(_0xBC6B, _0x83B8)
end
for _0x5CD3, descendant in _0x83B8:GetDescendants() do
if descendant:IsA("BasePart") then
table.insert(_0xBC6B, descendant)
end
end
return _0xBC6B
endlocal function _0x4AE9(_0x83B8: Instance): BasePart?
local _0xBC6B = _0xF799(_0x83B8)
for _0x5CD3, _0x628C in _0xBC6B do
if _0x628C.Name =="Hit"then
return _0x628C
end
end
for _0x5CD3, _0x628C in _0xBC6B do
if _0x628C:FindFirstChildWhichIsA("TouchTransmitter") then
return _0x628C
end
end
return if _0x83B8:IsA("Model") and _0x83B8.PrimaryPart then _0x83B8.PrimaryPart else _0xBC6B[1]
endlocal function _0x91F0(_0x83B8: Instance, _0x8DC9: BasePart)
if firetouchinterest then
for _0x5CD3, _0x628C in _0xF799(_0x83B8) do
if _0x628C:FindFirstChildWhichIsA("TouchTransmitter") then
pcall(firetouchinterest, _0x8DC9, _0x628C, 0)
pcall(firetouchinterest, _0x8DC9, _0x628C, 1)
end
end
end
for _0x5CD3, descendant in _0x83B8:GetDescendants() do
if descendant:IsA("ProximityPrompt") and descendant.Enabled then
if fireproximityprompt then
pcall(fireproximityprompt, descendant)
else
task.spawn(function()
descendant:InputHoldBegin()
task.wait(descendant.HoldDuration + 0.05)
descendant:InputHoldEnd()
end)
end
elseif descendant:IsA("ClickDetector") and fireclickdetector then
pcall(fireclickdetector, descendant)
end
end
endlocal function _0xC21D(_0x7C16: any, _0x5E19: Match?): (boolean, string, string)
local _0x8F43 = _0x0FB9.Character
local _0x19C1 = _0x8F43 and _0x8F43:FindFirstChildOfClass("Humanoid")
local _0x8DC9 = _0x8F43 and _0x8F43:FindFirstChild("HumanoidRootPart")
if not _0x8F43 or not _0x19C1 or not _0x8DC9 or _0x19C1.Health <= 0 then
return false,"Character not ready","Wait until you respawn"end
if _0xC58C(_0x7C16.name) then
return false,"You already have the ".. _0x7C16.label,"Nothing to grab"end
local _0x6F23 = _0x5E19 or _0x2F37(_0x7C16.name, _0x8DC9.Position)
local _0x83B8 = _0x6F23 and _0x6F23.instance
local _0x5F39 = _0x83B8 and _0x4AE9(_0x83B8)
if not _0x6F23 or not _0x83B8 or not _0x5F39 then
return false, _0x7C16.label .." not found", _0xB90D(_0x7C16.name)
end
if _0x19C1.Sit then
_0x19C1.Sit = false
task.wait(0.1)
end
local _0x2375 = _0x8F43:GetPivot()local _0x9ECC: { BasePart } = {}
for _0x5CD3, _0x628C in _0xF799(_0x83B8) do
if _0x628C.CanCollide then
_0x628C.CanCollide = false
table.insert(_0x9ECC, _0x628C)
end
end
local _0x3EFE = os.clock()
local _0x311D = -math.huge
local _0x94D9, _0x6351 = false, false
while os.clock() - _0x3EFE < _0xADF8 and _0x19C1.Health > 0 and _0x8F43.Parent do
_0x94D9 = _0xC58C(_0x7C16.name)
_0x6351 = not _0x83B8:IsDescendantOf(_0x9B43) or _0x5C97(_0x83B8) ~= nil
if _0x94D9 or _0x6351 then
break
end
_0x8F43:PivotTo(CFrame.new(_0x5F39.Position) * _0x2375.Rotation)
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
if os.clock() - _0x311D >= _0x547B then
_0x311D = os.clock()task.wait(0.1)
_0x91F0(_0x83B8, _0x8DC9)
end
task.wait()
end
for _0x5CD3, _0x628C in _0x9ECC do
_0x628C.CanCollide = true
end
if _0x19C1.Health <= 0 or not _0x8F43.Parent then
return false,"Grab failed","You died while grabbing it"end
if _0x94D9 or _0x6351 then
_0x8F43:PivotTo(_0x2375)
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
if _0x94D9 or _0xC58C(_0x7C16.name) then
return true,"Got the ".. _0x7C16.label,"You are back where you started"end
return false, _0x7C16.label .." is gone","You or another player picked it up"end
return false,"Not grabbed automatically","You are at the ".. _0x7C16.label ..", pick it up by hand"endlocal _0x6976 = {"coin","gem","gems","diamond"}local _0xA881 = {"shop","store","purchase","buy","sell","donate","donation","gamepass","product","leaderboard","kill","lava","door","portal","teleport",
}
local _0x4868 = 0.35
local _0x82B1 = 15
local _0x5270 = 2
local _0x9C5D = 10
local _0x9E10 = 0.12
local _0x3823 = 3
local _0x75F8 = 30
local _0x6D1F = 3
local _0xBADA = 15
local _0xC2C7 = 60
local _0xCCC2 = falselocal _0xE5F1 = {
enabled = false, _0xC1F1 = 0, walk_only = false, say_place = true,helpers = {} :: { any },
get_finish = function(): BasePart? return nil end,
_0xC8A9 = function(): boolean return true end,
is_explaining = function(): boolean return false end,
solve_push = nil :: any,
has_push = function(): boolean return false end,
set_say_place = function(_0x5CD3: boolean) end,
set_say_death = function(_0x5CD3: boolean) end,max_drop = 40,
replay = function(_0x5CD3: () -> boolean): (boolean, string) return false,""end,
replay_to_task = function(_0x5CD3: () -> boolean): boolean return false end,
_0xF318 = function(_0x5CD3: Vector3, _0x5CD3: () -> boolean): boolean return false end,
on_status = function(_0x5CD3: string, _0x5CD3: string) end,
on_notice = function(_0x5CD3: string, _0x5CD3: string) end,
plays_final = false,
step_on_finish = function(_0x5CD3: () -> boolean) end,
}
local _0x4F3C = { enabled = false, _0xC1F1 = 0, on_status = function(_0x5CD3: string, _0x5CD3: string) end }
local function _0xFF30(_0x628C: BasePart): boolean
local _0x622A = false
local _0x17F5: Instance? = _0x628C
while _0x17F5 and _0x17F5 ~= _0x9B43 do
if _0x01C7(_0x17F5.Name, _0xA881) then
return false
end
_0x622A = _0x622A or _0x01C7(_0x17F5.Name, _0x6976)
_0x17F5 = _0x17F5.Parent
end
return _0x622A and _0x17F5 == _0x9B43 and _0x5C97(_0x628C) == nil
endlocal function _0x7DF7(_0x628C: BasePart, _0xD749: Instance?): boolean
return _0xD749 ~= nil
and _0x628C:IsDescendantOf(_0xD749)
and _0x628C:FindFirstChildWhichIsA("TouchTransmitter") ~= nil
and math.max(_0x628C.Size.X, _0x628C.Size.Y, _0x628C.Size.Z) <= _0x9C5D
and not _0xA359(_0x628C)
and not _0x01C7(_0x628C.Name, _0x4380)
and not _0x01C7(_0x628C.Name, _0xA881)
and _0x5C97(_0x628C) == nil
endlocal function _0xC7B1(_0x628C: BasePart): boolean
if not _0x628C:IsDescendantOf(_0x9B43) or _0x628C.Position.Y <= _0x9B43.FallenPartsDestroyHeight then
return false
end
if _0x628C.Transparency < 1 then
return true
end
local _0xECDA = _0x628C.Parentif _0xECDA and _0xECDA ~= _0x9B43 and _0xE9D6(_0xECDA) and #_0xECDA:GetDescendants() <= _0xBADA then
for _0x5CD3, sibling in _0xF799(_0xECDA) do
if sibling.Transparency < 1 then
return true
end
end
end
return false
endlocal function _0x85A0(): { BasePart }
local _0x0C8A: { BasePart } = {}
local _0x859F: { BasePart } = {}
local _0xBB50, _0x816E = _0xA93B()
local _0xD749 = if _0x01C7(_0x816E, _0x6976) then _0xBB50 else nil
for _0x5CD3, _0x628C in _0x9B43:GetDescendants() do
if _0x628C:IsA("BasePart") and (_0xFF30(_0x628C) or _0x7DF7(_0x628C, _0xD749)) and _0xC7B1(_0x628C) then
if _0x628C:FindFirstChildWhichIsA("TouchTransmitter") then
table.insert(_0x0C8A, _0x628C)
elseif _0x01C7(_0x628C.Name, _0x6976) then
table.insert(_0x859F, _0x628C)
end
end
end
return if #_0x0C8A > 0 then _0x0C8A else _0x859F
end
local function _0xCB1A(coins: { BasePart }, _0x0909: Vector3): BasePart
local _0x5BE5, _0x14C3 = 1, math.huge
for _0x05B2, _0x1739 in coins do
local _0x9516 = (_0x1739.Position - _0x0909).Magnitude
if _0x9516 < _0x14C3 then
_0x5BE5, _0x14C3 = _0x05B2, _0x9516
end
end
return table.remove(coins, _0x5BE5) :: BasePart
end
local function _0xA834(): (Model?, BasePart?)
local _0x8F43 = _0x0FB9.Character
local _0x19C1 = _0x8F43 and _0x8F43:FindFirstChildOfClass("Humanoid")
local _0x8DC9 = _0x8F43 and _0x8F43:FindFirstChild("HumanoidRootPart")
if _0x8F43 and _0x19C1 and _0x8DC9 and _0x19C1.Health > 0 then
return _0x8F43, _0x8DC9
end
return nil, nil
endlocal function _0x82FC(_0x1739: BasePart): { BasePart }
local _0xC68D = { _0x1739 }
local _0xECDA = _0x1739.Parent
if _0xECDA and _0xECDA:IsA("Model") and _0xECDA ~= _0x9B43 and _0xECDA ~= _0xA93B() and #_0xECDA:GetDescendants() <= _0xBADA then
for _0x5CD3, _0x628C in _0xF799(_0xECDA) do
if _0x628C ~= _0x1739 and not _0x628C:FindFirstChildWhichIsA("TouchTransmitter") then
table.insert(_0xC68D, _0x628C)
end
end
end
return _0xC68D
endlocal function _0x5D70(coins: { BasePart }, _0x22A8: () -> boolean)
local _0x7D2C: { [BasePart]: { _0x3844: CFrame, can_collide: boolean } } = {}
for _0x5CD3, _0x1739 in coins do
for _0x5CD3, piece in _0x82FC(_0x1739) do
_0x7D2C[piece] = _0x7D2C[piece] or { _0x3844 = piece.CFrame, can_collide = piece.CanCollide }
end
end
local _0x15DC = false
local _0xDA80 = os.clock() + _0x4868
while os.clock() < _0xDA80 and _0x22A8() do
local _0x5CD3, _0x8DC9 = _0xA834()
if not _0x8DC9 then
break
end
for piece in _0x7D2C do
pcall(function()
piece.CanCollide = false
piece.CFrame = CFrame.new(_0x8DC9.Position)
end)
end
task.wait()
if firetouchinterest and not _0x15DC then
_0x15DC = true
for _0x5CD3, _0x1739 in coins do
if _0x1739.Parent and _0x1739:FindFirstChildWhichIsA("TouchTransmitter") then
pcall(firetouchinterest, _0x8DC9, _0x1739, 0)
pcall(firetouchinterest, _0x8DC9, _0x1739, 1)
end
end
end
end
for piece, original in _0x7D2C do
pcall(function()
piece.CFrame = original.cframe
piece.CanCollide = original.can_collide
end)
end
end
local function _0x7276(_0xC1F1: _0x3033)
local _0xCB32 = 0
local _0x3E41: { [BasePart]: _0x3033 } = {}
local _0xFACF: { [BasePart]: _0x3033 } = {}
local _0xB3D5: { [BasePart]: _0x3033 } = {}
local _0x04F0: { [BasePart]: boolean } = {}
local _0x2375: CFrame? = nil
local _0xD1EA: Model? = nil
local _0x5A71: Vector3? = nil
local _0x31D9 =""local function _0x22A8(): boolean
return _0x4F3C.enabled and _0x4F3C.run_id == _0xC1F1
end
local function _0xEEA6(_0x03CA: string)
local _0xECEB ="Collected: ".. _0xCB32
if _0x03CA .. _0xECEB ~= _0x31D9 then
_0x31D9 = _0x03CA .. _0xECEB
_0x4F3C.on_status(_0x03CA, _0xECEB)
end
endlocal function _0x989B()
for _0x1739 in _0x04F0 do
if not _0xC7B1(_0x1739) then
_0xCB32 += 1
_0x04F0[_0x1739], _0x3E41[_0x1739], _0xB3D5[_0x1739], _0xFACF[_0x1739] = nil, nil, nil, nil
end
end
end
local function _0xC0A5()
local _0x8F43, _0x8DC9 = _0xA834()
if _0x2375 and _0x5A71 and _0x8F43 and _0x8DC9 and _0x8F43 == _0xD1EA
and (_0x8DC9.Position - _0x5A71).Magnitude <= _0xC2C7 then
_0x8F43:PivotTo(_0x2375)
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
end
_0x2375, _0x5A71 = nil, nil
end
while _0x22A8() do
_0x989B()
local _0x1D5E: { BasePart } = {}
for _0x5CD3, _0x1739 in _0x85A0() do
if os.clock() >= (_0xB3D5[_0x1739] or 0) then
table.insert(_0x1D5E, _0x1739)
end
end
if #_0x1D5E == 0 then
_0xC0A5()
local _0x5CD3, _0x816E = _0xA93B()
_0xEEA6(if _0x816E ~=""then"Waiting for coins and gems... (".. _0x816E ..")"else"Waiting for coins and gems...")
task.wait(0.5)
continue
end
while #_0x1D5E > 0 and _0x22A8() do
local _0x8F43, _0x8DC9 = _0xA834()
if not _0x8F43 or not _0x8DC9 or _0xCCC2 then
task.wait(0.25)
break
endlocal _0x534C: { BasePart } = {}
for _0x05B2 = #_0x1D5E, 1, -1 do
local _0x1739 = _0x1D5E[_0x05B2]
if #_0x534C < _0x82B1 and (_0xFACF[_0x1739] or 0) < _0x5270 then
table.remove(_0x1D5E, _0x05B2)
if _0xC7B1(_0x1739) then
_0xFACF[_0x1739] = (_0xFACF[_0x1739] or 0) + 1
_0x04F0[_0x1739] = true
_0xB3D5[_0x1739] = os.clock() + _0x3823
table.insert(_0x534C, _0x1739)
end
end
end
if #_0x534C > 0 then
_0xEEA6("Bringing coins and gems to you...")
_0x5D70(_0x534C, _0x22A8)
_0x989B()
continue
endif not _0x2375 or _0x8F43 ~= _0xD1EA
or (_0x5A71 and (_0x8DC9.Position - _0x5A71).Magnitude > _0xC2C7) then
_0x2375, _0xD1EA = _0x8F43:GetPivot(), _0x8F43
end
local _0x1739 = _0xCB1A(_0x1D5E, _0x8DC9.Position)
if _0xC7B1(_0x1739) then
_0xEEA6("Going to the last ones...")
local _0x0D45 = _0x1739.Position
if _0xE5F1.walk_only then
_0x2375 = nil
_0xE5F1.walk_to(_0x0D45, _0x22A8)
else
_0x8F43:PivotTo(CFrame.new(_0x0D45) * (_0x2375 :: CFrame).Rotation)
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
_0x5A71 = _0x0D45
end
task.wait(_0x9E10)
if firetouchinterest and _0x1739:FindFirstChildWhichIsA("TouchTransmitter") then
pcall(firetouchinterest, _0x8DC9, _0x1739, 0)
pcall(firetouchinterest, _0x8DC9, _0x1739, 1)
end
_0x04F0[_0x1739] = true
_0x3E41[_0x1739] = (_0x3E41[_0x1739] or 0) + 1
if _0x3E41[_0x1739] >= _0x6D1F then
_0x3E41[_0x1739] = 0
_0xB3D5[_0x1739] = os.clock() + _0x75F8
else
_0xB3D5[_0x1739] = os.clock() + _0x3823
end
end
_0x989B()
end
end
_0xC0A5()
if not _0x4F3C.enabled then
task.wait(0.3)
_0x989B()
_0xEEA6("Stopped")
end
end
local function _0xA65A(enabled: boolean)
_0x4F3C.enabled = enabled
_0x4F3C.run_id += 1
if enabled then
local _0xC1F1 = _0x4F3C.run_id
task.spawn(function()
local _0xEB22, _0x693B = pcall(_0x7276, _0xC1F1)
if not _0xEB22 then
_0x4F3C.on_status("Collector stopped", tostring(_0x693B))
end
end)
end
endtype CardState = { _0xA79F: { [string]: string }, _0x6B4B: { [string]: boolean }, pose: string }
type Card = { _0x83B8: Instance, _0xC62D: Instance, _0x87F1: Vector3 }
local _0xDF24 = { enabled = false, _0xC1F1 = 0, on_status = function(_0x5CD3: string, _0x5CD3: string) end }
do
local _0x5A4B = {"memory","card","cards","pair","pairs","matching","match","shape","shapes"}
local _0x4380 = {"shop","store","purchase","buy","gamepass","product","vote","voting","profile"}
local _0x8C4A = 4
local _0xDF04 = 400
local _0x82B6 = 150local _0x6F62 = 60local _0x9ADC = 2.6
local _0x6330 = 1.5
local _0x1D52 = 3
local _0x0694 = 0.12
local _0x8A37 = 3
local _0x6610 = 20
local _0xC565 = 0.3
local _0xECAB = 1500
local _0xD3E5 = 400
_0xDF24.words = {"shape","shapes","memory"}
_0xDF24.info_file ="AliShapes.txt"local function _0xB06A(_0x59CC: string, _0x2D20: { string }): boolean
for _0x5CD3, _0xC201 in _0x2D20 do
if _0x522B(_0x59CC, _0xC201) then
return true
end
end
return false
end
local function _0xCB06(_0xD786: Instance): boolean
if _0xD786:IsA("GuiButton") then
local _0x17F5: Instance? = _0xD786
while _0x17F5 and (_0x17F5:IsA("GuiObject") or _0x17F5:IsA("LayerCollector")) do
if (_0x17F5:IsA("GuiObject") and not (_0x17F5 :: any).Visible) or (_0x17F5:IsA("LayerCollector") and not (_0x17F5 :: any).Enabled) then
return false
end
_0x17F5 = _0x17F5.Parent
end
return true
end
return _0xD786:IsA("ClickDetector") or _0xD786:IsA("TouchTransmitter")
or (_0xD786:IsA("ProximityPrompt") and (_0xD786 :: any).Enabled)
endlocal function _0xABF2(_0xD786: Instance): boolean
local _0xCA24 = false
local _0x17F5: Instance? = _0xD786
while _0x17F5 and _0x17F5 ~= game do
if _0xB06A(_0x17F5.Name, _0x4380) then
return false
end
_0xCA24 = _0xCA24 or _0xB06A(_0x17F5.Name, _0x5A4B)
_0x17F5 = _0x17F5.Parent
end
return _0xCA24
end
local function _0x4ADB(_0xC62D: Instance): BasePart?
return _0xC62D:FindFirstAncestorWhichIsA("BasePart")
endlocal function _0x2910(_0x0909: Vector3): { Card }?
local _0x1ED2, _0x816E, _0x05DF = _0xA93B()
local _0x9AD1 = _0xB06A(_0x816E, _0x5A4B) or _0x05DF ~="Obby"local _0x36AA: { Instance } = {}
local _0x44E4: { [Instance]: _0x3033 } = {}
local function _0x6259(_0xC62D: Instance)
table.insert(_0x36AA, _0xC62D)
local _0x17F5 = _0xC62D.Parent
while _0x17F5 and _0x17F5 ~= _0x9B43 and _0x17F5 ~= game do
_0x44E4[_0x17F5] = (_0x44E4[_0x17F5] or 0) + 1
_0x17F5 = _0x17F5.Parent
end
end
for _0x5CD3, _0xC62D in (_0x1ED2 or _0x9B43):GetDescendants() do
if #_0x36AA >= _0xDF04 then
break
elseif not _0xCB06(_0xC62D) or _0xA359(_0xC62D) or _0x5C97(_0xC62D) then
continue
elseif _0xC62D:IsA("TouchTransmitter") and (not _0x1ED2 or not _0x9AD1) then
continue
end
local _0x628C = _0x4ADB(_0xC62D)
if _0x628C and (_0x1ED2 or (_0x628C.Position - _0x0909).Magnitude < _0x6F62) then
_0x6259(_0xC62D)
end
endlocal _0x4CC3: { { _0xA021: Card, _0x6A33: _0x3033, _0x5184: string, _0x92FA: Instance? } } = {}
local _0x4A51: { [Instance]: boolean } = {}
for _0x5CD3, _0xC62D in _0x36AA do
local _0x83B8 = if _0xC62D:IsA("GuiButton") then _0xC62D else _0xC62D.Parent :: Instance
while _0x83B8.Parent and _0x44E4[_0x83B8.Parent] == 1 and #_0x83B8.Parent:GetDescendants() <= _0x82B6 do
_0x83B8 = _0x83B8.Parent
end
local _0x628C = _0x4ADB(_0xC62D)
local _0x3844, _0x6A33 = _0xDE3B(_0x83B8)
local _0x92FA = _0xC62D:FindFirstAncestorWhichIsA("LayerCollector")if _0x92FA and _0x44E4[_0x92FA] == 1 then
_0x92FA = nil
end
if _0x628C and not _0x4A51[_0x83B8] then
_0x4A51[_0x83B8] = true
local _0x30BE = if _0x92FA then Vector3.zero else _0x6A33 or _0x628C.Size
table.insert(_0x4CC3, {
_0xA021 = { _0x83B8 = _0x83B8, _0xC62D = _0xC62D, _0x87F1 = if _0x3844 and not _0x92FA then _0x3844.Position else _0x628C.Position },
_0x6A33 = math.max(_0x30BE.X, _0x30BE.Y, _0x30BE.Z), _0x5184 = _0xC62D.ClassName, _0x92FA = _0x92FA,
})
end
end
local _0x26B6 = _0x0FB9:FindFirstChild("PlayerGui")
for _0x5CD3, _0xD119 in if _0x26B6 then _0x26B6:GetDescendants() else {} do
if _0xD119:IsA("GuiButton") and _0xCB06(_0xD119) and _0xABF2(_0xD119) then
table.insert(_0x4CC3, {
_0xA021 = { _0x83B8 = _0xD119, _0xC62D = _0xD119, _0x87F1 = _0x0909 },
_0x6A33 = 0, _0x5184 = _0xD119.ClassName, _0x92FA = _0xD119:FindFirstAncestorWhichIsA("LayerCollector"),
})
end
end
local _0x5FCC: { Card }?, _0x14C3 = nil, math.huge
local _0x663A: { [_0x3033]: boolean } = {}
for _0x05B2, _0x2B06 in _0x4CC3 do
if _0x663A[_0x05B2] then
continue
end
_0x663A[_0x05B2] = true
local _0x988A, _0x7899 = { _0x2B06 }, { _0x2B06 }
while #_0x7899 > 0 do
local _0x05AD = table.remove(_0x7899) :: any
for other_index, _0xF2E5 in _0x4CC3 do
if _0x663A[other_index] or _0xF2E5.kind ~= _0x2B06.kind or _0xF2E5.screen ~= _0x2B06.screen
or math.abs(_0xF2E5.size - _0x2B06.size) > _0x2B06.size * 0.15 then
continue
end
if _0x2B06.screen or (_0xF2E5.card.position - _0x05AD.card.position).Magnitude <= _0x2B06.size * _0x9ADC then
_0x663A[other_index] = true
table.insert(_0x988A, _0xF2E5)
table.insert(_0x7899, _0xF2E5)
end
end
end
if #_0x988A < _0x8C4A then
continue
end
local _0xB7C7, _0x9516 = {}, math.huge
for _0x5CD3, _0xEC84 in _0x988A do
table.insert(_0xB7C7, _0xEC84.card)
_0x9516 = math.min(_0x9516, (_0xEC84.card.position - _0x0909).Magnitude)
end
if _0x9516 < _0x14C3 then
_0x5FCC, _0x14C3 = _0xB7C7, _0x9516
end
end
return _0x5FCC
end
_0xDF24.find_board = _0x2910local function _0x6DFE(_0x83B8: Instance): CardState
local _0xA412: { [string]: { string } } = {}
local _0x6B4B: { [string]: boolean } = {}
local _0x9E7D = {}
local function _0x6259(_0x5184: string, _0x0260: any, is_visible: boolean)
local _0x8882 = tostring(_0x0260)
if _0x8882 ==""or _0x8882 =="nil"then
return
end
_0xA412[_0x5184] = _0xA412[_0x5184] or {}
table.insert(_0xA412[_0x5184], _0x8882)
if is_visible then
_0x6B4B[_0x5184 ..":".. _0x8882] = true
end
end
local function _0x76C9(_0xD786: any, is_visible: boolean)
if _0xD786:IsA("GuiObject") then
is_visible = is_visible and _0xD786.Visible
elseif _0xD786:IsA("LayerCollector") then
is_visible = is_visible and _0xD786.Enabled
end
if _0xD786:IsA("Decal") then
_0x6259("1Picture", _0xD786.Texture, is_visible and (_0xD786.Transparency or 0) < 0.95)
elseif _0xD786:IsA("ImageLabel") or _0xD786:IsA("ImageButton") then
_0x6259("1Picture", _0xD786.Image, is_visible and (_0xD786.ImageTransparency or 0) < 0.95)
elseif _0xD786:IsA("TextLabel") or _0xD786:IsA("TextButton") then
_0x6259("1Text", _0xD786.Text, is_visible and (_0xD786.TextTransparency or 0) < 0.95)
elseif _0xD786:IsA("ValueBase") then
_0x6259("2Value ".. _0xD786.Name, _0xD786.Value, false)
elseif _0xD786:IsA("SpecialMesh") then
_0x6259("1Mesh", _0xD786.MeshId, is_visible)
_0x6259("1Picture", _0xD786.TextureId, is_visible)
elseif _0xD786:IsA("BasePart") then
local _0x4E3C = (_0xD786.Transparency or 0) < 0.95
if _0xD786:IsA("MeshPart") then
_0x6259("1Mesh", _0xD786.MeshId, _0x4E3C)
_0x6259("1Picture", _0xD786.TextureID, _0x4E3C)
elseif _0xD786:IsA("Part") then
_0x6259("3Form", _0xD786.Shape, _0x4E3C)
end
_0x6259("3Color", _0xD786.Color, _0x4E3C)
local _0xFDB1, _0xD836 = _0xD786.CFrame.UpVector, _0xD786.CFrame.RightVector
table.insert(_0x9E7D, string.format("%.1f %.1f %.1f %.1f", _0xFDB1.X, _0xFDB1.Y, _0xD836.X, _0xD836.Y))
endif _0xD786 ~= _0x83B8 and not _0xD786.Name:find("%d") and _0xD786.Name ~= _0xD786.ClassName then
local _0x4E3C = not _0xD786:IsA("BasePart") or (_0xD786.Transparency or 0) < 0.95
_0x6259("2Name", _0xD786.Name, is_visible and _0x4E3C)
end
for _0x59BD, _0x0260 in _0xD786:GetAttributes() do
_0x6259("2Attribute ".. _0x59BD, _0x0260, false)
end
for _0x5CD3, _0xB912 in _0xD786:GetChildren() do
_0x76C9(_0xB912, is_visible)
end
end
_0x76C9(_0x83B8, true)
local _0xA79F: { [string]: string } = {}
for _0x5184, _0x9923 in _0xA412 dotable.sort(_0x9923)
_0xA79F[_0x5184] = table.concat(_0x9923,"\n")
end
table.sort(_0x9E7D)
return { _0xA79F = _0xA79F, _0x6B4B = _0x6B4B, pose = table.concat(_0x9E7D,"|") }
end
local function _0x078A(_0x4CC3: { Card }): { CardState }
local _0x4624 = {}
for _0x05B2, _0xA021 in _0x4CC3 do
_0x4624[_0x05B2] = _0x6DFE(_0xA021.object)
end
return _0x4624
endlocal function _0xDF87(_0x1972: CardState, _0x7F35: CardState): string?
local _0xA498 = {}
for _0x372C in _0x7F35.shown do
if not _0x1972.shown[_0x372C] then
table.insert(_0xA498, _0x372C)
end
end
table.sort(_0xA498)
return if #_0xA498 > 0 then table.concat(_0xA498,"\n") else nil
end
local function _0x7A3B(_0x1972: CardState, _0x7F35: CardState): boolean
if _0x1972.pose ~= _0x7F35.pose or _0xDF87(_0x1972, _0x7F35) or _0xDF87(_0x7F35, _0x1972) then
return true
end
return false
endlocal function _0xCE51(_0x4624: { CardState }, _0x85BB: { [string]: boolean }): ({ [_0x3033]: string }?, string?)
local _0x2AF1: string?, best_rank = nil, math.huge
for _0x59BD in _0x4624[1].all do
if _0x85BB[_0x59BD] then
continue
end
local _0x44E4: { [string]: _0x3033 } = {}
local _0xB3F7, _0xC117 = 0, true
for _0x5CD3, _0x572F in _0x4624 do
local _0x0260 = _0x572F.all[_0x59BD]
if not _0x0260 then
_0xC117 = false
break
end
if not _0x44E4[_0x0260] then
_0xB3F7 += 1
end
_0x44E4[_0x0260] = (_0x44E4[_0x0260] or 0) + 1
end
if not _0xC117 or _0xB3F7 < 2 then
continue
end
local _0xD4B0, _0x16CC = true, true
for _0x5CD3, _0x85C7 in _0x44E4 do
_0xD4B0 = _0xD4B0 and _0x85C7 == 2
_0x16CC = _0x16CC and _0x85C7 % 2 == 0
end
if _0xD4B0 or (_0x16CC and _0xB3F7 >= 3) then
local _0x31DD = (if _0xD4B0 then 0 else 10) + (tonumber(_0x59BD:sub(1, 1)) or 9)
if _0x31DD < best_rank or (_0x31DD == best_rank and _0x59BD < _0x2AF1 :: string) then
_0x2AF1, best_rank = _0x59BD, _0x31DD
end
end
end
if not _0x2AF1 then
return nil, nil
end
local _0xB8C8 = {}
for _0x05B2, _0x572F in _0x4624 do
_0xB8C8[_0x05B2] = _0x572F.all[_0x2AF1]
end
return _0xB8C8, _0x2AF1
endlocal function _0x803B(_0xA021: Card): (boolean, string?)
local _0xC62D = _0xA021.input :: any
if _0xC62D:IsA("GuiButton") then
if not firesignal then
return false,"Your executor cannot press on-screen cards"end
pcall(firesignal, _0xC62D.MouseButton1Down)
pcall(firesignal, _0xC62D.MouseButton1Click)
pcall(firesignal, _0xC62D.Activated)
return true, nil
end
local _0x8F43, _0x8DC9 = _0xA834()
local _0x628C = _0x4ADB(_0xC62D)
if not _0x8F43 or not _0x8DC9 or not _0x628C then
return false,"Waiting for your character"end
local _0x2D88 = _0xC62D:IsA("TouchTransmitter")
if _0xC62D:IsA("ClickDetector") and not fireclickdetector then
return false,"Your executor cannot click cards"end
local _0x6065 = if _0x2D88 then 0 else math.max((_0xC62D.MaxActivationDistance or 10) - 2, 3)
local _0x3E8D = _0x8DC9.Position - _0x628C.Position
local _0x6DDE = Vector3.new(_0x3E8D.X, 0, _0x3E8D.Z)
if _0x2D88 or (_0x3E8D.Magnitude > _0x6065 and _0x6DDE.Magnitude > 2) then
local _0x0D45 = if _0x2D88 or _0x6DDE.Magnitude < 0.1 then _0x628C.Position else _0x628C.Position + _0x6DDE.Unit * math.min(_0x6065 * 0.7, 6)local _0xA96F = _0xE5F1.walk_to(Vector3.new(_0x0D45.X, _0x8DC9.Position.Y - 3, _0x0D45.Z), function()
return _0xDF24.enabled
end)
if not _0xA96F and not _0xE5F1.walk_only then
_0x8F43:PivotTo(CFrame.new(Vector3.new(_0x0D45.X, math.max(_0x0D45.Y, _0x8DC9.Position.Y), _0x0D45.Z)) * _0x8DC9.CFrame.Rotation)
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
task.wait(0.15)
end
end
if _0x2D88 then
if firetouchinterest then
pcall(firetouchinterest, _0x8DC9, _0xC62D.Parent, 0)
pcall(firetouchinterest, _0x8DC9, _0xC62D.Parent, 1)
end
elseif _0xC62D:IsA("ClickDetector") then
pcall(fireclickdetector, _0xC62D)
elseif fireproximityprompt and (_0xC62D.HoldDuration or 0) < 0.3 then
pcall(fireproximityprompt, _0xC62D)
else
_0xC62D:InputHoldBegin()
task.wait((_0xC62D.HoldDuration or 0) + 0.05)
_0xC62D:InputHoldEnd()
end
return true, nil
end
local function _0x58ED(_0x4CC3: { Card }, _0x22A8: () -> boolean, _0xEEA6: (string, string) -> ())
local _0x8325 = _0x078A(_0x4CC3)
local _0x85BB: { [string]: boolean } = {}
local _0x92FD: { [_0x3033]: string } = {}
local _0x04F0: { [_0x3033]: { _0xEA55: string, since: _0x3033 } } = {}
local _0xC243: { [_0x3033]: boolean } = {}
local _0x3E41: { [_0x3033]: _0x3033 } = {}
local _0xB8C8, _0xFF59 = _0xCE51(_0x8325, _0x85BB)
local _0xE399 = 0
local function _0x9792(_0x05B2: _0x3033): boolean
local _0xA021 = _0x4CC3[_0x05B2]
return not _0xC243[_0x05B2] and _0xA021.object.Parent ~= nil and _0xA021.input.Parent ~= nil and _0xCB06(_0xA021.input)
end
local function _0x1C8E(_0x05B2: _0x3033): boolean
return _0x9792(_0x05B2) and not _0x7A3B(_0x8325[_0x05B2], _0x6DFE(_0x4CC3[_0x05B2].object))
endlocal function _0x66CE()
local _0xC068 = _0x078A(_0x4CC3)
if not _0xB8C8 then
_0xB8C8, _0xFF59 = _0xCE51(_0xC068, _0x85BB)
end
for _0x05B2, _0x572F in _0xC068 do
if _0xC243[_0x05B2] or _0x92FD[_0x05B2] then
continue
end
local _0xEA55 = _0xDF87(_0x8325[_0x05B2], _0x572F)
local _0xA385 = _0x04F0[_0x05B2]
if not _0xEA55 then
_0x04F0[_0x05B2] = nil
elseif not _0xA385 or _0xA385.face ~= _0xEA55 then
_0x04F0[_0x05B2] = { _0xEA55 = _0xEA55, since = os.clock() }
elseif os.clock() - _0xA385.since >= _0x0694 then
_0x92FD[_0x05B2] = _0xEA55
end
end
end
local function _0x2D4E(_0x05B2: _0x3033): string?
return if _0xB8C8 then _0xB8C8[_0x05B2] else _0x92FD[_0x05B2]
endlocal function _0x503B(_0x05B2: _0x3033): boolean
local _0x7EB3, _0x910D = _0x803B(_0x4CC3[_0x05B2])
if not _0x7EB3 then
_0xEEA6("Cannot flip a card", _0x910D or"")
task.wait(1)
return false
end
local _0x3EFE = os.clock()
while _0x22A8() and os.clock() - _0x3EFE < _0x6330 do
_0x66CE()
if not _0x1C8E(_0x05B2) and (_0xB8C8 or _0x92FD[_0x05B2] or os.clock() - _0x3EFE > 0.8) then
return true
end
task.wait(0.05)
end
return false
end
local function _0x774D(_0x05B2: _0x3033): _0x3033?
local _0xEA55 = _0x2D4E(_0x05B2)
for _0xF2E5 in _0x4CC3 do
if _0xEA55 and _0xF2E5 ~= _0x05B2 and _0x2D4E(_0xF2E5) == _0xEA55 and _0x9792(_0xF2E5) then
return _0xF2E5
end
end
return nil
endlocal function _0xE844(_0x2B06: _0x3033, _0xB646: _0x3033, _0xE9D8: boolean): boolean
local _0x3EFE = os.clock()
task.wait(0.4)
local _0x4C2F = _0x2D4E(_0x2B06) ~= nil and _0x2D4E(_0x2B06) == _0x2D4E(_0xB646)
while _0x22A8() and os.clock() - _0x3EFE < _0x1D52 do
_0x66CE()
if _0x1C8E(_0x2B06) and _0x1C8E(_0xB646) then
if _0x4C2F and _0xE9D8 and _0xB8C8 and _0xFF59 then_0x85BB[_0xFF59] = true
_0xB8C8, _0xFF59 = _0xCE51(_0x8325, _0x85BB)
elseif _0x4C2F then
_0x3E41[_0x2B06] = (_0x3E41[_0x2B06] or 0) + 1
if _0x3E41[_0x2B06] >= _0x8A37 then
_0xC243[_0x2B06], _0xC243[_0xB646] = true, true
end
end
return false
elseif _0x4C2F and os.clock() - _0x3EFE > 1.2 then
break
end
task.wait(0.05)
end
if _0x4C2F then
_0xC243[_0x2B06], _0xC243[_0xB646] = true, true
_0xE399 += 1
end
return _0x4C2F
end
local _0x8E71 = 0
while _0x22A8() do
_0x66CE()
local _0x2B06: _0x3033?, _0xB646: _0x3033? = nil, nil
local _0xADA2: _0x3033? = nil
for _0x05B2 in _0x4CC3 do
if _0x9792(_0x05B2) then
local _0xFCE8 = _0x774D(_0x05B2)
if _0xFCE8 then
_0x2B06, _0xB646 = _0x05B2, _0xFCE8
break
elseif not _0x2D4E(_0x05B2) then
_0xADA2 = _0xADA2 or _0x05B2
end
end
end
_0xEEA6(if _0xB8C8 then"Matching the shapes"else"Learning the shapes", string.format("%d cards, pairs %d of %d", #_0x4CC3, _0xE399, #_0x4CC3 // 2))
if _0xCCC2 then
task.wait(0.25)
elseif _0x2B06 and _0xB646 then
local _0xE9D8 = _0x503B(_0x2B06)
_0xE9D8 = _0x503B(_0xB646) or _0xE9D8
_0xE844(_0x2B06, _0xB646, _0xE9D8)
elseif _0xADA2 then
if not _0x503B(_0xADA2) then
_0x8E71 += 1
if _0x8E71 >= 4 then
_0xEEA6("The cards do not react","Tap Copy Shape Info and send it")
task.wait(2)
return
end
continue
end
_0x8E71 = 0
local _0xFCE8 = _0x774D(_0xADA2)
for _0x05B2 in _0x4CC3 do
if not _0xFCE8 and _0x05B2 ~= _0xADA2 and _0x9792(_0x05B2) and not _0x2D4E(_0x05B2) then
_0xFCE8 = _0x05B2
end
end
if _0xFCE8 then
_0xE844(_0xADA2, _0xFCE8, _0x503B(_0xFCE8))
end
else
return
end
end
end
local function _0x0548(_0xC1F1: _0x3033)
local _0x31D9 =""local function _0x22A8(): boolean
return _0xDF24.enabled and _0xDF24.run_id == _0xC1F1
end
local function _0xEEA6(_0x03CA: string, _0xECEB: string)
if _0x03CA .. _0xECEB ~= _0x31D9 then
_0x31D9 = _0x03CA .. _0xECEB
_0xDF24.on_status(_0x03CA, _0xECEB)
end
end
local _0x0802: { [Instance]: boolean } = {}
local _0x5EC0 = -math.huge
while _0x22A8() do
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x4CC3 = _0x8DC9 and _0x2910(_0x8DC9.Position)
if not _0x4CC3 then
local _0x5CD3, _0x816E = _0xA93B()
_0xEEA6("Looking for the cards", if _0x816E ~=""then"Challenge: ".. _0x816E else"Stand next to your board")
task.wait(1)
elseif _0x0802[_0x4CC3[1].object] and os.clock() - _0x5EC0 < 5 thentask.wait(0.5)
else
_0x58ED(_0x4CC3, _0x22A8, _0xEEA6)
table.clear(_0x0802)
for _0x5CD3, _0xA021 in _0x4CC3 do
_0x0802[_0xA021.object] = true
end
_0x5EC0 = os.clock()
if _0x22A8() then
_0xEEA6("Board done","Waiting for the next one")
end
end
end
end
function _0xDF24.set(enabled: boolean)
_0xDF24.enabled = enabled
_0xDF24.run_id += 1
if not enabled then
_0xDF24.on_status("Off","Turn it on when you stand next to your board")
return
end
local _0xC1F1 = _0xDF24.run_id
task.spawn(function()
local _0xEB22, _0x693B = pcall(_0x0548, _0xC1F1)
if not _0xEB22 then
_0xDF24.on_status("Something went wrong", tostring(_0x693B))
end
end)
endlocal _0x651F = {"Text","Image","Texture","MeshId","TextureID","Value","Transparency","Color","Orientation","Visible","Enabled","Shape","MaxActivationDistance",
}
local function _0x853B(_0xD786: Instance): string
local _0xC68D = { _0xD786.Name .." [".. _0xD786.ClassName .."]"}
if _0xD786:IsA("BasePart") then
local _0x87F1, _0x6A33 = _0xD786.Position, _0xD786.Size
table.insert(_0xC68D, string.format("at %.0f,%.0f,%.0f size %.1f,%.1f,%.1f", _0x87F1.X, _0x87F1.Y, _0x87F1.Z, _0x6A33.X, _0x6A33.Y, _0x6A33.Z))
end
for _0x5CD3, _0xC9BF in _0x651F do
local _0xEB22, _0x0260 = pcall(function()
return (_0xD786 :: any)[_0xC9BF]
end)if _0xEB22 and _0x0260 ~= nil and typeof(_0x0260) ~="Instance"then
table.insert(_0xC68D, _0xC9BF .."=".. tostring(_0x0260):sub(1, 80))
end
end
for _0x59BD, _0x0260 in _0xD786:GetAttributes() do
table.insert(_0xC68D,"@".. _0x59BD .."=".. tostring(_0x0260):sub(1, 80))
end
return table.concat(_0xC68D," | ")
end
local function _0xE47A(_0x8882: string): string
for _0x05B2, _0xA163 in _0x1B9C:GetPlayers() do
for _0x5CD3, _0x59CC in { _0xA163.Name, _0xA163.DisplayName } do
if #_0x59CC >= 3 then
_0x8882 = _0x8882:gsub(_0x59CC:gsub("%W","%%%0"),"PLAYER".. _0x05B2)
end
end
end
return _0x8882
endfunction _0xDF24.read_info(on_status: (string) -> ()): string
local _0x1ED2, _0x816E, _0x05DF = _0xA93B()
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x0909 = if _0x8DC9 then _0x8DC9.Position else Vector3.zero
local _0x4231 = {"ALI SHAPE INFO | place ".. game.PlaceId .." | challenge: ".. _0x816E .." | type: ".. _0x05DF }
table.insert(_0x4231, string.format("click %s, prompt %s, press %s | you at %.0f,%.0f,%.0f",
tostring(fireclickdetector ~= nil), tostring(fireproximityprompt ~= nil), tostring(firesignal ~= nil), _0x0909.X, _0x0909.Y, _0x0909.Z
))
local _0xA8F2: { [Instance]: string } = {}
local _0x1BF2 = 0
local function _0x5A16(_0xD786: Instance, _0x5422: _0x3033)
if _0x1BF2 >= _0xECAB or _0xA8F2[_0xD786] then
return
end
_0x1BF2 += 1
local _0x8882 = _0x853B(_0xD786)
_0xA8F2[_0xD786] = _0x8882
table.insert(_0x4231, string.rep(" ", _0x5422) .. _0x8882)
for _0x5CD3, _0xB912 in _0xD786:GetChildren() do
_0x5A16(_0xB912, _0x5422 + 1)
end
end
local _0x4CC3 = _0x2910(_0x0909)
table.insert(_0x4231, if _0x4CC3 then"BOARD with ".. #_0x4CC3 .." cards"else"NO BOARD FOUND")
for _0x5CD3, _0xA021 in _0x4CC3 or {} do
table.insert(_0x4231,"CARD ".. _0xA021.object:GetFullName())
_0x5A16(_0xA021.object, 1)
end
table.insert(_0x4231,"CAN BE PRESSED")
for _0x5CD3, container in { _0x1ED2 or _0x9B43, _0x0FB9:FindFirstChild("PlayerGui") or _0x9B43 } do
for _0x5CD3, _0xC62D in container:GetDescendants() do
local _0x628C = _0x4ADB(_0xC62D)
if _0xA8F2[_0xC62D] or not _0xCB06(_0xC62D) or _0x5C97(_0xC62D) or (_0x628C and (_0x628C.Position - _0x0909).Magnitude > _0x6F62) then
continue
elseif not _0x628C and not _0xC62D:FindFirstAncestorWhichIsA("ScreenGui") then
continue
end
if _0x1BF2 < _0xECAB * 0.6 then
table.insert(_0x4231,"INPUT ".. _0xC62D:GetFullName())
_0x5A16(if _0xC62D:IsA("GuiButton") then _0xC62D else _0xC62D.Parent :: Instance, 1)
end
end
end
if _0x1ED2 then
table.insert(_0x4231,"MAP")
_0x5A16(_0x1ED2, 1)
end
table.insert(_0x4231,"CHANGES")
local _0x0E5A = 0
local _0x3EFE = os.clock()
local function _0x3D6B(_0x8882: string)
_0x0E5A += 1
if _0x0E5A <= _0xD3E5 then
table.insert(_0x4231, string.format("%.1fs %s", os.clock() - _0x3EFE, _0x8882))
end
end
while os.clock() - _0x3EFE < _0x6610 do
on_status(string.format("Flip some cards yourself now: %d seconds left", math.ceil(_0x6610 - (os.clock() - _0x3EFE))))
task.wait(_0xC565)
for _0xD786, _0x1972 in _0xA8F2 do
if not _0xD786.Parent then
_0xA8F2[_0xD786] = nil
_0x3D6B("REMOVED ".. _0x1972)
continue
end
local _0xC068 = _0x853B(_0xD786)
if _0xC068 ~= _0x1972 then
_0xA8F2[_0xD786] = _0xC068
_0x3D6B(_0xD786:GetFullName() .." -> ".. _0xC068)
end
end
for _0x5CD3, _0xA021 in _0x4CC3 or {} do
for _0x5CD3, _0xD786 in _0xA021.object:GetDescendants() do
if not _0xA8F2[_0xD786] then
_0xA8F2[_0xD786] = _0x853B(_0xD786)
_0x3D6B("ADDED ".. _0xD786:GetFullName() .." ".. _0xA8F2[_0xD786])
end
end
end
end
return _0xE47A(table.concat(_0x4231,"\n"))
end
endlocal _0x30CD ="Unknown"local _0xF341 = {"Beth","Bridgette","Cody","Courtney","DJ","Duncan","Eva","Ezekiel","Geoff","Gwen","Harold","Heather","Izzy","Justin","Katie","Sadie","Leshawna","Lindsay","Noah","Owen","Trent","Tyler","Alejandro","Sierra","Blaineley","Anne Maria","B","Brick","Cameron","Dakota","Dawn","Jo","Lightning","Mike","Sam","Scott","Staci","Zoey","Amy","Beardo","Dave","Ella","Jasmine","Leonard","Max","Rodney","Samey","Sammy","Scarlett","Shawn","Sky","Sugar","Topher","Axel","Bowie","Caleb","Chase","Damien","Emma","Julia","MK","Millie","Nichelle","Priya","Raj","Ripper","Scary Girl","Wayne","Zee",
}
local function _0xC9FE(_0x59CC: string): string
return (_0x59CC:lower():gsub("[^%w]",""))
end
local _0x1C4E: { [string]: string } = {}
for _0x5CD3, _0x59CC in _0xF341 do
_0x1C4E[_0xC9FE(_0x59CC)] = _0x59CC
end
local function _0xDCE9(_0x0260: any): string?
return if type(_0x0260) =="string"then _0x1C4E[_0xC9FE(_0x0260)] else nil
end
local function _0x9FCB(_0x59CC: string): boolean
local _0xA218 = _0x59CC:lower():gsub("pivot","")
return _0xA218:find("vote", 1, true) ~= nil
or _0xA218:find("voting", 1, true) ~= nil
or _0xA218:find("ballot", 1, true) ~= nil
endlocal function _0x9C17(_0x59CC: string): boolean
local _0xA218 = _0xC9FE(_0x59CC)
return _0xA218:find("votedby", 1, true) ~= nil or _0xA218:find("voteby", 1, true) ~= nil
or _0xA218:find("voter", 1, true) ~= nil
endlocal function _0xC889(_0xD786: Instance): boolean
local _0x17F5: Instance? = _0xD786
while _0x17F5 and _0x17F5 ~= game do
if _0x17F5.Name =="DataStore"then
return true
end
_0x17F5 = _0x17F5.Parent
end
return false
end
local function _0x0E13(_0xD786: Instance): boolean
local _0x17F5 = _0xD786.Parent
while _0x17F5 and _0x17F5 ~= game do
if _0x9FCB(_0x17F5.Name) then
return true
end
_0x17F5 = _0x17F5.Parent
end
return false
end
local function _0xEA3F(_0x0260: any): Player?
if typeof(_0x0260) =="Instance"then
for _0x5CD3, _0xA163 in _0x1B9C:GetPlayers() do
if _0x0260 == _0xA163 or _0x0260 == _0xA163.Character then
return _0xA163
end
end
return _0xEA3F(_0x0260.Name)
end
for _0x5CD3, _0xA163 in _0x1B9C:GetPlayers() do
if _0x0260 == _0xA163.Name or _0x0260 == _0xA163.UserId or _0x0260 == tostring(_0xA163.UserId) then
return _0xA163
end
end
for _0x5CD3, _0xA163 in _0x1B9C:GetPlayers() do
if _0x0260 == _0xA163.DisplayName then
return _0xA163
end
end
return nil
end
local function _0xF7BD(_0xA163: Player): string?
for _0x5CD3, _0x8DC9 in { _0xA163 :: any, _0xA163.Character or false } do
if not _0x8DC9 then
continue
end
local _0xCD97 = _0x8DC9:GetDescendants()
table.insert(_0xCD97, _0x8DC9)
for _0x5CD3, _0xD786 in _0xCD97 do
if _0xC889(_0xD786) or _0x9FCB(_0xD786.Name) or _0x0E13(_0xD786) then
continue
end
if _0xD786:IsA("ValueBase") then
local _0x59CC = _0xDCE9((_0xD786 :: any).Value)
if _0x59CC then
return _0x59CC
end
end
for _0x59BD, _0x0260 in _0xD786:GetAttributes() do
local _0x59CC = not _0x9FCB(_0x59BD) and _0xDCE9(_0x0260)
if _0x59CC then
return _0x59CC
end
end
end
end
local _0x8F43 = _0xA163.Character
local _0x19C1 = _0x8F43 and _0x8F43:FindFirstChildOfClass("Humanoid")
if _0x19C1 and _0xDCE9(_0x19C1.DisplayName) then
return _0xDCE9(_0x19C1.DisplayName)
end
return _0x8F43 and _0xDCE9(_0x8F43.Name) or _0xDCE9(_0xA163.DisplayName)
endlocal function _0xCA47(): { [Player]: string }
local _0xBB51: { [Player]: string } = {}
for _0x5CD3, _0xA163 in _0x1B9C:GetPlayers() do
_0xBB51[_0xA163] = _0xF7BD(_0xA163)
end
local function _0x4F63(_0xA163: Player?, _0x59CC: string?)
if _0xA163 and _0x59CC and not _0xBB51[_0xA163] then
_0xBB51[_0xA163] = _0x59CC
end
end
for _0x5CD3, container in { _0x13E9, _0x9B43, _0xF573, _0x0FB9:FindFirstChild("PlayerGui") } do
for _0x5CD3, _0xD786 in container:GetDescendants() do
if _0x9FCB(_0xD786.Name) or _0x0E13(_0xD786) or _0xC889(_0xD786) then
continue
end
if _0xD786:IsA("ValueBase") then
local _0x0260 = (_0xD786 :: any).Value
_0x4F63(_0xEA3F(_0xD786.Name), _0xDCE9(_0x0260))
if (_0xD786.Name =="char"or _0xD786.Name =="CharName") and _0xD786.Parent then
_0x4F63(_0xEA3F(_0xD786.Parent.Name), _0xDCE9(_0x0260))
end
local _0x59CC = _0xDCE9(_0xD786.Name)
if _0x59CC and _0x0260 ~= nil and _0x0260 ~=""then
_0x4F63(_0xEA3F(_0x0260), _0x59CC)
end
elseif _0xD786:IsA("TextLabel") and _0xDCE9(_0xD786.Text) then
local _0xBA0D: Instance? = _0xD786
for _0x5CD3 = 1, 4 do
if not _0xBA0D or _0xBA0D == container then
break
end
_0x4F63(_0xEA3F(_0xBA0D.Name), _0xDCE9(_0xD786.Text))
_0xBA0D = _0xBA0D.Parent
end
end
for _0x59BD, _0x0260 in _0xD786:GetAttributes() do
_0x4F63(_0xEA3F(_0x59BD), _0xDCE9(_0x0260))
end
end
end
return _0xBB51
endlocal function _0xE49D(): ({ string }, { string })
local _0x341B = _0x9B43:FindFirstChild("Chart")
local _0x7BD7 = _0x341B and _0x341B:FindFirstChild("ChartGui")
local _0xF6E3 = _0x7BD7 and _0x7BD7:FindFirstChild("Store")
local _0xF624 = _0xF6E3 and _0xF6E3:FindFirstChild("Players")
if not _0xF624 then
return {}, {}
end
local _0xA0E6: { [string]: string } = {}
for _0x5CD3, _0xEC84 in _0xF624:GetChildren() do
local _0xAE25 = _0xEC84:FindFirstChild("char")
_0xA0E6[_0xEC84.Name] = _0xAE25 and _0xDCE9((_0xAE25 :: any).Value) or _0x30CD
end
local _0xC14E: { { _0x21CB: string, _0x59BD: string, _0x08CF: _0x3033 } } = {}
local _0xE87A = 0
for _0x5CD3, _0xEC84 in _0xF624:GetChildren() do
local _0x7E00 = _0xEC84:FindFirstChild("Votes")
for _0x05B2, vote in if _0x7E00 then _0x7E00:GetChildren() else {} do
if not vote:IsA("StringValue") then
continue
end
local _0x0260 = (vote :: any).Value
local _0xE7A1 = _0xDCE9(_0x0260) or _0xA0E6[_0x0260]
if _0xE7A1 then
local _0x08CF = tonumber(vote.Name:match("%d+")) or 0
_0xE87A = math.max(_0xE87A, _0x08CF)
table.insert(_0xC14E, {
_0x21CB = _0xA0E6[_0xEC84.Name] .." voted for ".. _0xE7A1,
_0x59BD = _0xEC84.Name .."/".. _0x05B2 .."/".. _0x0260,
_0x08CF = _0x08CF,
})
end
end
end
table.sort(_0xC14E, function(_0x4EE4, _0x0D63)
return if _0x4EE4.line == _0x0D63.line then _0x4EE4.key < _0x0D63.key else _0x4EE4.line < _0x0D63.line
end)
local _0x4231, _0x455E = {}, {}
for _0x5CD3, vote in _0xC14E do
if vote.round == _0xE87A then
table.insert(_0x4231, vote.line)
table.insert(_0x455E, vote.key)
end
end
return _0x4231, _0x455E
endlocal function _0x7FAF(): { [string]: string }
local _0x1ED2: { [string]: string } = {}
local function _0x6259(username: string, _0x0260: any)
_0x1ED2[username] = _0x1ED2[username] or _0xDCE9(_0x0260) :: any
end
local _0xBC21 = _0x13E9:FindFirstChild("Season")
local _0x934E = _0xBC21 and _0xBC21:FindFirstChild("Players")
for _0x5CD3, _0xEC84 in if _0x934E then _0x934E:GetChildren() else {} do
if _0xEC84:IsA("StringValue") then
_0x6259(_0xEC84.Name, (_0xEC84 :: any).Value)
end
end
local _0x05CA = _0x9B43:FindFirstChild("ChallengePlayers")
for _0x5CD3, _0xEC84 in if _0x05CA then _0x05CA:GetChildren() else {} do
local _0xAE25 = _0xEC84:FindFirstChild("CharName")
_0x6259(_0xEC84.Name, _0xAE25 and (_0xAE25 :: any).Value)
end
local _0x341B = _0x9B43:FindFirstChild("Chart")
local _0x7BD7 = _0x341B and _0x341B:FindFirstChild("ChartGui")
local _0xF6E3 = _0x7BD7 and _0x7BD7:FindFirstChild("Store")
local _0xF624 = _0xF6E3 and _0xF6E3:FindFirstChild("Players")
for _0x5CD3, _0xEC84 in if _0xF624 then _0xF624:GetChildren() else {} do
local _0xAE25 = _0xEC84:FindFirstChild("char")
_0x6259(_0xEC84.Name, _0xAE25 and (_0xAE25 :: any).Value)
end
return _0x1ED2
end
local _0xF6B1: { [Instance]: boolean } = {}
local function _0xCAD9(_0xD786: Instance)
if _0xD786.Name =="Votes"and _0xD786:IsA("Folder") and not _0xC889(_0xD786) then
local _0x341B = _0x9B43:FindFirstChild("Chart")
if not _0x341B or not _0xD786:IsDescendantOf(_0x341B) then
_0xF6B1[_0xD786] = true
end
end
endlocal function _0x9FBF(): ({ string }, { string })
local _0x4231, _0x455E = {}, {}
local _0xA0E6: { [string]: string }? = nil
for _0xF159 in _0xF6B1 do
if not _0xF159:IsDescendantOf(game) then
_0xF6B1[_0xF159] = nil
continue
end
local _0x5605: { [string]: _0x3033 } = {}
for _0x5CD3, vote in _0xF159:GetChildren() do
if not vote:IsA("ValueBase") then
continue
end
local _0x1ED2 = _0xA0E6 or _0x7FAF()
_0xA0E6 = _0x1ED2
local _0x728B = (vote :: any).Value
local _0x8A8C = if typeof(_0x728B) =="Instance"then _0x728B.Name else tostring(_0x728B)
local function _0x37C1(_0x59CC: string): string?
local _0xA163 = _0x1B9C:FindFirstChild(_0x59CC)
return _0x1ED2[_0x59CC] or _0xDCE9(_0x59CC) or (if _0xA163 then _0x30CD else nil)
end
local _0xA7D8, _0xE7A1 = _0x37C1(_0x8A8C), _0x37C1(vote.Name)
if _0xA7D8 and _0xE7A1 then
local _0x6BA3 = _0x8A8C ..">".. vote.Name
_0x5605[_0x6BA3] = (_0x5605[_0x6BA3] or 0) + 1
table.insert(_0x4231, _0xA7D8 .." voted for ".. _0xE7A1)
table.insert(_0x455E, _0x6BA3 .."#".. _0x5605[_0x6BA3])
end
end
end
return _0x4231, _0x455E
end
local _0x0799 = falselocal function _0xC5A3(for_alerts: boolean): ({ string }, { string })
local _0x4231, _0x455E = _0x9FBF()
_0x0799 = _0x0799 or #_0x4231 > 0
if #_0x4231 > 0 or (for_alerts and _0x0799) then
return _0x4231, _0x455E
end
return _0xE49D()
end
local function _0x11C0(): ({ string }, { string }?)
local _0xABD0, _0xF9E7 = _0xC5A3(false)
if #_0xABD0 > 0 then
return _0xABD0, _0xF9E7
end
local _0xBB51 = _0xCA47()
local _0x4231: { string } = {}
local _0x92FD: { [string]: boolean } = {}local function _0x37C1(_0x0260: any): string?
if _0x0260 == nil or _0x0260 ==""or type(_0x0260) =="boolean"then
return nil
end
local _0x59CC = _0xDCE9(if typeof(_0x0260) =="Instance"then _0x0260.Name else _0x0260)
if _0x59CC then
return _0x59CC
end
local _0xA163 = _0xEA3F(_0x0260)
return _0xA163 and (_0xBB51[_0xA163] or _0x30CD) or nil
end
local function _0xDECC(_0xD786: Instance): string?
local _0x17F5: Instance? = _0xD786
while _0x17F5 and _0x17F5 ~= game do
local _0x59CC = _0x37C1(_0x17F5)
if _0x59CC then
return _0x59CC
end
_0x17F5 = _0x17F5.Parent
end
return nil
end
local function _0x6259(_0xA7D8: string?, _0xE7A1: string?)
if not _0xA7D8 or not _0xE7A1 or _0xA7D8 == _0xE7A1 then
return
end
local _0x21CB = _0xA7D8 .." voted for ".. _0xE7A1
if not _0x92FD[_0x21CB] then
_0x92FD[_0x21CB] = true
table.insert(_0x4231, _0x21CB)
end
end
local function _0x4554(owner: string?, _0x59BD: string, _0x0260: any)
if _0x9C17(_0x59BD) then
_0x6259(_0x37C1(_0x0260), owner)
else
_0x6259(owner, _0x37C1(_0x0260))
end
end
for _0x5CD3, container in { _0x9B43, _0x13E9, _0x1B9C, _0xF573 } do
for _0x5CD3, _0xD786 in container:GetDescendants() do
local _0x396D = _0x9FCB(_0xD786.Name)
local _0x663A = _0x0E13(_0xD786)
if _0xC889(_0xD786) then
continue
end
if _0xD786:IsA("ValueBase") and (_0x396D or _0x663A) then
_0x4554(_0xDECC(_0xD786), _0xD786.Name, (_0xD786 :: any).Value)
end
for _0x59BD, _0x0260 in _0xD786:GetAttributes() do
if _0x9FCB(_0x59BD) then
_0x4554(_0xDECC(_0xD786), _0x59BD, _0x0260)
elseif _0x396D or _0x663A then
_0x4554(_0x37C1(_0x59BD) or _0xDECC(_0xD786), _0x59BD, _0x0260)
end
endif _0x663A and _0xD786.Parent and (_0xD786:IsA("ValueBase") or _0xD786:IsA("Folder")) then
_0x6259(_0x37C1(_0xD786.Name), _0x37C1(_0xD786.Parent.Name))
end
end
endfor _0x5CD3, container in { _0x9B43, _0x0FB9:FindFirstChild("PlayerGui") } do
for _0x5CD3, _0xD786 in container:GetDescendants() do
if _0xD786:IsA("TextLabel") then
local _0x8882 = _0xD786.Text:gsub("<[^>]->","")
local _0xA7D8, _0xE7A1 = _0x8882:match("^%s*(.-) voted for (.-)[%.!%s]*$")
if _0xA7D8 then
_0x6259(_0x37C1(_0xA7D8), _0x37C1(_0xE7A1))
end
end
end
end
table.sort(_0x4231)
return _0x4231
end
local _0xFA9E: { [string]: boolean } = {}local function _0x9ABB(_0x4231: { string }, _0x455E: { string }?): { string }
local _0x9E9D: { [string]: boolean } = {}
local _0x23C1 = {}
for _0x05B2, _0x21CB in _0x4231 do
local _0x59BD = if _0x455E then _0x455E[_0x05B2] else _0x21CB
_0x9E9D[_0x59BD] = true
if not _0xFA9E[_0x59BD] then
table.insert(_0x23C1, _0x21CB)
end
end
_0xFA9E = _0x9E9D
return _0x23C1
endlocal _0xA6B6 = {
_0x8475 = Color3.fromRGB(9, 9, 11),
panel = Color3.fromRGB(22, 22, 26),
_0xD119 = Color3.fromRGB(46, 46, 52),
border = Color3.fromRGB(64, 64, 71),
_0x8882 = Color3.fromRGB(238, 238, 241),
muted = Color3.fromRGB(152, 152, 161),
_0x245D = Color3.fromRGB(255, 112, 112),
}
local _0x80F5 = Vector2.new(400, 270)
local _0xB7C7 = {
_0x7BD7 = nil :: ScreenGui?,
_0x3430 = nil :: ScrollingFrame?,
_0x50D9 = nil :: ScrollingFrame?,
_0x3D22 = nil :: TextLabel?,
_0x4231 = {} :: { string },
_0x455E = {} :: { [string]: boolean },
round_ended = false,
_0x344B = {} :: { RBXScriptConnection },
on_close = function() end,
}
local function _0xED11(class_name: string, properties: { [string]: any }, _0xECDA: Instance?): any
local _0xD786 = Instance.new(class_name)
for _0x59BD, _0x0260 in properties do
(_0xD786 :: any)[_0x59BD] = _0x0260
end
_0xD786.Parent = _0xECDA
return _0xD786
end
local function _0x8E1A(class_name: string, _0x8882: string, _0x6A33: _0x3033, _0x5582: Color3, _0xECDA: Instance): any
return _0xED11(class_name, {
BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, Text = _0x8882, TextSize = _0x6A33, TextColor3 = _0x5582,
TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
}, _0xECDA)
end
local function _0xF485()
local _0x3430, _0x50D9 = _0xB7C7.tally, _0xB7C7.log
if not _0x3430 or not _0x50D9 then
return
end
for _0x5CD3, _0x9923 in { _0x3430, _0x50D9 } do
for _0x5CD3, _0xB912 in _0x9923:GetChildren() do
if _0xB912:IsA("TextLabel") then
_0xB912:Destroy()
end
end
end
local _0x44E4: { [string]: _0x3033 } = {}
local _0xBB51: { string } = {}
for _0x5CD3, _0x21CB in _0xB7C7.lines do
local _0xE7A1 = _0x21CB:match(" voted for (.+)$") :: string
if not _0x44E4[_0xE7A1] then
_0x44E4[_0xE7A1] = 0
table.insert(_0xBB51, _0xE7A1)
end
_0x44E4[_0xE7A1] += 1
end
table.sort(_0xBB51, function(_0x4EE4, _0x0D63)
return if _0x44E4[_0x4EE4] == _0x44E4[_0x0D63] then _0x4EE4 < _0x0D63 else _0x44E4[_0x4EE4] > _0x44E4[_0x0D63]
end)
for _0x05B2, _0x59CC in _0xBB51 do
local _0x7C25 = _0x44E4[_0x59CC] == _0x44E4[_0xBB51[1]]
local _0xBA0D = _0x8E1A("TextLabel", _0x44E4[_0x59CC] .."   ".. _0x59CC, 16, if _0x7C25 then _0xA6B6.top else _0xA6B6.text, _0x3430)
_0xBA0D.Size, _0xBA0D.LayoutOrder = UDim2.new(1, 0, 0, 24), _0x05B2
end
for _0x05B2, _0x21CB in _0xB7C7.lines do
local _0xBA0D = _0x8E1A("TextLabel", _0x21CB, 13, _0xA6B6.text, _0x50D9)
_0xBA0D.Size, _0xBA0D.LayoutOrder = UDim2.new(1, 0, 0, 20), _0x05B2
end
_0x50D9.CanvasPosition = Vector2.new(0, #_0xB7C7.lines * 23)
end
local function _0x0AD5(_0x8882: string)
if _0xB7C7.status then
_0xB7C7.status.Text = _0x8882
end
endlocal function _0xB2D0(_0x4231: { string }, _0x455E: { string })
if not _0xB7C7.gui then
return
elseif #_0x455E == 0 then
_0xB7C7.round_ended = true
return
end
if _0xB7C7.round_ended then
table.clear(_0xB7C7.lines)
table.clear(_0xB7C7.keys)
_0xB7C7.round_ended = false
end
local _0x60F7, _0x3C2D = false, false
for _0x5CD3, _0x59BD in _0x455E do
if _0xB7C7.keys[_0x59BD] then
_0x60F7 = true
else
_0x3C2D = true
end
end
if not _0x3C2D then
return
end
if not _0x60F7 then
table.clear(_0xB7C7.lines)
table.clear(_0xB7C7.keys)
end
for _0x05B2, _0x59BD in _0x455E do
if not _0xB7C7.keys[_0x59BD] then
_0xB7C7.keys[_0x59BD] = true
table.insert(_0xB7C7.lines, _0x4231[_0x05B2])
end
end
_0x0AD5(#_0xB7C7.lines .. (if #_0xB7C7.lines == 1 then" vote"else" votes"))
_0xF485()
end
local function _0xDE0C()
for _0x5CD3, connection in _0xB7C7.connections do
connection:Disconnect()
end
table.clear(_0xB7C7.connections)
if _0xB7C7.gui then
_0xB7C7.gui:Destroy()
end
_0xB7C7.gui, _0xB7C7.tally, _0xB7C7.log, _0xB7C7.status = nil, nil, nil, nil
table.clear(_0xB7C7.lines)
table.clear(_0xB7C7.keys)
end
local function _0x8E07(_0x03CA: string, _0x2A0C: _0x3033, _0x4019: _0x3033, _0xECDA: Instance): ScrollingFrame
local _0xBBAD = _0x8E1A("TextLabel", _0x03CA, 13, _0xA6B6.muted, _0xECDA)
_0xBBAD.Position, _0xBBAD.Size = UDim2.fromOffset(_0x2A0C, 40), UDim2.fromOffset(_0x4019, 20)
local _0x9923 = _0xED11("ScrollingFrame", {
Position = UDim2.fromOffset(_0x2A0C, 62), Size = UDim2.fromOffset(_0x4019, _0x80F5.Y - 106),
BackgroundColor3 = _0xA6B6.panel, BorderSizePixel = 0, ScrollBarThickness = 4,
CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
ScrollingDirection = Enum.ScrollingDirection.Y,
}, _0xECDA)
_0xED11("UICorner", { CornerRadius = UDim.new(0, 8) }, _0x9923)
_0xED11("UIPadding", {
PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 8),
PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6),
}, _0x9923)
_0xED11("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, _0x9923)
return _0x9923
end
local function _0x2D74()
_0xDE0C()
local _0xECDA = if gethui then gethui() else _0x0FB9:FindFirstChild("PlayerGui")
local _0x7BD7 = _0xED11("ScreenGui", { Name ="AliTRDVotes", ResetOnSpawn = false, DisplayOrder = 50 }, _0xECDA)
_0xB7C7.gui = _0x7BD7
local _0x70AE = _0x9B43.CurrentCamera
local _0x2175 = if _0x70AE then _0x70AE.ViewportSize else Vector2.new(1280, 720)
local _0x300D = math.clamp(math.min(_0x2175.X * 0.5 / _0x80F5.X, _0x2175.Y * 0.6 / _0x80F5.Y), 0.6, 1.2)
local _0x2D0C = _0xED11("Frame", {
Size = UDim2.fromOffset(_0x80F5.X, _0x80F5.Y), Position = UDim2.fromOffset(20, 70),
BackgroundColor3 = _0xA6B6.back, BorderSizePixel = 0, Active = true,
}, _0x7BD7)
_0xED11("UIScale", { Scale = _0x300D }, _0x2D0C)
_0xED11("UICorner", { CornerRadius = UDim.new(0, 12) }, _0x2D0C)
_0xED11("UIStroke", { Color = _0xA6B6.border, Thickness = 1 }, _0x2D0C)
local _0x03CA = _0x8E1A("TextLabel","AliZei Votes", 18, _0xA6B6.text, _0x2D0C)
_0x03CA.Position, _0x03CA.Size = UDim2.fromOffset(14, 6), UDim2.fromOffset(280, 32)
local _0x6BA7 = _0xED11("TextButton", {
Position = UDim2.fromOffset(_0x80F5.X - 42, 6), Size = UDim2.fromOffset(32, 32), Text ="X",
Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = _0xA6B6.text,
BackgroundColor3 = _0xA6B6.button, BorderSizePixel = 0,
}, _0x2D0C)
_0xED11("UICorner", { CornerRadius = UDim.new(0, 8) }, _0x6BA7)
_0xB7C7.tally = _0x8E07("Votes against", 12, 140, _0x2D0C)
_0xB7C7.log = _0x8E07("Who voted who", 162, _0x80F5.X - 174, _0x2D0C)
local _0x3D22 = _0x8E1A("TextLabel","Waiting for votes", 14, _0xA6B6.muted, _0x2D0C)
_0x3D22.Position, _0x3D22.Size = UDim2.fromOffset(14, _0x80F5.Y - 38), UDim2.fromOffset(280, 30)
_0xB7C7.status = _0x3D22
local _0xB979 = _0xED11("TextButton", {
Position = UDim2.fromOffset(_0x80F5.X - 82, _0x80F5.Y - 38), Size = UDim2.fromOffset(70, 30), Text ="Clear",
Font = Enum.Font.GothamMedium, TextSize = 14, TextColor3 = _0xA6B6.text,
BackgroundColor3 = _0xA6B6.button, BorderSizePixel = 0,
}, _0x2D0C)
_0xED11("UICorner", { CornerRadius = UDim.new(0, 8) }, _0xB979)
table.insert(_0xB7C7.connections, _0x6BA7.Activated:Connect(function()
_0xB7C7.on_close()
end))table.insert(_0xB7C7.connections, _0xB979.Activated:Connect(function()
table.clear(_0xB7C7.lines)
_0x0AD5("Waiting for votes")
_0xF485()
end))
local _0x5331: InputObject? = nil
local _0x9C39, _0xA111 = Vector3.zero, UDim2.new()
table.insert(_0xB7C7.connections, _0x2D0C.InputBegan:Connect(function(_0xC62D: InputObject)
if _0xC62D.UserInputType == Enum.UserInputType.MouseButton1 or _0xC62D.UserInputType == Enum.UserInputType.Touch then
_0x5331, _0x9C39, _0xA111 = _0xC62D, _0xC62D.Position, _0x2D0C.Position
end
end))
table.insert(_0xB7C7.connections, _0x160B.InputChanged:Connect(function(_0xC62D: InputObject)
local _0x4E73 = _0x5331 and (_0xC62D == _0x5331
or (_0x5331.UserInputType == Enum.UserInputType.MouseButton1 and _0xC62D.UserInputType == Enum.UserInputType.MouseMovement))
if _0x4E73 then
local _0xE24E = _0xC62D.Position - _0x9C39
_0x2D0C.Position = _0xA111 + UDim2.fromOffset(_0xE24E.X, _0xE24E.Y)
end
end))
table.insert(_0xB7C7.connections, _0x160B.InputEnded:Connect(function(_0xC62D: InputObject)
if _0xC62D == _0x5331 then
_0x5331 = nil
end
end))
endlocal _0xDFD0 = 0.3
local _0x0EE0 = 2.5
local _0xDD8A = 180
local _0x4C73 = 6
local _0xE219 = { _0x5576 = false, chat = false, _0xB7C7 = false, _0xC1F1 = 0, _0x50B9 = false, on_notice = function(_0x5CD3: string, _0x5CD3: string) end }
local _0x6C6C: { string } = {}
local _0xC212 = false
local function _0xAA9C(_0x693B: string): (boolean, string)
local _0xEB22, _0xD616 = pcall(function()
local _0xBF93 = _0x7262:FindFirstChild("TextChannels")
local _0x7058 = _0xBF93 and _0xBF93:FindFirstChild("RBXGeneral")for _0x5CD3, channel in if _0xBF93 and not _0x7058 then _0xBF93:GetChildren() else {} do
local _0x30A5 = channel:FindFirstChild(_0x0FB9.Name)
if channel:IsA("TextChannel") and channel.Name ~="RBXSystem"and _0x30A5 and (_0x30A5 :: any).CanSend ~= false then
_0x7058 = channel
break
end
end
if _0x7058 then
local _0xDB24 = (_0x7058 :: any):SendAsync(_0x693B)
local _0x3D22 = if _0xDB24 then tostring(_0xDB24.Status) else""if _0x3D22 ==""or _0x3D22:find("Success") or _0x3D22:find("Sending") then
return true
end
return"Roblox said: ".. (_0x3D22:match("%w+$") or _0x3D22)
end
local _0xDF88 = _0x13E9:FindFirstChild("DefaultChatSystemChatEvents")
local _0x7040 = _0xDF88 and _0xDF88:FindFirstChild("SayMessageRequest")
if _0x7040 then
(_0x7040 :: any):FireServer(_0x693B,"All")
return true
end
return false
end)
if _0xEB22 and _0xD616 == true then
return true,""end
return false, if type(_0xD616) =="string"then _0xD616:sub(1, 120) else"This game has no chat the script can use"endlocal function _0x2355(_0x4231: { string })
local _0x693B =""for _0x5CD3, _0x21CB in _0x4231 do
if _0x693B ~=""and #_0x693B + #_0x21CB + 2 > _0xDD8A then
table.insert(_0x6C6C, _0x693B)
_0x693B =""end
_0x693B = if _0x693B ==""then _0x21CB else _0x693B ..", ".. _0x21CB
end
if _0x693B ~=""then
table.insert(_0x6C6C, _0x693B)
end
while #_0x6C6C > _0x4C73 do
table.remove(_0x6C6C, 1)
end
if _0xC212 then
return
end
_0xC212 = true
task.spawn(function()
while _0xE219.chat and #_0x6C6C > 0 do
if not _0xAA9C(table.remove(_0x6C6C, 1) :: string) then
_0xE219.on_notice("Chat blocked","This game did not let the script use chat")
break
end
task.wait(_0x0EE0)
end
table.clear(_0x6C6C)
_0xC212 = false
end)
endlocal function _0x3E59(): { [string]: boolean }
local _0xFFA9: { [string]: boolean } = {}
local _0x341B = _0x9B43:FindFirstChild("Chart")
local _0x7BD7 = _0x341B and _0x341B:FindFirstChild("ChartGui")
local _0xF6E3 = _0x7BD7 and _0x7BD7:FindFirstChild("Store")
local _0xF624 = _0xF6E3 and _0xF6E3:FindFirstChild("Players")
if not _0xF6E3 or not _0xF624 then
return _0xFFA9
end
local _0xA0E6: { [string]: string } = {}
for _0x5CD3, _0xEC84 in _0xF624:GetChildren() do
local _0xAE25 = _0xEC84:FindFirstChild("char")
local _0x59CC = _0xAE25 and _0xDCE9((_0xAE25 :: any).Value)
if _0x59CC then
_0xA0E6[_0xEC84.Name] = _0x59CC
if ((_0xEC84 :: any).Value or 0) > 0 then
_0xFFA9[_0x59CC] = true
end
end
end
local _0xB091: Instance? = nil
local _0x571F = _0xF6E3:FindFirstChild("Rounds")
for _0x5CD3, _0x08CF in if _0x571F then _0x571F:GetChildren() else {} do
if not _0xB091 or (tonumber(_0x08CF.Name) or 0) > (tonumber(_0xB091.Name) or 0) then
_0xB091 = _0x08CF
end
end
local _0x4556 = _0xB091 and _0xB091:FindFirstChild("Eliminated")
if _0x4556 thenfor piece in tostring((_0x4556 :: any).Value):gmatch("[^,&/]+") do
local _0xF7E8 = piece:match("^%s*(.-)%s*$") :: string
local _0x59CC = _0xDCE9(_0xF7E8) or _0xA0E6[_0xF7E8]
if _0x59CC then
_0xFFA9[_0x59CC] = true
end
end
end
return _0xFFA9
end
local function _0x6A92(_0x4231: { string }): string?
local _0x44E4: { [string]: _0x3033 } = {}
local _0x3FC1 = 0
for _0x5CD3, _0x21CB in _0x4231 do
local _0xE7A1 = _0x21CB:match(" voted for (.+)$")
if _0xE7A1 then
_0x44E4[_0xE7A1] = (_0x44E4[_0xE7A1] or 0) + 1
_0x3FC1 = math.max(_0x3FC1, _0x44E4[_0xE7A1])
end
end
local _0x430B = {}
for _0x59CC, _0x85C7 in _0x44E4 do
if _0x85C7 == _0x3FC1 then
table.insert(_0x430B, _0x59CC)
end
end
if #_0x430B == 0 then
return nil
end
table.sort(_0x430B)
local _0x7E00 = _0x3FC1 .. (if _0x3FC1 == 1 then" vote"else" votes")
return if #_0x430B == 1
then"Most votes: ".. _0x430B[1] .." (".. _0x7E00 ..")"else"Tie: ".. table.concat(_0x430B,", ") .." (".. _0x7E00 .." each)"end
local function _0xA8F9(_0xC1F1: _0x3033)
local _0x92FD: { [string]: boolean } = {}
local _0x5707, _0x9DA7 = _0xC5A3(true)
_0xB2D0(_0x5707, _0x9DA7)
for _0x5CD3, _0x59BD in _0x9DA7 do
_0x92FD[_0x59BD] = true
end
local _0xFFA9 = _0x3E59()
while _0xE219.run_id == _0xC1F1 and (_0xE219.notify or _0xE219.chat or _0xE219.board) do
task.wait(_0xDFD0)
if _0xE219.run_id ~= _0xC1F1 then
return
end
local _0x4231, _0x455E = _0xC5A3(true)
_0xB2D0(_0x4231, _0x455E)local _0x23C1 = {}
local _0x9E9D: { [string]: boolean } = {}
for _0x05B2, _0x59BD in _0x455E do
_0x9E9D[_0x59BD] = true
if not _0x92FD[_0x59BD] then
table.insert(_0x23C1, _0x4231[_0x05B2])
end
end
_0x92FD = _0x9E9D
if #_0x23C1 > 0 then
if _0xE219.notify then
local _0x2606 = _0x6A92(_0x4231)
_0xE219.on_notice(if #_0x23C1 == 1 then"New vote"else"New votes", table.concat(_0x23C1,"\n") .. (if _0x2606 then"\n".. _0x2606 else""))
end
if _0xE219.chat then
_0x2355(_0x23C1)
end
end
local _0x5E51 = _0x3E59()
for _0x59CC in _0x5E51 do
if not _0xFFA9[_0x59CC] then
_0x0AD5(_0x59CC .." is out")
if _0xE219.notify then
_0xE219.on_notice(_0x59CC .." is out", _0x59CC .." was eliminated")
end
end
end
_0xFFA9 = _0x5E51
end
end
local function _0xE5EC(_0xD7EB: string, enabled: boolean)
(_0xE219 :: any)[_0xD7EB] = enabled
if _0xD7EB =="board"then
if enabled then
_0x2D74()
_0xB2D0(_0xC5A3(true))
else
_0xDE0C()
end
end
local _0x78F6 = _0xE219.notify or _0xE219.chat or _0xE219.board
if _0x78F6 == _0xE219.running then
return
end
_0xE219.running = _0x78F6
_0xE219.run_id += 1
if _0x78F6 then
local _0xC1F1 = _0xE219.run_id
task.spawn(function()
local _0xEB22, _0x693B = pcall(_0xA8F9, _0xC1F1)
if not _0xEB22 then
_0xE219.running = false
_0xE219.on_notice("Vote watcher stopped", tostring(_0x693B))
end
end)
end
endlocal _0xF8FC = 23
local _0xFAC4 = {
noclip = false, fast_walk = false, infinite_jump = false, pass_through = false,is_held = false,use_sliders = false, _0x54E9 = 23, jump_power = 70,
jump_until = -math.huge, _0x2F5A = -math.huge,
}
local _0x85A7: { [BasePart]: boolean } = {}
local _0x6996: { [Humanoid]: _0x3033 } = {}
local _0x1DF1: { [Humanoid]: { [string]: any } } = {}
local _0x344B: { RBXScriptConnection } = {}
local function _0xCA81(): Humanoid?
local _0x8F43 = _0x0FB9.Character
return _0x8F43 and _0x8F43:FindFirstChildOfClass("Humanoid")
endlocal function _0x1584(_0x19C1: Humanoid)
_0xFAC4.jump_until = os.clock() + 0.05if _0x19C1.FloorMaterial ~= Enum.Material.Air and os.clock() - _0xFAC4.jumped_at > 0.2 then
_0xFAC4.jumped_at = os.clock()
_0x19C1:ChangeState(Enum.HumanoidStateType.Jumping)
end
endlocal function _0x57AB()
if not _0xFAC4.noclip and not _0xFAC4.pass_through then
for _0x628C in _0x85A7 do
_0x628C.CanCollide = true
end
table.clear(_0x85A7)
end
end
local function _0x2D8D(enabled: boolean)
_0xFAC4.noclip = enabled
_0x57AB()
end
local function _0x06C9()
if not _0xFAC4.fast_walk and not _0xFAC4.use_sliders then
for _0x19C1, _0xB608 in _0x6996 do
_0x19C1.WalkSpeed = _0xB608
end
table.clear(_0x6996)
end
end
local function _0xB1D2(enabled: boolean)
_0xFAC4.fast_walk = enabled
_0x06C9()
end
function _0xFAC4.set_sliders(enabled: boolean)
_0xFAC4.use_sliders = enabled
_0x06C9()
if not enabled then
for _0x19C1, _0xB6D5 in _0x1DF1 do
_0x19C1.UseJumpPower, _0x19C1.JumpPower = _0xB6D5.UseJumpPower, _0xB6D5.JumpPower
end
table.clear(_0x1DF1)
end
endlocal _0x6F1D = 6
_0xFAC4.fly, _0xFAC4.fly_speed, _0xFAC4.fly_up_until = false, 40, 0
_0xFAC4.fly_height = nil :: _0x3033?
function _0xFAC4.set_fly(enabled: boolean)
_0xFAC4.fly, _0xFAC4.fly_height = enabled, nil
local _0x8F43 = _0x0FB9.Character
local _0x8DC9 = _0x8F43 and _0x8F43:FindFirstChild("HumanoidRootPart") :: any
if not enabled and _0x8DC9 then
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
end
endfunction _0xFAC4.get_fly_velocity(move: Vector3, _0x0DA4: Vector3, _0xD836: Vector3, _0xEF91: _0x3033, delta: _0x3033): Vector3
local _0x8746, _0x30E6 = Vector3.new(_0x0DA4.X, 0, _0x0DA4.Z), Vector3.new(_0xD836.X, 0, _0xD836.Z)
local _0x4BC3 = if _0x8746.Magnitude > 0.01 then move:Dot(_0x8746.Unit) else 0
local _0x18B4 = if _0x30E6.Magnitude > 0.01 then move:Dot(_0x30E6.Unit) else 0
local _0x5C9A = (_0x0DA4 * _0x4BC3 + _0xD836 * _0x18B4) * _0xFAC4.fly_speed
if os.clock() < _0xFAC4.fly_up_until then
_0x5C9A += Vector3.new(0, _0xFAC4.fly_speed * 0.7, 0)
end
if math.abs(_0x5C9A.Y) > 0.5 or not _0xFAC4.fly_height then
_0xFAC4.fly_height = _0xEF91
else
_0x5C9A += Vector3.new(0, ((_0xFAC4.fly_height :: _0x3033) - _0xEF91) * _0x6F1D, 0)
endreturn _0x5C9A + Vector3.new(0, _0x9B43.Gravity * delta / 2, 0)
end
table.insert(_0x344B, _0x160B.JumpRequest:Connect(function()
_0xFAC4.fly_up_until = os.clock() + 0.15
end))
table.insert(_0x344B, _0xEBE5.Stepped:Connect(function(_0x5CD3: _0x3033, delta: _0x3033)
local _0x8F43 = _0x0FB9.Character
local _0x8DC9 = _0x8F43 and _0x8F43:FindFirstChild("HumanoidRootPart") :: any
local _0x19C1 = _0xCA81()
local _0x70AE = _0x9B43.CurrentCamera
if not _0xFAC4.fly or _0xFAC4.is_held or not _0x8DC9 or not _0x19C1 or _0x19C1.Health <= 0 or not _0x70AE or _0x8DC9.Anchored then
return
end
local _0x3844 = _0x70AE.CFrame
_0x8DC9.AssemblyLinearVelocity = _0xFAC4.get_fly_velocity(_0x19C1.MoveDirection, _0x3844.LookVector, _0x3844.RightVector, _0x8DC9.Position.Y, delta or 1 / 60)
end))table.insert(_0x344B, _0xEBE5.Stepped:Connect(function()
local _0x8F43 = _0x0FB9.Character
if (_0xFAC4.noclip or _0xFAC4.pass_through) and _0x8F43 then
for _0x5CD3, _0x628C in _0x8F43:GetDescendants() do
if _0x628C:IsA("BasePart") and _0x628C.CanCollide then
_0x85A7[_0x628C] = true
_0x628C.CanCollide = false
end
end
end
local _0x19C1 = _0xCA81()if _0x19C1 and os.clock() < _0xFAC4.jump_until then
_0x19C1.Jump = true
end
local _0xB608 = if _0xFAC4.use_sliders then _0xFAC4.walk_speed elseif _0xFAC4.fast_walk then _0xF8FC else nil
if _0xFAC4.is_held then
return
end
if _0xB608 and _0x19C1 and _0x19C1.WalkSpeed ~= _0xB608 then
_0x6996[_0x19C1] = _0x6996[_0x19C1] or _0x19C1.WalkSpeed
_0x19C1.WalkSpeed = _0xB608
end
if _0xFAC4.use_sliders and _0x19C1 and (_0x19C1.JumpPower ~= _0xFAC4.jump_power or not _0x19C1.UseJumpPower) then
_0x1DF1[_0x19C1] = _0x1DF1[_0x19C1] or { UseJumpPower = _0x19C1.UseJumpPower, JumpPower = _0x19C1.JumpPower }
_0x19C1.UseJumpPower, _0x19C1.JumpPower = true, _0xFAC4.jump_power
end
end))
table.insert(_0x344B, _0x0FB9.CharacterAdded:Connect(function()
table.clear(_0x85A7)
table.clear(_0x6996)
table.clear(_0x1DF1)
end))
table.insert(_0x344B, _0x160B.JumpRequest:Connect(function()
local _0x19C1 = _0xCA81()
if _0xFAC4.infinite_jump and _0x19C1 and _0x19C1.Health > 0 then
_0x19C1:ChangeState(Enum.HumanoidStateType.Jumping)
end
end))local _0x91BA ="AliTRDAim"local _0xCF98 = 350
local _0xBAFD = 0.4
local _0xC4D4 = 1.5
local _0x1F3E = 30
local _0xE7C4 = 1500
local _0x7AA0 = 12
local _0x416A = {"ball","gun","paint","paintball","dodgeball","blaster","weapon"}
local _0x3BEC = {
dodgebrawl = false,
paintball = false,shots = { dodgebrawl = { _0xB608 = 0, _0xEBD6 = 0 }, paintball = { _0xB608 = 0, _0xEBD6 = 0 } },
_0x7C16 = nil :: Model?,
last_visible = 0,
bound = false,
_0x6823 = nil :: string?,
on_status = function(_0x5CD3: string, _0x5CD3: string) end,
}
local function _0xBA74(_0x59CC: string): string?
local _0x9923 = _0x9B43:FindFirstChild("ChallengePlayers")
local _0xEC84 = _0x9923 and _0x9923:FindFirstChild(_0x59CC)
return _0xEC84 and tostring((_0xEC84 :: any).Value) or nil
endlocal function _0x81CC(): boolean
local _0x1ED2, _0x59CC = _0xA93B()
if not _0x1ED2 or not _0xBA74(_0x0FB9.Name) then
return false
elseif _0x01C7(_0x59CC, {"final","finale","finals"}) then
return true
end
local _0x17F5: Instance? = _0x9B43
for _0x5CD3, _0x17AF in {"Chart","ChartGui","Store","Players", _0x0FB9.Name,"finalist"} do
_0x17F5 = _0x17F5 and _0x17F5:FindFirstChild(_0x17AF)
end
if _0x17F5 and (_0x17F5 :: any).Value == true then
return true
end
local _0x9923 = _0x9B43:FindFirstChild("ChallengePlayers")
return _0x9923 ~= nil and #_0x9923:GetChildren() <= 2
endlocal function _0xB878(): ({ Model }, boolean)
local _0x355D: { Model } = {}
local _0x9923 = _0x9B43:FindFirstChild("ChallengePlayers")
local _0x88CF = _0xBA74(_0x0FB9.Name)
if _0x9923 and _0x88CF then
local _0x67A2 = true
for _0x5CD3, _0xEC84 in _0x9923:GetChildren() do
if tostring((_0xEC84 :: any).Value) ~= _0x88CF then
_0x67A2 = false
end
end
local _0xB60A = _0x9B43:FindFirstChild("NPCs")
for _0x5CD3, _0xEC84 in _0x9923:GetChildren() do
if _0xEC84.Name == _0x0FB9.Name or (not _0x67A2 and tostring((_0xEC84 :: any).Value) == _0x88CF) then
continue
end
local _0xA163 = _0x1B9C:FindFirstChild(_0xEC84.Name)
local _0x8F43 = if _0xA163 then (_0xA163 :: any).Character
else (_0xB60A and _0xB60A:FindFirstChild(_0xEC84.Name)) or _0x9B43:FindFirstChild(_0xEC84.Name)
if _0x8F43 then
table.insert(_0x355D, _0x8F43)
end
end
return _0x355D, true
end
for _0x5CD3, _0xA163 in _0x1B9C:GetPlayers() do
local _0xEE84 = _0xA163.Team ~= nil and _0xA163.Team == _0x0FB9.Team
if _0xA163 ~= _0x0FB9 and _0xA163.Character and not _0xEE84 then
table.insert(_0x355D, _0xA163.Character)
end
end
return _0x355D, false
end
local function _0xDF59(_0x8F43: Instance?): BasePart?
local _0x19C1 = _0x8F43 and _0x8F43:FindFirstChildOfClass("Humanoid")
local _0x8DC9 = _0x8F43 and _0x8F43:FindFirstChild("HumanoidRootPart")
if _0x8F43 and _0x8F43.Parent and _0x19C1 and _0x19C1.Health > 0 and _0x8DC9 then
return _0x8DC9
end
return nil
endlocal function _0xD659(_0x05AD: Vector3, _0x628C: BasePart): boolean
local _0xE3FB: { Instance } = { _0x0FB9.Character :: any }
local _0x4779 = RaycastParams.new()
_0x4779.FilterType = Enum.RaycastFilterType.Exclude
for _0x5CD3 = 1, 6 do
_0x4779.FilterDescendantsInstances = _0xE3FB
local _0x9D87 = _0x9B43:Raycast(_0x05AD, _0x628C.Position - _0x05AD, _0x4779)
if not _0x9D87 or _0x9D87.Instance:IsDescendantOf(_0x628C.Parent :: Instance) then
return true
end
if _0x9D87.Instance.Transparency < 1 then
return false
end
table.insert(_0xE3FB, _0x9D87.Instance)
end
return false
end
local function _0xCCE4(_0x8F43: Model): boolean
for _0x5CD3, _0xB912 in _0x8F43:GetChildren() do
if _0xB912:IsA("Tool") then
return true
end
if not _0xB912:IsA("Accessory") and not _0xB912:IsA("LuaSourceContainer") and _0x01C7(_0xB912.Name, _0x416A) then
return true
end
end
return false
endlocal function _0x6729(): string?
local _0x5CD3, _0x816E = _0xA93B()
local _0xA218 = _0x816E:lower()
if _0x3BEC.paintball and _0x3BEC.dodgebrawl then
return if _0xA218:find("dodge", 1, true) then"dodgebrawl"else"paintball"end
return if _0x3BEC.paintball then"paintball"elseif _0x3BEC.dodgebrawl then"dodgebrawl"else nil
end
local function _0x7F7C(_0x0909: Vector3): BasePart?
local _0x355D = _0xB878()
local _0x9E9D = _0xDF59(_0x3BEC.target)
if _0x9E9D and table.find(_0x355D, _0x3BEC.target) and (_0x9E9D.Position - _0x0909).Magnitude <= _0xCF98 then
if _0xD659(_0x0909, _0x9E9D) then
_0x3BEC.last_visible = os.clock()
return _0x9E9D
elseif os.clock() - _0x3BEC.last_visible < _0xBAFD then
return _0x9E9D
end
end
_0x3BEC.target = nil
local _0xF092: { { _0x628C: BasePart, _0x9516: _0x3033 } } = {}
for _0x5CD3, enemy in _0x355D do
local _0x628C = _0xDF59(enemy)
local _0x9516 = _0x628C and (_0x628C.Position - _0x0909).Magnitude or math.huge
if _0x628C and _0x9516 <= _0xCF98 then
table.insert(_0xF092, { _0x628C = _0x628C, _0x9516 = _0x9516 })
end
end
table.sort(_0xF092, function(_0x4EE4, _0x0D63)
return _0x4EE4.distance < _0x0D63.distance
end)
for _0x5CD3, _0xD32D in _0xF092 do
if _0xD659(_0x0909, _0xD32D.part) then
_0x3BEC.target = _0xD32D.part.Parent :: any
_0x3BEC.last_visible = os.clock()
return _0xD32D.part
end
end
return nil
endlocal function _0x2FAE(_0x0909: Vector3, _0x87F1: Vector3, _0x5C9A: Vector3, _0x7BDA: { _0xB608: _0x3033, _0xEBD6: _0x3033 }): Vector3
if _0x7BDA.speed <= 0 then
return _0x87F1
end
local _0x50B9 = Vector3.new(_0x5C9A.X, 0, _0x5C9A.Z)
local _0x4CB4 = _0x87F1
for _0x5CD3 = 1, 4 do
local _0x862D = math.min((_0x4CB4 - _0x0909).Magnitude / _0x7BDA.speed, _0xC4D4)
_0x4CB4 = _0x87F1 + _0x50B9 * _0x862D + Vector3.new(0, 0.5 * _0x7BDA.drop * _0x862D * _0x862D, 0)
end
return _0x4CB4
end
local function _0x8510(_0x628C: BasePart)
local _0x6823 = _0x3BEC.mode
local _0x5CD3, _0x8DC9 = _0xA834()
if not _0x6823 or not _0x8DC9 or _0x628C.Anchored or (_0x628C.Position - _0x8DC9.Position).Magnitude > _0x7AA0 then
return
end
local _0xF679, _0xC643 = { _0x628C.Position }, { os.clock() }
for _0x5CD3 = 1, 2 do
task.wait(0.08)
if not _0x628C.Parent or _0x5C97(_0x628C) then
return
end
table.insert(_0xF679, _0x628C.Position)
table.insert(_0xC643, os.clock())
end
local _0x173D, _0xC7F4 = _0xC643[2] - _0xC643[1], _0xC643[3] - _0xC643[2]
local _0x2B06 = (_0xF679[2] - _0xF679[1]) / _0x173D
local _0xB646 = (_0xF679[3] - _0xF679[2]) / _0xC7F4
if _0x2B06.Magnitude < _0x1F3E or _0x2B06.Magnitude > _0xE7C4 or _0xB646.Magnitude < _0x2B06.Magnitude * 0.6 then
return
end
local _0x7BDA = _0x3BEC.shots[_0x6823]
_0x7BDA.speed = _0x2B06.Magnitude
_0x7BDA.drop = math.clamp((_0x2B06.Y - _0xB646.Y) / ((_0x173D + _0xC7F4) / 2), 0, _0x9B43.Gravity)
end
local function _0xA65D()
local _0x6823 = _0x6729()
_0x3BEC.mode = _0x6823
local _0x8F43, _0x8DC9 = _0xA834()
local _0x70AE = _0x9B43.CurrentCamera
if not _0x6823 or not _0x8F43 or not _0x8DC9 or not _0x70AE then
_0x3BEC.on_status("Waiting","You are not in play right now")
return
end
local _0x5CD3, _0x816E = _0xA93B()
local _0x504A = _0x6823 =="paintball"and _0xBA74(_0x0FB9.Name) ~= nil
and _0x816E:lower():find("paint", 1, true) ~= nil
if not _0x504A and not _0xCCE4(_0x8F43) then
_0x3BEC.on_status(
if _0x6823 =="dodgebrawl"then"Waiting for a ball"else"Waiting for a paintball gun","Challenge: ".. (if _0x816E ~=""then _0x816E else"none")
)
return
end
local _0x628C = _0x7F7C(_0x8DC9.Position)
if not _0x628C then
_0x3BEC.on_status("No target in sight","Aims at the nearest enemy you can see")
return
end
local _0x7BDA = _0x3BEC.shots[_0x6823]
local _0x4CB4 = _0x2FAE(_0x8DC9.Position, _0x628C.Position, _0x628C.AssemblyLinearVelocity, _0x7BDA)_0x70AE.CFrame = CFrame.lookAt(_0x70AE.CFrame.Position, _0x4CB4)
local _0x7C20 = if _0x7BDA.speed > 0 then string.format("Shot speed: %d", _0x7BDA.speed) else"Shoot once so it can learn the shot speed"_0x3BEC.on_status("Locked on", _0x7C20)
end
local function _0x4BFC(_0x6823: string, enabled: boolean)
(_0x3BEC :: any)[_0x6823] = enabled
local _0x78F6 = _0x3BEC.dodgebrawl or _0x3BEC.paintball
if _0x78F6 and not _0x3BEC.bound then
_0x3BEC.bound = true_0xEBE5:BindToRenderStep(_0x91BA, Enum.RenderPriority.Camera.Value + 1, function()
local _0xEB22, _0x693B = pcall(_0xA65D)
if not _0xEB22 then
_0x3BEC.on_status("Aimbot error", tostring(_0x693B))
end
end)
elseif not _0x78F6 and _0x3BEC.bound then
_0x3BEC.bound = false
_0xEBE5:UnbindFromRenderStep(_0x91BA)
_0x3BEC.target, _0x3BEC.mode = nil, nil
_0x3BEC.on_status("Off","Turn one on when the challenge starts")
end
end
table.insert(_0x344B, _0x9B43.DescendantAdded:Connect(function(_0xD786)
if _0x3BEC.mode and _0xD786:IsA("BasePart") then
task.spawn(_0x8510, _0xD786)
end
end))local _0xA0B2 = {
enabled = false, hitbox = false, _0x7CEA = 10, _0xC1F1 = 0,
on_status = function(_0x5CD3: string, _0x5CD3: string) end,
}
do
local _0x5767 = {"sword","blade","katana","saber","sabre","rapier","knife","dagger","machete","scythe","spear","trident","axe","hammer","mallet","mace","club","bat","stick","staff","pole","paddle","pan","crowbar","wrench","whip","glove","slap","punch","fist","melee","weapon","foil","lance",
}
local _0xE729 = {"slash","swing","lunge","stab"}local _0x6225 = {"statue","bag","ball","gun","paint","paintball","blaster","camera","phone"}
local _0x6E68 = 0.15
local _0x321D = 2.5
local _0xD417 = 4
local _0x8A08 = 8
local _0x2205 = 0.2
local _0x5F1F = Color3.fromRGB(255, 60, 60)
local _0x3600 = 0.75
type Look = { _0x6A33: Vector3, transparency: _0x3033, _0x5582: Color3, can_collide: boolean, massless: boolean }
local function _0x5AB9(_0x9271: Instance): _0x3033
if not _0x9271:IsA("Tool") or _0x01C7(_0x9271.Name, _0x6225) then
return 0
elseif _0x522B(_0x9271.Name,"sword") or _0x9271.Name:lower():find("sword", 1, true) then
return 3
elseif _0x01C7(_0x9271.Name, _0x5767) then
return 2
endfor _0x5CD3, _0xD786 in _0x9271:GetDescendants() do
if _0x01C7(_0xD786.Name, _0xE729) then
return 1
end
end
return 0
end
function _0xA0B2.find_weapon(_0x8F43: Model): Tool?
local _0x5FCC: Tool?, _0xD127 = nil, 0for _0x5CD3, container in { _0x8F43 :: Instance, _0x0FB9:FindFirstChildOfClass("Backpack") } do
for _0x5CD3, _0x9271 in container:GetChildren() do
local _0x4A85 = _0x5AB9(_0x9271)
if _0x4A85 > _0xD127 then
_0x5FCC, _0xD127 = _0x9271 :: any, _0x4A85
end
end
end
return _0x5FCC
endfunction _0xA0B2.find_tool(_0x8F43: Model): Tool?
local _0x443E = _0xA0B2.find_weapon(_0x8F43)
if _0x443E then
return _0x443E
end
for _0x5CD3, container in { _0x8F43 :: Instance, _0x0FB9:FindFirstChildOfClass("Backpack") } do
for _0x5CD3, _0x9271 in container:GetChildren() do
if _0x9271:IsA("Tool") and not _0x01C7(_0x9271.Name, _0x6225) then
return _0x9271 :: any
end
end
end
return nil
end
local _0xCFBB: { [Model]: _0x3033 } = {}local function _0x2064(_0x0909: Vector3): (Model?, BasePart?)
local _0x5FCC: Model?, best_root: BasePart?, _0x14C3 = nil, nil, math.huge
local _0xB580 = _0x9B43.FallenPartsDestroyHeight + 40
for _0x5CD3, enemy in _0xB878() do
local _0x8DC9 = _0xDF59(enemy)
if _0x8DC9 and _0x8DC9.Position.Y > _0xB580 and not enemy:FindFirstChildOfClass("ForceField")
and os.clock() >= (_0xCFBB[enemy] or 0) then
local _0x9516 = (_0x8DC9.Position - _0x0909).Magnitude
if _0x9516 < _0x14C3 then
_0x5FCC, best_root, _0x14C3 = enemy, _0x8DC9, _0x9516
end
end
end
return _0x5FCC, best_root
endlocal function _0x38B1(_0x015C: Model, _0x22A8: () -> boolean)
local _0x6DEB = _0x015C:FindFirstChildOfClass("Humanoid") :: Humanoid
local _0xCB29, _0xBFA9 = _0x6DEB.Health, os.clock()
local _0x0D56 = 0
while _0x22A8() do
local _0x8F43, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
local _0xE3FE = _0xDF59(_0x015C)
if not _0x8F43 or not _0x8DC9 or not _0x19C1 or not _0xE3FE or _0x015C:FindFirstChildOfClass("ForceField") then
return
end
local _0x443E = _0xA0B2.find_weapon(_0x8F43)
if not _0x443E then
return
end
if _0x443E.Parent ~= _0x8F43 then
_0x19C1:EquipTool(_0x443E)
endlocal _0x8475 = _0xE3FE.CFrame.LookVector * -_0x321D
local _0x0D45 = _0xE3FE.Position + Vector3.new(_0x8475.X, 0, _0x8475.Z)
local _0xCAB9 = Vector3.new(_0xE3FE.Position.X, _0x0D45.Y, _0xE3FE.Position.Z)
if (_0xCAB9 - _0x0D45).Magnitude < 0.5 then
_0x0D45 = _0xE3FE.Position + Vector3.new(0, 0, _0x321D)
_0xCAB9 = _0xE3FE.Position
end
_0x8DC9.CFrame = CFrame.lookAt(_0x0D45, _0xCAB9)
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
if os.clock() >= _0x0D56 then
_0x0D56 = os.clock() + _0x6E68
_0x443E:Activate()
local _0x7AA8 = _0x443E:FindFirstChild("Handle")
if _0x7AA8 and firetouchinterest then
pcall(firetouchinterest, _0x7AA8, _0xE3FE, 0)
pcall(firetouchinterest, _0x7AA8, _0xE3FE, 1)
end
end
if _0x6DEB.Health < _0xCB29 then
_0xCB29, _0xBFA9 = _0x6DEB.Health, os.clock()
elseif os.clock() - _0xBFA9 > _0xD417 then
_0xCFBB[_0x015C] = os.clock() + _0x8A08
return
end
_0xA0B2.on_status("Fighting", _0x443E.Name ..", their health: ".. math.ceil(_0x6DEB.Health))
task.wait()
end
end
function _0xA0B2.set(enabled: boolean)
_0xA0B2.enabled = enabled
_0xA0B2.run_id += 1
if not enabled then
_0xA0B2.on_status("Off","Turn it on when the sword fight starts")
return
end
table.clear(_0xCFBB)
local _0xC1F1 = _0xA0B2.run_id
local function _0x22A8(): boolean
return _0xA0B2.enabled and _0xA0B2.run_id == _0xC1F1 and _0xBA74(_0x0FB9.Name) ~= nil
end
task.spawn(function()
while _0xA0B2.enabled and _0xA0B2.run_id == _0xC1F1 do
local _0x8F43, _0x8DC9 = _0xA834()
if not _0x22A8() or not _0x8F43 or not _0x8DC9 then
_0xA0B2.on_status("Waiting","Starts when you are in the challenge")
elseif not _0xA0B2.find_weapon(_0x8F43) then
_0xA0B2.on_status("No sword found","Checks your inventory until you get one")
elseif not _0xCCC2 then
local _0x015C = _0x2064(_0x8DC9.Position)
if _0x015C then
local _0xEB22, _0x693B = pcall(_0x38B1, _0x015C, _0x22A8)
if not _0xEB22 then
_0xA0B2.on_status("Something went wrong", tostring(_0x693B))
task.wait(1)
end
else
_0xA0B2.on_status("Nobody to fight","Everyone is down or cannot be hurt right now")
end
end
task.wait(0.1)
end
end)
endlocal _0x4BDB: { [BasePart]: Look } = {}
local _0x6F9E = 0
local function _0x6C95(_0x628C: BasePart)
local _0x0DA4 = _0x4BDB[_0x628C]
_0x4BDB[_0x628C] = nil
if _0x0DA4 and _0x628C.Parent then
_0x628C.Size, _0x628C.Transparency, _0x628C.Color = _0x0DA4.size, _0x0DA4.transparency, _0x0DA4.color
_0x628C.CanCollide, _0x628C.Massless = _0x0DA4.can_collide, _0x0DA4.massless
end
end
local function _0xDB3F()
local _0x78F6: { [BasePart]: boolean } = {}
if _0xBA74(_0x0FB9.Name) then
for _0x5CD3, enemy in _0xB878() do
local _0x8DC9 = _0xDF59(enemy)
if _0x8DC9 then
_0x78F6[_0x8DC9] = true
end
end
end
for _0x628C in table.clone(_0x4BDB) do
if not _0x78F6[_0x628C] then
_0x6C95(_0x628C)
end
end
for _0x628C in _0x78F6 do
if not _0x4BDB[_0x628C] then
_0x4BDB[_0x628C] = {
_0x6A33 = _0x628C.Size, transparency = _0x628C.Transparency, _0x5582 = _0x628C.Color,
can_collide = _0x628C.CanCollide, massless = _0x628C.Massless,
}
endlocal _0x6A33 = _0x4BDB[_0x628C].size
_0x628C.Size = Vector3.new(math.max(_0x6A33.X, _0xA0B2.range), math.max(_0x6A33.Y, _0xA0B2.range), math.max(_0x6A33.Z, _0xA0B2.range))
_0x628C.Transparency, _0x628C.Color = _0x3600, _0x5F1F
_0x628C.CanCollide, _0x628C.Massless = false, true
end
end
function _0xA0B2.set_hitbox(enabled: boolean)
_0xA0B2.hitbox = enabled
_0x6F9E += 1
if not enabled then
for _0x628C in table.clone(_0x4BDB) do
_0x6C95(_0x628C)
end
return
end
local _0xC1F1 = _0x6F9E
task.spawn(function()
while _0xA0B2.hitbox and _0x6F9E == _0xC1F1 do
pcall(_0xDB3F)
task.wait(_0x2205)
end
end)
end
endlocal _0x61DF = {
enabled = false, _0xC1F1 = 0, walk_on_water = false, water_id = 0,
on_status = function(_0x5CD3: string, _0x5CD3: string) end,
}
dolocal _0xE8D4 ="ElimTouch"local _0x2600 = 1.3
local _0x11F7 = 20
local _0x8CB5 = 12
local _0x321D = 3
local _0x3997 = 7
local _0x6E68 = 0.15
local _0xEB3E = 12
local _0x8A08 = 6
local _0xB543 = 0.6
type Water = { _0xB4B8: BasePart, _0x9AD1: boolean, _0x245D: _0x3033 }
local _0x6604: { [BasePart]: Water } = {}
local function _0xDB63(_0xC95A: Vector3): Vector3
return Vector3.new(_0xC95A.X, 0, _0xC95A.Z)
endlocal function _0xDFDC(_0x628C: BasePart): Vector3
local _0x3844, _0x6A33 = _0x628C.CFrame, _0x628C.Size
local _0xD836, _0xFDB1, _0x0DA4 = _0x3844.RightVector, _0x3844.UpVector, _0x3844.LookVector
return Vector3.new(
math.abs(_0xD836.X) * _0x6A33.X + math.abs(_0xFDB1.X) * _0x6A33.Y + math.abs(_0x0DA4.X) * _0x6A33.Z,
math.abs(_0xD836.Y) * _0x6A33.X + math.abs(_0xFDB1.Y) * _0x6A33.Y + math.abs(_0x0DA4.Y) * _0x6A33.Z,
math.abs(_0xD836.Z) * _0x6A33.X + math.abs(_0xFDB1.Z) * _0x6A33.Y + math.abs(_0x0DA4.Z) * _0x6A33.Z
)
end
local function _0xAF94(_0x628C: BasePart)
local _0x1662 = _0x6604[_0x628C]
_0x6604[_0x628C] = nil
if _0x1662 then
_0x1662.floor:Destroy()
if _0x628C.Parent then
_0x628C.CanTouch = _0x1662.can_touch
end
end
endlocal function _0x1457()
local _0x1ED2 = _0xA93B()
for _0x628C in table.clone(_0x6604) do
if not _0x1ED2 or not _0x628C:IsDescendantOf(_0x1ED2) then
_0xAF94(_0x628C)
end
end
for _0x5CD3, _0x628C in if _0x1ED2 then _0x1ED2:GetDescendants() else {} do
if not _0x628C:IsA("BasePart") or _0x628C.Name ~= _0xE8D4 or _0x6604[_0x628C] then
continue
end
local _0x93BF = _0xDFDC(_0x628C)
if _0x93BF.Y > _0x8CB5 or math.min(_0x93BF.X, _0x93BF.Z) < _0x11F7 then
continue
end
local _0x245D = _0x628C.Position.Y + _0x93BF.Y / 2 + _0x2600
local _0xB4B8 = Instance.new("Part")
_0xB4B8.Name, _0xB4B8.Anchored, _0xB4B8.CanCollide, _0xB4B8.CanTouch, _0xB4B8.CanQuery ="AliTRDFloor", true, true, false, false
_0xB4B8.Size = Vector3.new(_0x93BF.X, 1, _0x93BF.Z)
_0xB4B8.CFrame = CFrame.new(_0x628C.Position.X, _0x245D - 0.5, _0x628C.Position.Z)
_0xB4B8.Transparency, _0xB4B8.Color = 0.8, Color3.fromRGB(120, 200, 255)
_0xB4B8.Parent = _0x9B43
_0x6604[_0x628C] = { _0xB4B8 = _0xB4B8, _0x9AD1 = _0x628C.CanTouch, _0x245D = _0x245D }
_0x628C.CanTouch = false
end
end
local function _0x5072(): _0x3033?
local _0x5FCC: _0x3033? = nil
for _0x5CD3, _0x1662 in _0x6604 do
_0x5FCC = if _0x5FCC then math.max(_0x5FCC, _0x1662.top) else _0x1662.top
end
return _0x5FCC
end
local function _0x5F34(): boolean
return _0x61DF.enabled or _0x61DF.walk_on_water
end
local function _0x912A()
_0x61DF.water_id += 1
local _0xC1F1 = _0x61DF.water_id
task.spawn(function()
while _0x5F34() and _0x61DF.water_id == _0xC1F1 do
pcall(_0x1457)local _0x5CD3, _0x8DC9 = _0xA834()
local _0xEF91 = _0x5072()
if _0x8DC9 and _0xEF91 and _0xBA74(_0x0FB9.Name) and _0x8DC9.Position.Y < _0xEF91 and _0x8DC9.Position.Y > _0xEF91 - 30 then
_0x8DC9.CFrame = _0x8DC9.CFrame + Vector3.new(0, _0xEF91 + 3.2 - _0x8DC9.Position.Y, 0)
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
end
task.wait(0.1)
end
if _0x61DF.water_id == _0xC1F1 then
for _0x628C in table.clone(_0x6604) do
_0xAF94(_0x628C)
end
end
end)
end
function _0x61DF.set_water(enabled: boolean)
_0x61DF.walk_on_water = enabled
_0x912A()
end
local _0xCFBB: { [Model]: _0x3033 } = {}
local function _0x2064(_0x0909: Vector3): (Model?, BasePart?)
local _0x5FCC: Model?, best_root: BasePart?, _0x14C3 = nil, nil, math.huge
local _0xEF91 = _0x5072()
for _0x5CD3, enemy in _0xB878() do
local _0x8DC9 = _0xDF59(enemy)
if _0x8DC9 and not enemy:FindFirstChildOfClass("ForceField") and os.clock() >= (_0xCFBB[enemy] or 0)
and (not _0xEF91 or _0x8DC9.Position.Y > _0xEF91 - 1) then
local _0x9516 = (_0x8DC9.Position - _0x0909).Magnitude
if _0x9516 < _0x14C3 then
_0x5FCC, best_root, _0x14C3 = enemy, _0x8DC9, _0x9516
end
end
end
return _0x5FCC, best_root
endlocal function _0x38B1(_0x015C: Model, _0x22A8: () -> boolean)
local _0x3EFE, _0x0D56 = os.clock(), 0
local _0x0515, _0xFEAF = Vector3.zero, os.clock()
while _0x22A8() do
local _0x8F43, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
local _0xE3FE = _0xDF59(_0x015C)
local _0xEF91 = _0x5072()
if not _0x8F43 or not _0x8DC9 or not _0x19C1 or not _0xE3FE or (_0xEF91 and _0xE3FE.Position.Y < _0xEF91 - 1)
or not _0x9B43:FindFirstChild("ChallengePlayers") or _0x015C:FindFirstChildOfClass("ForceField") then
return
end
local _0x3E8D = _0xDB63(_0xE3FE.Position - _0x8DC9.Position)
local _0x9516 = _0x3E8D.Magnitude
local _0x9271 = _0xA0B2.find_tool(_0x8F43)
if _0x9271 and _0x9271.Parent ~= _0x8F43 then
_0x19C1:EquipTool(_0x9271)
end
if _0x9516 > _0x3997 then
_0x3EFE = if (_0x8DC9.Position - _0x0515).Magnitude > 1 then math.max(_0x3EFE, os.clock() - _0xEB3E / 2) else _0x3EFE
end
if not _0x9271 then_0x19C1:MoveTo(_0xE3FE.Position + (if _0x9516 > 0.1 then _0x3E8D.Unit * 4 else Vector3.zero))
elseif _0x9516 > _0x321D + 0.5 then
_0x19C1:MoveTo(_0xE3FE.Position - _0x3E8D.Unit * _0x321D)
else
_0x19C1:MoveTo(_0x8DC9.Position)
end
if (_0x8DC9.Position - _0x0515).Magnitude > 0.6 then
_0x0515, _0xFEAF = _0x8DC9.Position, os.clock()
elseif _0x9516 > _0x3997 and os.clock() - _0xFEAF > _0xB543 then
_0x19C1.Jump = true
_0xFEAF = os.clock()
end
if _0x9271 and _0x9516 < _0x3997 then
if _0x9516 > 0.3 then
_0x8DC9.CFrame = CFrame.lookAt(_0x8DC9.Position, _0x8DC9.Position + _0x3E8D)
end
if os.clock() >= _0x0D56 then
_0x0D56 = os.clock() + _0x6E68
_0x9271:Activate()
local _0x7AA8 = _0x9271:FindFirstChild("Handle")
if _0x7AA8 and firetouchinterest then
pcall(firetouchinterest, _0x7AA8, _0xE3FE, 0)
pcall(firetouchinterest, _0x7AA8, _0xE3FE, 1)
end
end
end
if os.clock() - _0x3EFE > _0xEB3E then
_0xCFBB[_0x015C] = os.clock() + _0x8A08
return
end
_0x61DF.on_status(if _0x9516 < _0x3997 then"Fighting"else"Going to the next one",
_0x015C.Name .. (if _0x9271 then", with ".. _0x9271.Name else", no pole found so it pushes them"))
task.wait()
end
end
function _0x61DF.set(enabled: boolean)
_0x61DF.enabled = enabled
_0x61DF.run_id += 1
_0x912A()
if not enabled then
_0x61DF.on_status("Off","Turn it on when the challenge starts")
return
end
table.clear(_0xCFBB)
local _0xC1F1 = _0x61DF.run_id
local function _0x22A8(): boolean
return _0x61DF.enabled and _0x61DF.run_id == _0xC1F1 and _0xBA74(_0x0FB9.Name) ~= nil
end
task.spawn(function()
while _0x61DF.enabled and _0x61DF.run_id == _0xC1F1 do
local _0x5CD3, _0x8DC9 = _0xA834()
if not _0x22A8() or not _0x8DC9 then
_0x61DF.on_status("Waiting","Starts when you are in the challenge")
else
local _0x015C = _0x2064(_0x8DC9.Position)
if _0x015C then
local _0xEB22, _0x693B = pcall(_0x38B1, _0x015C, _0x22A8)
if not _0xEB22 then
_0x61DF.on_status("Something went wrong", tostring(_0x693B))
task.wait(1)
end
else
_0x61DF.on_status("Nobody to fight","Everyone is in the water")
end
end
task.wait(0.1)
end
end)
end
endlocal _0x0D7F = 3.5
local _0x729B = 6
local _0xAB54 = 4
local _0xBA69 = 25
local _0xFA16 = 1.5
local _0x7307 = 4
local _0xE6C3 = 1.2
local _0x9091 = 12local _0x9D67 = {
R6 = { 182435998, 182436842, 182436935 },
R15 = { 507771019, 507776043, 507777268 },
}
local _0x027F = {
_0x6823 = nil :: string?,
spin = false,
_0x7C16 = nil :: Player?,
_0xAE91 = 0,
_0x63F6 = 0,
sat_down = false,
on_status = function(_0x5CD3: string, _0x5CD3: string) end,
}
local function _0xB2B6(_0xA163: Player): string
local _0x341B = _0x9B43:FindFirstChild("Chart")
local _0x7BD7 = _0x341B and _0x341B:FindFirstChild("ChartGui")
local _0xF6E3 = _0x7BD7 and _0x7BD7:FindFirstChild("Store")
local _0xF624 = _0xF6E3 and _0xF6E3:FindFirstChild("Players")
local _0xEC84 = _0xF624 and _0xF624:FindFirstChild(_0xA163.Name)
local _0xAE25 = _0xEC84 and _0xEC84:FindFirstChild("char")
return _0xAE25 and _0xDCE9((_0xAE25 :: any).Value) or _0xA163.DisplayName
end
local function _0xA959(): ({ string }, { [string]: Player })
local _0x441C: { string } = {}
local _0x950C: { [string]: Player } = {}
for _0x5CD3, _0xA163 in _0x1B9C:GetPlayers() do
if _0xA163 ~= _0x0FB9 then
local _0x8325 = _0xB2B6(_0xA163)
local _0xCC99, _0xD550 = _0x8325, 1
while _0x950C[_0xCC99] do
_0xD550 += 1
_0xCC99 = _0x8325 .." ".. _0xD550
end
_0x950C[_0xCC99] = _0xA163
table.insert(_0x441C, _0xCC99)
end
end
table.sort(_0x441C)
return _0x441C, _0x950C
end
local function _0xA691(): BasePart?
local _0xA163 = _0x027F.target
return if _0xA163 and _0xA163.Parent then _0xDF59(_0xA163.Character) else nil
end
local function _0xABF3()
if _0x027F.sat_down then
_0x027F.sat_down = false
local _0x19C1 = _0xCA81()
if _0x19C1 then
_0x19C1.Sit = false
end
end
end
local function _0xBEEA(delta: _0x3033)
if _0xCCC2 or (not _0x027F.mode and not _0x027F.spin) then
return
end
local _0x8F43, _0x8DC9 = _0xA834()
if not _0x8F43 or not _0x8DC9 then
return
end
if _0x027F.mode then
local _0x7C16 = _0xA691()
if not _0x7C16 then
_0xABF3()
_0x027F.on_status("Waiting", if _0x027F.target then"That player is not in play right now"else"Pick a player first")
return
end
local _0x0EB9: CFrame
if _0x027F.mode =="orbit"then
_0x027F.angle = (_0x027F.angle + _0xAB54 * delta) % (2 * math.pi)
local _0x3E8D = Vector3.new(math.cos(_0x027F.angle), 0, math.sin(_0x027F.angle)) * _0x729B
_0x0EB9 = CFrame.lookAt(_0x7C16.Position + _0x3E8D, _0x7C16.Position)
elseif _0x027F.mode =="head_sit"then
local _0x1F0E = (_0x7C16.Parent :: Instance):FindFirstChild("Head") :: BasePart?
local _0x19C1 = _0xCA81()
if _0x19C1 and not _0x19C1.Sit then
_0x19C1.Sit = true
_0x027F.sat_down = true
end
_0x0EB9 = _0x7C16.CFrame.Rotation + (_0x1F0E or _0x7C16).Position + Vector3.new(0, _0xFA16, 0)
else
_0x0EB9 = _0x7C16.CFrame * CFrame.new(0, 0, _0x0D7F)
end
_0x8DC9.CFrame = if _0x027F.spin then _0x0EB9 * CFrame.Angles(0, os.clock() * _0xBA69, 0) else _0x0EB9
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
_0x027F.on_status("Trolling", _0xB2B6(_0x027F.target :: Player))
else
_0x8DC9.CFrame *= CFrame.Angles(0, _0xBA69 * delta, 0)
end
end
local function _0x0EF9(_0x6823: string, enabled: boolean)
if enabled then
_0x027F.mode = _0x6823
elseif _0x027F.mode == _0x6823 then
_0x027F.mode = nil
else
return
end
_0xABF3()_0xFAC4.pass_through = _0x027F.mode ~= nil
if not _0x027F.mode then
_0x57AB()
_0x027F.on_status("Off","Pick a player, then turn something on")
end
end
local function _0xFAFB(): (boolean, string)
local _0x8F43, _0x8DC9 = _0xA834()
local _0x7C16 = _0xA691()
if not _0x8F43 or not _0x8DC9 then
return false,"Wait until you respawn"end
if not _0x7C16 then
return false, if _0x027F.target then"That player is not in play right now"else"Pick a player first"end
local _0x58BB = _0x8F43:GetPivot()
local _0x3EFE = os.clock()
while os.clock() - _0x3EFE < _0xE6C3 do
if _0x8DC9.Parent and _0x7C16.Parent then
local _0x4FA6 = _0x7C16.CFrame * CFrame.new(0, 0, -_0x7307)
_0x8DC9.CFrame = CFrame.lookAt(_0x4FA6.Position, _0x7C16.Position)
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
end
task.wait()
end
if _0x0FB9.Character == _0x8F43 and _0x8DC9.Parent then
_0x8F43:PivotTo(_0x58BB)
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
end
return true,"Popped up in front of ".. _0xB2B6(_0x027F.target :: Player)
end
local function _0xED4E(_0x8F43: Model, _0x19C1: Humanoid): Animation
local _0xCE49 = _0x8F43:FindFirstChild("Animate")
local _0x5009 = {}
for _0x5CD3, _0x59CC in {"dance","dance2","dance3"} do
local _0x9FA9 = _0xCE49 and _0xCE49:FindFirstChild(_0x59CC)
for _0x5CD3, _0xB912 in if _0x9FA9 then _0x9FA9:GetChildren() else {} do
if _0xB912:IsA("Animation") then
table.insert(_0x5009, _0xB912)
end
end
end
if #_0x5009 > 0 then
return _0x5009[math.random(#_0x5009)]
end
local _0x35D4 = if _0x19C1.RigType == Enum.HumanoidRigType.R15 then _0x9D67.R15 else _0x9D67.R6
local _0xCCA5 = Instance.new("Animation")
_0xCCA5.AnimationId ="rbxassetid://".. _0x35D4[math.random(#_0x35D4)]
return _0xCCA5
endlocal function _0x0038(): boolean
local _0x8F43 = _0xA834()
local _0x19C1 = _0xCA81()
if not _0x8F43 or not _0x19C1 then
return false
end
local _0x1CF9 = _0x19C1:FindFirstChildOfClass("Animator") or _0x19C1
local _0x07BD = (_0x1CF9 :: any):LoadAnimation(_0xED4E(_0x8F43, _0x19C1))
_0x07BD.Priority = Enum.AnimationPriority.Action
_0x07BD.Looped = true
_0x07BD:Play()
_0x027F.dance_id += 1
local _0x63F6 = _0x027F.dance_id
task.spawn(function()
local _0x3EFE = os.clock()
while _0x027F.dance_id == _0x63F6 and os.clock() - _0x3EFE < _0x9091
and _0x19C1.Health > 0 and (os.clock() - _0x3EFE < 0.5 or _0x19C1.MoveDirection.Magnitude < 0.1) do
task.wait(0.1)
end
_0x07BD:Stop()
end)
return true
end
local function _0xB2AE(): (string, string)
local _0x0196, _0x693B, _0x7C20 = _0x8D84({ _0xCC99 ="Obby Finish", obby = true })
if _0x0196 then
task.wait(0.3)
end
if not _0x0038() then
return"Victory Dance failed","Wait until you respawn"end
return if _0x0196 then"Victory Dance"else"Dancing right here", if _0x0196 then"Walk to stop"else _0x693B ..". ".. _0x7C20
end
table.insert(_0x344B, _0xEBE5.Heartbeat:Connect(function(delta: _0x3033)
local _0xEB22, _0x693B = pcall(_0xBEEA, delta)
if not _0xEB22 then
_0x027F.mode, _0x027F.spin, _0xFAC4.pass_through = nil, false, false
_0x57AB()
_0x027F.on_status("Troll stopped", tostring(_0x693B))
end
end));(function()dolocal _0x642B = 2
local _0xFDDE = 4.5
local _0xF7A2 = 60000
local _0x206D = 0.01local _0x237E = {
{ _0x5D08 = 1.5, _0x6EC0 = 0.8, _0xEF91 = 0.9 },
{ _0x5D08 = 1.5, _0x6EC0 = 0.97, _0xEF91 = 0.98 },
{ _0x5D08 = 1, _0x6EC0 = 1.05, _0xEF91 = 0.98 },
}
local _0xF3E0 = 24
local _0x85B7 = 0.3
local _0xE56D = 1.2
local _0x6600 = 0.85local _0x8508 = 4
local _0xBFAA: { Vector3 } = {}
for _0x5CD3, _0xEF91 in { 0.25, 2.5, 4.5 } do
for _0x5CD3, _0x18B4 in { Vector3.zero, Vector3.new(0.9, 0, 0), Vector3.new(-0.9, 0, 0), Vector3.new(0, 0, 0.9), Vector3.new(0, 0, -0.9) } do
table.insert(_0xBFAA, _0x18B4 + Vector3.new(0, _0xEF91, 0))
end
end
local _0x4EA9 = 10
type WalkNode = { _0x2A0C: _0x3033, _0xB52E: _0x3033, _0x87F1: Vector3, _0xE0AA: _0x3033, _0x4A85: _0x3033, _0xECDA: WalkNode?, _0xB6D5: boolean, closed: boolean, _0xB4B8: any, _0x5050: BasePart? }local function _0x90D3(_0x628C: BasePart): boolean
return _0x628C:IsA("Part") and (_0x628C :: any).Shape == Enum.PartType.Cylinder
end
local function _0xFF92(_0x628C: BasePart, _0x4CB4: Vector3, _0x6EC0: _0x3033): boolean
local _0x3E8D = _0x628C.CFrame:PointToObjectSpace(_0x4CB4)
local _0x6EB5 = _0x628C.Size / 2
if _0x90D3(_0x628C) then
return math.abs(_0x3E8D.X) <= _0x6EB5.X + _0x6EC0
and math.sqrt(_0x3E8D.Y * _0x3E8D.Y + _0x3E8D.Z * _0x3E8D.Z) <= math.min(_0x6EB5.Y, _0x6EB5.Z) + _0x6EC0
end
return math.abs(_0x3E8D.X) <= _0x6EB5.X + _0x6EC0 and math.abs(_0x3E8D.Y) <= _0x6EB5.Y + _0x6EC0 and math.abs(_0x3E8D.Z) <= _0x6EB5.Z + _0x6EC0
endlocal _0xEBC3 = { _0x1ED2 = nil :: Instance?, _0x6A33 = 0, grids = {} :: { [_0x3033]: any } }
local function _0xC62E()
_0xEBC3.map = nil
table.clear(_0xEBC3.grids)
endlocal _0x6CEE: { [BasePart]: boolean } = {}local function _0x1D26(_0x0D45: Vector3, _0xC068: Vector3)
local _0x1ED2 = _0xA93B()
if not _0x1ED2 then
return
end
local _0xB3D1 = _0x0D45 - Vector3.new(0, 2.8, 0)
local _0xE126 = _0xC068 - Vector3.new(0, 2.8, 0)
local _0x5FCC: BasePart?, best_size = nil, math.huge
for _0x5CD3, _0x628C in _0x1ED2:GetDescendants() do
if not _0x628C:IsA("BasePart") then
continue
end
local _0x9ECE = _0x628C:FindFirstChildWhichIsA("TouchTransmitter") ~= nil
if (_0x628C.CanCollide and _0xFF92(_0x628C, _0xB3D1, 1.5) or _0x9ECE and (_0xFF92(_0x628C, _0xB3D1, 1.5) or _0xFF92(_0x628C, _0x0D45, 1.5)))and not _0xFF92(_0x628C, _0xE126, 1) and _0xDE8E(_0x628C, _0x1ED2) < _0xBF7F thenlocal _0x6A33 = _0x628C.Size.Magnitude + (if _0x9ECE then 0 else 1e6)
if _0x6A33 < best_size then
_0x5FCC, best_size = _0x628C, _0x6A33
end
end
end
if _0x5FCC then
_0x6CEE[_0x5FCC] = true
_0xC62E()
end
end
local function _0x399B(): { BasePart }
local _0x141E = {}
for _0x628C in _0x6CEE do
if _0x628C:IsDescendantOf(_0x9B43) then
table.insert(_0x141E, _0x628C)
else
_0x6CEE[_0x628C] = nil
end
end
local _0x1ED2 = _0xA93B()
for _0x5CD3, _0x628C in if _0x1ED2 then _0x1ED2:GetDescendants() else {} do
if _0x628C:IsA("BasePart") and (_0xA359(_0x628C)
or (_0x628C:FindFirstChildWhichIsA("TouchTransmitter") and _0x01C7(_0x628C.Name, {"kill","lava","death"}))) then
table.insert(_0x141E, _0x628C)
end
end
return _0x141E
end
local function _0xE782(): RaycastParams
local _0xE3FB = {}
for _0x5CD3, _0xA163 in _0x1B9C:GetPlayers() do
if _0xA163.Character then
table.insert(_0xE3FB, _0xA163.Character)
end
end
local _0x4779 = RaycastParams.new()
_0x4779.FilterType = Enum.RaycastFilterType.Exclude
_0x4779.FilterDescendantsInstances = _0xE3FB
_0x4779.RespectCanCollide = true
return _0x4779
end
local function _0xA070(_0x19C1: Humanoid): _0x3033
return if _0x19C1.UseJumpPower then _0x19C1.JumpPower else math.sqrt(2 * _0x9B43.Gravity * _0x19C1.JumpHeight)
endlocal function _0x2FBB(_0xB608: _0x3033, _0xF40B: _0x3033, _0x0B77: _0x3033, _0x6EC0: _0x3033, _0xEF91: _0x3033): _0x3033?
local _0x7744 = _0x9B43.Gravity
local _0xD5AB = _0xF40B * _0xF40B - 2 * _0x7744 * _0x0B77
if _0x0B77 > _0xF40B * _0xF40B / (2 * _0x7744) * _0xEF91 or _0xD5AB < 0 then
return nil
end
return math.min(_0xB608 * (_0xF40B + math.sqrt(_0xD5AB)) / _0x7744 * _0x6EC0, _0xF3E0)
end
local function _0x3F06(_0x5A98: { WalkNode }, _0x17F5: WalkNode)
table.insert(_0x5A98, _0x17F5)
local _0x05B2 = #_0x5A98
while _0x05B2 > 1 do
local _0x2F05 = _0x05B2 // 2
if _0x5A98[_0x2F05].score <= _0x5A98[_0x05B2].score then
break
end
_0x5A98[_0x2F05], _0x5A98[_0x05B2] = _0x5A98[_0x05B2], _0x5A98[_0x2F05]
_0x05B2 = _0x2F05
end
end
local function _0x7CC6(_0x5A98: { WalkNode }): WalkNode
local _0x2B06 = _0x5A98[1]
_0x5A98[1] = _0x5A98[#_0x5A98]
table.remove(_0x5A98)
local _0x05B2 = 1
while true do
local _0x3375 = _0x05B2
for _0xB912 = _0x05B2 * 2, _0x05B2 * 2 + 1 do
if _0x5A98[_0xB912] and _0x5A98[_0xB912].score < _0x5A98[_0x3375].score then
_0x3375 = _0xB912
end
end
if _0x3375 == _0x05B2 then
return _0x2B06
end
_0x5A98[_0x3375], _0x5A98[_0x05B2] = _0x5A98[_0x05B2], _0x5A98[_0x3375]
_0x05B2 = _0x3375
end
end
local function _0x4D7B(_0xC95A: Vector3): _0x3033
return math.sqrt(_0xC95A.X * _0xC95A.X + _0xC95A.Z * _0xC95A.Z)
end
local _0x41FF = 6
local _0x2887 = 7local function _0xABF7(): { BasePart }
local _0x1D0C = {}
local _0x1ED2 = _0xA93B()
for _0x5CD3, _0x628C in if _0x1ED2 then _0x1ED2:GetDescendants() else {} do
if _0x628C:IsA("TrussPart") and _0x628C.CFrame.UpVector.Y > 0.9 and _0x628C.Size.Y >= 4 then
table.insert(_0x1D0C, _0x628C)
end
end
return _0x1D0C
end
type Floor = {
_0x2A0C: _0x3033, _0xB52E: _0x3033, _0x87F1: Vector3, _0x5CFF: _0x3033?, _0x5F2C: { Floor }?, _0xE6BF: boolean?, _0xBD37: _0x3033?, risky: boolean?,
}local function _0x6108(_0x8DC9: BasePart, _0x19C1: Humanoid, _0xA661: Vector3, is_goal: (Vector3) -> boolean, _0x22A8: () -> boolean, attempt: { _0x5D08: _0x3033, _0x6EC0: _0x3033, _0xEF91: _0x3033 }, failed: { Vector3 }): { WalkNode }?
local _0x5D08, _0x6EC0 = attempt.cell, attempt.margin
local _0x4779 = _0xE782()
local _0x0909 = _0x8DC9.Position
local _0xB608, _0xF40B = _0x19C1.WalkSpeed, _0xA070(_0x19C1)
if _0xB608 < 1 then_0xB608 = 16
end
local _0x1ED2 = _0xA93B()local _0x6A33 = if _0x1ED2 then #_0x1ED2:GetDescendants() else 0
if _0xEBC3.map ~= _0x1ED2 or _0xEBC3.size ~= _0x6A33 then
_0xC62E()
_0xEBC3.map, _0xEBC3.size = _0x1ED2, _0x6A33
end
local _0x3EB5 = _0xEBC3.grids[_0x5D08]
if not _0x3EB5 then
_0x3EB5 = {
_0xB5CF = {}, regions = 0, _0x141E = _0x399B(), _0x1D0C = _0xABF7(),
ceiling = math.max(_0x0909.Y, _0xA661.Y) + 40, _0xD860 = math.min(_0x0909.Y, _0xA661.Y) - 20,
}
_0xEBC3.grids[_0x5D08] = _0x3EB5
end
local _0xC72D = os.clock()local function _0x077D(): boolean
if os.clock() - _0xC72D > _0x206D then
task.wait()
_0xC72D = os.clock()
return _0x22A8()
end
return true
end
local function _0x1C14(_0x05AD: Vector3, _0x48DE: Vector3): boolean
return _0x9B43:Raycast(_0x05AD, _0x48DE - _0x05AD, _0x4779) == nil
endlocal function _0xB9EA(_0xB4B8: Vector3): (boolean, boolean)
local _0xBBDA = false
for _0x5CD3, _0x628C in _0x3EB5.hazards do
if (_0x628C.Position - _0xB4B8).Magnitude > _0x628C.Size.Magnitude / 2 + 6 then
continue
end
for _0x5CD3, _0x4CB4 in _0xBFAA do
if _0xFF92(_0x628C, _0xB4B8 + _0x4CB4, _0x85B7 + _0xE56D) then
_0xBBDA = true
if _0xFF92(_0x628C, _0xB4B8 + _0x4CB4, _0x85B7) then
return false, true
end
end
end
end
return true, _0xBBDA
endlocal function _0xA98A(_0x2A0C: _0x3033, _0xB52E: _0x3033): { Floor }
local _0xBA0D = _0x3EB5.columns[_0x2A0C]
if not _0xBA0D then
_0xBA0D = {}
_0x3EB5.columns[_0x2A0C] = _0xBA0D
elseif _0xBA0D[_0xB52E] then
return _0xBA0D[_0xB52E]
end
local _0xF51F: { Floor } = {}
_0xBA0D[_0xB52E] = _0xF51F
local _0x05AD = Vector3.new(_0x2A0C * _0x5D08, _0x3EB5.ceiling, _0xB52E * _0x5D08)
for _0x5CD3 = 1, _0x4EA9 do
if _0x05AD.Y <= _0x3EB5.bottom then
break
end
local _0x9D87 = _0x9B43:Raycast(_0x05AD, Vector3.new(0, _0x3EB5.bottom - _0x05AD.Y, 0), _0x4779)
if not _0x9D87 then
break
end
local _0xBD37 = math.huge
if _0x05AD.Y < _0x3EB5.ceiling thenlocal _0x2F05 = _0x9B43:Raycast(_0x9D87.Position + Vector3.new(0, 0.1, 0), Vector3.new(0, _0x05AD.Y - _0x9D87.Position.Y, 0), _0x4779)
_0xBD37 = if _0x2F05 then _0x2F05.Position.Y - _0x9D87.Position.Y else 0
end
if _0x9D87.Normal.Y > 0.65 and _0xBD37 >= _0xFDDE then
local _0xC744, _0xBBDA = _0xB9EA(_0x9D87.Position)
if _0xC744 then
table.insert(_0xF51F, { _0x2A0C = _0x2A0C, _0xB52E = _0xB52E, _0x87F1 = _0x9D87.Position, risky = _0xBBDA })
end
end
_0x05AD = _0x9D87.Position - Vector3.new(0, 0.1, 0)
end
return _0xF51F
end
local _0x4FB7 = Vector3.new(0, 2.5, 0)
local function _0xACDC(_0x4EE4: Vector3, _0x0D63: Vector3): boolean
local _0x245D = math.max(_0x4EE4.Y, _0x0D63.Y)local _0x05AD, _0x48DE = Vector3.new(_0x4EE4.X, _0x245D, _0x4EE4.Z) + _0x4FB7, Vector3.new(_0x0D63.X, _0x245D, _0x0D63.Z) + _0x4FB7
local _0xDBE7 = (_0x48DE - _0x05AD).Unit * _0x6600
local _0x18B4 = Vector3.new(-_0xDBE7.Z, 0, _0xDBE7.X)
return _0x1C14(_0x05AD + _0x18B4, _0x48DE + _0x18B4) and _0x1C14(_0x05AD - _0x18B4, _0x48DE - _0x18B4)
endlocal function _0xAD7E(_0xB4B8: Floor): { Floor }
if _0xB4B8.near then
return _0xB4B8.near
end
local _0x5F2C: { Floor } = {}
local _0xE6BF = false
for _0x2A0C = -1, 1 do
for _0xB52E = -1, 1 do
if _0x2A0C == 0 and _0xB52E == 0 then
continue
end
local _0xC602 = false
for _0x5CD3, _0xF2E5 in _0xA98A(_0xB4B8.x + _0x2A0C, _0xB4B8.z + _0xB52E) do
if math.abs(_0xF2E5.position.Y - _0xB4B8.position.Y) <= _0x642B and _0xACDC(_0xB4B8.position, _0xF2E5.position) then
_0xC602 = true
table.insert(_0x5F2C, _0xF2E5)
end
end
_0xE6BF = _0xE6BF or not _0xC602
end
end
_0xB4B8.near, _0xB4B8.edge = _0x5F2C, _0xE6BF
return _0x5F2C
end
local function _0xFB52(_0xB4B8: Floor): _0x3033?
if _0xB4B8.region then
return _0xB4B8.region
end
_0x3EB5.regions += 1
local _0x5CFF = _0x3EB5.regions
_0xB4B8.region = _0x5CFF
local _0x7899 = { _0xB4B8 }
while #_0x7899 > 0 do
if not _0x077D() then_0xC62E()
return nil
end
for _0x5CD3, _0xF2E5 in _0xAD7E(table.remove(_0x7899) :: Floor) do
if not _0xF2E5.region then
_0xF2E5.region = _0x5CFF
table.insert(_0x7899, _0xF2E5)
end
end
end
return _0x5CFF
endlocal function _0x8E77(_0xB4B8: Floor): _0x3033
if not _0xB4B8.room then
local _0x3C92 = _0xB4B8.position + Vector3.new(0, 3, 0)
local _0x85C7 = 0
for _0x5CD3, _0x18B4 in { Vector3.new(1, 0, 0), Vector3.new(0, 0, 1) } do
local _0x2B06, _0xB646 = _0x1C14(_0x3C92, _0x3C92 + _0x18B4), _0x1C14(_0x3C92, _0x3C92 - _0x18B4)
_0x85C7 += if not _0x2B06 and not _0xB646 then 10 elseif _0x2B06 and _0xB646 then 0 else 1
end
_0xB4B8.room = _0x85C7
end
return _0xB4B8.room :: _0x3033
end
local function _0x2FA0(_0x87F1: Vector3): _0x3033
local _0x2A0C, _0xB52E = _0xA661.X - _0x87F1.X, _0xA661.Z - _0x87F1.Z
return math.sqrt(_0x2A0C * _0x2A0C + _0xB52E * _0xB52E)
end
local _0x0282: { [Floor]: WalkNode } = {}
local _0x5A98: { WalkNode } = {}
local function _0x76C9(_0xB4B8: Floor, _0xE0AA: _0x3033, _0xECDA: WalkNode?, _0xB6D5: boolean, _0x5050: BasePart?)
local _0x7EE9 = _0x0282[_0xB4B8]
if _0x7EE9 and (_0x7EE9.closed or _0x7EE9.cost <= _0xE0AA) then
return
end
for _0x5CD3, _0x0D45 in failed do
if (_0x0D45 - _0xB4B8.position).Magnitude < 1.2 then
return
end
end
local _0x1AF3 = _0x8E77(_0xB4B8)
if _0x1AF3 >= 10 then
return
end
_0xE0AA += _0x1AF3 * 1.5 + (if _0xB4B8.risky then 2 else 0)
local _0x17F5: WalkNode = {
_0x2A0C = _0xB4B8.x, _0xB52E = _0xB4B8.z, _0x87F1 = _0xB4B8.position, _0xE0AA = _0xE0AA, _0x4A85 = _0xE0AA + _0x2FA0(_0xB4B8.position),
_0xECDA = _0xECDA, _0xB6D5 = _0xB6D5, closed = false, _0xB4B8 = _0xB4B8, _0x5050 = _0x5050,
}
if _0x7EE9 then
_0x7EE9.closed = true
end
_0x0282[_0xB4B8] = _0x17F5
_0x3F06(_0x5A98, _0x17F5)
endlocal _0xDC88, _0xDD5D = math.round(_0x0909.X / _0x5D08), math.round(_0x0909.Z / _0x5D08)
for _0x2A0C = -2, 2 do
for _0xB52E = -2, 2 do
for _0x5CD3, _0xB4B8 in _0xA98A(_0xDC88 + _0x2A0C, _0xDD5D + _0xB52E) do
local _0xEBD6 = _0x0909.Y - _0xB4B8.position.Y
if _0xEBD6 >= 0 and _0xEBD6 <= 6 and _0x1C14(_0x0909, _0xB4B8.position + _0x4FB7) then
_0x76C9(_0xB4B8, _0x4D7B(_0x0909 - _0xB4B8.position), nil, false)
end
end
end
end
local _0x11B6 = _0x2FBB(_0xB608, _0xF40B, -_0xE5F1.max_drop, _0x6EC0, attempt.height) or 0
local _0x11F3 = math.ceil(_0x11B6 / _0x5D08)
local _0x37C8 = 0
while #_0x5A98 > 0 and _0x37C8 < _0xF7A2 do
if not _0x077D() then
return nil
end
local _0x17F5 = _0x7CC6(_0x5A98)
if _0x17F5.closed then
continue
end
_0x17F5.closed = true
_0x37C8 += 1
local _0xB4B8, _0x87F1 = _0x17F5.floor, _0x17F5.position
if is_goal(_0x87F1) then
local _0x3AF8 = {}
local _0x17AF: WalkNode? = _0x17F5
while _0x17AF do
table.insert(_0x3AF8, 1, _0x17AF)
_0x17AF = _0x17AF.parent
end
return _0x3AF8
end
for _0x5CD3, _0xF2E5 in _0xAD7E(_0xB4B8) do
_0x76C9(_0xF2E5, _0x17F5.cost + (_0xF2E5.position - _0x87F1).Magnitude, _0x17F5, false)
end
if not _0xB4B8.edge then
continue
end
local _0x5CFF = _0xFB52(_0xB4B8)
if not _0x5CFF then
return nil
end
for _0x5CD3, _0x5050 in _0x3EB5.ladders do
local _0x6EB5 = _0x5050.Size.Y / 2
local _0x245D, _0xD860 = _0x5050.Position.Y + _0x6EB5, _0x5050.Position.Y - _0x6EB5
local _0x3E8D = _0x5050.Position - _0x87F1
if _0x4D7B(_0x3E8D) > _0x2887 or _0xD860 - _0x87F1.Y > _0x41FF or _0x245D < _0x87F1.Y + 3 then
continue
end
local _0xEF26 = Vector3.new(_0x5050.Position.X, math.max(_0xD860 + 0.5, _0x87F1.Y + 2.5), _0x5050.Position.Z)
local _0x9D87 = _0x9B43:Raycast(_0x87F1 + _0x4FB7, _0xEF26 - _0x87F1 - _0x4FB7, _0x4779)
if _0x9D87 and _0x9D87.Instance ~= _0x5050 then
continue
endlocal _0x2789, _0x96B8 = math.round(_0x5050.Position.X / _0x5D08), math.round(_0x5050.Position.Z / _0x5D08)
local _0x6065 = math.ceil(5 / _0x5D08)
for _0x2A0C = -_0x6065, _0x6065 do
for _0xB52E = -_0x6065, _0x6065 do
for _0x5CD3, _0xF2E5 in _0xA98A(_0x2789 + _0x2A0C, _0x96B8 + _0xB52E) do
local _0x38AE = _0xF2E5.position - _0x5050.Position
if math.abs(_0xF2E5.position.Y - _0x245D) <= 2.5 and _0x38AE.X * _0x3E8D.X + _0x38AE.Z * _0x3E8D.Z > 0 then
_0x76C9(_0xF2E5, _0x17F5.cost + _0x4D7B(_0x3E8D) + (_0x245D - _0x87F1.Y) * 1.5 + _0x4D7B(_0x38AE), _0x17F5, false, _0x5050)
end
end
end
end
end
for _0x2A0C = -_0x11F3, _0x11F3 do
for _0xB52E = -_0x11F3, _0x11F3 do
local _0x9516 = math.sqrt(_0x2A0C * _0x2A0C + _0xB52E * _0xB52E) * _0x5D08
if _0x9516 < _0x5D08 or _0x9516 > _0x11B6 then
continue
end
for _0x5CD3, _0xF2E5 in _0xA98A(_0xB4B8.x + _0x2A0C, _0xB4B8.z + _0xB52E) do
local _0x0B77 = _0xF2E5.position.Y - _0x87F1.Y
if _0x0B77 < -_0xE5F1.max_drop then
continue
end
local _0xE414 = _0xF2E5.region or _0xFB52(_0xF2E5)
if not _0xE414 then
return nil
elseif _0xE414 == _0x5CFF then
continue
endif _0x0B77 < -_0x642B and _0x9516 < _0x5D08 * 1.5 and _0xACDC(_0x87F1, _0xF2E5.position) then
_0x76C9(_0xF2E5, _0x17F5.cost + _0x9516 - _0x0B77, _0x17F5, false)
continue
end
local _0x7CEA = _0x2FBB(_0xB608, _0xF40B, _0x0B77, _0x6EC0, attempt.height)
if _0x7CEA and _0x9516 <= _0x7CEA then
local _0x3C92 = (_0x87F1 + _0xF2E5.position) / 2
local _0x245D = Vector3.new(_0x3C92.X, math.max(_0x87F1.Y, _0xF2E5.position.Y) + 5, _0x3C92.Z)
if _0x1C14(_0x87F1 + _0x4FB7, _0x245D) and _0x1C14(_0x245D, _0xF2E5.position + _0x4FB7) then
_0x76C9(_0xF2E5, _0x17F5.cost + _0x9516 * 1.3 + 4 + math.max(-_0x0B77, 0) * 0.5, _0x17F5, true)
end
end
end
end
end
end
return nil
end
local function _0x7A12(_0x4EE4: Vector3, _0x0D63: Vector3): _0x3033
return math.sqrt((_0x4EE4.X - _0x0D63.X) ^ 2 + (_0x4EE4.Z - _0x0D63.Z) ^ 2)
endlocal function _0xA83C(_0x5050: BasePart, _0x05AD: Vector3, exit: Vector3, _0x22A8: () -> boolean): boolean
local _0x188B = _0x5050.Position
local _0xF45C = Vector3.new(_0x188B.X - _0x05AD.X, 0, _0x188B.Z - _0x05AD.Z)
if _0xF45C.Magnitude < 0.1 then
return false
end
_0xF45C = _0xF45C.Unit
local _0xD860 = _0x188B.Y - _0x5050.Size.Y / 2
local _0x3EFE = os.clock()
local _0x19C1 = _0xCA81()
local _0xA6BA = (exit.Y - _0x05AD.Y) / (math.max(_0x19C1 and _0x19C1.WalkSpeed or 16, 8) * 0.5) + 5
while _0x22A8() and os.clock() - _0x3EFE < _0xA6BA do
local _0x5CD3, _0x8DC9 = _0xA834()
_0x19C1 = _0xCA81()
if not _0x8DC9 or not _0x19C1 then
return false
end
local _0xB3D1 = _0x8DC9.Position.Y - 3
local _0xF2AA = _0x19C1.FloorMaterial ~= Enum.Material.Air
if _0xB3D1 >= exit.Y - 0.6 then
_0x19C1:MoveTo(exit)
if _0xF2AA and _0x4D7B(_0x8DC9.Position - exit) < 1.3 then
return true
end
else
local _0xCAB9 = _0x188B + _0xF45C * 4
_0x19C1:MoveTo(Vector3.new(_0xCAB9.X, _0x8DC9.Position.Y, _0xCAB9.Z))
if _0xF2AA and _0xD860 > _0xB3D1 + 0.5 and _0x4D7B(_0x188B - _0x8DC9.Position) < 4.5 then
_0x1584(_0x19C1)
end
end
task.wait()
end
return false
endlocal function _0x756B(_0x3AF8: { WalkNode }, _0x22A8: () -> boolean): (boolean, Vector3?)
for _0x05B2 = 2, #_0x3AF8 do
local _0x17AF, _0x5769 = _0x3AF8[_0x05B2], _0x3AF8[_0x05B2 - 1]local _0xFF57 = _0x3AF8[_0x05B2 + 1]
if _0xFF57 and not _0x17AF.jump and not _0xFF57.jump and not _0x17AF.ladder and not _0xFF57.ladder
and _0xFF57.x - _0x17AF.x == _0x17AF.x - _0x5769.x and _0xFF57.z - _0x17AF.z == _0x17AF.z - _0x5769.z then
continue
end
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
if not _0x8DC9 or not _0x19C1 then
return false
end
if _0x17AF.ladder then
if not _0xA83C(_0x17AF.ladder, _0x5769.position, _0x17AF.position, _0x22A8) then
return false, _0x17AF.position
end
continue
elseif _0x17AF.jump then_0x19C1:MoveTo(_0x5769.position)
task.wait(0.08 + math.random() * 0.2)local _0xA385 = os.clock()
repeat
_0x19C1:MoveTo(_0x5769.position)
_0x1584(_0x19C1)
task.wait()
until _0x19C1.FloorMaterial == Enum.Material.Air or os.clock() - _0xA385 > 0.5
end
local _0x3EFE = os.clock()
local _0xA6BA = _0x7A12(_0x8DC9.Position, _0x17AF.position) / math.max(_0x19C1.WalkSpeed, 1) * 1.5 + 1.5
local _0x6065 = if _0x17AF.floor.risky and not _0x17AF.jump then 0.4 elseif _0x17AF.jump or (_0xFF57 and _0xFF57.jump) then 0.7 else 1.3
local _0x1F21, _0xEDA4 = _0x8DC9.Position, 0
while true do
if not _0x22A8() or not _0x8DC9.Parent then
return false
end
if _0x19C1.Health <= 0 then
_0x1D26(_0x1F21, _0x3AF8[1].position + Vector3.new(0, 2.8, 0))
return false
endif _0x7A12(_0x8DC9.Position, _0x1F21) > _0x19C1.WalkSpeed * _0xEDA4 * 1.5 + _0x8508
or _0x8DC9.Position.Y - _0x1F21.Y > _0xA070(_0x19C1) * _0xEDA4 * 1.5 + _0x8508 then
_0x1D26(_0x1F21, _0x8DC9.Position)
return false, _0x1F21 - Vector3.new(0, 3, 0)
end
_0x1F21 = _0x8DC9.Position
_0x19C1:MoveTo(_0x17AF.position)
_0xEDA4 = task.wait()
local _0xF2AA = _0x19C1.FloorMaterial ~= Enum.Material.Air
if _0x7A12(_0x8DC9.Position, _0x17AF.position) <= _0x6065 and (not _0x17AF.jump or (_0xF2AA and os.clock() - _0x3EFE > 0.2)) then
break
end
if os.clock() - _0x3EFE > _0xA6BA or _0x8DC9.Position.Y < math.min(_0x17AF.position.Y, _0x5769.position.Y) - 4 then
return false, _0x17AF.position
end
end
end
return true
end
local _0x2F04 = 60
local function _0xF318(_0xA661: Vector3, is_goal: (Vector3) -> boolean, _0x22A8: () -> boolean): (boolean, string)
local _0xC3A4 = 0
local _0x3C9C: { Vector3 }, failed: { Vector3 } = {}, {}
for _0x5CD3 = 1, _0x2F04 do
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
if not _0x22A8() then
return false,"Stopped"end
if not _0x8DC9 or not _0x19C1 or _0x19C1.FloorMaterial == Enum.Material.Air then
task.wait(0.2)
continue
end
local _0x3AF8: { WalkNode }? = nil
for _0x5CD3, attempt in _0x237E do
_0x3AF8 = _0x3AF8 or _0x6108(_0x8DC9, _0x19C1, _0xA661, is_goal, _0x22A8, attempt, failed)
end
if _0x3AF8 then
_0xC3A4 = 0
local _0xE5DF, _0x7F19 = _0x756B(_0x3AF8, _0x22A8)
if _0xE5DF then
_0x19C1:MoveTo(_0x8DC9.Position)
return true,"Arrived"endif _0x7F19 then
local _0x405D = false
for _0x5CD3, _0x0D45 in _0x3C9C do
_0x405D = _0x405D or (_0x0D45 - _0x7F19).Magnitude < 2
end
table.insert(if _0x405D then failed else _0x3C9C, _0x7F19)
if _0x405D then_0xC62E()
end
end
elseif #failed > 0 or next(_0x6CEE) thentable.clear(failed)
table.clear(_0x3C9C)
table.clear(_0x6CEE)
_0xC62E()
else
_0xC3A4 += 1
if _0xC3A4 >= 3 then
return false,"No way to walk there"end
task.wait(1)
end
end
return false,"Too many falls"end
_0xE5F1.walk_to = function(_0x0D45: Vector3, _0x22A8: () -> boolean): boolean
return (_0xF318(_0x0D45, function(_0xB4B8)
return _0x7A12(_0xB4B8, _0x0D45) <= 2.5 and math.abs(_0xB4B8.Y - _0x0D45.Y) <= 6
end, _0x22A8))
endlocal _0xE778 = 5
local _0x8524 = 60
local _0x4EB9 = 3
local _0xFE7B = 12
local function _0x7CE0(): BasePart?
local _0x1ED2 = _0xA93B()
local _0x5FCC: BasePart?, _0xD127 = nil, _0xBF7F - 1
for _0x5CD3, _0x628C in if _0x1ED2 then _0x1ED2:GetDescendants() else {} do
if _0x628C:IsA("BasePart") and _0x628C:FindFirstChildWhichIsA("TouchTransmitter") then
local _0x4A85 = _0xDE8E(_0x628C, _0x1ED2)
if _0x4A85 > _0xD127 then
_0x5FCC, _0xD127 = _0x628C, _0x4A85
end
end
end
return _0x5FCC
end
local function _0x08EE(_0x628C: BasePart): _0x3033
local _0x3844, _0x6A33 = _0x628C.CFrame, _0x628C.Size
if _0x90D3(_0x628C) then
local _0x4019 = math.min(_0x6A33.Y, _0x6A33.Z)
_0x6A33 = Vector3.new(_0x6A33.X, _0x4019, _0x4019)
end
return _0x628C.Position.Y + (math.abs(_0x3844.RightVector.Y) * _0x6A33.X + math.abs(_0x3844.UpVector.Y) * _0x6A33.Y
+ math.abs(_0x3844.LookVector.Y) * _0x6A33.Z) / 2
end
local function _0x37F9(_0x1FA6: BasePart, _0x87F1: Vector3): booleanreturn _0xFF92(_0x1FA6, _0x87F1, 1.5) or _0xFF92(_0x1FA6, _0x87F1 - Vector3.new(0, 2.8, 0), 1.5)
endlocal function _0x8451(): string?
local _0x88CF = _0xBA74(_0x0FB9.Name)
local _0x9923 = _0x9B43:FindFirstChild("ChallengePlayers")
if not _0x88CF or not _0x9923 then
return nil
end
if not _0x88CF:match("^Team%d") then
return"merge"end
local _0xF624 = _0x9923:GetChildren()
for _0x5CD3, _0xEC84 in _0xF624 do
if tostring((_0xEC84 :: any).Value) ~= _0x88CF then
return"teams"end
endlocal _0x341B = _0x9B43:FindFirstChild("Chart")
local _0x7BD7 = _0x341B and _0x341B:FindFirstChild("ChartGui")
local _0xF6E3 = _0x7BD7 and _0x7BD7:FindFirstChild("Store")
local _0xB67E = _0xF6E3 and _0xF6E3:FindFirstChild("Players")
local _0xCA64 = 0
for _0x5CD3, _0xEC84 in if _0xB67E then _0xB67E:GetChildren() else {} do
if (_0xEC84 :: any).Value == 0 then
_0xCA64 += 1
end
end
return if _0xCA64 > 0 and #_0xF624 >= _0xCA64 then"merge"else"teams"end
local function _0xE706(_0x3033: _0x3033): string
local _0x088B, _0x8D1A = _0x3033 % 100, _0x3033 % 10
if _0x088B >= 11 and _0x088B <= 13 then
return _0x3033 .."th"end
return _0x3033 .. (if _0x8D1A == 1 then"st"elseif _0x8D1A == 2 then"nd"elseif _0x8D1A == 3 then"rd"else"th")
endlocal function _0x7228(_0x1FA6: BasePart, _0xDBC8: string): any
local _0xAC85 = {
_0x0802 = {} :: { [string]: boolean }, _0x6209 = {} :: { [string]: string }, bots = {} :: { [string]: boolean }, own_last_seen = -math.huge,
}
local _0x88CF = _0xBA74(_0x0FB9.Name)
local _0x9923 = _0x9B43:FindFirstChild("ChallengePlayers")
for _0x5CD3, _0xEC84 in if _0x9923 then _0x9923:GetChildren() else {} do
_0xAC85.teams[_0xEC84.Name] = tostring((_0xEC84 :: any).Value)
local _0xCA6A = _0xEC84:FindFirstChild("NPC")
_0xAC85.bots[_0xEC84.Name] = _0xCA6A ~= nil and (_0xCA6A :: any).Value == true
end
function _0xAC85.update()
local _0x50B9 = _0x9923 and #_0x9923:GetChildren() > 0
for _0x59CC in _0xAC85.teams do
local _0xA163 = _0x1B9C:FindFirstChild(_0x59CC)
local _0x8FF8 = _0xAC85.bots[_0x59CC]
local _0xB60A = _0x9B43:FindFirstChild("NPCs")
local _0x8F43 = if _0xA163 then (_0xA163 :: any).Character
elseif _0x8FF8 then (_0xB60A and _0xB60A:FindFirstChild(_0x59CC)) or _0x9B43:FindFirstChild(_0x59CC) else nil
local _0x8DC9 = _0x8F43 and _0x8F43:FindFirstChild("HumanoidRootPart")
if _0x59CC == _0x0FB9.Name then
if _0x8DC9 and _0x37F9(_0x1FA6, _0x8DC9.Position) then
_0xAC85.own_last_seen = os.clock()
end
elseif (_0xA163 or _0x8FF8) and not _0xAC85.finished[_0x59CC]
and ((_0x8DC9 and _0x37F9(_0x1FA6, _0x8DC9.Position)) or (_0x50B9 and not _0x9923:FindFirstChild(_0x59CC))) then
_0xAC85.finished[_0x59CC] = true
end
end
end
function _0xAC85.has_finished(): boolean
return _0xBA74(_0x0FB9.Name) == nil
end
function _0xAC85.get_place(): _0x3033
local _0x0EB9 = 1
for _0x59CC in _0xAC85.finished do
if _0xDBC8 =="merge"or _0xAC85.teams[_0x59CC] == _0x88CF then
_0x0EB9 += 1
end
end
return _0x0EB9
end
return _0xAC85
endlocal _0x8D34 = 0.8local _0x9F52, _0xC5BB = 0.8, 2
local _0xF7F0 = 2.5
local _0xD3DE = 1
local _0x81E7 = 40
local _0x97A4 = 3
local _0xDAD9 = 24
local _0x6605 = {
_0x1ED2 = nil :: Instance?, _0x59CC ="", _0x70F0 = false, said = {} :: { [string]: boolean }, quiet_since = nil :: _0x3033?,
_0xD379 = nil :: _0x3033?, _0xC091 = {} :: { [string]: Vector3 },was_frozen = false, had_timer = true, _0xBBDF ="", _0xEDA4 = 0, camera_since = nil :: _0x3033?,was_held = false, had_no_timer = false, _0xE7BA = nil :: string?, _0x1770 = 0, _0x50D9 = {} :: { string }, last_log ="", began = 0,
runners_since = nil :: _0x3033?, is_early = false, polled = 0, slowest = 0, let_go = nil :: _0x3033?, _0xA8F2 = nil :: any,
}
function _0xE5F1.get_start_log(): string
return string.format("%s | noticed after %s s, longest gap %.2f s", table.concat(_0x6605.log," > "),
if _0x6605.let_go then string.format("%.2f", os.clock() - _0x6605.let_go) else"?", _0x6605.slowest)
end
function _0xE5F1.get_start_sign(): (string, _0x3033)
return _0x6605.sign, _0x6605.waited
end
local function _0x9492(): ({ string }?, string)
local _0x1ED2 = _0xA93B()
local _0x92FA = _0x13E9:FindFirstChild("GuiTexts")
local _0xEEA9 = _0x92FA and _0x92FA:FindFirstChild("Main")
local _0xADC7 = _0x1ED2 and _0x1ED2.Parent and _0x1ED2.Parent:FindFirstChild("Description")
if not _0xEEA9 or not _0xADC7 then
return nil,""end
local _0x4C04 = {}
for _0x5CD3, _0x8882 in _0xADC7:GetChildren() do
if _0x8882:IsA("StringValue") and _0x8882.Value ~=""then
table.insert(_0x4C04, _0x8882.Value)
end
end
return _0x4C04, tostring((_0xEEA9 :: any).Value)
endlocal function _0x2030(): string?
local _0x4C04, _0x6B4B = _0x9492()
for _0x5CD3, _0x8882 in if _0x4C04 and _0x6B4B ~=""then _0x4C04 else {} do
if _0x6B4B == _0x8882 or (#_0x6B4B >= 6 and (_0x8882:sub(1, #_0x6B4B) == _0x6B4B or _0x6B4B:find(_0x8882, 1, true) ~= nil)) then
return _0x8882
end
end
return nil
end
function _0xE5F1.is_explaining(): boolean
local _0x21CB = _0x2030()return _0x21CB ~= nil and not (_0x6605.is_done and _0x21CB == _0x6605.over and _0x6605.map == _0xA93B())
end
local function _0xBCD6(): boolean
local _0x17F5: Instance? = _0x0FB9:FindFirstChild("PlayerGui")
for _0x5CD3, _0x17AF in {"Timer","Background","Timer"} do
_0x17F5 = _0x17F5 and _0x17F5:FindFirstChild(_0x17AF)
end
return _0x17F5 ~= nil and _0x17F5:IsA("GuiObject") and (_0x17F5 :: any).Visible == true
end
local function _0x4E03(): boolean
local _0x1ED2, _0xA1C4 = _0xA93B()
local _0x4C04 = _0x9492()if not _0x1ED2 or not _0x4C04 then
return true
end
if _0x6605.map ~= _0x1ED2 or _0x6605.name ~= _0xA1C4 then
_0x6605.name = _0xA1C4
_0x6605.map, _0x6605.is_done, _0x6605.quiet_since, _0x6605.timer = _0x1ED2, false, nil, nil
_0x6605.was_frozen, _0x6605.had_timer, _0x6605.sign, _0x6605.waited = false, true,"", 0
_0x6605.was_held, _0x6605.had_no_timer, _0x6605.over, _0x6605.pause = false, false, nil, 0
_0x6605.last_log, _0x6605.began ="", os.clock()
_0x6605.runners_since, _0x6605.is_early, _0x6605.polled, _0x6605.slowest, _0x6605.let_go = nil, false, os.clock(), 0, nil
table.clear(_0x6605.log)
table.clear(_0x6605.said)
table.clear(_0x6605.spots)
end
local _0x5CD3, _0xF9D9 = _0xA834()
local _0x9D5C = _0xCA81()
local _0x9852 = _0xF9D9 ~= nil and _0x9D5C ~= nil and (_0xF9D9.Anchored or _0x9D5C.WalkSpeed <= 0)
if not _0x6605.is_done then
_0x6605.slowest = math.max(_0x6605.slowest, os.clock() - _0x6605.polled)
_0x6605.polled = os.clock()
if _0xF9D9 and _0x9D5C and _0x6605.watched ~= _0x9D5C then_0x6605.watched = _0x9D5C
local _0x8DC9, _0x6B38 = _0xF9D9, _0x9D5C
local function _0x0DA4()
_0x6605.let_go = if _0x8DC9.Anchored or _0x6B38.WalkSpeed <= 0 then nil else _0x6605.let_go or os.clock()
end
_0x8DC9:GetPropertyChangedSignal("Anchored"):Connect(_0x0DA4)
_0x6B38:GetPropertyChangedSignal("WalkSpeed"):Connect(_0x0DA4)
end
end
if _0x9852 and not _0x6605.is_done then
_0x6605.was_frozen = true
end
local _0x21CB = _0x2030()
local _0x648E = _0xBCD6()
local _0xE56A = _0x13E9:FindFirstChild("GuiTexts") and (_0x13E9 :: any).GuiTexts:FindFirstChild("Timer")
local _0x2175 = _0x9B43.CurrentCameralocal _0x572F = string.format("%s, %s, %s%s", if _0x21CB then"host talks"else"quiet", if not _0x9852 then"free"elseif _0xF9D9 and _0xF9D9.Anchored then"held"else"held by speed",
if _0x648E then"timer"else"no timer", if _0x2175 and _0x2175.CameraType == Enum.CameraType.Scriptable then", camera"else"")
if not _0x6605.is_done and _0x572F ~= _0x6605.last_log then
_0x6605.last_log = _0x572F
table.insert(_0x6605.log, string.format("%.1f %s", os.clock() - _0x6605.began, _0x572F))
if #_0x6605.log > _0xDAD9 then
table.remove(_0x6605.log, 1)
end
end
if _0x21CB and _0x6605.is_done and _0x21CB == _0x6605.over then
return true
elseif _0x21CB and not _0x6605.is_done then
_0x6605.said[_0x21CB] = true
_0x6605.was_held = _0x6605.was_held or _0x9852
_0x6605.had_no_timer = _0x6605.had_no_timer or not _0x648E
local _0x954C = true
for _0x5CD3, _0x8882 in _0x4C04 do
_0x954C = _0x954C and _0x6605.said[_0x8882] == true
end
if _0x954C and _0xF9D9 and _0x9D5C and not _0x9852
and (_0x6605.was_held or (_0x6605.had_no_timer and _0x648E and _0xE56A ~= nil and _0xE56A.Value > 0)) then_0x6605.is_done, _0x6605.over, _0x6605.waited = true, _0x21CB, 0
_0x6605.sign = if _0x6605.was_held then"you can move, the last line is still there"else"the timer came up, the last line is still there"return true
end
end
if _0x21CB then
if _0x6605.quiet_since then
_0x6605.pause = math.max(_0x6605.pause, os.clock() - _0x6605.quiet_since)
end
_0x6605.over = nil
_0x6605.had_timer = _0x648E
_0x6605.said[_0x21CB], _0x6605.is_done, _0x6605.quiet_since = true, false, nil
_0x6605.camera_since = nil
return false
elseif _0x6605.is_done then
return true
end
local _0x5CD3, _0x6B4B = _0x9492()
local _0xC201 = _0x6B4B:lower():gsub("[^%w]","")
if next(_0x6605.said) ~= nil and _0xF9D9 and _0x9D5C and not _0x9852 and _0xC201 =="go"then
_0x6605.is_done, _0x6605.sign, _0x6605.waited = true,"it says go", 0
return true
elseif next(_0x6605.said) ~= nil and (tonumber(_0xC201) ~= nil or _0xC201 =="ready"or _0xC201 =="set"or _0xC201 =="getready") then_0x6605.quiet_since = nil
return false
end
if next(_0x6605.said) ~= nil and _0x9852 and _0xF9D9 and not _0xF9D9.Anchored thenlocal _0xA3C5 = 0
for _0x5CD3, _0xEC84 in if _0x9B43:FindFirstChild("ChallengePlayers") then (_0x9B43 :: any).ChallengePlayers:GetChildren() else {} do
local _0xA163 = _0x1B9C:FindFirstChild(_0xEC84.Name)
local _0x8DC9 = if _0xA163 and _0xA163 ~= _0x0FB9 then _0xDF59((_0xA163 :: any).Character) else nil
local _0x6B38 = _0x8DC9 and _0x8DC9.Parent and _0x8DC9.Parent:FindFirstChildOfClass("Humanoid")
local _0x5C9A = if _0x8DC9 then _0x8DC9.AssemblyLinearVelocity else Vector3.zero
if _0x6B38 and _0x6B38.MoveDirection.Magnitude > 0.1 and Vector3.new(_0x5C9A.X, 0, _0x5C9A.Z).Magnitude > 8 then
_0xA3C5 += 1
end
end
_0x6605.runners_since = if _0xA3C5 > 0 then _0x6605.runners_since or os.clock() else nil
if _0x6605.runners_since and os.clock() - _0x6605.runners_since > 0.15 then
_0x6605.is_done, _0x6605.sign, _0x6605.waited, _0x6605.is_early = true,"others run already, your speed was still 0", 0, true
return true
end
end
if next(_0x6605.said) ~= nil and _0xF9D9 and _0x9D5C and not _0x9852 and _0x6605.was_frozen then_0x6605.is_done, _0x6605.sign, _0x6605.waited = true,"you can move", if _0x6605.quiet_since then os.clock() - _0x6605.quiet_since else 0
return true
end
local _0x70AE = _0x9B43.CurrentCamera
if _0x70AE and _0x70AE.CameraType == Enum.CameraType.Scriptable then_0x6605.camera_since = _0x6605.camera_since or os.clock()
local _0xDF11 = _0xF9D9 ~= nil and _0x9D5C ~= nil and not _0x9852
if not _0xDF11 or os.clock() - _0x6605.camera_since < _0xD3DE then
_0x6605.quiet_since = nil
return false
end
else
_0x6605.camera_since = nil
end
local _0x9923 = _0x9B43:FindFirstChild("ChallengePlayers")
local _0xD379 = _0x13E9:FindFirstChild("GuiTexts") and (_0x13E9 :: any).GuiTexts:FindFirstChild("Timer")
if not _0x6605.quiet_since then
_0x6605.quiet_since, _0x6605.timer = os.clock(), if _0xD379 then _0xD379.Value else nil
table.clear(_0x6605.spots)
for _0x5CD3, _0xEC84 in if _0x9923 then _0x9923:GetChildren() else {} do
local _0xA163 = _0x1B9C:FindFirstChild(_0xEC84.Name)
local _0x8DC9 = if _0xA163 and _0xA163 ~= _0x0FB9 then _0xDF59((_0xA163 :: any).Character) else nil
if _0x8DC9 then
_0x6605.spots[_0xEC84.Name] = _0x8DC9.Position
end
end
end
local _0xCDE7 = os.clock() - (_0x6605.quiet_since :: _0x3033)
local _0x4805 = next(_0x6605.said) ~= nil
local _0x855E = _0x4805
for _0x5CD3, _0x8882 in _0x4C04 do
_0x855E = _0x855E and _0x6605.said[_0x8882] == true
end
local _0x14B6 = _0xF9D9 ~= nil and _0x9D5C ~= nil and not _0x9852
if _0x4805 and _0x14B6 and not _0x6605.had_timer and _0xBCD6() and _0xD379 ~= nil and _0xD379.Value > 0 then
_0x6605.is_done, _0x6605.sign, _0x6605.waited = true,"the timer came up", _0xCDE7
return true
end
local _0xB0A9 = _0xBCD6() and _0xD379 ~= nil and _0xD379.Value > 0 and _0xD379.Value ~= _0x6605.timerif not _0xB0A9 and (_0x4805 or _0xCDE7 > 2) then
for _0x59CC, _0x0D45 in _0x6605.spots do
local _0xA163 = _0x1B9C:FindFirstChild(_0x59CC)
local _0x8DC9 = if _0xA163 then _0xDF59((_0xA163 :: any).Character) else nil
local _0x3E8D = if _0x8DC9 then _0x8DC9.Position - _0x0D45 else Vector3.zero
if _0x3E8D.Magnitude > _0x97A4 and _0x3E8D.Magnitude < _0x81E7 then
_0xB0A9 = true
break
end
end
end
local _0x1770 = math.clamp(_0x6605.pause * 1.5, _0x9F52, _0xC5BB)
_0x6605.is_done = _0xB0A9 or _0xCDE7 > (if _0x855E then _0x8D34 elseif _0x4805 then (if _0x6605.pause > 0 then _0x1770 else _0xC5BB) else _0xF7F0)
_0x6605.sign, _0x6605.waited = if _0xB0A9 then"the timer runs or others move"else"no sign", _0xCDE7
return _0x6605.is_done
end
local function _0xC8A9(): boolean
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()local _0x071C = _0x4E03()
return _0x071C and _0x8DC9 ~= nil and _0x19C1 ~= nil and not _0x8DC9.Anchored and (_0x19C1.WalkSpeed > 0 or _0x6605.is_early)
endfunction _0xE5F1.walk_obby(_0x22A8: () -> boolean): (boolean, string)
local _0x1FA6 = _0x7CE0()
if not _0x1FA6 then
return false,"No finish found on this map"end
local _0x245D = Vector3.new(_0x1FA6.Position.X, _0x08EE(_0x1FA6), _0x1FA6.Position.Z)
return _0xF318(_0x245D, function(_0xB4B8)return _0xFF92(_0x1FA6, _0xB4B8 + Vector3.new(0, 0.5, 0), 1)
end, _0x22A8)
end
function _0xE5F1.get_height_over_finish(): _0x3033
local _0x1FA6 = _0x7CE0()
local _0x5CD3, _0x8DC9 = _0xA834()
return if _0x1FA6 and _0x8DC9 then _0x8DC9.Position.Y - _0x08EE(_0x1FA6) else 0
endfunction _0xE5F1.dive_to_finish(_0xB608: _0x3033, _0x22A8: () -> boolean): (boolean, string)
local _0x02E8, _0x3544, _0xB543, _0xA7FF = 26, 1.6, 0.8, 4
local _0x1FA6 = _0x7CE0()
if not _0x1FA6 then
return false,"No finish found on this map"end
local _0x245D = _0x08EE(_0x1FA6) + 3
local _0x6EB5 = math.min(_0x1FA6.Size.Y, _0x1FA6.Size.Z) / 2
local _0x4779 = RaycastParams.new()
_0x4779.FilterType = Enum.RaycastFilterType.Exclude
_0x4779.RespectCanCollide = true
local _0x5FCC, _0x3DA1, _0x87D8, _0x2F5A = math.huge, os.clock(), 0, -math.huge
while _0x22A8() do
local _0x8F43, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
if not _0x8F43 or not _0x8DC9 or not _0x19C1 then
return false,"You died"end
local _0x87F1 = _0x8DC9.Position
local _0x3E8D = Vector3.new(_0x1FA6.Position.X - _0x87F1.X, 0, _0x1FA6.Position.Z - _0x87F1.Z)
local _0x9516 = _0x3E8D.Magnitude
local _0xDBE7 = if _0x9516 > 0.1 then _0x3E8D.Unit else Vector3.zero
local _0xE9C3 = _0x19C1.FloorMaterial ~= Enum.Material.Air
if _0x87F1.Y < _0x245D + 1.5 and _0x9516 < _0x6EB5 + 1 and (_0xE9C3 or _0x87F1.Y > _0x245D - 1.5) then
return true,"You are at the finish"elseif _0x87F1.Y < _0x245D - 4 then
return false,"Missed the finish"end
local _0x7744, _0xFDB1 = _0x9B43.Gravity, _0x8DC9.AssemblyLinearVelocity.Y
if _0xE9C3 then
_0x4779.FilterDescendantsInstances = { _0x8F43 }
_0x19C1.WalkSpeed = _0xB608
_0x19C1:MoveTo(_0x87F1 + _0xDBE7 * 6)
local _0xCAB9 = _0x9B43:Raycast(_0x87F1 + _0xDBE7 * _0x3544, Vector3.new(0, -7, 0), _0x4779)
if _0x9516 < _0x5FCC - 0.3 then
_0x5FCC, _0x3DA1 = _0x9516, os.clock()
end
if not _0xCAB9 and os.clock() - _0x2F5A > 0.4 then
local _0x4FB7 = _0xA070(_0x19C1)
local _0x1505 = (_0x4FB7 + math.sqrt(_0x4FB7 * _0x4FB7 + 2 * _0x7744 * math.max(_0x87F1.Y - _0x245D, 0))) / _0x7744
if _0x9516 - _0x6EB5 * 0.7 > _0x1505 * _0x02E8 then
return false,"Too far for a jump from here"end
_0x1584(_0x19C1)
_0x2F5A = os.clock()
elseif os.clock() - _0x3DA1 > _0xB543 then
_0x87D8 += 1
_0x3DA1 = os.clock()
if _0x87D8 > _0xA7FF then
return false,"Something is in the way"end
_0x1584(_0x19C1)
_0x2F5A = os.clock()
end
else
local _0x535C = math.max(_0xFDB1 * _0xFDB1 + 2 * _0x7744 * (_0x87F1.Y - _0x245D), 0)
local _0x1505 = math.max((_0xFDB1 + math.sqrt(_0x535C)) / _0x7744, 0.05)local _0xA285 = _0x9516 / _0x1505
_0x19C1.WalkSpeed = math.clamp(_0xA285 * 1.25, 0, math.clamp(_0xA285 * 1.05, _0xB608, _0x02E8))
_0x19C1:MoveTo(if _0x9516 > 0.5 then _0x87F1 + _0xDBE7 * 4 else _0x87F1)
_0x3DA1 = os.clock()
end
task.wait()
end
return false,"Stopped"endfunction _0xE5F1.glide_to_finish(_0x22A8: () -> boolean): (boolean, string)
local _0x451A, _0xC1CA, _0x8300, _0xA7A0 = 60, 4, 12, 6
local _0x1FA6 = _0x7CE0()
local _0x8F43, _0x6605 = _0xA834()
if not _0x1FA6 or not _0x8F43 or not _0x6605 then
return false,"No finish found on this map"end
local _0xA661 = Vector3.new(_0x1FA6.Position.X, _0x08EE(_0x1FA6) + 3.2, _0x1FA6.Position.Z)
local _0x4779 = RaycastParams.new()
_0x4779.FilterType = Enum.RaycastFilterType.Exclude
_0x4779.FilterDescendantsInstances = { _0x8F43 }
_0x4779.RespectCanCollide = true
local function _0x14B6(_0x05AD: Vector3, _0x48DE: Vector3): boolean
local _0xDBE7 = _0x48DE - _0x05AD
local _0x18B4 = Vector3.new(-_0xDBE7.Z, 0, _0xDBE7.X)
_0x18B4 = if _0x18B4.Magnitude > 0.1 then _0x18B4.Unit * 2.5 else Vector3.xAxis
for _0x5CD3, _0x3E8D in { Vector3.zero, _0x18B4, -_0x18B4 } do
if _0x9B43:Raycast(_0x05AD + _0x3E8D, _0xDBE7, _0x4779) then
return false
end
end
return true
endlocal _0x05AD = _0x6605.Position + Vector3.new(0, _0xC1CA, 0)
local _0xE7BA = _0xA661 + Vector3.new(0, _0xC1CA, 0)
local _0xDBE7: { Vector3 }? = if _0x14B6(_0x05AD, _0xE7BA) then { _0x05AD, _0xE7BA, _0xA661 } else nil
if not _0xDBE7 then
local _0x5FCC = math.huge
local _0x6DDE = Vector3.new(_0xE7BA.X - _0x05AD.X, 0, _0xE7BA.Z - _0x05AD.Z)
for _0x628C = 0.2, 0.9, 0.1 do
for _0x1A8E = -0.6, 0.6, 0.1 do
local _0x42A6 = _0x05AD:Lerp(_0xE7BA, _0x628C) + Vector3.new(-_0x6DDE.Z, 0, _0x6DDE.X) * _0x1A8E
local _0xA781 = (_0x42A6 - _0x05AD).Magnitude + (_0xE7BA - _0x42A6).Magnitude
if _0xA781 < _0x5FCC and _0x14B6(_0x05AD, _0x42A6) and _0x14B6(_0x42A6, _0xE7BA) then
_0xDBE7, _0x5FCC = { _0x05AD, _0x42A6, _0xE7BA, _0xA661 }, _0xA781
end
end
end
end
if not _0xDBE7 then
local _0x245D = math.max(_0x05AD.Y, _0xE7BA.Y)
local _0x1ED2 = _0xA93B()
for _0x5CD3, _0x628C in if _0x1ED2 then _0x1ED2:GetDescendants() else {} do
if _0x628C:IsA("BasePart") and _0x628C.CanCollide then
_0x245D = math.max(_0x245D, _0x08EE(_0x628C) + 6)
end
end
_0xDBE7 = { Vector3.new(_0x05AD.X, _0x245D, _0x05AD.Z), Vector3.new(_0xA661.X, _0x245D, _0xA661.Z), _0xA661 }
end
local _0x1567 = _0x6605.Position
local _0xFACF = 0
for _0x5CD3, _0x0D45 in _0xDBE7 :: { Vector3 } do
while _0x22A8() do
local _0x17AF = _0x451A * math.clamp(task.wait(), 0, 0.05)
local _0x6B38, _0x8DC9 = _0xA834()
if not _0x6B38 or not _0x8DC9 then
return false,"You died"elseif (_0x8DC9.Position - _0x1567).Magnitude > _0x8300 then
_0xFACF += 1
_0x1567 = _0x8DC9.Position
if _0xFACF > _0xA7A0 then
return false,"The game pulls you back"end
end
local _0x3E8D = _0x0D45 - _0x1567
local _0x58D3 = _0x3E8D.Magnitude <= _0x17AF
_0x1567 = if _0x58D3 then _0x0D45 else _0x1567 + _0x3E8D.Unit * _0x17AF
_0x6B38:PivotTo(CFrame.new(_0x1567) * _0x8DC9.CFrame.Rotation)
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
if _0x58D3 then
break
end
end
end
return _0x22A8(),"You are at the finish"endfunction _0xE5F1.step_on_finish(_0x22A8: () -> boolean)
local _0x1FA6 = _0x7CE0()
local _0xDA80 = os.clock() + 2.5
while _0x1FA6 and _0x1FA6.Parent and _0x22A8() and os.clock() < _0xDA80 do
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
local _0x3E8D = if _0x8DC9 then _0x1FA6.Position - _0x8DC9.Position else Vector3.zero
if not _0x8DC9 or not _0x19C1 or _0x3E8D.Magnitude > 30 + _0x1FA6.Size.Magnitude / 2 or _0xFF92(_0x1FA6, _0x8DC9.Position - Vector3.new(0, 2, 0), 0) then
return
end
_0x19C1:MoveTo(Vector3.new(_0x1FA6.Position.X, _0x8DC9.Position.Y, _0x1FA6.Position.Z))
task.wait()
end
end
local function _0x70AB(_0xDBC8: string, _0x22A8: () -> boolean): boolean
local _0x1FA6 = _0x7CE0()
if not _0x1FA6 then
_0xE5F1.on_status("No finish found","This challenge's finish looks different")
return false
end
local _0xAC85 = _0x7228(_0x1FA6, _0xDBC8)
local _0x5241 = true
task.spawn(function()
while _0x5241 and _0x1FA6.Parent do
_0xAC85.update()
task.wait(0.2)
end
end)
local _0x245D = Vector3.new(_0x1FA6.Position.X, _0x08EE(_0x1FA6), _0x1FA6.Position.Z)
local _0x9213 = _0xDBC8 ~="merge"while _0x22A8() and not _0xC8A9() do
_0xE5F1.on_status("Waiting for the start", if _0x9213 then"Looking at the map"else"")
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
if _0x9213 and _0x8DC9 and _0x19C1 then_0x9213 = false
_0x6108(_0x8DC9, _0x19C1, _0x245D, function(_0xB4B8)
return _0xFF92(_0x1FA6, _0xB4B8 + Vector3.new(0, 1, 0), 1)
end, _0x22A8, _0x237E[2], {})
end
task.wait(0.2)
end
local _0x0196 = false
if _0xDBC8 =="merge"then
for _0x5CD3 = 1, _0xFE7B do
local _0x8F43, _0x8DC9 = _0xA834()
if not _0x22A8() then
break
end
if _0x8F43 and _0x8DC9 and _0xC8A9() then
_0xE5F1.on_status("Merge challenge","Teleporting to the finish")
local _0xEF91 = if _0x1FA6.CanCollide then _0x245D.Y + 3 else _0x1FA6.Position.Y
_0x8F43:PivotTo(CFrame.new(_0x245D.X, _0xEF91, _0x245D.Z) * _0x8DC9.CFrame.Rotation)
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
if firetouchinterest then
pcall(firetouchinterest, _0x8DC9, _0x1FA6, 0)
pcall(firetouchinterest, _0x8DC9, _0x1FA6, 1)
end
endtask.wait(1.5)
local _0x5CD3, _0xC068 = _0xA834()
if _0xAC85.own_last_seen > -math.huge and (_0xAC85.has_finished() or (_0xC068 and _0x37F9(_0x1FA6, _0xC068.Position))) then
_0x0196 = true
break
end
end
else
_0xE5F1.on_status("Team challenge","Walking the obby")
local function _0xD6F5(): boolean
return _0x22A8() and not _0xAC85.has_finished()
endlocal _0xEB22, _0x693B = _0xE5F1.replay(_0xD6F5)
if not _0xEB22 and _0xD6F5() then
_0xEB22, _0x693B = _0xF318(_0x245D, function(_0xB4B8)
return _0xFF92(_0x1FA6, _0xB4B8 + Vector3.new(0, 1, 0), 1)
end, _0xD6F5)
end
local _0x19C1 = _0xCA81()
if _0xEB22 and _0x19C1 and not _0xAC85.has_finished() then_0x19C1:MoveTo(_0x245D)
task.wait(0.6)
end
_0x0196 = _0xEB22 or _0xAC85.has_finished()
if not _0x0196 and _0x22A8() then
_0xE5F1.on_status("Could not finish this one", _0x693B ..". Finish it yourself")
end
end
_0x5241 = false
if _0x0196 then
local _0x0EB9 = _0xE706(_0xAC85.get_place())
local _0x8048 = if _0xDBC8 =="teams"then" on my team"else""_0xE5F1.on_status("Finished ".. _0x0EB9 .. _0x8048:gsub("my","your"),"Waiting for the next challenge")
end
return _0x0196
end
local function _0xF766(_0xDBC8: string, _0x22A8: () -> boolean)
local _0x5CD3, _0x816E, _0x05DF = _0xA93B()
local _0xA218 = _0x816E:lower()
if _0xA218:find("dodge", 1, true) or _0xA218:find("paint", 1, true) then
_0xE5F1.on_status("Play this one yourself", _0x816E)
return
end
if _0xE5F1.can_move() and _0xE5F1.replay_to_task(_0x22A8) then
return
end
for _0x5CD3, helper in _0xE5F1.helpers do
if _0x01C7(_0x816E, helper.words) then
_0xE5F1.on_status(helper.title, _0x816E)
local _0xEF5A = helper.feature.enabled
if not _0xEF5A then
helper.feature.set(true)
end
while _0x22A8() do
task.wait(0.5)
end
if not _0xEF5A then
helper.feature.set(false)
end
return
end
end
_0xE5F1.walk_only = _0xDBC8 =="teams"if _0x05DF =="Obby"then
if not _0x70AB(_0xDBC8, _0x22A8) and _0x22A8() then
task.wait(3)
end
return
endwhile _0x22A8() do
local _0x5CD3, _0x8DC9 = _0xA834()
if _0x8DC9 and _0xDF24.find_board(_0x8DC9.Position) then
_0xE5F1.on_status("Shape match", _0x816E)
local _0xEF5A = _0xDF24.enabled
if not _0xEF5A then
_0xDF24.set(true)
end
while _0x22A8() do
task.wait(0.5)
end
if not _0xEF5A then
_0xDF24.set(false)
end
return
elseif #_0x85A0() > 0 then
_0xE5F1.on_status("Gem challenge", _0x816E)
local _0xEF5A = _0x4F3C.enabled
if not _0xEF5A then
_0xA65A(true)
end
while _0x22A8() do
task.wait(0.5)
end
if not _0xEF5A then
_0xA65A(false)
end
return
elseif _0x7CE0() then
_0x70AB(_0xDBC8, _0x22A8)
return
end
_0xE5F1.on_status("Play this one yourself", _0x816E .." is not supported yet")
task.wait(1)
end
end
local function _0x8C13(_0xC1F1: _0x3033)
local function _0xE575(): boolean
return _0xE5F1.enabled and _0xE5F1.run_id == _0xC1F1
end
local _0x4A55: { [string]: _0x3033 } = {}
local _0xA10D: { [string]: _0x3033 } = {}
local _0xB78B: Instance? = nil
local _0x71A5 =""while _0xE575() do
local _0x1ED2, _0x816E = _0xA93B()
local _0xDBC8 = _0x8451()
if not _0xDBC8 or not _0x1ED2 then
_0xB78B = nil
end
if _0xDBC8 and _0x1ED2 and not (_0xB78B == _0x1ED2 and _0x71A5 == _0x816E) then
_0xB78B, _0x71A5 = _0x1ED2, _0x816E
_0xF766(_0xDBC8, function()
local _0xDFD2, _0xFD6B = _0xA93B()
return _0xE575() and _0xDFD2 == _0x1ED2 and _0xFD6B == _0x816E and _0xBA74(_0x0FB9.Name) ~= nil
end)
_0xE5F1.walk_only = false
continue
end
if not _0xDBC8 then
local _0xCE35 = falsefor _0x5CD3, _0x7C16 in { _0x8C95[2], _0x8C95[1] } do
if _0xCCC2 or _0xC58C(_0x7C16.name) or os.clock() < (_0xA10D[_0x7C16.name] or 0) then
continue
end
_0xCE35 = true
_0xA10D[_0x7C16.name] = os.clock() + _0xE778
local _0x8F43, _0x8DC9 = _0xA834()
if _0x8F43 and _0x8DC9 and _0x2F37(_0x7C16.name, _0x8DC9.Position) then
local _0x58BB = _0x8F43:GetPivot()
_0xCCC2 = true
local _0xEB22, _0xB490, _0x693B = pcall(_0xC21D, _0x7C16)
_0xCCC2 = false
if _0xEB22 and _0xB490 then
_0x4A55[_0x7C16.name] = 0
_0xE5F1.on_status(_0x693B,"")
_0xE5F1.on_notice(_0x693B,"Auto Farm")
else
if _0x8F43.Parent and _0x8DC9.Parent then
_0x8F43:PivotTo(_0x58BB)
end
_0x4A55[_0x7C16.name] = (_0x4A55[_0x7C16.name] or 0) + 1
if _0x4A55[_0x7C16.name] >= _0x4EB9 then
_0x4A55[_0x7C16.name] = 0
_0xA10D[_0x7C16.name] = os.clock() + _0x8524
end
end
break
end
end
if not _0xCE35 then
_0xE5F1.on_status("Waiting","Looks for the bag and statue, then plays the next challenge")
end
end
task.wait(0.5)
end
_0xE5F1.on_status("Off","Auto Farm is stopped")
end
_0xE5F1.get_finish = _0x7CE0
_0xE5F1.can_move = _0xC8A9local _0xA274 = 0.4
local _0x1F0B = 0
function _0xE5F1.set_say_death(enabled: boolean)
_0x1F0B += 1
local _0x53C4 = _0x1F0B
if not enabled then
return
end
task.spawn(function()
local _0x1ED2: Instance?, _0xA1C4 = nil,""local _0x6209: { [string]: string }, bots: { [string]: boolean }, dead: { [string]: _0x3033 } = {}, {}, {}
local _0x88CF: string?, is_merge, is_said, has_begun = nil, false, false, false
while _0x1F0B == _0x53C4 do
local _0xDFD2, _0xFD6B, _0x05DF = _0xA93B()
if _0xDFD2 ~= _0x1ED2 or _0xFD6B ~= _0xA1C4 then
_0x1ED2, _0xA1C4, _0x88CF, is_said, has_begun = _0xDFD2, _0xFD6B, nil, false, false
table.clear(_0x6209)
table.clear(bots)
table.clear(dead)
end
local _0x9923 = _0x9B43:FindFirstChild("ChallengePlayers")
if _0x1ED2 and _0x9923 and _0x05DF ~="Obby"and not is_said then
has_begun = has_begun or _0x4E03()
for _0x5CD3, _0xEC84 in _0x9923:GetChildren() do
if not _0x6209[_0xEC84.Name] and not dead[_0xEC84.Name] then
local _0xCA6A = _0xEC84:FindFirstChild("NPC")
_0x6209[_0xEC84.Name] = tostring((_0xEC84 :: any).Value)
bots[_0xEC84.Name] = _0xCA6A ~= nil and (_0xCA6A :: any).Value == true
end
end
if not _0x88CF and _0x6209[_0x0FB9.Name] then
_0x88CF, is_merge = _0x6209[_0x0FB9.Name], _0x8451() =="merge"end
local _0xB60A = _0x9B43:FindFirstChild("NPCs")
for _0x59CC in _0x6209 do
if dead[_0x59CC] or not has_begun then
continue
end
local _0xA163 = _0x1B9C:FindFirstChild(_0x59CC)
local _0x8F43 = if _0xA163 then (_0xA163 :: any).Character
elseif bots[_0x59CC] then (_0xB60A and _0xB60A:FindFirstChild(_0x59CC)) or _0x9B43:FindFirstChild(_0x59CC) else nil
local _0x19C1 = _0x8F43 and _0x8F43:FindFirstChildOfClass("Humanoid")if (_0x19C1 and _0x19C1.Health <= 0) or (_0x05DF =="Fight"and not _0x9923:FindFirstChild(_0x59CC)) then
dead[_0x59CC] = os.clock()
end
end
local _0x0355 = dead[_0x0FB9.Name]
if _0x0355 and _0x88CF and os.clock() - _0x0355 > _0xA274 then
is_said = truelocal _0x74A6 = 0
for _0x5CD3, _0xEC84 in _0x9923:GetChildren() do
if _0xEC84.Name ~= _0x0FB9.Name then
_0x74A6 += 1
end
end
if _0x74A6 > 0 then
local _0x0EB9 = 1
for _0x59CC, _0xBD41 in dead do
if _0x59CC ~= _0x0FB9.Name and _0xBD41 < _0x0355 and (is_merge or _0x6209[_0x59CC] == _0x88CF) then
_0x0EB9 += 1
end
end
local _0x693B = _0xE706(_0x0EB9) .." to die".. (if is_merge then""else" in my team")
local _0xD616, _0x2D5E = _0xAA9C(_0x693B)
_0xE5F1.on_notice(if _0xD616 then"Said in chat"else"Not said in chat", if _0xD616 then _0x693B else _0x2D5E)
end
end
end
task.wait(0.1)
end
end)
endlocal _0x4560 = 0
function _0xE5F1.set_say_place(enabled: boolean)
_0xE5F1.say_place = enabled
_0x4560 += 1
local _0x53C4 = _0x4560
if not enabled then
return
end
task.spawn(function()
local _0x1ED2: Instance?, _0xAC85: any, _0xDBC8, is_said = nil, nil,"", false
local _0x4852: _0x3033?, _0x0EB9 = nil, 1
while _0x4560 == _0x53C4 do
local _0xDFD2 = _0xA93B()
local _0x1FA6 = if _0xDFD2 then _0x7CE0() else nil
if _0xDFD2 ~= _0x1ED2 or (_0x1FA6 and not _0xAC85) then
_0x1ED2, _0xAC85, is_said, _0x4852 = _0xDFD2, nil, false, nil
local _0xB8A3 = _0x8451()
if _0x1FA6 and _0xB8A3 then
_0xAC85, _0xDBC8 = _0x7228(_0x1FA6, _0xB8A3), _0xB8A3
end
end
if _0xAC85 and not is_said then
_0xAC85.update()
local _0x1505 = os.clock() - _0xAC85.own_last_seen
if _0x1505 > 5 or not _0x4E03() then
_0x4852 = nil
elseif not _0x4852 then
_0x4852, _0x0EB9 = os.clock(), _0xAC85.get_place()
endif _0x4852 and (_0xAC85.has_finished() or (_0x1505 < 0.15 and os.clock() - _0x4852 > 0.6)) then
is_said = true
local _0x693B ="I finished ".. _0xE706(_0x0EB9) .. (if _0xDBC8 =="teams"then" on my team"else"")
local _0xD616, _0x2D5E = _0xAA9C(_0x693B)
_0xE5F1.on_notice(if _0xD616 then"Said in chat"else"Not said in chat", if _0xD616 then _0x693B else _0x2D5E)
end
end
task.wait(0.1)
end
end)
end
function _0xE5F1.set(enabled: boolean)
_0xE5F1.enabled = enabled
_0xE5F1.run_id += 1
_0xE5F1.walk_only = false
if enabled then
local _0xC1F1 = _0xE5F1.run_id
task.spawn(function()
local _0xEB22, _0x693B = pcall(_0x8C13, _0xC1F1)
if not _0xEB22 then
_0xE5F1.walk_only = false
_0xE5F1.on_status("Auto Farm stopped", tostring(_0x693B))
end
end)
end
end
endlocal _0x78D5 = {
enabled = false, _0xC1F1 = 0, is_playing = false,on_arrival = {} :: { [string]: (() -> boolean) -> () },
on_status = function(_0x5CD3: string, _0x5CD3: string) end,
}
dolocal _0x104E = {
{
_0x03CA ="Boot Camp", _0x31DD = 3,
_0x0939 ="Team2,-2.43,-2.86,1.08,16.69,0.41,7.82,R,2.7053,0;Part,-2.34,-3.02,0.98,0.05,34.2,31.65,U,-0.6109,0;Meshes/grassformoj,14.97,-3.04,17.46,43.99,0.03,42.91,R,0.2618,0;Part,23.66,5.05,25.36,22.3,0.6,3,R,1.8326,0;Meshes/grasspatch3,18.29,-3.02,39.17,22.84,0.05,12.85,R,-3.0543,0;Part,18.76,5.05,44.24,12.3,0.6,3,R,-1.7453,0;top,11.43,8.93,51.25,0.1,2.5,2.5,U,2.0071,0;RopeShaftRoundSmoothBase,6.54,11.12,61.55,1.1,2.01,0.8,R,-0.9090,0;RopeShaftRoundSmoothBase,7.76,11.64,63.13,0.2,2.06,0.2,R,-0.9090,0;RopeShaftRoundSmoothBase,9.03,12.27,64.75,0.2,2.28,0.2,R,-0.9091,0;RopeShaftRoundSmoothBase,10.48,13.14,66.61,1.1,2.72,0.8,R,-0.9090,0;RopeShaftRoundSmoothBase,11.89,15.3,68.43,0.2,3.56,0.2,R,-0.9091,0;top,14.79,22.13,72.13,0.1,2.5,2.5,U,-1.9199,0;top,9.77,24.32,80.95,0.1,2.5,2.5,U,1.1345,0;Part,-12.64,-3.02,97.84,0.06,34.21,27.24,U,-0.0000,0;Union,-22.01,5.68,93.5,0.68,7.14,7.14,R,-1.5708,0;Meshes/grassformoj,-34.43,-3.03,91.8,44,0.04,42.91,R,-2.6180,0;Union,-41.18,-2.2,94.15,3.43,7.14,7.14,U,-2.1893,0.09;Part,-41.15,-1.36,94.05,1.75,7.2,7.55,U,2.9843,-0.04;Union,-46.14,2.77,85.22,0.68,7.14,7.14,R,1.4835,0;Union,-59.05,-2.2,84.6,3.43,7.14,7.14,U,0.6032,0.09;Meshes/grassformoj,-62.96,-3.03,73.15,44,0.04,42.91,R,3.0543,0;Meshes/grassformoj,-73.27,-3.03,40.35,33.4,0.04,38.81,R,2.0071,0;Meshes/grassformoj,-57.87,-3.03,6.93,44,0.04,42.92,R,-1.5708,0;Part,-63.08,12.9,12.14,22.3,0.6,3,R,-2.5307,0;Meshes/grassformoj,-35.19,-3.03,17.42,44,0.04,42.92,R,0.2618,0;Part,-43.03,5.05,13.52,12.3,0.6,3,R,-0.5236,0;top,-37.87,8.93,16.05,0.1,2.5,2.5,U,2.0071,0;top,-29.45,14,15.87,0.1,2.5,2.5,U,-0.3468,0;Meshes/log1,-30.11,24.54,25.49,0.97,9.66,1.02,L,1.4856,0;Team2,-2.43,-2.86,1.08,16.69,0.41,7.82,R,2.7053,0;Team1,-2.43,-2.86,1.08,16.69,0.41,7.82,R,2.7053,0;Part,-2.34,-3.02,0.98,0.05,34.2,31.65,U,-0.6109,0;Meshes/grassformoj,14.97,-3.04,17.46,43.99,0.03,42.91,R,0.2618,0;top,16.39,2.33,22.76,4.95,0.25,4.95,R,1.5708,0;Meshes/grasspatch3,18.29,-3.02,39.17,22.84,0.05,12.85,R,-3.0543,0;Part,18.76,5.05,44.24,12.3,0.6,3,R,-1.7453,0;top,11.43,8.93,51.25,0.1,2.5,2.5,U,2.0071,0;top,3.29,13.98,57.35,0.1,2.5,2.5,U,-2.0071,0;RopeShaftRoundSmoothBase,10.48,13.14,66.61,1.1,2.72,0.8,R,-0.9090,0;RopeShaftRoundSmoothBase,13.83,18.38,70.92,1.1,5.29,0.8,R,-0.9090,0;top,14.79,22.13,72.13,0.1,2.5,2.5,U,-1.9199,0;top,9.77,24.32,80.95,0.1,2.5,2.5,U,1.1345,0;Part,-12.64,-3.02,97.84,0.06,34.21,27.24,U,-0.0000,0;Union,-22.01,5.68,93.5,0.68,7.14,7.14,R,-1.5708,0;Meshes/grassformoj,-34.43,-3.03,91.8,44,0.04,42.91,R,-2.6180,0;Part,-41.15,-1.36,94.05,1.75,7.2,7.55,U,2.9843,-0.04;Union,-41.18,-2.2,94.15,3.43,7.14,7.14,U,-2.1893,0.09;Union,-59.05,-2.2,84.6,3.43,7.14,7.14,U,0.6032,0.09;Meshes/grassformoj,-62.96,-3.03,73.15,44,0.04,42.91,R,3.0543,0;top,-66.98,2.36,59.98,4.95,0.25,4.95,R,1.8326,0;top,-68.08,6.86,58.93,3.95,0.25,3.95,R,1.4835,0;top,-71.44,12.88,59.91,0.1,2.5,2.5,U,-2.3562,0;RopeShaftRoundSmoothBase,-78.81,11.12,52.4,1.1,2.01,0.8,R,1.5345,0;top,-78.46,22.13,39,0.1,2.5,2.5,U,0.5236,0;top,-72.57,24.32,29.82,0.1,2.5,2.5,U,-1.5708,0;top,-73.27,13.98,17.44,0.1,2.5,2.5,U,0.0000,0;Part,-63.08,12.9,12.14,22.3,0.6,3,R,-2.5307,0;Meshes/grassformoj,-57.87,-3.03,6.93,44,0.04,42.92,R,-1.5708,0;Part,-43.03,5.05,13.52,12.3,0.6,3,R,-0.5236,0;top,-37.87,8.93,16.05,0.1,2.5,2.5,U,2.0071,0;Meshes/log1,-30.11,24.54,25.49,0.97,9.66,1.02,L,1.4856,0",
_0x69E0 ="g0 0 0 0;g12 7 0 9;g11 25 0 28;g10 24 0 25;g10 26 0 19;g12 30 0 24;g12 27 0 24;g10 23 0 22;g10 24 0 25;g10 21 0 24;g11 20 0 32;g12 15 0 34;j10 12 0 25;g2 4 29 9;a10 14 76 28;a11 16 40 36;a12 14 -15 33;j7 7 -23 17;a3 6 45 14;a12 15 81 35;a10 14 24 29;a11 16 -20 32;g12 3 -52 37;g10 0 -15 33;a12 1 4 35;a10 -1 -29 33;a11 -6 -84 37;g10 -8 -64 32;j2 0 0 0;a10 -9 98 35;a10 -8 46 33;g12 -7 1 36;g11 -13 21 34;g10 -17 -6 27;j2 0 0 0;a8 -18 91 28;a12 -19 50 32;a12 -18 -2 31;g10 -16 -37 28;g11 -23 -21 33;j10 -14 1 21;a2 -6 33 9;a10 -19 77 27;a12 -19 35 32;a11 -9 -16 35;a10 2 -60 33;g12 11 -18 34;g12 19 6 34;g10 17 9 25;g11 20 15 26;g12 20 19 24;j3 3 4 4;a7 15 77 20;a12 23 61 28;g10 19 12 25;g10 1 10 34;j8 -11 0 16;a3 -10 49 13;a10 -20 70 25;a12 -18 31 32;a10 -14 -15 29;g12 -26 -71 28;j8 -19 -23 6;a3 -16 49 3;a12 -37 75 4;a10 -31 23 5;a12 -37 -24 3;a11 -37 -77 -7;a10 -33 -114 2;g12 -33 -142 15;j3 -4 1 2;a9 -27 89 16;a11 -33 54 17;a10 -30 4 15;a12 -32 -44 17;a11 -32 -98 18;a11 -28 -127 16;a10 -25 -174 22;g11 -26 -40 25;g12 -29 1 26;g12 -28 0 24;j3 -4 0 4;a7 -22 80 17;a11 -34 59 13;g10 -33 10 3;a12 -36 -36 3;g12 -37 -91 1;g10 -35 -22 0;g11 -36 0 -7;j4 -4 0 0;a8 -32 87 -2;a10 -32 49 1;a12 -37 6 3;a10 -32 -36 2;g10 -32 -52 -5;g10 -31 -10 -10;g10 -29 4 -16;j1 0 0 0;a10 -29 97 -21;a12 -31 49 -22;g12 -28 -6 -25;g11 -24 -15 -21;j9 -19 1 -9;a3 -14 50 -7;a10 -30 69 -11;a12 -35 32 -11;a10 -31 -16 -11;a10 -29 -58 -16;a11 -31 -110 -18;g10 -28 -91 -14;g12 -31 0 -21;g12 -17 -5 -32;j1 0 0 0;a9 -14 89 -30;a10 -14 50 -28;a11 -14 8 -35;a10 -9 -35 -30;a10 -6 -74 -32;a12 -3 9 -37;a10 -1 -29 -32;g12 1 -46 -37;g11 5 3 -39;j0 -1 -22 7;a12 4 110 -42;a10 -6 37 -31;a12 -22 -7 -30;g8 -35 -31 -11;j16 5 2 -19;a7 -7 84 -5;a11 -7 75 -1;a10 -3 22 2;a11 -23 -17 11;g11 -26 -70 6;j9 0 -5 0;a1 0 34 -1;a10 -19 74 2;g12 -35 37 5;g12 -6 -21 1;g10 -7 -3 -2;j9 -26 0 -10;a2 -9 33 -5;a12 -29 83 -23;a10 -22 29 -24;a10 -21 -11 -24;a12 -16 -62 -34;g10 -8 -95 -31;j6 -3 -4 -15;a4 -2 53 -17;a11 0 74 -36;a10 -2 23 -32;a10 -4 -15 -32;g12 -1 -45 -35;j5 1 0 -8;a7 1 76 -24;a10 -1 55 -31;g11 0 13 -13;g10 0 -24 0;g12 15 2 -23;g10 20 17 -25;j0 -4 -17 4;a12 26 108 -34;a10 18 35 -27;a10 16 -4 -27;a11 19 -55 -32;g12 16 -42 -34;j7 5 1 -15;a5 3 64 -21;a10 -1 63 -32;a12 -4 24 -39;a11 -7 -30 -35;a12 -9 -83 -36;a10 -3 -113 -32;g11 15 -137 -34;j7 10 5 -12;a5 14 63 -16;a10 21 63 -25;a12 23 24 -28;a10 22 -24 -26;a11 25 -73 -26;g10 26 -70 -18;g12 34 -4 -13;j2 0 0 0;a8 31 89 -8;a12 36 54 -10;a10 31 4 -8;a10 31 -35 -7;a11 37 -90 -4;a12 37 -144 -1;a10 32 -166 5;g12 34 -32 15;g14 15 1 41;j8 19 0 14;a2 8 34 7;a10 25 76 20;g10 25 37 19;g10 30 15 12;j2 0 0 0;a8 32 90 7;a11 35 50 9;a11 30 2 12;g10 32 -39 9;j8 22 -28 3;a2 11 34 1;a11 35 82 -4;a12 36 34 -12;a10 30 -14 -9;g10 26 -31 14;j2 0 0 0;a9 15 100 34;a11 4 44 32;g10 2 4 32;j6 0 -1 11;a4 -3 50 12;a11 -14 77 34;a12 -5 24 37;g10 -5 -22 32;j6 -2 -1 14;a4 0 46 13;a12 1 79 37;a10 1 25 32;a10 4 -14 32;a11 8 -65 37;a12 6 -120 36;a10 4 -144 32;a12 3 -219 37;g11 3 -206 38;g12 5 8 37",
},
{
_0x03CA ="Cave Chaos", _0x31DD = 3,
_0x0939 ="Team1,0.72,-2.83,-2.55,16.69,0.41,7.82,L,-1.1278,0;Part,4.38,-11.18,-3.22,14.5,16.35,18.65,R,0.9646,0;Part,-5.33,-11.2,-1.3,26.65,16.35,9.7,R,1.1741,0;Part,-11.59,-11.1,1.61,17.38,16.38,1.53,R,1.1741,0;Part,-19.57,-7.75,8.2,12.23,16.38,1.53,R,-2.5347,0;Part,-23.68,-7.9,15.78,12.21,16.36,10.51,R,2.7187,0;Part,-18.66,-7.75,18.04,12.24,16.39,1.54,R,2.7187,0;Part,-16.76,0.53,30.84,6.45,1.95,0.2,R,-0.8069,0;Part,-15.85,0.53,32.43,7.45,1.05,0.2,R,-0.8767,0;Part,-14.46,0.53,33.42,6.45,1.65,0.2,R,-0.8592,0;Part,-12.23,-7.75,45.26,12.24,16.39,1.54,R,-1.4875,0;Part,-11.52,-7.9,48.36,11.31,16.36,5.81,R,-1.4875,0;Part,-7.72,-7.9,52.61,12.21,16.36,10.51,R,-2.5173,0;Part,-3.26,-7.75,49.39,12.22,16.37,1.52,R,-2.5173,0;Meshes/Bush,-2.41,-2.24,48.75,4.73,4.97,4.97,R,-0.2658,0;Meshes/rock,3.04,-7.26,54.43,8.01,17.83,11.14,R,-2.7091,0;Part,8.13,-1.53,66.51,17.75,1.95,0.2,U,3.0852,0;Part,18.3,-12.1,62.95,12.29,16.44,1.59,R,-0.4403,0;Part,25.9,-12.25,66.75,12.61,16.36,16.51,R,-0.4403,0;Part,24.33,-12.1,55.96,8.49,16.44,1.59,R,-1.1210,0;Part,24.44,0.13,43.52,6.45,1.65,0.2,R,-0.2482,0;Meshes/rock,31.2,-3.86,37.75,6.85,15.25,9.53,R,-1.8366,0;Meshes/rocks,30.62,-4.38,37,11.83,10.81,6.89,L,1.2006,0.08;Meshes/rocks,34.93,-5.52,26.06,6.11,10.5,3.99,R,2.9575,0;Part,40.82,-7.25,18.1,12.23,16.38,1.53,R,0.9210,0;Part,52.83,-7.25,16.34,19.2,16.4,1.55,R,-0.9814,0;Part,50.79,-7.42,10.71,19.27,16.4,10.07,R,-0.9814,0;Meshes/rocks,65.67,-7.3,1.31,12.96,6.85,7.99,R,1.8286,0;Part,76.75,-5.04,-0.66,31.82,1.22,1.57,L,-2.9711,0;Part,75.49,-5.58,0.6,34.25,1.85,1.55,L,-2.9711,0;Part,73.79,-1.7,20.64,31.3,1.85,1.55,L,0.6941,0;Part,74.42,-1.54,21.44,31.82,1.22,1.57,L,0.6941,0;Part,74.26,-1.42,22.83,30.97,1.82,1.52,L,-2.4305,0;Part,60.61,-4.25,35.24,5.67,16.37,6.47,R,0.7814,0;Part,62.79,3.99,41.92,12.5,1.95,0.2,R,0.0855,-0.07;Part,65.15,3.67,51.37,0.2,28.3,6.85,U,0.0796,0.02",
_0x69E0 ="g0 0 0 0;g21 -9 0 -2;g11 -30 0 -1;g10 -33 0 -2;g10 -34 0 1;g11 -35 -1 5;g10 -33 1 8;g12 -33 0 16;g12 -33 2 20;g11 -33 12 18;j0 5 -17 -3;a12 -36 110 24;a10 -24 36 21;a11 -22 -6 29;a10 -18 -48 27;g11 -13 -21 31;g10 -7 -3 31;g11 -10 1 37;g10 -6 0 32;g10 2 0 31;g12 6 0 39;g10 4 2 31;g12 5 18 38;j0 -1 -17 -6;a10 5 100 37;a11 11 47 36;a10 16 -3 28;a12 16 -52 33;g12 8 -73 37;g11 6 -16 38;g10 4 1 32;g10 5 0 33;j9 5 0 20;a3 4 48 16;a11 16 76 34;a12 19 22 31;a12 20 -32 32;a11 20 -85 32;g12 22 -33 31;g12 30 -2 22;g10 30 -1 12;g10 31 0 12;g10 29 2 14;g11 30 1 23;g11 23 0 23;g11 26 -21 27;g12 26 23 28;g11 20 2 31;g11 17 -1 29;g11 17 -6 32;j2 0 0 0;a8 15 89 29;a12 18 56 34;a12 16 0 32;a11 15 -53 34;a12 23 -105 29;g10 28 -5 16;j0 -5 -18 -2;a12 42 110 2;a11 34 39 -15;a10 30 -9 -11;a12 36 -60 -9;g12 33 -113 -18;g11 32 -15 -21;g10 27 -4 -16;g11 24 1 -23;g11 18 0 -33;g11 12 1 -36;g11 9 2 -32;j4 2 0 -10;a7 5 77 -26;a10 2 57 -32;a10 -3 17 -32;a11 -6 -24 -33;a11 -7 -73 -35;g10 1 25 -18;g11 20 4 -31;j4 4 0 -3;a8 24 90 -23;a12 23 50 -28;a10 15 2 -28;a12 15 -47 -34;g11 17 -59 -34;g12 17 -16 -32;j5 5 1 -9;a7 12 77 -24;a11 13 62 -35;a12 15 9 -34;a10 14 -35 -29;a10 18 -75 -27;g12 24 -61 -30;g10 26 -14 -21;j1 0 0 0;a10 31 98 -18;a12 30 49 -22;a10 27 -1 -18;a12 33 -51 -17;g11 37 -69 -11;g10 31 4 -8;g10 31 0 -9;g12 35 0 -16;g10 27 0 -17;g10 23 0 -22;g11 27 0 -28;g10 23 0 -21;g12 31 0 -24;g12 31 -1 -22;g11 32 -1 -21;j9 17 0 -12;a3 13 49 -10;a10 23 70 -22;a10 23 30 -22;a10 22 -9 -23;a12 25 -60 -28;a11 28 -113 -26;g13 31 -65 -25;g11 28 0 -22;g10 27 0 -17;g10 28 -18 -17;g11 36 -5 -4;g12 31 9 20;g10 23 4 22;j7 11 3 11;a3 10 48 12;a12 24 76 29;a10 20 22 26;a10 17 -17 26;a11 7 -70 37;g11 3 -66 26;j3 1 0 3;a7 0 75 18;a10 -14 55 28;a11 -22 14 31;a10 -15 -30 28;g10 -15 -57 28;g12 -20 0 32;g10 -20 6 23;g11 -28 9 25;g11 -23 8 21;g11 -27 10 24;g10 -24 9 21;g10 -23 8 21;g12 -19 11 32;g10 -18 9 25;j1 0 0 0;a9 -21 89 24;a12 -29 56 26;a11 -26 0 25;a10 -17 -42 27;g12 -11 -57 37;g10 -2 9 31;g11 -2 -1 38;g10 2 -2 33;g11 9 -2 30;g11 2 -2 39;g12 -2 -3 37;g10 6 -2 31;g11 14 -1 36;g11 12 2 30",
},
{
_0x03CA ="Colosseum Climb", _0x31DD = 3,
_0x0939 ="Floor,0.38,-21.36,-0.7,36.7,107.2,107.8,U,1.6581,0;Part,-15.14,-3.5,-6.55,12.12,8.23,8.85,R,2.7053,0;Part,-18.55,7.5,-8.7,11.12,2.23,0.85,R,2.7053,0;top,-31.67,19.44,-12.68,4.95,0.25,4.95,R,-0.9601,0;Part,-35.09,22.49,-16.52,21.46,0.41,2.93,R,-0.4363,0;Truss,-31.41,31.81,-25.41,2,14.2,2,R,-0.9601,0;Part,-22.25,38.54,-31.81,21.46,0.41,2.93,R,-0.9601,0;Plank_Light,-14.98,38.86,-38.18,12.72,0.24,3.52,L,-3.0932,0;Plank_Light,9.52,38.88,-38.34,14.67,0.24,4.07,L,3.0152,0;Part,16.16,38.55,-35.17,21.46,0.41,2.93,R,1.1343,0;Part,27.06,38.56,-28.6,6.16,0.41,2.93,R,0.6109,0;top,33.46,43.12,-19.16,3.95,0.25,3.95,R,0.2618,0;Part,37.43,44.79,-13.28,1.87,5.86,2.52,R,0.0873,0;Truss,38.32,50.69,-2.37,2,7.95,2,R,-3.0543,0;Part,38.85,54.62,2.93,8.97,0.41,2.93,R,0.0873,0;LineSegment,27.21,52.97,20.7,1.7,1.65,1.55,L,0.6709,0;LineSegment,25.93,52.91,21.72,1.55,1.65,1.55,L,0.6711,0;LineSegment,24.71,52.86,22.68,1.55,1.65,1.55,L,0.6709,0;LineSegment,22.27,52.84,24.62,1.55,1.65,1.55,L,0.6709,0;LineSegment,21.06,53.58,25.58,1.55,0.2,0.55,L,0.6711,0;LineSegment,19.83,52.89,26.56,1.55,1.65,1.55,L,0.6711,0;LineSegment,18.61,52.95,27.53,1.55,1.65,1.55,L,0.6709,0;LineSegment,17.42,53.75,28.47,1.55,0.2,0.55,L,0.6709,0;LineSegment,16.21,53.84,29.43,1.55,0.2,0.55,L,0.6711,0;LineSegment,13.73,53.38,31.4,1.56,1.65,1.55,L,0.6711,0;LineSegment,12.57,53.53,32.32,1.4,1.65,1.56,L,0.6709,0;LineSegment,10.06,54.63,34.31,5.21,0.2,0.56,L,0.6709,0;Plank_Light,2.69,54.93,38.36,18.72,0.24,4.42,R,-1.0472,0;Part,-2.23,54.6,38.67,10.51,0.41,2.93,R,-1.4835,0;Part,-9.74,54.62,37.85,6.68,0.41,2.93,R,1.1343,0;top,-18.3,59.2,33.19,3.95,0.25,3.95,R,0.1745,0;Part,-31.73,70.69,21.9,21.46,0.41,2.93,R,0.6109,0;Part,-36.18,71.02,15.65,0.25,28.3,4.65,U,-2.5307,0",
_0x69E0 ="g0 0 0 0;g11 -4 0 -5;g10 -23 0 -21;g10 -26 0 -22;j3 -5 0 -4;a7 -21 74 -14;a12 -34 64 -16;a12 -36 9 -15;a11 -35 -44 -11;g12 -35 -45 -7;g10 -31 17 -9;j5 -12 5 -3;a5 -19 60 -4;a10 -34 67 -1;g11 -36 24 -1;g10 -33 0 -7;j2 0 0 0;a8 -30 87 -11;a12 -35 52 -11;a10 -32 3 -9;g12 -33 -34 -13;j1 0 0 0;a9 -25 92 -21;a11 -26 53 -27;a10 -30 2 -12;g12 -29 -37 -24;j2 0 0 0;a8 -12 89 -29;a12 -17 54 -33;a10 -9 5 -31;a11 -3 -43 -36;g10 18 -42 -27;j2 0 0 0;a10 25 99 -27;a12 1 39 -28;c10 0 23 -2;c11 0 26 0;c10 0 23 0;c12 0 26 0;c12 0 26 0;c11 0 25 0;c10 0 24 0;g12 12 36 -17;j0 -4 -21 5;a12 25 112 -36;a11 20 37 -30;a10 23 -10 -24;a12 32 -59 -16;g10 29 -88 -13;g10 27 22 -18;j0 -5 -18 3;a12 36 110 -23;a10 27 37 -16;a10 24 -2 -22;a11 25 -53 -28;g10 25 -72 -22;g12 34 -16 -11;g12 37 2 -5;g11 39 0 -5;g12 35 0 -4;g10 33 0 -3;j5 11 0 -1;a5 21 62 -1;a12 37 68 -2;a10 33 16 -1;a11 36 -32 -2;a10 34 -73 -1;g10 33 -41 0;g12 37 0 5;j8 21 0 4;a2 10 34 2;a12 36 85 10;a11 36 31 7;a10 31 -14 5;a12 36 -65 11;g10 31 -69 11;j3 6 -1 3;a8 26 83 14;a11 28 54 18;a10 28 12 18;a10 25 -28 20;a10 29 -68 13;g11 34 -61 10;g10 28 2 19;g12 23 0 28;g10 21 0 27;j10 17 0 20;a2 7 34 8;a11 22 83 29;a10 21 32 26;a12 23 -12 28;g12 21 -49 33;j1 0 0 0;a10 16 97 33;a10 19 46 27;a11 18 5 27;g11 16 -45 33;g10 9 5 32;j0 -1 -17 -5;a12 9 107 41;a11 7 41 36;a12 4 -12 37;a12 6 -69 39;c11 4 -56 28;c10 0 23 0;c10 0 23 0;c11 0 23 0;c11 0 24 0;c10 0 24 0;g13 1 11 16;g12 0 2 37;g10 -2 1 34;g10 -2 1 33;g10 -1 0 32;g12 -6 1 35;j6 -6 3 16;a4 -8 52 16;a10 -17 66 27;a11 -17 28 32;a12 -16 -24 34;g10 -13 -17 29;j0 2 -17 -5;a10 -17 103 35;a12 -23 44 27;a10 -25 -3 20;a11 -31 -52 21;a12 -27 -106 25;g10 -22 -106 23;g12 -28 5 25;g10 -25 0 21;g11 -30 -1 25;g12 -27 0 26;g12 -26 1 25;g10 -26 1 23;g11 -28 2 22;g10 -26 2 19;g12 -32 3 24;g12 -27 3 26;g11 -27 4 23;g10 -28 9 18;g10 -27 3 20;g12 -34 0 18;g12 -33 0 17;g10 -30 0 11;g11 -37 0 11;g12 -35 0 0;g10 -34 -3 -6;g12 -36 -2 -2;g10 -32 0 -2;g10 -33 0 -3;g11 -37 1 -4;g10 -32 0 -5;j9 -21 0 -6;a1 -11 34 -3;a10 -30 76 -11;a10 -29 36 -13;a10 -28 -2 -16;g12 -31 -55 -23;g10 -27 17 -19;j0 5 -17 3;a12 -39 108 -18;a10 -31 35 -8;c11 -28 17 -6;c10 0 23 -1;c10 0 22 0;g10 -2 21 -1;g12 -29 3 -26;g12 -29 3 -23;g11 -29 0 -23;g10 -27 0 -22;g12 -25 0 -24;g12 -27 0 -29;g11 -23 0 -27;g12 -23 0 -28;g10 -19 -1 -26;g12 -21 5 -34;g11 -18 2 -30;g10 -14 0 -25",
},
{
_0x03CA ="Construct Course", _0x31DD = 3,
_0x0939 ="Floor,14.62,-3.53,28.77,82.85,1.07,82.8,R,3.1067,0;Conveyor,4.61,3.1,9.72,6.7,0.05,6.75,R,-1.1345,0;top,10.62,6.88,21.01,4.95,0.25,4.95,R,1.9010,0;Conveyor,20.67,9.23,29.02,6.6,0.05,6.75,R,-0.6109,0;Part,41.14,11.56,30.72,23.6,0.55,23.8,R,1.5708,0;Part,45.5,20.99,36.25,2.25,0.25,16.55,R,0.0000,0;Part,51.87,25.56,36.12,2.15,0.55,12.5,R,1.5708,0;Part,57.47,25.05,33.62,8.77,0.15,6.65,R,-1.5708,0;Part,57.47,25.11,33.96,3.31,1.33,0.16,R,1.8368,0;Part,59.3,25.16,33.11,0.06,0.66,0.66,U,-2.8754,0;Part,71.37,28.6,29.07,2.25,0.25,22.45,R,-2.7554,-0.08;Part,71.96,28.71,28.86,1.9,0.76,0.38,U,0.3863,0.08;Part,78.6,30.11,26.04,1.9,0.76,0.38,U,0.3863,0.08;Part,78.3,41.23,19.57,1.77,1.64,18.5,R,-0.3894,0;Part,90.19,30.14,12.11,0.38,0.38,0.38,L,2.5145,-0.09;Part,93.87,29.52,6.71,2.25,0.25,39.7,L,-0.6271,0.09;Part,93.68,29.52,7.01,1.9,0.76,0.38,R,2.5145,-0.09;Part,98.53,28.8,0.31,1.9,0.76,0.38,R,2.5145,-0.09;Floor,129.33,-3.53,-47.95,81.45,1.07,82.8,R,1.5708,0;top,118.04,2.38,-30.07,4.95,0.25,4.95,R,1.5708,0;Part,116.81,7.18,-37.42,2.25,0.25,17.4,R,-1.3214,0.25;Part,106.5,15.79,-52.26,2.25,0.25,21.5,R,-0.4122,0.02;top,95.68,17.66,-56.05,3.95,0.25,3.95,R,2.6180,0;Part,89.08,21.53,-56.02,4,6.75,4,U,-2.3562,0;Part,81.57,1.03,-63.53,4,53.5,4,R,0.7854,0;Part,86.06,36.51,-53.97,28.15,1,0.15,U,0.2672,-0.04;Part,74.76,31.78,-49.12,4,6.75,4,U,0.7854,0;Part,70.96,5.03,-52.92,4,61.5,4,R,0.7854,0;Part,60.35,1.03,-42.32,4,53.5,4,R,0.7854,0;Part,57.97,24.78,-44.7,4,2.75,4,U,-2.3562,0;Part,54.89,29.62,-58.06,4,19.05,4,L,-2.3562,0;Part,44.46,40.85,-68.08,1.8,1,20,R,2.7319,0.17;Part,44.23,41.43,-68.04,2.25,0.25,20,R,2.7319,0.17;Part,50.18,43.46,-65.12,1.9,0.76,0.38,U,2.7318,0.17;Part,44.45,41.47,-67.98,1.9,0.76,0.38,U,2.7318,0.17;top,22.53,2.33,-57.01,4.95,0.25,4.95,R,1.6581,0;Conveyor,9.84,-2.99,-43.04,9.9,0.05,38.85,R,1.3090,0",
_0x69E0 ="g0 0 0 0;g10 1 0 1;g10 13 0 27;g10 14 0 30;j2 0 0 0;a8 15 90 30;a12 16 50 32;g10 15 2 30;g12 23 -16 53;j8 16 7 37;a3 12 53 28;a12 19 76 38;a10 16 22 27;a12 18 -22 31;g10 17 -65 29;g10 17 3 29;g10 20 18 24;j0 -4 -18 -3;a11 33 108 24;a10 27 39 20;a10 26 -3 19;a12 31 -52 21;g12 37 -52 22;g11 61 9 34;j2 0 0 0;a8 45 92 23;a11 31 48 8;a11 36 8 8;a10 33 -38 3;g10 32 -67 2;g12 35 5 -3;g10 32 0 -4;g11 40 0 -5;g12 36 0 0;g10 32 0 8;g10 31 0 12;g10 31 0 9;g12 36 0 8;j5 11 0 2;a6 25 75 8;a12 25 62 25;g12 -10 9 23;j8 -3 -7 15;a3 8 49 8;a12 31 73 -2;g12 36 24 -15;g10 31 -6 -11;g11 37 -5 -8;g12 36 -8 -11;g10 29 1 -12;j10 26 0 -10;g2 9 30 -4;a11 35 87 -11;a12 36 33 -12;a10 31 -14 -8;a10 33 -56 -4;g12 36 -25 -7;g11 34 5 -12;g12 35 8 -17;j2 0 0 0;a8 28 87 -14;a12 34 53 -15;a11 34 -1 -16;a12 34 -54 -15;g10 31 -34 -12;j8 18 -14 -10;a4 14 53 -10;a11 28 71 -23;g10 22 23 -23;j9 12 -12 -19;a3 8 50 -14;a12 19 77 -32;a11 18 24 -31;a11 18 -22 -28;a11 20 -72 -30;a10 20 -105 -25;g12 23 -91 -31;g11 23 -1 -30;g10 19 -3 -25;g12 22 -3 -31;g10 19 -3 -26;g10 19 -3 -27;g12 23 -4 -32;g11 21 -3 -28;g12 23 -2 -31;g10 20 -3 -27;g12 22 -4 -30;g11 23 -2 -29;g10 22 -2 -25;g12 24 -2 -29;g12 25 -3 -27;g10 24 -19 -23;j6 11 8 -11;a5 16 63 -15;a12 25 70 -27;a12 23 16 -30;a10 18 -28 -26;a11 19 -83 -32;a12 12 -137 -36;a10 8 -159 -31;a10 8 -208 -32;g12 12 -155 -35;j6 6 4 -17;a4 5 46 -14;a10 9 73 -32;a11 10 32 -34;g10 11 -14 -30;g12 16 11 -35;j8 7 10 -19;a2 2 38 -12;a10 3 75 -32;a12 -2 37 -37;a11 -5 -16 -37;g12 -3 -55 -36;g10 -3 -4 -30;g12 -11 14 -32;j6 -6 3 -13;a5 -10 63 -18;a10 -17 63 -28;a10 -19 24 -25;a10 -22 -16 -23;g12 -28 -36 -25;g10 -23 -2 -20;g12 -31 12 -19;g11 -33 12 -14;g10 -28 11 -10;g12 -34 13 -13;g10 -28 11 -15;g12 -30 12 -16;g10 -28 11 -13;g11 -31 12 -17;g12 -32 -10 -21;g10 -27 3 -16;j0 5 -17 3;a12 -39 108 -18;a11 -37 37 0;g12 -37 -16 8;g10 -33 -14 -1;j5 -9 0 -5;a7 -21 80 -18;a11 -25 59 -26;a12 -27 9 -26;g12 -34 -45 -8;g10 -15 -18 29;j6 -3 1 16;a5 -2 63 21;a11 -5 65 33;a11 0 22 36;g10 7 -22 31;g12 2 13 8;g10 -21 12 21;g11 -30 -5 21;g12 -32 -9 20;g12 -36 -21 6;g10 -33 6 -6;g10 -30 -2 -11;g10 -30 31 -9;g11 -38 24 7;j0 5 -18 -1;a12 -38 108 18;a12 -32 38 21;a11 -28 -17 23;a10 -23 -56 22;a12 -26 -115 27;g10 -22 -127 24;g12 -35 -2 2;g10 -23 -9 -22;g11 -27 18 -27;j0 4 -17 3;a12 -27 108 -33;a11 -9 37 -36;a10 -13 -11 -29;a12 -17 -62 -33;g12 5 -13 -31;g10 13 11 -22;g12 18 23 -21;g11 20 24 -21;g10 12 20 -22;g12 0 22 -31;j5 -4 4 -9;a5 -11 64 -18;a11 -27 69 -26;g12 -28 35 -24;g12 -34 17 -9;g10 -30 -10 -5;g10 -29 -11 -10;g10 -28 -10 -13;g11 -34 -12 -16;g10 -27 -9 -13;g10 -29 -10 -9;g10 -31 -9 -2;g12 -35 -12 1;j7 -16 -11 0;a5 -21 63 1;a10 -31 63 9;a11 -33 24 18;a10 -28 -22 14;a10 -30 -61 11;a11 -12 -93 -3;a11 -13 -147 -6;a10 -24 -164 4;a10 -24 -194 4;j5 -8 -24 8;a7 -23 77 14;a12 -31 62 20;a11 -19 9 32;a12 -12 -45 35;a10 -13 -81 29;a10 -15 -120 29;g10 -17 -91 28;j2 0 0 0;a10 -18 98 33;a11 -19 45 32;a12 -18 -8 33;a12 -20 -62 32;a11 -20 -116 31;g10 -13 -49 10;j0 2 -18 0;a12 -18 108 17;a12 -20 38 31;a10 -17 -11 28;a11 -17 -62 33;g10 -10 -75 22;j3 -1 3 0;a9 -8 88 11;a10 -15 49 29;a11 -15 6 33;a11 -11 -39 31;g11 -6 -90 36;j7 0 -13 4;a3 1 48 3;a12 -11 76 28;a12 -16 22 33;a10 -15 -24 28;a10 -15 -63 24;g10 -3 -55 4",
},
{
_0x03CA ="Food Fright", _0x31DD = 3,
_0x0939 ="Team2,2.76,-3.2,1.55,16.69,0.41,7.82,R,-2.9671,0;grass,54.62,-4.41,-65.37,204.62,1.37,200.57,R,0.0000,0;Part,15.06,3.47,-4.48,9,9,9,R,1.3090,0;Part,24.06,5.92,2.03,9,9,9,R,0.8727,0;Part,25.96,5.87,15.5,9,9,9,R,1.3090,0;Part,38.62,8.34,13.61,5.61,0.22,2.87,R,-3.1416,0;Part,41.61,8.34,15.1,8.47,0.22,2.45,R,-3.1416,0;Wedge,43.07,8.34,15.89,0.22,0.27,10.13,U,-1.5708,0;Part,44.4,8.34,15.89,10.13,0.22,2.39,R,-0.0000,0;Part,47.2,8.34,15.89,10.13,0.22,2.39,R,-0.0000,0;Part,50.12,8.34,16.74,8.47,0.22,2.27,R,-0.0000,0;Part,53.36,8.34,14.18,6.6,0.22,3.46,R,-3.1416,0;Part,56.72,8.34,13.06,4.51,0.22,2.99,R,-0.0000,0;Part,59.7,8.34,12.67,3.74,0.22,2.63,R,-0.0000,0;Meshes/rocks,73.38,0.25,9.86,13.98,20.49,8.14,R,-0.9599,0;Meshes/rocks,73.38,0.28,9.86,13.85,20.55,8.07,R,-0.9599,0;Meshes/rocks,77.01,-1.72,8.89,15.85,22.55,12.07,R,-1.6581,0;Part,79.1,22.37,4.42,20.32,0.22,1.47,L,-2.1817,0;Part,67.03,24.17,2.91,9,9,9,R,2.4958,0;Part,56.72,25.04,-1.14,4.51,0.22,2.99,R,-0.0000,0;Part,49.2,25.11,-6.72,9.93,0.22,2.41,R,1.5708,0;Part,49.2,25.11,-9.41,9.93,0.22,2.41,R,-1.5708,0;Part,49.2,25.11,-11.82,9.93,0.22,1.81,R,1.5708,0;Part,49.2,25.11,-13.67,9.93,0.22,1.71,R,1.5708,0;Part,49.25,25.04,-24.8,42.73,0.17,10.01,R,3.1416,0;Part,49.2,25.11,-17.63,9.93,0.22,2.36,R,-1.5708,0;Part,49.2,25.11,-20.17,9.93,0.22,2.01,R,1.5708,0;Part,49.2,25.11,-22.29,9.93,0.22,2.16,R,1.5708,0;Part,49.2,25.11,-24.91,9.93,0.22,2.41,R,-1.5708,0;Part,49.2,25.11,-27.04,9.93,0.22,1.66,R,1.5708,0;Part,49.2,25.11,-28.59,9.93,0.22,1.16,R,1.5708,0;Part,49.2,25.11,-30.14,9.93,0.22,1.16,R,-1.5708,0;Part,49.2,25.11,-31.63,9.93,0.22,1.4,R,1.5708,0;Part,49.2,25.11,-33.19,9.93,0.22,1.4,R,-1.5708,0;Part,49.2,25.11,-35.22,9.93,0.22,2.01,R,1.5708,0;Pancakes,49.27,25.47,-40.98,9.2,0.85,9.2,R,-1.5708,0",
_0x69E0 ="g0 0 0 0;g11 11 0 1;g10 32 0 -4;g11 33 0 -3;g10 32 -5 -5;g10 32 -10 -2;j6 15 0 0;a5 23 66 -1;a12 36 65 -1;g10 23 17 2;g12 17 19 1;g11 30 -6 11;j4 3 -2 2;a6 15 88 9;a10 29 80 8;a12 36 43 10;a10 31 -6 10;a12 32 -56 19;g11 27 -30 24;j10 17 -16 19;a2 5 34 8;a10 16 76 28;a10 15 37 28;a10 9 -2 31;a12 13 -53 34;g10 26 -87 18;j5 9 -27 1;a6 25 77 -1;a12 38 62 -1;a10 31 10 3;a10 32 -28 4;a12 37 -83 6;g11 37 -35 6;g10 32 1 3;g10 31 0 3;g10 32 0 1;g12 38 0 4;g11 36 0 6;g11 32 0 6;g11 37 0 3;g12 37 0 2;g10 32 0 0;g10 32 0 -2;g12 37 0 -5;g10 32 0 -6;j5 10 0 -2;a6 26 77 -6;a12 37 62 -8;a12 36 9 -8;a10 31 -36 -7;g10 31 -72 -8;g11 35 2 -16;g10 28 0 -16;g10 28 0 -16;g10 27 0 -16;g12 33 -13 -17;g10 29 -8 -14;g12 35 18 -12;j0 -5 -17 2;a11 41 108 -12;a12 36 37 -9;a10 31 -10 -9;a10 28 -50 -14;g10 3 -36 -31;j0 1 -13 4;a12 -25 108 -28;a10 -29 38 1;j10 -3 21 1;g1 -8 34 4;a10 -26 76 18;a12 -19 39 33;a10 -18 -9 26;g10 -24 -29 20;j10 -21 -2 10;a2 -10 34 3;a10 -29 74 -8;a11 -28 38 -25;a10 -25 -11 -19;g12 -33 -62 -19;g10 -22 -2 -13;g10 -31 -3 -14;j2 0 0 0;a9 -33 96 -12;a10 -31 43 -11;a11 -30 4 -9;a10 -31 -35 -9;a10 -30 -74 -10;g11 -36 -107 -11;j7 -16 4 -4;a3 -15 49 -5;a12 -27 75 -25;a12 -21 22 -31;a10 -19 -24 -25;a10 -20 -62 -25;g11 -20 -59 -32;g12 -9 1 -36;g10 -7 0 -31;g12 -8 0 -37;g10 -8 0 -30;g11 -9 1 -37;g12 -6 -1 -37;g10 1 0 -32;g12 3 1 -37;g10 1 0 -32;g11 -1 -1 -37;g12 0 0 -37;g11 0 0 -38;g10 2 0 -32;g11 2 0 -32;g11 2 0 -37;g12 1 0 -37;g10 1 7 -32;g10 0 2 -7",
},
{
_0x03CA ="Lava Dash", _0x31DD = 3,
_0x0939 ="Team1,2.2,-2.8,1.02,16.69,0.41,7.82,R,-0.5236,0;Part,2.17,-3.5,0.88,11.8,1,13.75,R,-0.5236,0;Meshes/rocks,-7.97,-15.42,-14.92,18.97,11.17,10.88,R,1.0472,0;Meshes/rocks,-23.19,-9.72,-14.15,18.97,11.17,10.88,R,-2.0071,0;Meshes/rocks,-28.02,-10.27,-5.08,12.02,9.57,16.38,R,-2.5307,0;Meshes/rocks,-34.32,-8.26,-8.01,20.95,15.1,12.62,R,2.0944,0;Part,-36.12,11.03,2.01,7.4,1.05,0.2,U,-2.0991,0.02;Part,-37.42,12.49,4.19,0.4,0.65,1,U,-2.0990,0.02;Meshes/rocks,-46.04,12.36,16.12,5.5,13.5,10.12,U,-0.5236,0;Meshes/rock,-51.63,11.05,13.36,9.77,10.4,13.59,R,1.3963,0;Meshes/rocks,-62.29,15.47,0.37,6.2,11.95,17.22,U,-1.0472,0;Part,-61.55,18.75,-15.67,6.45,1.95,0.2,R,-3.1067,0;TOPKEK,-63.68,18.55,-16.03,4,1,2,R,0.0106,0;Part,-61.05,14.65,-34.35,12.5,1.05,0.2,R,2.6704,0;top,-56.07,18.61,-36.12,3.95,0.25,3.95,R,-0.3142,0;Part,-54.24,26.25,-43.49,7.45,1.05,0.2,R,2.4086,0;Meshes/rocks,-42.52,26.75,-53.43,6.2,11,13.87,U,-2.8798,0;Meshes/rocks,-17.6,26.66,-55.23,7.25,8,9.42,L,-1.8326,0;Part,-8.87,34.57,-47.9,6.45,1.65,0.2,R,2.2166,0;Part,-7.55,34.57,-46.82,7.45,1.05,0.2,R,2.1991,0;Part,-6.74,34.57,-45.18,6.45,1.95,0.2,R,2.2689,0;Part,8.06,45.55,-24.86,6.45,1.95,0.2,R,0.2967,0;Part,6.59,45.55,-24.09,7.45,1.05,0.2,R,0.3142,0;top,4.76,53.5,-20.73,3.95,0.25,3.95,R,-0.4887,0;top,4.86,57.48,-19.2,3.95,0.25,3.95,R,0.2094,0;Wedge,12.11,58.4,-6.45,1,7.91,7.95,U,0.5262,0;Wedge,6.71,58.4,-3.31,1,7.91,4.54,U,0.5262,0;Part,4.61,58.4,2.3,11.8,1,11.1,R,-0.5236,0",
_0x69E0 ="g0 0 0 0;g22 -6 0 -15;g10 -12 0 -29;g10 -12 0 -30;j5 -3 0 -10;a5 -6 63 -21;a12 -8 67 -36;a11 -17 15 -33;a12 -22 -39 -30;a12 -19 -93 -32;g10 -19 -122 -25;g10 -29 -29 -13;g11 -37 1 -1;j9 -21 0 2;a3 -16 49 1;a10 -32 68 3;a12 -37 30 5;a11 -36 -24 9;a11 -29 -70 18;g11 -21 -5 22;j5 -7 -7 7;a5 -15 63 16;a12 -26 70 26;a11 -25 16 28;a11 -24 -30 23;g11 -32 -54 16;j3 -4 -2 3;a7 -24 77 12;a10 -30 56 12;a10 -30 17 -6;a12 -29 -29 -23;g10 -23 -45 -23;j1 0 0 0;a10 -7 100 -35;j10 15 37 -20;a2 -8 30 16;a12 -23 73 35;a10 -14 20 29;a11 -5 -26 37;g10 -4 -65 31;g12 -7 39 34;g12 -13 20 29;g10 -14 16 24;g11 -17 19 28;j7 -8 6 12;a5 -11 63 17;a12 -20 68 31;a10 -17 15 27;a11 -25 -31 28;a10 -28 -70 15;g12 -37 -31 3;g12 -35 -1 -11;g11 -32 -9 -20;g10 -23 -25 -16;g12 -29 3 -17;j0 4 -18 2;a12 -36 110 -21;a10 -28 37 -15;g10 -27 -2 -17;g10 -24 -16 -21;g11 -26 -13 -27;g12 -21 3 -32;g10 -15 3 -28;g10 -10 1 -30;g12 -9 -3 -36;g11 -6 -4 -37;j7 -3 -2 -15;a5 -5 62 -21;a12 -8 68 -37;a10 -6 16 -31;a11 -5 -32 -37;g10 -5 -57 -32;g11 -5 -10 -31;g11 -7 2 -37;j10 -6 0 -26;a2 -2 34 -11;a10 -5 74 -31;a10 -4 36 -33;a11 -1 -9 -36;a10 0 -50 -32;a12 -1 -108 -37;g10 1 -63 -32;g10 10 19 -30;j0 -2 -17 4;a10 27 100 -24;a12 30 47 -22;a10 25 -3 -21;g10 17 -41 -26;j8 2 -27 -21;a2 0 34 -11;a11 7 85 -36;a10 16 30 -28;g12 24 6 -29;g10 23 1 -24;g12 29 0 -24;j1 0 0 0;a9 26 87 -18;a11 33 53 -17;a10 29 2 -14;a12 34 -46 -15;g10 31 -53 -9;g12 35 -19 -11;g11 35 4 -12;g12 38 3 -8;g10 32 -3 -4;g12 36 -4 -9;g11 36 -3 -9;j6 10 0 -2;a4 21 63 -4;a12 36 70 -8;a12 36 16 -11;a11 36 -37 -12;a10 30 -74 -10;j9 20 -21 -5;a2 11 38 -3;a11 36 81 3;a10 32 30 6;a12 37 -14 4;a11 36 -68 8;g12 32 -67 19;j2 0 0 0;a8 26 87 18;a12 31 53 21;g11 31 -1 21;g10 26 -11 18;g12 28 0 25;g12 28 0 27;g11 25 0 27;j4 4 0 4;a6 17 77 21;a12 23 62 29;a12 21 8 31;a10 17 -35 27;a10 21 -74 24;j10 22 -38 14;a1 10 34 4;a12 37 85 2;a12 36 31 8;a11 31 -22 21;g10 13 -56 29;j4 1 1 5;a8 0 87 32;a10 0 48 32;g12 6 11 37;g11 2 19 34;j0 2 -18 -3;a12 -12 127 32;a12 -3 58 6;a10 -8 8 22;g10 -19 -27 13;j3 -5 -7 -1;a7 -19 78 -3;a11 -3 64 -1;a12 1 10 5;g12 16 -42 26;g11 18 -31 32;g10 7 1 31;j8 4 -1 21;a4 3 49 16;a11 11 75 35;a11 8 23 31;a10 8 -18 31;a11 10 -69 36;g12 6 -34 37;g12 -4 1 37;g10 -6 0 31;g10 -10 0 31;g12 -13 1 35;g11 -19 4 32;g12 -12 1 4",
},
{
_0x03CA ="Obstacle Course", _0x31DD = 3,
_0x0939 ="Part,0.12,-3.02,-0.1,8.8,0.05,16.5,R,-1.5708,0;Part,-5.05,-7.32,-0.08,0.55,8.75,0.55,R,-1.5708,0;Part,-11.48,6.28,-0.2,2,0.45,2,R,-1.5708,0;Part,-36.48,11.93,-0.2,2,0.45,2,R,-1.5708,0;Part,-49.18,14.93,-0.2,2,0.45,2,R,-1.5708,0;grass,-58.16,-12.82,40.3,177.96,1,175.96,R,0.0000,0;SecondaryGrass,-93.23,-11.49,6.99,38.52,0.02,32.31,R,1.6581,0;MeshPart,-98.4,2.22,4.53,7.65,17.13,8.26,R,0.1745,0;RopeShaftRoundSmoothBase,-100.43,8.49,8.64,0.7,1.67,0.1,R,1.1065,0;RopeShaftRoundSmoothBase,-101.85,8.43,11.49,0.9,1.75,0.65,R,1.1065,0;RopeShaftRoundSmoothBase,-105.29,12.95,18.65,0.25,2.05,0.25,R,1.2441,0;RopeShaftRoundSmoothBase,-105.89,12.62,20.42,0.7,1.79,0.1,R,1.2441,0;RopeShaftRoundSmoothBase,-109.16,17.46,30.05,0.7,3.9,0.1,R,1.2441,0;Part,-109.2,-1.6,60.96,3,0.6,3.07,R,-1.5708,0;Part,-106.05,2.24,70.62,3,0.6,3.07,R,-1.5708,0;Part,-99.06,5.2,79.95,3,0.6,3.07,R,-1.5708,0;Part,-90.17,8.85,86.76,3,0.6,3.07,R,-1.5708,0;Part,-79.48,11.9,90.04,3,0.6,3.07,R,-1.5708,0;SecondaryGrass,-18.83,-11.49,74.38,59.19,0.02,49.43,R,-1.5708,0;Part,-6.18,0,70.15,2.29,8.92,7.77,U,-0.0000,0;Part,-6.18,0.91,70.15,0.6,8.31,6.03,U,-0.0000,0;Part,-1.68,1.5,54.9,2.29,8.92,7.77,U,-0.0000,0",
_0x69E0 ="g0 0 0 0;g11 -3 0 0;g11 -31 0 0;g10 -35 0 -1;g10 -31 0 -2;j5 -10 0 0;a5 -23 66 -1;a11 -37 66 1;a12 -25 23 -1;g10 -4 25 0;g12 -37 10 1;j6 -16 0 0;a4 -16 49 -1;a11 -36 73 -2;a12 -39 24 -2;a12 -37 -31 0;a10 -32 -70 -3;a11 -32 -129 -7;c10 -3 19 -5;c12 0 26 0;c12 0 25 0;c10 0 24 0;c10 0 22 0;g11 -15 15 -1;g12 -39 5 -2;g10 -33 -5 -2;j3 -6 -4 0;a9 -32 89 -3;a11 -36 53 1;a12 -38 2 6;a10 -31 -41 4;g12 -36 -39 8;g11 -37 6 8;a10 -34 19 2;j0 7 -21 0;a12 -43 108 1;a10 -32 35 0;a12 -38 -10 -1;a11 -36 -61 -5;c11 -19 -88 -1;c11 -1 18 1;c12 0 25 0;c10 0 22 0;g10 -22 11 -4;g11 -37 2 -8;g10 -31 -5 -8;j5 -10 -9 -2;a5 -22 67 -2;a12 -38 68 3;a12 -36 14 2;a10 -32 -28 2;g10 -29 -68 10;j6 -14 -15 11;a4 -13 46 6;a11 -38 81 -2;a12 -36 23 -10;a12 -35 -27 -5;a11 -38 -81 -2;a10 -32 -112 0;a10 -33 -158 1;a12 -37 -228 2;g12 -36 -120 3;j5 -12 8 1;a5 -21 63 2;a11 -37 70 8;a12 -35 17 9;a10 -31 -29 11;g12 -34 -83 15;g11 -35 -27 18;g12 -31 1 17;g10 -31 17 14;j0 5 -17 -2;a12 -41 108 7;a11 -38 37 1;g11 -28 3 2;j4 -1 14 0;a7 -11 79 1;g10 -24 53 -2;g12 -3 16 5;j5 -2 4 2;a6 -7 72 7;a10 -23 58 22;a12 -29 15 24;g12 -30 -37 21;g10 -22 -24 26;g10 -10 5 30;j6 -6 5 13;a5 -10 60 18;a10 -19 64 27;a11 -15 23 28;a11 -11 -23 34;g10 -4 -47 33;g12 -5 -3 36;j3 -2 -1 7;a8 -12 87 28;a12 -16 56 34;a10 -11 5 31;a12 -13 -42 34;g10 -9 -3 27;j0 1 -21 -5;a11 -10 110 40;a12 -7 35 35;g10 0 1 25;g12 4 6 26;g10 5 16 29;j1 0 0 0;a10 3 98 36;a10 2 41 31;a12 4 1 37;a10 4 -42 31;a10 4 -85 33;a10 4 -122 32;a12 0 -191 37;a11 -8 -236 35;j7 -4 -72 17;a3 -2 45 15;a12 1 79 38;a12 2 22 36;a10 -1 -24 33;a11 -1 -73 36;g10 2 28 22;g12 12 3 35;j7 5 0 15;a3 5 53 17;a12 9 73 35;a10 8 24 32;a10 7 -17 31;g11 11 -59 35;g12 18 2 35;j10 14 -1 23;a2 5 30 8;a10 18 76 27;a11 22 39 32;a12 22 -14 28;g10 23 -55 22;g10 23 -15 26;j8 14 0 16;a4 9 45 11;a10 22 70 24;a11 30 31 23;a10 28 -15 15;a10 30 -58 14;g12 32 0 18;g10 29 0 14;j7 15 0 6;a5 22 66 6;a11 34 64 11;a12 35 15 14;a10 31 -33 11;g12 37 -53 7;g11 37 2 2;j4 6 0 1;a6 26 76 2;a12 39 61 3;a12 37 5 4;a11 36 -46 4;g10 31 -47 4;j4 7 3 0;a8 33 90 -1;a12 33 50 -15;a10 27 3 -16;a10 27 -37 -18;a10 27 -80 -19;a11 33 -140 -19;a12 30 -186 -19;a10 25 -207 -20;j6 14 -42 -11;a6 16 63 -14;a10 26 63 -21;a11 30 20 -19;a10 28 -23 -14;a10 31 -67 -15;g12 35 -34 -12;j0 -5 -18 1;a10 35 100 -12;a11 35 47 -13;a11 30 -2 -12;a11 34 -53 -14;g12 36 -76 -14;g10 30 4 -11;g10 32 0 -11;g12 37 0 -5;g10 32 0 -8;g11 36 0 -9;g12 37 0 6;g10 31 0 -4;g12 36 0 -14;g10 32 0 -9;g11 38 0 -1;g12 37 0 4;g12 38 0 1;g11 38 0 0;g12 38 0 0;j7 16 0 1;a3 16 48 3;a12 23 74 26;g10 12 24 30;g11 17 8 19;j0 -11 -16 11;a12 58 73 -53;g12 23 29 -30;g10 17 13 -29;g11 18 0 -33;g10 12 0 -30;g12 24 -2 -31;j7 8 1 -12;a5 13 67 -19;a10 15 61 -28;a11 10 22 -34;a12 4 -29 -37;g12 4 -83 -38;g10 4 -7 -33;g11 2 2 -14",
},
{
_0x03CA ="Rock Wall", _0x31DD = 3,
_0x0939 ="Team2,2.61,-2.44,-0.5,16.69,0.41,7.82,R,-0.6590,0;Team1,2.61,-2.44,-0.5,16.69,0.41,7.82,R,-0.6590,0;grass,-58.25,-3.8,-29.83,239.68,1.6,234.94,R,0.0000,0;Meshes/rocks,-39.7,1.48,-4.09,4.3,7.07,1.39,R,0.0000,0;Meshes/rocks,-39.2,7.75,-1.43,4.85,6.47,1.39,R,0.0000,0;Meshes/rocks,-39.62,14.72,1.98,3.5,7.02,2.24,R,3.1416,0;SecondaryGrass,-51.29,19.21,1.73,16.64,0.05,17.28,R,1.4835,0;Part,-47.41,18.68,-1.52,20.15,1.02,14.04,R,3.0543,0;Meshes/rocks,-50.14,23.51,-8.33,4.85,6.32,1.39,R,2.8798,0;Meshes/rocks,-48.09,28.8,-16.62,3.9,5.67,1.29,R,-0.2618,0;Meshes/rocks,-48.51,37.53,-15.18,3.9,6.02,2.54,R,-0.2618,0;Part,-52.04,41.68,-18.22,19.85,1.01,8.44,R,2.7925,0;Meshes/rocks,-55.4,46.92,-18.47,3.9,6.02,2.54,R,2.7925,0;Meshes/rocks,-55.17,55.27,-19.61,3.9,5.67,1.29,R,2.7925,0;Part,-72.02,65.68,-51.42,38.89,1.06,59.03,R,2.5307,0;SecondaryGrass,-66.01,66.25,-51.1,56.24,0.02,42.63,R,2.1468,0;Part,-67.03,66.21,-47.98,0.2,28.3,6.85,U,2.5307,0",
_0x69E0 ="g0 0 0 0;g22 -11 0 0;g11 -36 0 -9;g12 -36 0 -9;g10 -31 0 -9;g12 -35 0 -11;g11 -38 0 -11;g12 -37 0 -4;g10 -31 0 -4;g12 -38 0 -4;g10 -33 0 0;g11 -37 0 -1;g10 -32 0 -4;g10 -34 0 -4;g11 -32 0 -3;g11 -36 0 -3;g10 -32 0 -2;g12 -37 0 -2;g11 -38 17 -1;j0 6 -17 0;a12 -43 110 -1;a10 -32 37 1;a12 -37 -7 3;g10 -28 -22 3;j1 0 0 0;a10 -1 100 0;a12 -1 47 0;a12 -15 -7 18;g10 -6 -20 10;j0 0 -18 0;a11 -4 111 9;g12 -9 39 36;j10 -12 2 17;g2 -7 33 7;a11 -35 83 5;a12 -34 30 -13;a10 -26 -17 -18;g10 -4 -60 -32;g12 2 20 -36;j0 0 -17 5;a11 -4 110 -42;a12 -13 39 -35;g11 -26 -14 -26;g11 -14 -25 -12;g11 1 -11 0;a10 14 18 -24;j0 -3 -22 6;a12 25 110 -34;a12 20 39 -32;g10 3 -9 -31;g11 -25 -31 -26;g12 -22 -4 -11;g10 0 18 0;j0 0 -18 0;a11 -1 111 1;g10 -5 49 16;g10 -4 41 31;j0 1 -18 -5;a12 -25 112 33;a11 -34 37 3;a11 -29 -9 -14;g11 -21 -60 -15;j5 0 -7 0;a7 0 80 0;a12 -8 59 -22;a11 -14 8 -34;g10 -3 -32 -7;g12 0 4 13;j3 0 -3 5;a7 1 76 17;a12 2 60 -8;g11 -8 9 -33;g12 7 15 -30;g10 17 19 -26;j0 -3 -17 4;a12 18 110 -39;a11 5 39 -37;a10 -6 -9 -31;g12 -1 -38 -30;j3 1 -2 -2;a7 8 61 -10;g12 9 4 -12;g11 -13 36 -24;g12 -22 5 -30;g12 -20 0 -32;g10 -17 0 -27;g10 -17 0 -27;g11 -20 0 -32;g12 -22 0 -30;g10 -20 0 -25;g12 -26 0 -26;g11 -28 0 -25;g10 -24 0 -21;g10 -28 1 -19;g12 -32 1 -19;g10 -27 2 -17",
},
{
_0x03CA ="Tightrope", _0x31DD = 3,
_0x0939 ="Floor,50.64,-3.49,-49.53,0.96,170,32.4,U,-0.7854,0;Meshes/rocks,14.98,-2.44,-8.86,8.58,6.32,5.1,R,-1.7618,0.06;Meshes/rock,16.02,-3.4,-10.06,4.97,11.06,6.91,L,1.5055,0.06;Part,29.31,10.89,-25.87,7.7,1.05,0.2,R,2.3911,0;Part,28.08,3.94,-26.98,39.65,14.2,6.65,R,0.7854,0;Truss,31.57,1.97,-28.02,2,18.1,2,R,2.3562,0;Part,37.67,13.87,-36.72,0.29,2.52,1.27,U,0.7854,0;Part,47.3,15.24,-46.21,6.45,1.65,0.2,R,2.3736,0;Part,48.99,15.28,-47.94,0.4,1.2,1,U,0.7854,0;Part,63.63,15.24,-62.55,6.45,1.65,0.2,R,2.3736,0;Truss,65.48,6.22,-64.75,2,18.1,2,R,2.3562,0;Part,74.12,12.49,-73.81,21.66,3.22,0.32,R,-2.3562,0;Part,80.43,15.24,-79.34,6.45,1.65,0.2,R,2.3736,0",
_0x69E0 ="g0 0 0 0;g11 1 0 0;g10 28 0 -16;g11 33 0 -15;g11 30 0 -15;g12 34 0 -21;g11 30 0 -20;j5 8 0 -5;a5 19 67 -12;a10 28 61 -15;a10 27 22 -16;a10 26 -17 -19;g12 33 -58 -21;g10 25 5 -18;j5 7 6 -9;a6 9 75 -24;a12 6 60 -37;g12 8 7 -37;g10 16 -13 -27;g11 26 7 -29;j3 2 0 -3;a9 25 92 -22;a11 27 51 -24;a11 26 4 -20;a11 30 -47 -23;g12 29 -45 -25;g12 30 4 -23;g11 31 0 -20;g12 30 0 -25;g10 20 0 -25;a10 19 21 -26;j0 -4 -22 6;a10 22 101 -32;a12 22 43 -30;a10 15 -5 -28;a11 16 -57 -34;g10 16 -21 -29;g12 24 0 -27;j2 0 0 0;a8 22 90 -25;a12 26 51 -27;a11 27 -3 -26;a12 28 -56 -25;g10 25 -59 -21;g12 28 3 -25;g10 24 0 -21;g11 30 1 -25;g10 24 -2 -20;j2 0 0 0;a10 28 98 -25;a12 28 45 -25;a10 23 -4 -22;a10 22 -43 -24;a11 25 -100 -28;j10 15 -43 -15;a2 3 30 -4;a10 21 80 -23;a10 21 37 -24;a11 23 -5 -28;a11 21 -50 -26;g10 23 -33 -24;g11 26 -11 -26;g12 27 1 -26;g10 25 -3 -23;j2 0 0 0;a9 26 96 -25;a11 23 44 -23;a11 27 -1 -27;a10 24 -43 -21;a10 26 -82 -18;g12 32 -73 -22;j2 0 0 0;a10 30 98 -22;a11 29 45 -22;a10 23 -4 -23;a12 23 -51 -28;g10 22 -28 -27;g12 23 0 -28;j1 0 0 0;a9 22 89 -25;a11 26 55 -26;a12 26 1 -26;a12 27 -53 -26;a11 27 -105 -26;a10 23 -134 -23;g12 24 -205 -28;g12 26 -15 -29;g11 25 1 -25;g10 25 0 -25;g12 24 4 -25",
},
{
_0x03CA ="Unstable Savannah", _0x31DD = 3,
_0x0939 ="Team1,-1.76,-2.85,1.02,16.69,0.41,7.82,R,-0.8727,0;SecondaryGrass,-27.54,-3.03,-17.49,55.1,0.03,58.44,R,3.1416,0;top,-6.78,0.8,-13.76,3.95,0.25,3.95,R,0.0264,0;Part,-16.17,7,-10.93,12.55,1.05,0.2,R,1.9813,-0.01;Part,-18.08,7.01,-8.14,6.45,1.95,0.2,R,2.0511,-0.01;Part,-18.21,15.69,6.16,25.75,3.25,0.2,U,-1.5805,-0.02;Part,-19.75,14.85,18.95,0.4,1.2,1,U,2.6269,0;Part,-18.78,14.8,21.52,7.45,1.05,0.2,U,2.5922,0;Part,-19.27,14.8,23.15,6.45,1.65,0.2,U,2.6094,0;LineSegment,-19.73,14.55,24.92,1.46,0.2,1.86,L,-2.6150,0.01;LineSegment,-20.96,14.64,25.64,1.4,0.2,1.86,L,-2.6150,0.01;LineSegment,-23.57,14.88,27.16,1.56,0.2,1.85,L,-2.6150,0.01;LineSegment,-24.91,15.03,27.93,1.55,0.2,1.85,L,-2.6150,0.01;LineSegment,-26.24,15.2,28.71,1.55,0.4,0.75,L,-2.6150,0.01;LineSegment,-27.57,15.4,29.48,1.55,0.2,1.85,L,-2.6150,0.01;LineSegment,-28.9,15.61,30.26,1.55,0.2,1.85,L,-2.6150,0.01;LineSegment,-30.22,15.84,31.03,1.55,0.4,0.75,L,-2.6150,0.01;LineSegment,-31.54,16.09,31.8,1.55,0.4,0.75,L,-2.6150,0.01;LineSegment,-34.17,16.65,33.33,1.55,0.2,1.85,L,-2.6150,0.01;LineSegment,-35.48,16.96,34.09,1.55,0.4,0.75,L,-2.6150,0.01;LineSegment,-36.85,17.3,34.89,1.7,0.4,0.75,L,-2.6150,0.01;LineSegment,-38.22,17.67,35.69,1.55,0.4,0.75,L,-2.6150,0.01;LineSegment,-39.52,18.04,36.45,1.55,0.4,0.75,L,-2.6150,0.01;LineSegment,-40.75,18.41,37.17,1.4,0.4,0.75,L,-2.6150,0.01;LineSegment,-41.98,18.8,37.89,1.56,0.4,0.76,L,-2.6150,0.01;LineSegment,-43.28,19.23,38.64,1.56,0.4,0.76,L,-2.6150,0.01;LineSegment,-45.45,19.99,39.92,3.71,0.2,1.86,L,-2.6150,0.01;Part,-47.99,20.8,39.91,6.45,1.95,0.2,R,3.0981,0;Part,-51.43,20.83,39.64,6.45,1.65,0.2,R,3.0459,0;Part,-63.02,20.29,40.09,12.45,1.05,0.2,R,1.5272,0;Part,-65.88,20.29,38.31,6.45,1.65,0.2,R,1.5446,0;Part,-84.06,-0.37,32.74,4.5,0.75,0.75,R,1.9199,0;Meshes/brickybrick,-84.14,-2.6,32.69,5.93,0.83,3.68,R,-0.9032,0.3;Part,-92.61,-0.37,24.82,4.5,0.75,0.75,R,1.0472,0;Meshes/brickybrick,-92.86,-1.95,25.3,5.78,0.83,3.58,R,-2.0944,0;Meshes/brickybrick,-92.56,-2.53,24.8,5.78,0.83,3.58,R,-2.0944,0;viewingarea1,-100.19,-1.59,14.35,7.78,9.33,4.97,R,1.6581,0;Part,-100.99,-0.37,3.75,4.5,0.75,0.75,R,0.5236,0;Meshes/brickybrick,-100.99,-2.49,3.73,5.88,0.83,3.68,R,-2.9365,0.3;viewingarea1,-112.69,-1.59,1.2,7.78,9.33,4.97,R,0.6109,0;grass,-52.67,-4.11,-3.67,177.01,1.18,173.51,R,0.0000,0;Part,-115.59,5.76,-18.79,1,1,1,L,0.2182,0;Part,-109.46,13.99,-21,6.45,1.65,0.2,R,2.5220,0;Part,-96.97,15.29,-32.05,6.45,1.65,0.2,R,-0.5149,0;Part,-83.8,15.69,-37.1,7.45,1.05,0.2,R,1.9897,0;Part,-84.87,15.69,-38.43,6.45,1.65,0.2,R,2.0071,0;Part,-77.59,18.94,-46.89,6.45,1.65,0.2,R,-2.3038,0;Part,-76.79,18.94,-48.39,7.45,1.05,0.2,R,-2.3213,0;Part,-63.65,16.49,-51.42,6.16,1.01,8.01,R,1.3177,0;top,-54.55,21.32,-55.87,3.95,0.25,3.95,R,-0.5672,0;Part,-44.56,26.44,-54.72,6.17,1.02,9.92,R,-2.6791,0;Part,-41.13,27.05,-53.56,0.2,28.3,6.85,U,-1.4923,0",
_0x69E0 ="g0 0 0 0;g11 -3 0 -6;g12 -14 0 -35;g10 -10 0 -30;g11 -13 0 -35;j7 -7 0 -15;a4 -7 49 -14;a11 -5 75 -36;a10 -2 22 -32;a10 -18 -17 -26;g12 -31 -55 -20;g10 -28 22 -16;j0 5 -18 3;a10 -36 100 -7;g11 -36 47 9;g10 -32 2 7;g10 -29 -28 11;g10 -24 3 22;g10 -22 0 23;j4 -3 1 4;a8 -18 89 27;c10 -6 46 19;c10 1 22 0;g12 -1 21 4;g10 -9 8 27;g11 -10 -2 36;g12 -5 -2 37;g12 -2 -2 37;g11 -2 -2 38;g10 -2 -2 31;g11 -1 -2 35;g11 -1 -2 36;g12 -1 -2 37;g11 -1 -2 37;g12 -1 -2 38;g10 0 -2 32;g10 -1 -2 32;g12 -8 -2 36;g11 -12 -2 35;g10 -6 -3 32;g12 -2 0 37;g12 -6 -2 36;g11 -28 -1 24;g10 -28 3 14;g12 -29 3 23;g12 -26 5 27;g10 -25 2 19;g11 -33 5 17;g12 -33 7 16;g11 -31 5 20;g11 -27 5 16;g11 -32 8 17;g12 -33 9 16;g11 -32 7 17;g11 -27 7 15;g10 -26 9 17;g10 -25 9 17;g11 -32 10 16;g12 -34 9 13;g10 -30 10 9;g12 -36 9 7;g11 -37 1 -1;j2 0 0 0;a8 -32 88 0;a10 -32 48 2;a10 -32 9 1;a12 -38 -39 -2;a10 -32 -76 -2;g10 -31 -42 -5;g12 -37 2 -5;g10 -32 0 -5;g11 -34 0 -11;g12 -34 0 -15;g12 -35 1 -13;j3 -5 0 -2;a7 -26 76 -8;a10 -30 57 -10;a11 -35 16 -13;a10 -30 -28 -12;a12 -34 -83 -14;a10 -31 -114 -10;a12 -36 -182 -10;a11 -33 -133 -9;g12 -31 -8 -14;g10 -24 -15 -17;j0 4 -17 3;a12 -31 110 -27;a11 -29 39 -25;a12 -28 -14 -24;a10 -24 -55 -21;g10 -23 -47 -22;g12 -21 -16 -29;g11 -18 -20 -29;j5 -5 -3 -8;a7 -14 77 -23;a12 -21 62 -31;a11 -18 8 -33;a10 -15 -35 -28;g10 -15 -32 -28;g10 -11 9 -30;j9 -6 0 -20;a3 -4 49 -16;a12 -7 75 -37;a10 -4 23 -31;a11 -3 -24 -38;a10 -11 -63 -30;g12 -25 -123 -27;g12 -25 -15 -9;j3 -4 -5 -1;a7 -25 77 -3;a10 -32 57 -3;a10 -31 17 -5;a11 -34 -30 -16;g10 -24 -40 -21;j9 -13 2 -17;a3 -9 49 -13;a10 -16 68 -28;a10 -12 28 -30;a12 -10 -16 -35;a10 -11 -56 -30;a10 -12 -96 -30;g10 -7 -115 -31;g11 -6 6 -29;g12 -3 1 -29;g10 -2 0 -32;j3 -1 0 -6;a9 -3 89 -31;c11 -6 53 -30;c12 0 25 0;g10 5 23 -21;j2 0 0 0;a10 26 100 -24;a10 25 43 -19;g10 22 4 -23;g11 33 10 -15;g12 37 4 -4;j7 15 1 -6;a3 14 48 -7;a12 31 76 -20;a10 26 22 -19;a11 30 -24 -22;a10 23 -63 -22;g12 26 -34 -27;g12 27 0 -27;g10 26 1 -18;g10 27 0 -16;g10 29 15 -15;j0 -5 -17 3;a11 39 110 -18;a10 29 37 -12;a12 35 -7 -14;a10 30 -48 -12;g11 34 -73 -14;g11 26 -9 -19;g11 24 0 -29;g10 20 0 -24;j7 11 0 -12;a5 14 63 -16;a12 25 70 -28;a10 21 17 -24;a11 26 -29 -27;g10 24 -43 -21;g12 32 -14 -20;j7 14 1 -7;a5 19 62 -9;a11 35 68 -14;a10 30 16 -9;a10 31 -24 -8;a10 31 -63 -9;g12 35 -106 -12;g10 31 6 -10;g10 30 0 -10;j7 15 0 -5;a5 20 63 -9;a11 33 67 -17;a10 28 16 -16;g12 32 -31 -19;j8 20 -29 -7;a4 16 49 -2;a11 37 78 -2;a12 37 24 5;g11 37 -30 4;g12 39 -8 2;g10 31 0 6;g12 35 3 12;g10 32 3 11",
},
{
_0x03CA ="Hill Hike", _0x31DD = 3,
_0x0939 ="PlayerSpawn,-0.01,-3.23,0,0.45,15.5,15.45,U,0.0873,0;Part,-16.75,-3.53,1.47,19.74,1.07,6.02,R,-1.4835,0;Part,-16.27,-0.6,1.29,23.99,1.05,6,L,0.0698,0;Part,-29.05,3.97,2.18,3.44,0.05,6,R,-1.5010,0;top,-37.82,7.8,9.81,3.95,0.25,3.95,R,1.9024,0;top,-34.38,20.5,19.37,3.95,0.25,3.95,R,1.5359,0;SecondaryGrass,-23.7,22.53,33.92,32.74,0.02,31.93,R,0.9070,0;Part,-23.25,21.99,23.18,8.61,1.01,8.86,R,-1.5882,0;Part,-17.06,21.99,24.92,8.63,1.03,9.38,R,-2.0246,0;Part,-8.68,22.69,18.08,6.45,1.65,0.2,R,2.8449,0;Part,-6.98,22.69,18.18,7.45,1.05,0.2,R,2.8274,0;Part,0.99,34.09,28.43,6.45,1.65,0.2,R,-2.7576,0;SecondaryGrass,3.26,38.79,40.46,11.74,0.01,11.45,R,0.5061,0;Part,2.62,21.72,39.5,8.6,35.55,2,R,-2.9496,0;Wedge,1.55,39,39.71,1,7.3,4.55,U,0.7413,-0.1;Wedge,-9.17,41.4,49.85,1,7.3,25.34,U,0.7413,-0.1;Wedge,-4.92,41.41,50.93,1,5.67,19.91,L,2.0448,-0.18;Wedge,-16.46,43.81,56.85,1,5.67,6.46,L,-1.0968,0.18;Part,-16.65,24.12,57.69,8.6,40.35,2,R,1.3439,0;SecondaryGrass,-24.43,43.04,57.93,11.74,0.01,11.45,R,-2.3429,0;Part,-23.8,42.49,59.47,8.65,1.05,8.9,R,1.5533,0;Part,-29.99,42.49,57.73,8.62,1.01,9.36,R,1.1170,0;Part,-39.29,45.44,63.82,6.45,1.95,0.2,R,-1.7279,0;Part,-60.56,-1.6,47.38,8.6,105.62,2,R,1.1694,0;Wedge,-57.41,55.75,27.59,1,8.33,37.07,U,-1.7314,-0.07;Wedge,-61.76,55.76,27.72,1,7.95,34.71,U,-1.9128,0.11;Wedge,-55.1,60.78,10.65,1,7.95,3.28,U,-1.9128,0.11;Part,-55.13,32.6,9.79,8.6,57.31,2,R,-1.5359,0;Part,-55.23,59.95,7.51,6.45,1.95,0.2,R,1.6406,0;top,-48.29,68.9,2.74,3.95,0.25,3.95,R,-3.0543,0;Part,-36.14,57.99,16.61,9.9,1.05,0.2,R,-2.3038,0;Part,-28.49,63.84,25.57,8.64,1.04,9.39,R,-0.9772,0;Part,-22.6,63.84,22.98,8.62,1.02,8.87,R,-1.4135,0;SecondaryGrass,-22.05,64.38,24,11.74,0.01,11.45,R,1.0556,0;Part,-17.26,63.84,23.21,8.6,1,7.05,R,-2.1291,0;Part,-3.23,66.59,21.75,6.45,1.65,0.2,R,0.9948,0;Part,6.46,69.04,36.18,10.15,1.65,0.2,R,0.2618,0;Part,7.37,73.04,47.91,6.45,1.95,0.2,R,-1.7802,0;Part,6.57,73.04,49.55,7.45,1.05,0.2,R,-1.8500,0;Part,6.53,73.04,51.26,6.45,1.65,0.2,R,-1.8326,0;top,1.1,79.51,57.78,3.95,0.25,3.95,R,2.3562,0;Part,-2.57,86.53,60.06,0.25,5.7,0.25,U,0.5585,0;Part,-6.23,74.59,57.68,10.82,1.04,9.39,R,0.8988,0;Part,-19.57,77.18,62.26,0.4,1.2,1,U,0.1222,0;Part,-23.1,77.14,62.78,8.9,1.95,0.2,R,1.7279,0;Wedge,-33.2,78.46,58.24,1,7.63,3.97,U,1.4672,-0.1;Wedge,-31.1,81.76,41.17,1,7.63,31.05,U,1.4672,-0.1;Wedge,-35.02,81.76,42.73,1,7.04,34.3,U,1.6323,0.12;Wedge,-36.61,85.06,23.45,1,7.04,4.95,U,1.6323,0.12;Part,-36.14,44.74,22.68,8.6,81.6,2,R,-2.1118,0;Part,-34.76,83.31,20.72,6.45,1.95,0.2,R,1.0297,0;top,-29.06,92.31,13.53,3.95,0.25,3.95,R,3.1154,0;Part,-21.59,92.25,18.45,7.45,1.05,0.2,R,0.2967,0;Part,-24.36,100.45,40.52,26.08,1.08,31.33,R,-1.2566,0;SecondaryGrass,-21.58,101.01,42.18,30.92,0.02,30.15,R,0.8058,0;Part,-14.84,101.16,43.2,0.25,28.3,4.65,U,0.8060,0;top,-44.1,54.39,65.11,3.95,0.25,3.95,R,1.2741,0",
_0x69E0 ="g0 0 0 0;g10 -21 0 3;g12 -37 0 5;g10 -32 0 3;g11 -37 0 5;g10 -32 0 3;g12 -36 8 2;g12 -35 12 2;g11 -35 13 2;g12 -35 13 3;g12 -35 12 2;g10 -30 12 2;g12 -35 12 3;g11 -34 13 5;g12 -35 13 3;g10 -30 11 2;g11 -33 12 12;g12 -32 9 19;g12 -31 0 20;j3 -4 0 3;a8 -30 87 13;a10 -30 48 10;a12 -35 7 11;a10 -29 -37 15;g12 -26 -27 27;g10 -15 1 28;j1 0 0 0;a10 -5 100 36;a12 12 46 35;g10 19 5 26;j8 15 11 15;a4 11 49 11;a11 18 68 21;a12 7 13 37;g10 8 -31 31;g12 32 -8 14;j1 0 0 0;a9 31 90 2;a10 32 49 -2;a11 38 9 -2;a12 37 -45 -1;g10 32 -68 -3;g12 37 3 -4;g10 32 0 -1;g10 32 0 -2;j1 0 0 0;a10 35 98 -5;a12 37 40 -5;a12 37 -13 -8;a11 37 -67 0;g10 30 -54 9;g12 37 3 2;j2 0 0 0;a10 30 91 -5;a10 4 30 -4;g10 15 49 11;j0 -4 -18 -4;a11 30 108 30;a12 29 37 24;a10 24 -10 21;a10 17 -50 27;g12 17 -11 33;g11 26 1 27;g10 21 0 24;j5 4 0 10;a7 7 77 25;a10 8 56 31;a12 13 17 35;g10 1 -29 32;g10 -3 -20 32;g11 -7 -3 37;g10 -19 7 25;g12 -33 4 19;g12 -32 6 17;g10 -25 6 20;g10 -23 5 21;g10 -23 5 24;g11 -25 6 26;g12 -24 6 29;g12 -25 8 26;g11 -26 9 25;g12 -27 9 25;g10 -22 7 22;g12 -27 9 24;g10 -24 7 19;g11 -29 8 23;g10 -27 2 18;g12 -32 -20 19;g10 -27 -5 17;g12 -34 0 15;g11 -36 0 12;g10 -31 0 7;g10 -31 0 4;g12 -38 -1 3;j10 -26 0 4;a2 -10 33 3;a11 -36 83 11;a12 -36 30 10;a10 -31 -17 7;g12 -37 -70 2;j5 -11 -12 0;a5 -21 62 0;a11 -38 68 3;a10 -6 20 -4;g12 -12 26 4;g11 -24 7 4;g10 -22 0 -4;g7 -14 0 -8;j2 -4 0 -2;a21 -38 69 -38;a11 -36 60 -12;a10 -29 9 -14;a12 -32 -39 -19;a12 -28 -92 -24;a10 -25 -122 -20;g10 -20 -26 -25;j6 -7 0 -15;a4 -7 49 -14;a11 -12 78 -35;a10 -18 19 -20;a12 -19 -26 -24;g10 -13 -47 -28;g12 -8 2 -36;g10 1 4 -32;g11 2 9 -36;g12 1 10 -36;g10 1 7 -31;g10 1 8 -31;g10 3 8 -31;g12 9 10 -35;g10 7 8 -30;g10 9 9 -29;g11 11 10 -34;g10 7 8 -31;g12 6 10 -38;g12 4 9 -34;g10 2 9 -31;g11 2 10 -36;g12 -1 11 -36;g12 -2 11 -35;g11 0 10 -36;g10 3 10 -31;g12 3 10 -35;g12 3 11 -37;g10 9 8 -30;g10 14 -4 -29;g10 18 -20 -26;j3 3 0 -4;a8 23 89 -23;a10 23 50 -21;g11 20 28 -23;g11 33 13 -12;g12 32 0 18;g10 21 18 23;j0 -3 -18 -4;a11 28 111 32;a12 25 39 28;a12 24 -15 29;a10 21 -54 24;a11 25 -114 27;a10 23 -140 23;g10 21 -47 24;g12 26 2 27;g10 27 0 17;g12 31 0 20;j1 0 0 0;a10 32 98 20;a12 33 45 16;g10 31 -7 8;g12 37 -11 3;g11 37 0 -6;g10 32 1 -3;g12 37 0 7;g10 31 0 6;g12 37 0 1;g11 37 -1 -3;g10 32 17 -2;j0 -5 -17 0;a12 43 110 -1;a11 37 39 2;a11 32 -9 3;a10 32 -48 3;a10 31 -51 6;g11 36 6 11;g10 29 0 13;g12 29 0 23;g10 25 1 21;j7 12 0 10;a3 12 48 10;a12 29 76 24;a10 23 22 22;a11 26 -24 27;a10 21 -63 24;g12 13 -11 35;g12 7 0 36;g11 6 0 37;g10 5 0 32;g10 1 0 32;j9 -2 0 21;a3 -2 49 16;a10 -3 70 32;a12 -1 31 37;a10 1 -15 32;g11 -5 -57 37;g12 -12 2 35;g12 -13 0 37;j3 -2 0 5;a7 -9 77 25;a11 -18 62 33;a10 -14 11 28;g12 -22 -22 30;j2 0 0 0;a10 -29 99 24;a11 -32 45 20;g12 -31 -4 20;a12 -33 -15 17;a11 -36 -63 10;a12 -35 -116 -11;g10 -31 -35 -7;g12 -37 0 4;j5 -11 0 2;a6 -26 77 6;a12 -37 62 6;a10 -31 10 5;a12 -37 -37 6;g10 -32 -72 4;g11 -37 3 3;g12 -37 0 -3;g12 -37 0 -6;j1 0 0 0;a9 -31 89 -8;a11 -36 55 -10;a10 -29 4 -13;a12 -28 -45 -24;g10 -19 -52 -26;g12 -15 -10 -35;g11 -14 7 -34;g10 -14 7 -27;g10 -15 7 -28;g12 -11 7 -35;g12 -8 7 -37;g11 -5 5 -34;g10 -3 5 -29;g12 -2 7 -36;g12 3 7 -37;g10 2 5 -31;g11 1 7 -37;g10 1 6 -31;g12 0 7 -37;g12 4 6 -37;g11 6 8 -36;g12 4 7 -36;g10 2 6 -32;g12 7 7 -36;g11 6 6 -36;g10 6 1 -31;g12 11 -14 -36;j10 12 -17 -24;a2 6 34 -9;a11 21 83 -30;a12 25 29 -28;g10 23 21 -23;g12 29 19 -22;j0 -4 -17 2;a11 39 108 0;a12 25 37 28;a10 25 -11 19;a10 27 -50 17;g12 27 -74 26;j3 3 -2 4;a8 21 88 25;a10 20 48 25;g10 19 15 25;g12 15 11 34;g10 11 1 30;g12 13 0 35;g10 7 0 31;g10 4 0 32;g11 4 0 37;g10 4 0 32;g10 5 1 32;g12 4 0 37;g12 0 0 37;g11 1 3 37;g12 4 3 37;g12 2 0 13",
},
{
_0x03CA ="Pond Pier", _0x31DD = 3,
_0x0939 ="MainGrass,6.68,-18.5,4.54,38.11,31.01,28.09,R,-3.1416,0;Part,-9.32,-3.74,-2.06,9.93,0.22,2.41,R,-3.1416,0;Part,-19.41,-3.74,-2.06,22.71,0.17,10.03,R,-1.5708,0;Part,-11.94,-3.74,-2.06,9.93,0.22,2.16,R,-0.0000,0;Part,-14.06,-3.74,-2.06,9.93,0.22,2.01,R,-0.0000,0;Part,-16.6,-3.74,-2.06,9.93,0.22,2.36,R,-3.1416,0;Part,-20.56,-3.74,-2.06,9.93,0.22,1.71,R,-0.0000,0;Part,-22.41,-3.74,-2.06,9.93,0.22,1.81,R,-0.0000,0;Part,-24.82,-3.74,-2.06,9.93,0.22,2.41,R,-3.1416,0;Part,-27.51,-3.74,-2.06,9.93,0.22,2.41,R,-0.0000,0;Part,-29.86,-3.74,-2.06,9.93,0.22,1.71,R,-0.0000,0;Part,-35.78,-3.74,1.65,9.93,0.22,1.16,R,1.5708,0;Part,-35.78,-3.74,3.2,9.93,0.22,1.16,R,-1.5708,0;Part,-35.78,-3.74,4.75,9.93,0.22,1.66,R,-1.5708,0;top,-36.15,-1.02,9.6,4.95,0.25,4.95,R,1.7638,0;Part,-32.43,-3.83,36.06,18.13,0.22,1.61,L,-1.8579,-0.01;Meshes/rocks,-44.65,-10.13,39.72,9.54,13.98,5.56,R,1.9199,0;Meshes/rock,-55.62,-12.26,42.4,7.88,17.55,10.97,R,2.7053,0;Part,-65.93,-3.74,51.25,9.93,0.22,1.16,R,-3.1416,0;Part,-67.48,-3.74,51.25,9.93,0.22,1.16,R,0.0000,0;Wedge,-69.73,-3.74,51.25,0.22,0.13,9.93,U,-1.5708,0;Wedge,-71.41,-3.74,51.25,0.22,0.28,9.93,U,1.5708,0;Part,-83.74,-3.74,42.58,9.93,0.22,2.01,R,1.5708,0;Part,-83.74,-3.74,40.55,9.93,0.22,1.4,R,-1.5708,0;Meshes/bighay,-84.06,-0.35,32.54,6.54,9.98,6.54,U,-1.3320,0;Meshes/bighay,-84.22,-1.36,18.51,4.54,9.98,4.54,U,-1.8326,0;Part,-83.74,-3.74,9.35,9.93,0.22,2.16,R,-1.5708,0;Part,-83.74,-3.74,7.23,9.93,0.22,2.01,R,-1.5708,0;Part,-83.74,-3.74,5.2,9.93,0.22,1.4,R,1.5708,0;Part,-83.74,-3.74,3.64,9.93,0.22,1.4,R,-1.5708,0;Part,-83.74,-3.74,2.15,9.93,0.22,1.16,R,1.5708,0;Part,-83.74,-3.74,-2.2,44.66,0.17,10.03,R,3.1416,0;Part,-83.74,-3.74,-0.95,9.93,0.22,1.66,R,-1.5708,0;Part,-83.74,-3.74,-3.08,9.93,0.22,2.41,R,1.5708,0;Part,-83.74,-3.74,-5.7,9.93,0.22,2.16,R,-1.5708,0;Part,-83.74,-3.74,-7.82,9.93,0.22,2.01,R,-1.5708,0;Part,-83.74,-3.74,-10.36,9.93,0.22,2.36,R,1.5708,0;Wedge,-83.74,-3.74,-13.3,0.22,0.33,9.93,U,-0.0000,0;Part,-83.74,-3.74,-16.17,9.93,0.22,1.81,R,-1.5708,0;Part,-83.74,-3.74,-18.58,9.93,0.22,2.41,R,1.5708,0;Part,-83.74,-3.74,-21.27,9.93,0.22,2.41,R,-1.5708,0;Part,-74.79,-3.74,-29.54,9.93,0.22,2.41,R,3.1416,0;Part,-72.18,-3.74,-29.54,9.93,0.22,2.16,R,0.0000,0;Part,-70.05,-3.74,-29.54,9.93,0.22,2.01,R,0.0000,0;Meshes/srgyehjk,-62.87,4.55,-35.79,5.11,30.23,3.01,L,3.0397,0;RopeShaftRoundSmoothBase,-61.94,-3.01,-44.38,1.4,3.27,0.65,R,1.7062,0;Meshes/rocks,-76.13,-10.46,-65.38,9.54,13.98,5.56,R,1.9199,0;Meshes/rock,-85.28,-11.42,-60.62,7.88,17.55,10.97,R,3.1416,0;Part,-97.91,-3.74,-62.89,9.93,0.22,1.66,R,-0.0000,0;Part,-100.05,-3.74,-62.89,9.93,0.22,2.41,R,-3.1416,0;Part,-102.66,-3.74,-62.89,9.93,0.22,2.16,R,-0.0000,0;Part,-104.79,-3.74,-62.89,9.93,0.22,2.01,R,-0.0000,0;Part,-116.48,-3.74,-52.2,9.93,0.22,1.4,R,1.5708,0;Part,-116.48,-3.74,-50.64,9.93,0.22,1.4,R,-1.5708,0;Part,-116.48,-3.74,-49.15,9.93,0.22,1.16,R,1.5708,0;Part,-116.48,-3.74,-47.6,9.93,0.22,1.16,R,-1.5708,0;Meshes/bighay,-115.91,-0.7,-40.14,6.54,9.98,6.54,U,0.7624,0;Meshes/bighay,-116.32,-1.36,-22.1,4.54,9.98,4.54,U,2.4435,0;MainGrass,-129.49,-6.47,-15.45,7.32,5.45,5.14,R,1.8326,0;Part,-138.2,-3.74,-2.05,9.93,0.22,2.01,R,-3.1416,0;MainGrass,-158.5,-18.5,4.54,38.11,31.01,36.94,R,-3.1416,0",
_0x69E0 ="g0 0 0 0;g11 -6 0 -1;g11 -36 0 -8;g10 -31 0 -7;g10 -33 0 -6;g11 -33 0 -5;g11 -37 -13 -3;g12 -38 1 -2;g11 -37 -1 0;g12 -39 0 0;g10 -32 0 0;g12 -37 0 2;g11 -36 0 10;g12 -36 0 9;g10 -33 0 4;g10 -31 0 8;g12 -37 0 -1;g10 -34 1 1;g11 -34 -1 13;g10 -25 0 20;g10 -20 0 25;g12 -23 22 33;j0 4 -22 -5;a12 -26 108 33;a10 -15 35 29;a11 -9 -9 37;g12 -1 -61 36;j7 2 -4 16;a3 3 49 16;a12 8 78 36;a11 13 24 35;a10 14 -22 29;a12 17 -76 33;a12 14 -128 35;j8 5 -27 17;a2 3 38 10;a11 9 81 35;a12 9 32 37;a12 1 -22 36;g11 -1 -75 37;g10 -8 -26 31;g12 -20 1 31;j5 -8 0 9;a5 -16 63 14;a12 -32 67 20;a11 -34 15 16;a10 -30 -33 14;a12 -32 -82 17;g12 -34 -16 14;g10 -34 0 8;g11 -35 0 7;j4 -5 0 1;a6 -27 77 5;a12 -36 62 8;a12 -36 9 10;a10 -31 -35 8;a10 -32 -79 9;g11 -33 -69 8;g10 -30 6 11;j5 -9 2 5;a7 -25 80 13;a12 -31 59 18;a10 -29 10 17;a11 -31 -37 17;a12 -37 -95 14;g12 -34 0 15;g10 -30 0 10;g11 -37 0 4;g10 -33 0 -7;j2 0 0 0;a8 -30 89 -10;a10 -31 50 -9;a12 -35 9 -12;a10 -28 -35 -16;a10 -23 -75 -21;g12 -23 -38 -30;g11 -17 1 -33;j9 -8 0 -20;a1 -4 34 -10;a10 -7 76 -31;a12 -2 39 -39;g12 0 -15 -36;g11 0 -14 -34;g12 1 -9 -36;j2 0 0 0;a8 1 90 -33;a12 -1 50 -36;a11 -1 -1 -37;a10 1 -43 -32;a12 4 -100 -37;g12 3 -1 -32;j0 -1 -21 6;a11 1 108 -41;a12 -3 37 -38;a12 -5 -16 -37;a10 -5 -56 -31;a11 -5 -121 -38;g12 -4 -38 -36;g12 4 1 -37;g11 5 -1 -37;g12 1 1 -37;g10 0 -1 -35;g12 0 0 -36;g10 0 0 -32;g10 -1 0 -32;g10 -1 0 -32;g11 1 0 -37;g10 1 0 -32;g12 1 0 -38;g10 2 0 -32;g10 3 0 -34;g11 3 0 -36;g11 3 0 -32;g11 11 0 -36;j9 10 1 -21;g1 5 30 -8;a12 21 86 -31;a10 19 32 -26;a10 21 -8 -26;a12 24 -57 -26;g10 24 -91 -23;g11 27 7 -25;g10 22 1 -24;g12 26 0 -27;j8 15 0 -15;a2 8 34 -8;a10 23 76 -22;a12 30 39 -22;g10 28 -10 -18;g10 19 -28 -22;j3 1 0 -3;a8 9 89 -30;a10 9 50 -31;a10 10 10 -31;a12 8 -37 -36;a12 4 -90 -37;g10 3 -121 -31;j6 0 -20 -15;a5 1 64 -20;a12 1 69 -38;a12 -2 17 -37;a10 -2 -31 -33;a11 -2 -81 -36;g11 1 -55 -34;j1 0 0 0;a10 8 96 -35;a12 3 47 -37;a11 -7 -7 -37;a10 -12 -48 -29;g12 -25 -66 -31;j7 -10 0 -10;a5 -17 64 -13;a10 -30 63 -13;a10 -31 23 -5;a11 -38 -21 -3;a12 -37 -76 3;g10 -31 -49 4;g12 -37 2 7;g11 -38 20 5;j0 6 -21 -1;a12 -41 110 9;a10 -31 37 10;a12 -34 -7 14;a10 -29 -48 14;g11 -33 -90 16;g12 -35 -1 11;j7 -17 3 4;a3 -14 45 3;a12 -38 79 8;a11 -35 22 9;a10 -31 -22 7;a10 -31 -61 6;g12 -37 -72 4;g10 -32 2 5;g10 -32 1 8;g10 -32 0 10;g12 -35 -1 10;j5 -11 0 3;a5 -21 63 7;a10 -28 61 14;a11 -29 22 24;a10 -22 -23 23;a12 -22 -77 30;g10 -19 -48 26;g12 -16 2 33;g10 -10 0 31;g10 -8 0 32;j1 0 0 0;a10 -5 103 38;a12 -3 44 36;a10 1 -2 32;g10 1 -27 32;g12 -8 -5 33;g10 -7 1 31;g10 -3 9 30;j0 0 -17 -5;a11 0 108 42;a12 0 38 39;a12 0 -17 36;a10 0 -59 33;g12 0 -96 36;g11 -6 -1 32;g10 -13 3 29;g12 -26 0 28;g10 -26 -4 20;j7 -12 -3 9;a4 -17 64 11;a10 -29 63 15;a10 -29 24 14;a10 -28 -16 14;a10 -30 -58 15;a12 -32 -110 17;g10 -26 -46 18;g10 -26 2 21;j8 -14 -10 12;a4 -10 50 9;a10 -24 69 22;a10 -24 31 23;a11 -24 -15 26;a10 -21 -55 25;a10 -20 -81 25;g12 -28 13 26;j8 -18 0 12;a2 -9 34 6;a12 -35 85 14;a10 -31 31 12;a11 -34 -15 11;a10 -31 -54 7;g11 -33 -70 7;g11 -34 7 9",
},
{
_0x03CA ="Rickety Rails", _0x31DD = 3,
_0x0939 ="Team2,1.99,-2.81,-0.4,16.69,0.41,7.82,R,1.9199,0;Team1,1.99,-2.81,-0.4,16.69,0.41,7.82,R,1.9199,0;Floor,11.99,-3.51,67.27,1.01,131.3,157.68,U,1.9199,0;top,-2.01,-1.29,29.38,4.95,0.25,4.95,L,0.7344,-0.47;top,-5.95,-1.12,41.33,4.95,0.25,4.95,L,0.3435,0.3;top,-14.24,-1.12,50.66,4.95,0.25,4.95,L,1.3909,0.3;Floor,-29.08,-3.51,64.46,1.02,25.06,11.36,U,-2.7576,0;top,-37.56,-1.22,50.91,4.95,0.25,4.95,R,-1.7508,-0.3;Meshes/brickybrick,-36.78,-3.3,49.71,6.23,0.83,4.68,U,-1.3908,0.3;Meshes/rocks,-33.05,-0.51,38.56,6.71,7.89,7.12,R,0.5236,0;Part,-32.79,6.42,30.7,0.5,0.5,5.61,R,0.1857,-0.09;Part,-30.27,7.41,27.64,6,0.1,1.3,R,0.2873,-0.06;top,-24.43,14.81,25.69,4.95,0.25,4.95,R,0.4899,-0.01;MainGrass,-32.4,8.22,9.89,18.2,31.78,11.62,R,1.1345,0;Part,-33.39,27.11,16.25,7.06,1.06,9.06,R,3.0543,0;Part,-33.92,27.11,18.68,4.06,1.06,9.06,R,2.4260,0;top,-30.09,32.82,28.85,4.95,0.25,4.95,R,-0.8727,0;Part,-29.35,41.79,36.54,0.5,0.5,1.21,R,2.1642,0;Part,-20.17,48.16,38.5,6,0.1,1.3,R,1.2915,0;Part,-22.02,53.43,43.37,3.5,1.05,5.05,R,-1.6755,0;Part,-25.11,53.43,43.53,4.24,1.05,5.05,R,-1.3963,0;Part,-28.61,53.43,45.26,2.04,1.05,5.05,R,-0.3491,0;Part,-47.78,50.28,49.71,0.5,0.5,5.9,L,1.2989,0.31;Part,-47.9,50.02,50.46,2.7,0.1,1.3,L,1.2989,0.31;Part,-49.27,49.56,50.08,2.7,0.1,1.3,L,1.2989,0.31;Part,-52.89,48.92,47.1,0.5,0.5,6.35,L,0.9187,0.15;Part,-56.44,47.49,46.95,6.45,0.1,1.3,L,0.8432,0.12;Part,-57.83,48.41,41.75,0.5,0.5,8.61,L,0.6198,0.01;Part,-58.74,47.32,44.23,6,0.1,1.3,L,0.6198,0.01;Part,-59.82,47.3,42.73,6,0.1,1.3,L,0.6198,0.01;Part,-60.69,47.29,41.51,6,0.1,1.3,L,0.6198,0.01;Part,-62.06,47.14,40.04,6.4,0.1,1.3,L,0.7774,0.09;Part,-63.97,46.71,38.78,6,0.1,1.3,L,1.0477,0.21;Part,-65.54,46.32,37.88,6,0.1,1.3,L,1.0477,0.21;Part,-66.81,46.01,37.14,6,0.1,1.3,L,1.0477,0.21;Part,-68.55,45.53,36.3,6.46,0.1,1.3,L,1.2315,0.28;Part,-70.26,45.05,35.49,6,0.1,1.3,R,-0.0222,-0.28;Part,-72.07,44.37,35.25,6,0.1,1.3,R,-0.0222,-0.28;top,-83.44,45.41,37.22,4.95,0.25,4.95,L,0.3850,-0.11;Part,-96.41,22.16,49.27,6,0.1,1.3,R,1.1429,0.15;Part,-98.08,20.3,52.74,6,0.1,1.3,R,1.0636,0.11;Part,-98.73,19.58,54.08,6,0.1,1.3,R,0.9848,0.07;top,-106.57,25.49,56.2,4.95,0.25,4.95,R,-0.9774,0;top,-109.16,30.99,55.8,4.95,0.25,4.95,R,-1.9373,0;Part,-110.86,31.19,56.06,17.2,0.15,1.7,R,0.1571,0;Part,-117.92,28.57,41.89,6,0.1,1.3,R,1.9897,0;Part,-118.76,28.57,40.44,6,0.1,1.3,R,2.0944,0;Part,-119.67,28.57,39.13,6,0.1,1.3,R,2.1817,0;Part,-120.5,28.57,37.94,6,0.1,1.3,R,2.1817,0;Part,-123.29,28.64,28.82,4.32,1.05,5.05,R,-1.9897,0;Part,-130.39,10.71,22.33,5.7,35.5,31,R,-0.1745,0;SecondaryGrass,-113.63,-2.98,-3.07,19.99,0.02,19.28,R,2.0944,0;Part,-111.55,-2.91,-10.63,0.2,28.3,6.85,U,-1.7104,0",
_0x69E0 ="g0 0 0 0;g10 0 0 1;g10 -2 0 27;g10 -5 0 32;g12 -8 0 36;g10 -6 0 32;g10 -6 0 31;g10 -6 0 32;g11 -6 0 37;g12 -6 0 36;g10 -6 0 32;g10 -5 0 32;g10 -3 0 31;g10 -4 0 32;j3 0 0 5;a9 -5 89 32;a11 -3 54 37;a12 -2 1 38;a10 -1 -41 31;g10 1 -38 30;g12 -1 4 36;j5 -2 -1 10;a6 -6 77 26;a12 -4 62 37;a12 -2 8 37;a11 -2 -44 37;g12 -4 -99 37;g10 -7 -18 31;g12 -18 -12 31;j6 -11 -6 9;a5 -16 62 12;a10 -22 62 23;a12 -23 22 30;a13 -27 -36 29;a10 -29 -68 16;g12 -29 -19 20;g12 -25 -20 19;j5 -7 -4 5;a5 -16 64 12;a11 -31 70 20;a10 -27 17 18;a12 -29 -30 23;a10 -26 -67 18;g12 -34 -94 16;g10 -31 5 6;g11 -37 0 -6;j7 -14 0 -7;a3 -14 49 -8;a10 -28 70 -16;a10 -30 30 -11;a12 -35 -14 -12;a12 -34 -68 -15;g10 -18 -16 -21;g11 -11 13 -33;g12 -2 -23 -32;j8 2 -24 -13;a4 2 48 -15;a10 6 68 -31;a11 10 30 -36;g10 9 -17 -31;g10 10 -18 -30;g10 8 1 -31;g10 5 7 -30;j0 -1 -17 5;a12 6 110 -41;a12 6 39 -37;a10 7 -9 -31;g11 18 -50 -32;g12 29 9 -22;j0 -4 -18 3;a12 38 108 -20;a11 33 38 -17;g12 28 3 -23;g10 20 7 -24;g12 5 8 -36;g11 -11 2 -36;j4 -1 1 -5;a8 -7 89 -31;a12 -12 54 -36;g11 -12 22 -35;g10 -20 10 -25;g10 -12 18 -13;j0 -1 -18 1;a10 -8 104 -7;a12 -30 50 14;a10 -9 1 30;a12 -8 -48 36;g10 -9 -38 31;g11 3 2 37;j9 8 0 19;a1 5 33 10;a12 8 83 36;a12 -1 30 37;g10 3 -17 32;g11 5 -23 37;j4 0 0 5;a8 3 87 32;a12 5 54 39;a11 -1 15 32;g10 7 25 19;j2 0 0 0;a10 30 98 6;a10 32 42 -3;g12 36 -1 9;g10 26 -18 18;j3 3 2 5;a8 10 90 29;g10 -15 49 26;a10 -22 10 24;g12 -22 -37 30;g10 -27 4 16;g10 -32 18 1;j0 5 -18 0;a10 -36 100 9;a12 -32 47 18;a11 -34 -7 16;a10 -31 -48 8;g12 -36 -106 9;j7 -15 -9 4;a5 -20 62 7;a11 -36 68 13;a10 -30 16 10;a12 -35 -32 12;a12 -37 -85 8;g10 -30 -66 2;g10 -29 -18 2;g10 -29 -9 -9;g11 -26 1 -27;g12 -22 -5 -29;g12 -28 -1 -24;g10 -27 -9 -17;g11 -32 -5 -16;g10 -26 -9 -19;g10 -23 -4 -22;g12 -28 -5 -24;g10 -27 -5 -15;g10 -29 -6 -11;g12 -34 -15 -12;g11 -34 -10 -13;g10 -27 -6 -15;g12 -32 -8 -18;g10 -28 -8 -14;g12 -34 -14 -10;j10 -24 -8 -4;a1 -11 34 -1;a10 -32 76 -2;a12 -37 40 5;a12 -36 -15 9;a10 -31 -54 8;g12 -31 -31 17;g11 -28 -23 18;j8 -17 -9 10;a2 -8 34 5;a12 -29 85 23;a11 -27 32 26;a10 -24 -16 22;a11 -25 -58 22;a11 -28 -110 22;a12 -30 -167 22;a10 -26 -185 19;a11 -25 -43 23;g10 -19 -21 23;g12 -20 -12 27;g12 -18 -19 31;g11 -14 -17 29;j4 -2 -2 5;a8 -17 89 26;a10 -26 50 18;a10 -30 11 11;g10 -28 -29 7;j3 0 -5 0;a9 0 89 0;a11 -13 54 -8;a12 -35 1 -13;g12 -33 -34 -16;g11 -33 3 -18;g10 -20 1 -24;g12 -13 1 -35;j5 -3 0 -11;a7 -8 77 -25;a10 -13 57 -29;a11 -18 16 -33;a10 -14 -29 -29;a12 -12 -83 -35;g12 -15 -76 -33;g11 -26 -15 -27;g10 -22 0 -23;g10 -17 0 -27;j7 -7 2 -14;a5 -6 64 -21;a12 -5 69 -37;a11 -5 17 -37;a10 -10 -29 -30;a10 -8 -68 -31;g12 0 -46 -37;g10 5 -13 -32;g10 0 1 -32;g10 -1 0 -32;j5 0 0 -10;a7 1 76 -27;a11 5 60 -37;a12 6 7 -37;a10 6 -37 -31;a12 7 -93 -37;a11 9 -146 -36;a10 9 -167 -31;a12 8 -255 -38;g12 9 -76 -35;g10 9 3 -30;g11 12 0 -36;g12 12 0 -35;g10 10 0 -30;g10 13 0 -29;g12 15 0 -35;g11 14 0 -34;g10 10 0 -31;g10 10 2 -30;g12 11 2 -36;g12 6 1 -22",
},
{
_0x03CA ="Construct Course", _0x31DD = 2,
_0x0939 ="Floor,14.61,-3.53,28.75,82.85,1.07,82.8,R,3.1067,0;Conveyor,4.6,3.1,9.7,6.7,0.05,6.75,R,-1.1345,0;top,10.61,6.88,20.99,4.95,0.25,4.95,R,1.9010,0;Conveyor,20.66,9.23,29,6.6,0.05,6.75,R,-0.6109,0;Part,41.13,11.56,30.7,23.6,0.55,23.8,R,1.5708,0;Part,45.49,20.99,36.23,2.25,0.25,16.55,R,0.0000,0;Part,51.86,25.56,36.1,2.15,0.55,12.5,R,1.5708,0;Part,53.21,25.78,30.7,0.7,1,24.45,R,-1.5708,0;Part,57.46,25.05,33.6,8.77,0.15,6.65,R,-1.5708,0;Part,59,25.16,34.55,0.06,0.66,0.66,U,0.2662,0;Part,71.36,28.6,29.05,2.25,0.25,22.45,R,-2.7554,-0.08;Part,78.59,30.11,26.02,1.9,0.76,0.38,U,0.3863,0.08;Part,78.29,41.23,19.55,1.77,1.64,18.5,R,-0.3894,0;Part,94.03,28.94,6.87,1.8,1,39.7,L,-0.6271,0.09;Part,93.86,29.52,6.69,2.25,0.25,39.7,L,-0.6271,0.09;Part,103.69,27.72,-7.72,0.38,0.38,0.38,L,2.5145,-0.09;Floor,129.32,-3.53,-47.97,81.45,1.07,82.8,R,1.5708,0;Part,116.8,7.18,-37.44,2.25,0.25,17.4,R,-1.3214,0.25;Part,106.49,15.79,-52.28,2.25,0.25,21.5,R,-0.4122,0.02;Part,89.07,21.53,-56.04,4,6.75,4,U,-2.3562,0;Part,81.56,1.03,-63.55,4,53.5,4,R,0.7854,0;Part,83.07,35.86,-51.71,3.15,1.95,0.15,R,0.6692,-0.05;Part,74.75,31.78,-49.14,4,6.75,4,U,0.7854,0;Part,70.95,5.03,-52.94,4,61.5,4,R,0.7854,0;Part,60.34,1.03,-42.34,4,53.5,4,R,0.7854,0;Part,57.96,24.78,-44.72,4,2.75,4,U,-2.3562,0;Part,49.74,1.03,-52.94,4,53.5,4,R,0.7854,0;Part,54.88,29.62,-58.08,4,19.05,4,L,-2.3562,0;Part,44.22,41.43,-68.06,2.25,0.25,20,R,2.7319,0.17;Part,44.62,40.35,-68.09,2.25,0.25,20,R,2.7319,0.17;Floor,36.06,-3.53,-86.81,219.4,1.07,181.1,R,2.0071,0;Conveyor,9.83,-2.99,-43.06,9.9,0.05,38.85,R,1.3090,0",
_0x69E0 ="g0 0 0 0;g11 7 0 30;g11 10 17 38;j0 -2 -17 -6;a10 13 98 35;a12 17 46 35;g12 19 -9 31;g10 26 -9 54;j6 12 7 27;a5 17 67 35;a12 19 68 36;a12 18 15 31;a10 16 -29 27;g10 22 -60 24;g10 24 6 22;j6 13 0 12;a5 15 60 14;a10 23 65 22;a12 28 26 26;a12 27 -28 24;a11 29 -81 24;g12 59 0 36;g10 56 34 25;j0 -11 -21 -5;a12 58 107 20;a10 31 36 6;a10 31 -4 6;a12 39 -58 6;g11 36 -40 6;g10 32 1 5;g12 37 0 4;g10 33 0 2;g11 38 0 -2;g12 37 0 -8;g10 32 0 -5;g12 38 0 6;j8 19 0 10;a2 8 33 6;a11 16 83 26;g12 -9 28 26;j8 0 6 20;a2 4 34 7;a12 30 87 4;a11 33 30 -14;g12 37 -17 -9;g10 32 -3 -3;g12 39 -16 -5;g10 31 1 -8;g11 36 0 -9;j9 19 2 -4;a3 9 53 -2;a12 26 110 -11;a11 31 58 -20;a10 22 8 -23;a12 29 -41 -24;a12 34 -95 -14;g11 38 -35 -8;g10 30 6 -6;j4 6 1 -1;a8 31 89 -7;a11 35 55 -11;a11 30 4 -12;a10 28 -35 -15;g10 29 -62 -14;j8 22 -11 -3;a2 11 38 -2;a11 34 81 -13;a12 29 32 -23;g12 21 -24 -33;j1 0 0 0;a9 14 89 -28;a11 17 55 -33;a10 16 4 -28;a12 21 -45 -31;a12 25 -98 -28;g11 24 -149 -28;j5 4 6 -6;a5 3 66 -5;a12 15 64 -28;a12 15 14 -35;a10 13 -30 -29;a11 20 -85 -32;j8 13 -39 -18;a4 10 48 -12;a12 24 76 -29;a11 25 22 -28;a12 22 -32 -30;a10 15 -69 -28;g11 15 -61 -35;g11 12 -6 -29;g10 16 -5 -28;g10 20 -3 -26;g11 26 0 -27;g12 30 1 -24;a10 24 2 -22;a12 26 -30 -26;a11 21 -83 -31;a12 19 -136 -32;a10 16 -160 -28;g12 21 -224 -31;g11 22 11 -32;g10 16 0 -27;j4 2 0 -5;a8 11 88 -30;a12 10 52 -36;a10 8 3 -31;g11 10 -47 -36;j9 7 12 -22;a3 5 50 -15;a12 9 79 -38;a11 7 22 -35;a10 1 -22 -32;g12 -2 -34 -37;g12 -1 3 -35;g11 -2 13 -35;g10 -8 12 -28;g12 -11 16 -32;j2 0 0 0;a10 -15 98 -33;a10 -16 42 -28;a10 -16 2 -28;g10 -15 -36 -28;j8 -12 -8 -18;a3 -11 49 -11;a10 -29 67 -14;a12 -34 30 -14;a12 -34 -24 -15;g11 -35 -65 -14;g12 -33 -3 -15;g10 -28 11 -10;g10 -29 11 -13;g10 -28 10 -11;g12 -34 12 -11;j5 -11 -2 -3;a5 -21 64 -3;a11 -38 70 0;a12 -37 16 -1;g12 -37 -37 -6;g11 -31 -24 -23;g10 -19 0 -25;j5 -5 0 -9;a7 -14 80 -25;a12 -20 59 -30;a10 -27 11 -15;a10 -32 -29 2;g10 -28 -37 17;g10 -3 2 32;j5 3 0 10;a6 8 77 25;a12 13 62 35;g12 9 9 35;g11 4 2 23;g12 -10 13 33;j5 -7 -3 8;a7 -21 76 15;a11 -36 59 5;a10 -33 10 -2;a12 -37 -39 1;a10 -32 -76 0;g12 -37 -69 -3;g11 -38 35 1;j9 -20 3 8;a2 -10 34 5;a11 -32 85 18;a12 -33 32 18;a11 -31 -20 18;a10 -26 -63 20;a12 -28 -122 26;g10 -23 -111 22;g12 -33 -1 15;g11 -33 -14 -14;j10 -14 1 -22;a1 -3 17 -5;a11 -19 93 -32;a10 -21 36 -24;a10 -21 -2 -24;a12 -24 -52 -29;g10 -19 -78 -25;g12 -11 6 -35;j1 0 0 0;a10 14 100 -32;a10 25 43 -21;a12 28 1 -25;g11 26 -25 -20;g11 22 0 -12;g11 9 16 -28;g10 -9 30 -28;j0 2 -17 5;a12 -20 110 -38;a11 -23 39 -29;g11 -27 35 -8;g10 -29 -10 9;j1 0 0 0;a10 -37 101 2;a10 -29 43 -12;a10 -22 4 -23;a12 -22 -45 -30;a11 -30 -98 -22;g11 -29 -72 -10;j5 -10 -1 -4;a6 -24 77 -10;a10 -29 57 -14;a12 -34 16 -14;a12 -38 -37 -1;a11 -37 -91 6;a10 -31 -120 2;a12 -38 -190 1;a10 -31 -205 5;a12 -34 -289 16;j10 -19 -58 18;a1 -7 34 8;a12 -23 83 30;a12 -25 29 28;a11 -29 -23 23;a12 -24 -78 28;g10 -10 -80 26;j3 -2 2 4;a7 -15 76 23;a10 -19 55 25;a12 -21 14 31;a11 -19 -39 33;g11 -16 -80 28;j8 -7 -26 6;a3 -4 49 2;a10 -12 68 22;a10 -13 28 29;a12 -16 -16 33;a10 -13 -56 30;g10 -10 -75 22;j3 0 2 0;a7 -5 76 8;a11 -12 60 33;a12 -12 6 35;a12 -10 -46 36;g10 -9 -83 31;j6 -2 -13 3;a5 -2 64 5;a12 -13 69 31;a10 -11 17 30;a12 -14 -29 35;a10 -10 -68 30;g10 -5 -37 13;j0 0 -17 0;a11 -7 110 22;a12 -8 39 36;a10 -6 -9 32;a10 -3 -51 16;g12 0 -87 1;g10 0 6 0",
},
{
_0x03CA ="Hill Hike", _0x31DD = 2,
_0x0939 ="PlayerSpawn,0,-3.23,0,0.45,15.5,15.45,U,0.0873,0;Part,-16.26,-0.6,1.29,23.99,1.05,6,L,0.0698,0;Part,-29.04,3.97,2.18,3.44,0.05,6,R,-1.5010,0;Part,-31.99,3.97,2.16,3.44,0.05,6,R,-1.6581,0;Part,-31.97,4.02,4.7,0.05,0.55,1.05,U,-0.0873,0;top,-37.81,7.8,9.81,3.95,0.25,3.95,R,1.9024,0;Part,-34.55,16.04,17.81,7.45,1.05,0.2,R,0.8378,0;top,-34.37,20.5,19.37,3.95,0.25,3.95,R,1.5359,0;SecondaryGrass,-23.69,22.53,33.92,32.74,0.02,31.93,R,0.9070,0;Part,-17.05,21.99,24.92,8.63,1.03,9.38,R,-2.0246,0;Part,-8.67,22.69,18.08,6.45,1.65,0.2,R,2.8449,0;top,-3.92,31.14,17.76,3.95,0.25,3.95,R,1.5882,0;Part,2.38,34.09,27.43,7.45,1.05,0.2,R,-2.7751,0;SecondaryGrass,3.27,38.79,40.46,11.74,0.01,11.45,R,0.5061,0;Wedge,-9.16,41.4,49.85,1,7.3,25.34,U,0.7413,-0.1;Wedge,-16.45,43.81,56.85,1,5.67,6.46,L,-1.0968,0.18;Part,-16.64,24.12,57.69,8.6,40.35,2,R,1.3439,0;SecondaryGrass,-24.42,43.04,57.93,11.74,0.01,11.45,R,-2.3429,0;Wedge,-22.04,44.42,60.24,0.46,1.25,2.85,R,0.6807,0;Part,-39.28,45.44,63.82,6.45,1.95,0.2,R,-1.7279,0;Part,-58.53,47.34,55.8,6.45,1.95,0.2,R,0.7330,0;Part,-56.92,47.34,54.94,7.45,1.05,0.2,R,0.6632,0;Part,-60.55,-1.6,47.38,8.6,105.62,2,R,1.1694,0;Wedge,-60.1,50.73,46.34,1,8.33,2.12,U,-1.7314,-0.07;Wedge,-57.4,55.75,27.59,1,8.33,37.07,U,-1.7314,-0.07;Wedge,-61.75,55.76,27.72,1,7.95,34.71,U,-1.9128,0.11;Wedge,-55.09,60.78,10.65,1,7.95,3.28,U,-1.9128,0.11;Part,-55.12,32.6,9.79,8.6,57.31,2,R,-1.5359,0;top,-49.81,64.41,2.85,3.95,0.25,3.95,R,-0.6981,0;top,-48.28,68.9,2.74,3.95,0.25,3.95,R,-3.0543,0;Part,-36.13,57.99,16.61,9.9,1.05,0.2,R,-2.3038,0;Part,-28.48,63.84,25.57,8.64,1.04,9.39,R,-0.9772,0;SecondaryGrass,-22.04,64.38,24,11.74,0.01,11.45,R,1.0556,0;Part,-17.25,63.84,23.21,8.6,1,7.05,R,-2.1291,0;Part,-3.22,66.59,21.75,6.45,1.65,0.2,R,0.9948,0;Part,8.04,69.04,35.49,12.85,1.05,0.2,R,0.2443,0;Part,6.47,69.04,36.18,10.15,1.65,0.2,R,0.2618,0;Part,7.38,73.04,47.91,6.45,1.95,0.2,R,-1.7802,0;Part,6.54,73.04,51.26,6.45,1.65,0.2,R,-1.8326,0;Part,6.27,72.87,52.36,0.25,5.7,0.25,R,2.8972,0;top,1.11,79.51,57.78,3.95,0.25,3.95,R,2.3562,0;Part,-23.09,77.14,62.78,8.9,1.95,0.2,R,1.7279,0;Wedge,-33.19,78.46,58.24,1,7.63,3.97,U,1.4672,-0.1;Wedge,-31.09,81.76,41.17,1,7.63,31.05,U,1.4672,-0.1;Wedge,-35.01,81.76,42.73,1,7.04,34.3,U,1.6323,0.12;Wedge,-36.6,85.06,23.45,1,7.04,4.95,U,1.6323,0.12;Part,-36.13,44.74,22.68,8.6,81.6,2,R,-2.1118,0;top,-29.05,92.31,13.53,3.95,0.25,3.95,R,3.1154,0;Part,-20.13,92.25,17.55,6.45,1.65,0.2,R,0.3142,0;Part,-15.39,100.12,17.17,0.25,5.7,0.25,R,-1.6930,0;Part,-24.35,100.45,40.52,26.08,1.08,31.33,R,-1.2566,0;SecondaryGrass,-21.57,101.01,42.18,30.92,0.02,30.15,R,0.8058,0;Part,-14.83,101.13,43.2,0.2,28.3,6.85,U,0.8060,0",
_0x69E0 ="g0 0 0 0;g10 -32 0 -3;g10 -34 0 -1;j2 0 0 0;a8 -32 87 1;a12 -37 53 4;a10 -32 2 4;a12 -37 -46 -1;g10 -31 -53 -1;j3 -6 0 1;a8 -30 86 2;a10 -32 51 3;a12 -37 11 5;a12 -37 -43 6;g10 -31 -50 5;j3 -6 -3 2;a7 -26 75 4;a11 -37 60 7;a12 -37 7 7;a10 -29 -37 12;g12 -35 -62 16;g11 -35 2 12;j10 -26 0 7;g1 -5 18 2;a10 -27 82 17;a11 -30 47 22;a12 -33 -7 17;g11 -28 -60 25;g10 -6 -2 32;j5 1 1 11;a7 4 76 26;a12 9 62 36;g10 10 16 30;j5 5 7 11;a5 10 63 19;a10 18 61 27;a12 26 22 29;g11 27 -31 23;g10 23 -12 8;j0 -2 -13 0;a12 27 132 6;a11 36 73 12;a10 31 21 8;a12 36 -26 6;a12 35 -77 -6;g11 35 -86 -11;g12 34 3 -11;j10 25 0 -8;a2 11 40 -4;a11 34 90 -9;a12 37 38 -6;a10 33 -12 -4;a12 34 -59 9;g10 32 -93 7;j5 12 1 0;a5 20 62 -5;a10 27 62 -18;g11 30 40 -19;g10 31 6 -13;g12 36 0 4;j2 0 0 0;a10 24 100 27;a11 15 47 34;a12 15 -6 34;a10 14 -49 29;g10 15 -24 30;g10 16 -9 28;j5 3 0 10;a7 6 77 26;a10 10 56 30;a11 13 16 35;a11 9 -28 31;g11 -9 -30 37;g12 -16 19 34;j0 2 -18 -5;a11 -27 110 32;a10 -26 37 20;a12 -32 -7 18;a10 -28 -48 15;g10 -28 -44 18;j2 0 0 0;a10 -28 101 25;a11 -22 46 30;a12 -20 -6 31;a12 -23 -60 30;g10 -23 -61 22;j3 -4 -3 5;a7 -21 80 19;a11 -25 59 25;a10 -21 11 25;a10 -19 -29 25;g12 -25 -70 28;g10 -24 -9 22;g12 -28 3 25;g11 -31 -26 22;g12 -34 1 16;g10 -31 0 8;g12 -38 0 1;g10 -32 0 0;g11 -39 0 2;j7 -16 0 3;a5 -20 64 5;a10 -32 63 7;a12 -36 24 9;a10 -30 -22 10;a10 -31 -65 12;g11 -36 -15 12;j5 -10 1 4;a5 -20 63 5;a12 -37 70 -5;g10 -8 6 -3;a10 -20 33 -2;g12 -30 6 -8;j8 -5 0 -12;a3 -12 54 -9;a12 -35 92 -7;a12 -37 38 -7;a10 -31 -10 -7;a11 -35 -61 -13;a12 -33 -114 -18;a10 -27 -141 -17;g12 -28 2 -26;g10 -20 0 -26;g11 -12 17 -36;j0 1 -17 5;a10 -9 98 -36;a12 -16 45 -33;a10 -16 -4 -28;g12 -12 -61 -37;g6 2 2 -18;g6 3 1 -18;g10 4 9 -31;g10 5 9 -32;g10 4 8 -32;g11 5 9 -32;g10 4 9 -31;g10 5 9 -32;g10 4 9 -32;g10 4 9 -31;g10 5 8 -32;g10 4 9 -32;g11 5 9 -32;g10 4 9 -31;g10 5 9 -32;g10 4 8 -32;g10 5 9 -32;g10 4 9 -31;g10 5 9 -32;g10 4 9 -32;g11 4 9 -31;g10 5 8 -32;g10 4 9 -32;g16 14 10 -54;j5 5 0 -10;a5 9 63 -19;a10 15 61 -28;a12 21 22 -31;a12 22 -31 -31;g10 1 -54 -15;j3 0 2 0;a8 0 89 0;a12 20 55 2;a10 32 4 4;g12 31 -45 18;g11 19 6 34;j0 -3 -17 -5;a12 28 110 32;a10 24 37 22;a10 22 -3 22;a10 23 -42 23;a12 24 -98 28;a10 20 -126 25;g11 25 -99 30;g12 28 3 24;g10 27 0 17;j7 15 0 9;a5 19 64 10;a10 28 63 15;a11 34 23 16;g10 30 -22 11;g12 38 -3 7;g12 37 1 6;g11 38 0 4;g10 32 0 1;g12 39 0 -2;g12 37 0 1;g10 28 -1 -1;g10 34 0 -2;j3 5 0 -1;a7 26 77 -2;a11 38 62 -2;a10 32 11 0;a12 37 -38 0;g12 39 -53 0;g11 37 -12 3;g10 29 0 13;g12 30 0 25;g10 24 0 21;j3 4 0 3;a9 25 87 20;a10 23 49 22;a11 26 6 27;a12 24 -46 28;g10 20 -49 27;g12 18 2 33;g10 7 0 31;g11 3 0 38;g10 -1 0 32;g12 -8 0 38;j8 -3 0 21;a2 -1 34 11;a10 -4 76 31;a12 -6 39 37;a10 -2 -9 32;g11 -6 -60 37;g10 -6 0 33;g12 -9 0 36;g12 -17 17 35;j0 3 -17 -5;a11 -23 108 37;a10 -13 35 28;g12 -14 -11 36;j8 -9 -3 20;a4 -10 50 12;a10 -30 69 10;a11 -37 32 0;g10 -32 -11 8;g12 -34 -1 16;a12 -36 -21 7;a10 -32 -59 2;a11 -37 -119 0;j9 -23 -33 1;a1 -10 34 1;a10 -32 73 4;a12 -35 36 11;a12 -35 -17 13;g10 -31 -58 9;g11 -39 -22 3;g12 -37 0 -1;g12 -38 0 -8;j6 -15 0 -6;a5 -20 64 -6;a10 -31 63 -8;a12 -33 23 -17;a10 -25 -22 -20;g12 -18 -75 -32;g11 -19 -13 -34;g12 -19 7 -31;g10 -16 7 -28;g12 -10 8 -35;g10 -2 7 -31;g11 -5 8 -38;g11 -2 6 -35;g11 -3 7 -35;g11 -3 6 -35;g11 -2 7 -35;g11 -3 14 -35;g12 -8 -2 -36;g12 -8 6 -36;g11 -5 6 -38;g12 -3 6 -37;g10 -2 6 -32;g12 0 6 -37;g11 1 7 -38;g10 2 6 -32;g10 9 6 -30;g10 14 2 -30;g12 17 -9 -33;j3 2 -5 -5;a9 15 87 -28;a10 18 48 -27;g11 28 7 -24;g10 31 5 -12;j9 22 4 2;a2 9 30 2;a11 36 85 10;a12 37 31 7;a11 34 -22 14;a12 33 -75 18;g10 31 -36 12;j0 -5 -18 -2;a10 36 100 10;a10 31 43 7;g10 30 15 11;j3 6 3 3;a9 11 82 24;a11 -7 43 37;a12 -7 -11 37;a10 -5 -52 31;g10 -3 -48 33;g12 1 2 38;g10 2 0 32;g10 5 0 32;g11 8 1 37;g12 5 0 37;g12 1 0 37;g10 1 2 32;g11 3 3 38",
},
{
_0x03CA ="Obstacle Course", _0x31DD = 2, _0xB6D5 = 53.15, _0xB608 = 16,
_0x0939 ="Part,-0.93,1.49,54.36,2.29,8.92,7.77,U,0.0000,0;RopeShaftRoundSmoothBase,-107.63,15.16,27.21,0.25,2.82,0.25,R,1.2441,0;Part,-23.18,8.87,-0.75,2,0.45,2,L,-0.0000,0;Part,-78.73,11.9,89.49,3,0.6,3.07,L,-0.0000,0;Part,-35.73,11.92,-0.75,2,0.45,2,L,-0.0000,0;Part,-105.3,2.23,70.08,3,0.6,3.07,L,-0.0000,0;Part,-5.43,0.91,69.61,0.6,8.31,6.03,U,0.0000,0;Part,-107.28,-5.06,49.11,3,0.6,3.07,L,-0.0000,0;Part,-108.45,-1.6,60.42,3,0.6,3.07,L,-0.0000,0;RopeShaftRoundSmoothBase,-109.37,21.61,32.34,0.7,6.4,0.1,R,1.2441,0;Part,-89.42,8.85,86.21,3,0.6,3.07,L,-0.0000,0;Part,-5.43,-0.01,69.61,2.29,8.92,7.77,U,0.0000,0;SecondaryGrass,-18.07,-11.5,73.83,59.19,0.02,49.43,L,-0.0000,0;grass,-57.41,-12.82,39.75,177.96,1,175.96,L,1.5708,0;Part,-60.73,16.27,-0.75,2,0.45,2,L,-0.0000,0;Part,0.87,-3.02,-0.65,8.8,0.05,16.5,L,-0.0000,0;Part,-10.73,6.27,-0.75,2,0.45,2,L,-0.0000,0;Part,-98.31,5.2,79.4,3,0.6,3.07,L,-0.0000,0;RopeShaftRoundSmoothBase,-105.14,12.61,19.88,0.7,1.79,0.1,R,1.2441,0;Part,-0.93,2.62,54.35,0.25,28.3,4.65,U,0.0000,0;SecondaryGrass,-92.48,-11.5,6.44,38.52,0.02,32.31,L,-3.0543,0;Part,-48.43,14.92,-0.75,2,0.45,2,L,-0.0000,0;Part,-67.25,14.67,90.66,3,0.6,3.07,L,-0.0000,0;MeshPart,-109.85,12.22,34.11,11.91,26.68,12.87,L,1.7453,0",
_0x69E0 ="g0 0 0 0;g56 -25 0 -9;g10 -32 0 -7;j11 -33 -0 -1;g0 -5 18 -1;a12 -38 92 1;a10 -32 37 1;c11 -23 22 2;g12 -31 21 2;a12 -38 -2 1;j6 -16 -12 1;a6 -22 67 0;a11 -36 66 1;a12 -38 16 -1;a12 -37 -37 -2;c11 -34 -72 -1;g12 -22 25 0;a11 -36 0 -1;j5 -11 -4 -1;a5 -21 63 0;a10 -32 63 -1;a12 -38 24 -1;a12 -37 -29 -2;a11 -37 -83 -2;g11 -25 22 0;g11 -36 6 1;a12 -39 -16 1;j1 0 0 0;a11 -36 98 1;a11 -37 48 0;a10 -32 0 1;a12 -39 -54 0;g10 -31 -24 1;g12 -37 8 2;a11 -36 -8 1;j2 0 0 0;a10 -38 100 1;a10 -32 43 0;a10 -31 4 1;a10 -34 -37 -1;g11 -36 -79 -2;j10 -28 4 -2;g1 -5 17 -1;a11 -39 95 -1;a12 -36 37 0;a10 -33 -10 -1;a12 -37 -62 1;a11 -36 -111 3;a12 -37 -166 3;a11 -37 -221 6;g11 -33 -157 10;g11 -35 18 11;g10 -30 1 11;g12 -36 0 13;g10 -32 0 11;g11 -35 0 13;g12 -35 0 16;g12 -33 0 16;g12 -35 0 14;j3 -5 0 2;a8 -31 90 11;a12 -36 50 -2;g12 -16 6 -4;j3 0 0 -1;a8 -4 101 -1;g10 -28 68 -7;g12 -17 25 6;j8 -6 0 5;g4 -3 54 2;a11 -19 105 13;a10 -26 48 18;a10 -26 9 20;a12 -24 -41 29;a11 -18 -90 32;j7 -6 -3 15;g3 -4 49 14;a12 -14 79 37;a10 -11 23 30;a12 -14 -22 33;g10 -11 -62 30;j5 -4 -9 11;a6 -8 77 26;a10 -10 56 30;a12 -12 17 35;a12 -10 -38 36;g10 -7 -34 29;j1 0 0 0;a11 -9 101 36;a11 -11 42 34;g10 -12 -1 27;g12 -7 3 25;j10 -3 16 22;a1 -1 34 10;a12 2 83 37;a12 2 29 38;a12 4 -25 38;a11 7 -76 35;a10 9 -114 33;a12 11 -171 34;a10 4 -193 31;g10 -2 -162 33;g11 2 10 37;j7 3 -5 16;a5 3 62 21;a10 -4 62 32;a12 -5 22 37;a10 -3 -26 33;g11 -1 -48 37;g12 5 2 37;a10 5 -5 32;j2 0 0 0;a10 9 98 36;a10 10 42 30;a12 12 -1 36;g11 17 -55 33;g12 22 -2 34;j8 13 -3 16;a3 10 45 11;a12 28 77 24;a10 20 24 25;a12 22 -22 31;g11 27 -67 25;g11 27 5 22;j8 17 0 13;a3 11 45 9;a12 30 80 23;a12 30 25 25;a11 27 -27 23;g10 28 -53 18;g12 34 3 15;j6 16 -1 7;a4 14 45 4;a12 38 79 9;a11 36 22 9;a12 34 -29 11;g11 37 -58 11;g10 32 3 6;j10 27 -1 4;a1 4 13 1;a11 37 95 5;a10 32 38 5;a12 37 -5 6;a12 36 -58 7;g11 39 -27 6;j12 31 0 2;g0 7 22 1;a11 36 89 -5;a10 32 36 -4;a10 32 -2 -2;a12 37 -53 -4;a10 31 -87 -7;a10 31 -127 -8;a12 35 -197 -12;g10 30 -212 -11;g12 35 -15 -17;g11 33 1 -16;g12 34 0 -19;g11 32 7 -19;g10 29 9 -17;g12 32 1 -19;g10 28 0 -16;g12 36 0 -14;g11 35 0 -12;g12 36 0 -14;g10 30 0 -12;g10 30 0 -12;g12 35 0 -15;g12 34 0 -16;g11 35 0 -16;g10 30 0 -12;g12 36 0 -14;g10 30 0 -12;g11 35 0 -13;g10 32 0 -6;g12 38 0 -3;g10 33 0 -6;g12 36 0 -5;g10 32 0 6;g11 38 0 -3;g10 31 0 -8;g10 15 -1 -14;g10 -29 1 11;j5 -8 0 7;a7 -16 76 21;a10 -14 57 29;a12 -9 13 9;a11 -5 -43 -1;a12 21 -95 -11;j7 14 -9 -10;a5 20 63 -9;a11 36 68 -4;a10 14 15 2;a10 1 -24 0;a12 9 -77 -7;g10 1 -46 -2;g10 0 2 0;g12 -9 0 4;j6 -13 0 12;g4 -10 49 12;a10 -21 69 24;a10 -19 31 26;a10 -1 5 2;j6 1 -3 0;a5 26 49 -30;a10 22 40 -34;g12 25 10 -30;g12 22 3 -29;g10 14 0 -30;g11 -17 0 -22;g11 -18 0 -20;g11 24 -1 -30;j2 0 0 0;a10 22 100 -30;a11 14 47 -35;a11 10 -2 -30;a11 8 -53 -36;g12 8 -68 -37;g10 7 7 -32;g11 6 2 -37;g12 1 0 -2",
},
{
_0x03CA ="Unstable Savannah", _0x31DD = 2, _0xB6D5 = 53.15, _0xB608 = 16,
_0x0939 ="Part,-91.64,-0.36,26.23,4.5,0.75,0.75,R,1.0472,0;Part,-108.48,14,-19.6,6.45,1.65,0.2,U,0.9512,0;LineSegment,-25.27,15.21,30.11,1.55,0.4,0.75,L,-2.6150,0.01;top,-93.14,12.78,-25.14,3.95,0.25,3.95,L,1.7017,0;Part,-117.41,5.27,-16.77,1,1,1,L,0.2182,0;Part,-76.62,18.95,-45.48,6.45,1.65,0.2,U,2.4086,0;top,-19.24,15.97,-4.67,3.95,0.25,3.95,L,2.4874,0;LineSegment,-41.01,18.81,39.29,1.56,0.2,1.86,L,-2.6150,0.01;LineSegment,-34.51,16.96,35.5,1.55,0.4,0.75,L,-2.6149,0.01;Part,-83.82,-2.48,32.15,4.5,0.75,0.75,R,1.9199,0;Part,-17.24,15.7,7.56,25.75,3.25,0.2,U,-1.5804,-0.02;Meshes/brickybrick,-83.17,-2.59,34.1,5.93,0.83,3.68,R,-0.9032,0.3;Part,-62.68,16.5,-50.02,6.16,1.01,8.01,L,2.8885,0;Meshes/brickybrick,-91.88,-1.94,26.71,5.78,0.83,3.58,R,-2.0944,0;Meshes/brickybrick,-91.65,-2.59,26.14,5.93,0.83,3.68,R,-1.7759,0.3;top,-53.57,21.33,-54.47,3.95,0.25,3.95,L,1.0036,0;viewingarea1,-99.22,-1.59,15.75,7.78,9.33,4.97,L,0.0873,0;Part,-115.77,5.95,-17.13,2,1,1,L,0.2181,0;Part,-106.9,14,-18.97,7.45,1.05,0.2,U,0.9338,0;Part,-40.16,27.06,-52.16,0.2,28.3,6.85,U,-1.4923,0;grass,-51.7,-4.1,-2.27,177.01,1.18,173.51,L,1.5708,0;SecondaryGrass,-26.57,-3.02,-16.08,55.1,0.03,58.44,L,-1.5708,0;Part,-64.45,16.5,-53.39,6.15,1,8,L,1.1083,0;Part,-64.91,20.3,39.72,6.45,1.65,0.2,U,-0.0262,0;Part,-74.36,18.95,-48.09,6.45,1.95,0.2,U,2.4609,0;Part,-18.3,14.8,24.56,6.45,1.65,0.2,U,2.6096,0;Part,-83.09,-0.36,34.15,4.5,0.75,0.75,R,1.9199,0;Part,-67.32,20.33,39.67,0.4,1.2,1,U,-0.0087,0;Part,-17.81,14.8,22.92,7.45,1.05,0.2,U,2.5921,0;Meshes/brickybrick,-100.58,-3.11,5.5,5.78,0.83,3.58,R,-2.6180,0;Part,-43.59,26.45,-53.32,6.17,1.02,9.92,L,-1.1083,0;Part,-62.05,20.3,41.49,12.45,1.05,0.2,U,-0.0436,0;Team1,-0.79,-2.85,2.42,16.69,0.41,7.82,L,-2.4435,0;Part,-83.89,15.7,-37.03,6.45,1.65,0.2,U,0.4363,0;Part,-82.83,15.7,-35.7,7.45,1.05,0.2,U,0.4189,0;viewingarea1,-111.72,-1.59,2.6,7.78,9.33,4.97,L,-0.9599,0;top,-5.8,0.81,-12.36,3.95,0.25,3.95,L,1.5972,0",
_0x69E0 ="g0 0 0 0;g56 1 0 -16;g12 -3 0 -38;j10 -8 0 -25;g2 -5 34 -9;a10 -14 76 -29;a10 -13 37 -29;a11 -15 -7 -34;a10 -22 -48 -24;g12 -29 -14 -22;g10 -31 1 2;j3 -5 0 2;a7 -23 77 12;a11 -34 62 17;a11 -30 10 9;g11 -37 -22 5;j7 -16 -4 3;a5 -20 62 7;a12 -34 68 15;c11 -25 23 15;g12 17 29 30;j6 5 3 15;g4 5 48 15;a12 7 76 37;a11 -1 22 37;a10 -3 -24 32;a12 -4 -77 37;g11 -1 -54 37;j2 0 0 0;a10 -1 100 38;a10 -1 43 32;a10 0 5 32;a10 -2 -36 32;a12 -6 -90 36;g10 -4 -32 32;g11 -4 -3 37;g12 -4 -2 37;g10 -8 -2 31;g10 -13 -2 29;g12 -23 0 30;j3 -3 0 4;a7 -16 75 22;a10 -17 55 27;a10 -17 16 27;a11 -21 -32 30;a12 -27 -84 26;j7 -11 -5 12;a5 -15 64 15;a10 -25 63 20;a11 -29 24 21;a11 -29 -22 16;a11 -35 -76 12;j10 -26 -35 7;g0 -5 17 2;a12 -36 93 10;a10 -29 36 12;a11 -33 -6 17;a10 -28 -48 15;g12 -32 -44 19;j2 0 0 0;a8 -27 89 16;a12 -33 54 18;a10 -28 4 16;a11 -35 -42 7;g10 -33 -66 4;j10 -27 -10 1;g2 -10 34 0;a10 -32 76 -1;a12 -39 40 0;a10 -31 -10 -1;a11 -38 -63 0;g10 -31 -91 -1;g12 -39 3 -8;g12 -36 0 -10;g11 -36 0 -15;g12 -32 1 -18;j10 -22 0 -13;g0 -6 21 -3;a12 -32 91 -18;a11 -33 37 -17;a10 -28 -9 -13;a10 -30 -48 -13;a12 -35 -111 -15;a12 -34 -155 -14;a10 -29 -179 -12;g11 -35 -55 -11;g11 -29 -24 -8;g11 -31 -24 -12;j2 0 0 0;a10 -30 99 -21;a11 -31 44 -20;a12 -30 -8 -21;a12 -23 -65 -32;g11 -20 -29 -29;g10 -16 -15 -24;j2 0 0 0;a8 -16 89 -28;a12 -21 54 -31;a12 -20 1 -31;a11 -21 -52 -31;g10 -18 -37 -28;j12 -14 26 -29;g0 -2 17 -5;a12 -12 93 -35;a11 -11 39 -36;a10 -9 -9 -31;a10 -10 -48 -30;a12 -12 -106 -35;g12 -26 -73 -29;j8 -16 -11 -9;g3 -14 49 -8;a10 -29 70 -13;a12 -35 31 -15;a10 -29 -15 -12;g10 -31 -40 -13;j10 -22 4 -15;g0 -4 18 -3;a12 -25 92 -28;a10 -22 37 -23;a11 -26 -6 -27;a10 -22 -49 -23;a10 -21 -87 -24;a10 -20 -127 -25;g10 -22 -10 -25;g10 30 0 -13;g10 30 0 -12;g10 30 0 -12;g10 30 0 -13;j5 -2 1 -11;a6 -3 76 -26;a10 4 57 -31;a10 14 20 -26;c12 -2 26 2;c12 0 26 0;c10 0 22 0;c11 0 26 0;c12 0 26 0;c10 0 23 0;c12 0 26 0;c10 0 22 0;c10 0 23 0;c11 0 26 0;c10 1 22 0;g12 22 4 -17;g12 32 2 -20;g10 27 -1 -17;j3 5 0 -3;a7 19 76 -18;a11 19 60 -32;a10 18 9 -27;a11 20 -30 -25;a11 26 -85 -26;g10 22 -80 -23;g13 27 2 -32;g11 24 0 -28;g11 25 -1 -26;g10 22 1 -23;g10 28 0 -18;g12 36 -2 -11;j2 0 0 0;a10 36 100 -7;a11 36 47 -12;a10 29 -3 -13;a10 28 -41 -15;g10 27 -81 -18;g12 34 -13 -18;g10 28 1 -16;g10 28 0 -17;j7 13 0 -9;a5 18 64 -13;a11 28 69 -23;a12 30 17 -24;a12 29 -38 -23;g11 29 -48 -25;j7 12 2 -11;a5 16 64 -14;a12 34 69 -16;a11 35 17 -12;a10 30 -29 -12;a12 33 -83 -17;g10 29 -85 -13;g12 36 5 -14;g10 30 0 -13;j3 5 0 -2;a8 28 89 -14;a12 32 54 -19;a12 31 1 -22;g11 31 -52 -21;j5 10 -6 -5;a7 26 77 -5;a12 38 62 3;a10 31 10 5;g10 32 -28 4;g11 38 -8 5;g12 37 0 5;g12 38 4 6;g11 37 2 6;g10 13 0 3",
},
{
_0x03CA ="Boot Camp", _0x31DD = 1,
_0x0939 ="Team2,-2.44,-2.86,1.07,16.69,0.41,7.82,R,2.7053,0;Part,-2.35,-3.02,0.97,0.05,34.2,31.65,U,-0.6109,0;Meshes/grassformoj,14.96,-3.04,17.45,43.99,0.03,42.91,R,0.2618,0;top,16.38,2.33,22.75,4.95,0.25,4.95,R,1.5708,0;Meshes/grassformoj,22.75,-3.03,45.96,44,0.04,42.91,R,-1.1345,0;Meshes/grasspatch3,18.28,-3.02,39.16,22.84,0.05,12.85,R,-3.0543,0;Part,18.75,5.05,44.23,12.3,0.6,3,R,-1.7453,0;top,11.42,8.93,51.24,0.1,2.5,2.5,U,2.0071,0;top,3.28,13.98,57.34,0.1,2.5,2.5,U,-2.0071,0;RopeShaftRoundSmoothBase,13.82,18.38,70.91,1.1,5.29,0.8,R,-0.9090,0;top,14.78,22.13,72.12,0.1,2.5,2.5,U,-1.9199,0;top,9.76,24.32,80.94,0.1,2.5,2.5,U,1.1345,0;Part,-12.65,-3.02,97.83,0.06,34.21,27.24,U,-0.0000,0;Meshes/grassformoj,-34.44,-3.03,91.79,44,0.04,42.91,R,-2.6180,0;Part,-41.16,-1.36,94.04,1.75,7.2,7.55,U,2.9843,-0.04;Union,-41.19,-2.2,94.14,3.43,7.14,7.14,U,-2.1893,0.09;Union,-59.06,-2.2,84.59,3.43,7.14,7.14,U,0.6032,0.09;Meshes/grassformoj,-62.97,-3.03,73.14,44,0.04,42.91,R,3.0543,0;top,-66.99,2.36,59.97,4.95,0.25,4.95,R,1.8326,0;top,-68.09,6.86,58.92,3.95,0.25,3.95,R,1.4835,0;top,-71.45,12.88,59.9,0.1,2.5,2.5,U,-2.3562,0;top,-78.47,22.13,38.99,0.1,2.5,2.5,U,0.5236,0;top,-72.58,24.32,29.81,0.1,2.5,2.5,U,-1.5708,0;Part,-63.09,12.9,12.13,22.3,0.6,3,R,-2.5307,0;Meshes/grassformoj,-35.2,-3.03,17.41,44,0.04,42.92,R,0.2618,0;Meshes/grassformoj,-57.88,-3.03,6.92,44,0.04,42.92,R,-1.5708,0;Part,-43.04,5.05,13.51,12.3,0.6,3,R,-0.5236,0;Meshes/log1,-29.57,17.35,19.04,0.97,9.66,1.02,L,1.4856,0;Meshes/log1,-30.12,24.54,25.48,0.97,9.66,1.02,L,1.4856,0;Part,-27.05,-2.95,50.37,0.2,44.3,22.85,U,-0.0000,0",
_0x69E0 ="g0 0 0 0;g11 15 0 12;g12 26 0 26;g10 22 0 25;g10 20 0 25;g10 20 0 27;g11 26 0 26;g10 22 0 24;g10 21 0 26;g12 22 0 30;g12 22 0 32;g11 20 0 31;g10 19 0 26;j9 13 0 19;a3 9 48 13;a10 16 68 27;a12 17 30 34;g11 17 -24 33;j5 6 -15 10;a5 12 63 18;a10 17 63 27;a12 17 24 33;a10 14 -24 31;a12 10 -73 34;a10 3 -107 32;g10 3 -53 33;g10 1 0 32;g11 -7 -1 37;j7 -4 0 16;a3 -5 49 16;a12 -10 76 35;g12 -8 22 37;g10 -9 7 30;g10 -23 8 23;j1 0 0 0;a10 -30 101 22;a11 -22 43 23;a11 -20 1 32;a10 -19 -44 27;g12 -23 -24 28;g10 -27 2 19;j1 0 0 0;a11 -31 97 18;a11 -33 49 18;a12 -31 -5 21;g10 -24 -49 23;g10 -8 -6 16;j3 0 5 4;a8 2 89 31;a11 8 51 33;a11 11 8 34;a12 22 -48 32;a12 30 -95 19;j8 18 -26 12;a2 9 34 6;a11 27 85 25;a12 25 31 28;g10 19 -15 25;g10 16 -24 22;j3 0 -2 1;a9 1 92 0;a11 0 52 0;a12 12 -1 16;g10 16 -43 28;g12 -5 -16 37;j1 0 0 0;a10 -20 100 31;a12 -24 47 28;a12 -23 -6 28;a10 -21 -49 26;g10 -22 -51 23;j6 -14 3 8;a4 -15 49 5;a11 -37 78 0;a10 -32 23 -5;a12 -36 -22 -9;a10 -32 -61 -5;a12 -37 -121 3;g10 -31 -146 8;j6 -14 -12 8;a5 -17 62 13;a10 -23 62 22;a12 -26 22 26;a10 -23 -24 22;a10 -22 -63 23;a12 -30 -123 23;a10 -25 -148 19;g11 -29 -128 24;g12 -30 5 22;g10 -29 0 13;j7 -16 0 5;a5 -20 64 6;a11 -36 69 11;a10 -31 18 5;a12 -37 -30 7;a12 -36 -83 9;g10 -32 -39 7;g10 -31 1 0;g11 -37 0 -8;j2 0 0 0;a10 -36 98 -10;a12 -37 45 -3;a10 -32 -4 1;a10 -32 -43 -1;g11 -34 -44 -13;g12 -31 -6 -21;j5 -9 1 -6;a5 -18 64 -12;a10 -28 63 -16;a12 -33 24 -15;g10 -28 -22 -16;g11 -22 -2 -19;j4 -4 0 -3;a8 -27 88 -16;a10 -30 48 -10;a10 -30 9 -11;a12 -34 -39 -14;a11 -35 -92 -14;g10 -29 -122 -13;g12 -31 -14 -21;g10 -19 -2 -25;j7 -6 -1 -15;a5 -7 63 -20;a10 -11 61 -30;a12 -16 22 -34;a10 -14 -24 -28;a11 -15 -77 -35;g10 -10 -5 -30;a12 -9 -8 -36;a10 -7 -50 -31;g10 -8 -32 -31;j2 0 0 0;a10 -6 100 -37;a11 -1 47 -38;a10 -10 -3 -30;g12 -10 -35 -34;j3 -1 1 -4;a7 -4 88 -21;a12 -8 118 -25;a11 -10 63 -3;a10 -29 14 1;a10 -8 -26 1;a12 -7 -79 2;g10 -18 -93 9;j5 0 3 0;a7 0 77 0;a11 -8 64 5;g10 -16 9 24;g12 -7 -30 10;g10 -25 2 -7;j2 0 0 0;a8 -28 89 -15;a10 -29 51 -18;a10 -25 9 -19;a12 -15 -37 -33;a11 -17 -95 -34;a10 -14 -14 -29;j0 2 -21 6;a10 -4 100 -37;a12 2 43 -36;a12 -1 -9 -38;g10 -3 -50 -31;j8 -1 -14 -21;a2 1 34 -8;a11 15 81 -32;a12 9 31 -22;g10 2 -15 -4;g10 3 1 -30;g10 12 1 -30;j7 8 0 -12;a5 13 63 -17;a11 23 72 -31;a10 16 15 -27;a12 22 -31 -31;g12 24 -80 -28;g11 4 4 -37;j2 0 0 0;a8 -9 88 -31;a12 -5 52 -37;a10 -1 3 -32;a10 -4 -37 -31;a12 -4 -92 -37;a10 -1 -122 -32;g11 18 -101 -34;j2 0 0 0;a10 31 98 -21;a12 25 45 -26;a10 16 -4 -28;a10 15 -44 -28;a11 24 -100 -28;g10 32 -17 -9;j9 20 4 -4;a3 16 49 -2;a10 32 70 -2;a12 36 31 -9;a11 37 -22 -6;a10 31 -61 7;a12 33 -121 17;a12 34 -175 16;g10 31 -93 12;j1 0 0 0;a11 35 98 14;a10 29 42 12;a10 30 3 12;a10 23 -35 5;a10 7 -69 -12;g10 7 -33 -5;j0 0 1 0;g11 -2 1 -5;g12 -1 1 0;g10 -6 -2 0;j1 0 0 0;a11 -9 100 17;a11 -1 42 21;g12 22 16 30;j3 4 -1 3;a9 28 89 14;a10 32 50 3;a11 36 8 -5;a10 32 -35 -1;j10 28 -37 6;a2 10 34 2;a10 32 76 5;a11 37 40 -4;g12 35 -15 -11;g10 33 -21 -4;j4 5 -5 1;a8 26 89 15;a12 3 55 34;a10 -6 4 32;g10 -12 -35 29;j8 -8 7 9;a3 -8 48 3;a12 -33 76 10;a12 -22 22 30;g11 5 -32 35;j8 18 -13 12;g2 9 34 6;a10 23 74 22;a12 1 37 36;a12 -6 -16 37;a10 -1 -56 32;a11 0 -116 37;a10 0 -141 32;a10 1 -181 32;g12 2 -206 39;g12 2 10 37;g10 2 1 32",
},
{
_0x03CA ="Cave Chaos", _0x31DD = 1,
_0x0939 ="Team1,0.72,-2.83,-2.55,16.69,0.41,7.82,L,-1.1278,0;Part,4.38,-11.18,-3.22,14.5,16.35,18.65,R,0.9646,0;Part,-5.33,-11.2,-1.3,26.65,16.35,9.7,R,1.1741,0;Part,-11.59,-11.1,1.61,17.38,16.38,1.53,R,1.1741,0;Part,-19.57,-7.75,8.2,12.23,16.38,1.53,R,-2.5347,0;Part,-18.66,-7.75,18.04,12.24,16.39,1.54,R,2.7187,0;Part,-15.85,0.53,32.43,7.45,1.05,0.2,R,-0.8767,0;Part,-14.46,0.53,33.42,6.45,1.65,0.2,R,-0.8592,0;Part,-13.71,0.35,34.27,0.25,5.7,0.25,R,-2.4126,0;Part,-12.23,-7.75,45.26,12.24,16.39,1.54,R,-1.4875,0;top,-5.73,4.2,52.27,3.95,0.25,3.95,R,1.7413,0;Meshes/rock,3.04,-7.26,54.43,8.01,17.83,11.14,R,-2.7091,0;Part,8.13,-1.53,66.51,17.75,1.95,0.2,U,3.0852,0;Part,18.3,-12.1,62.95,12.29,16.44,1.59,R,-0.4403,0;Part,25.9,-12.25,66.75,12.61,16.36,16.51,R,-0.4403,0;Part,26.66,-12.25,61.08,8.16,16.36,10.76,R,-1.1210,0;Part,24.33,-12.1,55.96,8.49,16.44,1.59,R,-1.1210,0;Part,24.44,0.13,43.52,6.45,1.65,0.2,R,-0.2482,0;Meshes/rock,31.2,-3.86,37.75,6.85,15.25,9.53,R,-1.8366,0;Meshes/rocks,30.62,-4.38,37,11.83,10.81,6.89,L,1.2006,0.08;Meshes/rocks,34.93,-5.52,26.06,6.11,10.5,3.99,R,2.9575,0;Part,42.57,-7.4,15.47,11.82,16.37,5.82,R,0.9210,0;Part,48.31,-7.4,3.19,15.87,16.37,14.62,R,-0.7894,0;SecondaryGrass,49.28,0.86,5.74,13.25,0.25,10.84,R,1.7413,0;Part,53.62,-7.38,1.37,11.78,16.36,16.87,R,-0.3705,0;Meshes/rocks,65.67,-7.3,1.31,12.96,6.85,7.99,R,1.8286,0;Part,75.49,-5.58,0.6,34.25,1.85,1.55,L,-2.9711,0;Part,73.79,-1.7,20.64,31.3,1.85,1.55,L,0.6941,0;Part,74.42,-1.54,21.44,31.82,1.22,1.57,L,0.6941,0;Part,74.26,-1.42,22.83,30.97,1.82,1.52,L,-2.4305,0;Part,62.79,3.99,41.92,12.5,1.95,0.2,R,0.0855,-0.07;Part,65.15,3.69,51.37,0.25,28.3,4.65,U,0.0796,0.02",
_0x69E0 ="g0 0 0 0;g10 -33 0 -7;g10 -32 0 -4;g11 -31 0 -5;g11 -38 -1 -5;g12 -38 1 -1;g10 -32 0 7;g12 -35 0 12;g11 -36 1 15;g10 -28 1 19;j2 0 0 0;a10 -27 98 25;a12 -22 44 29;a11 -23 -8 31;g12 -11 -58 34;g10 -5 -9 34;j5 -1 -2 9;a7 -1 77 27;a10 -3 58 33;a11 -1 15 36;a12 4 -37 37;a10 1 -75 32;g10 5 -38 33;g12 9 2 37;j6 4 0 15;a4 4 52 17;a11 11 72 34;a10 13 22 31;a12 17 -26 33;a12 15 -75 33;g11 10 -40 37;g10 7 0 31;g12 8 -1 37;g10 9 -3 33;j2 0 0 0;a10 10 97 35;a11 14 49 34;a10 14 -1 29;a10 18 -40 26;a10 19 -79 26;g12 22 -28 32;j2 0 0 0;a8 18 89 26;a10 21 51 26;a11 24 8 27;a11 20 -35 25;g11 24 -35 30;g12 21 1 31;a10 18 -21 27;g12 25 -39 29;g11 27 -18 25;g10 22 20 23;j0 -2 -13 -2;a12 26 108 31;a10 20 38 25;a12 22 -4 30;a12 27 -62 28;g11 31 -108 19;g10 31 -2 3;j0 -5 -17 0;a12 42 107 -6;a10 32 36 -11;a10 30 -5 -11;a11 34 -54 -12;a10 29 -89 -12;g10 28 -43 -18;g12 28 -3 -25;g11 25 1 -28;g11 22 0 -27;g11 16 2 -31;g12 8 1 -38;j2 0 0 0;a8 3 92 -33;a10 1 49 -32;a12 -2 7 -36;a11 -6 -47 -38;g12 -5 -21 -37;g10 2 2 -32;g10 20 18 -25;j0 -4 -17 4;a12 33 112 -28;a11 28 37 -25;a12 19 -15 -31;g12 16 -67 -34;g11 14 -49 -34;j9 7 2 -20;a3 6 49 -15;a10 14 70 -29;a10 15 30 -28;a10 16 -9 -27;a10 19 -51 -28;g12 21 -103 -29;g10 23 -21 -26;j9 18 -1 -19;a2 7 29 -6;a10 22 76 -24;a12 23 40 -29;a10 17 -11 -29;a12 14 -59 -33;g11 18 -48 -34;j2 0 0 0;a10 16 98 -34;a12 -3 41 -22;a10 -5 -9 -21;a11 21 -60 -29;g12 33 -73 -21;g11 34 4 -15;j4 5 0 -2;a7 25 77 -8;a10 32 58 -11;a11 33 14 -14;a12 34 -37 -15;g11 35 -90 -13;g12 37 -23 -12;g12 36 0 -11;j5 10 0 -4;a7 26 79 -9;a11 34 57 -12;a10 30 9 -11;a12 36 -42 -14;a11 35 -90 -10;g11 31 -115 -7;g11 37 5 -10;g10 32 -23 -10;g12 35 0 -10;g11 35 10 -8;g11 31 8 0;g11 33 8 21;j9 13 2 14;a3 10 50 12;a10 20 69 26;a12 23 32 29;a11 22 -24 31;g12 10 -43 35;j2 0 0 0;a8 -6 89 32;a12 -15 55 34;a11 -19 1 32;a12 -23 -53 29;a10 -21 -87 24;g12 -25 -43 29;j0 3 -17 -4;a11 -29 110 32;a12 -27 35 26;a11 -27 -16 24;a11 -24 -57 21;g11 -28 -27 25;j3 -4 2 3;a7 -20 76 18;a12 -28 62 25;a10 -25 11 20;a11 -28 -37 24;g11 -16 -47 27;j5 -8 -8 11;a6 -16 73 19;a12 -16 63 35;a10 -8 9 31;a12 -7 -37 35;g11 -7 -82 38;g10 -4 1 33;g12 -3 -2 36;g10 3 -3 33;g10 8 -1 31;g10 11 -2 30;g10 9 -1 32;g10 5 -1 32;g12 10 2 37",
},
{
_0x03CA ="Colosseum Climb", _0x31DD = 1,
_0x0939 ="Floor,0.39,-21.36,-0.7,36.7,107.2,107.8,U,1.6581,0;Part,-15.35,-4,1.73,12.12,7.23,10.85,R,-3.0543,0;Part,-16.34,-3.5,1.82,12.12,8.23,8.85,R,-3.0543,0;Part,-18.54,7.5,-8.7,11.12,2.23,0.85,R,2.7053,0;Part,-30.63,-4.03,2.57,21.76,25.18,19.95,R,-3.0543,0;top,-28.41,18.44,-7.06,3.95,0.25,3.95,R,0.2618,0;Truss,-31.4,31.81,-25.41,2,14.2,2,R,-0.9601,0;Part,-22.24,38.54,-31.81,21.46,0.41,2.93,R,-0.9601,0;Plank_Light,-14.97,38.86,-38.18,12.72,0.24,3.52,L,-3.0932,0;Plank_Light,9.53,38.88,-38.34,14.67,0.24,4.07,L,3.0152,0;Part,16.17,38.55,-35.17,21.46,0.41,2.93,R,1.1343,0;Part,27.07,38.56,-28.6,6.16,0.41,2.93,R,0.6109,0;top,33.47,43.12,-19.16,3.95,0.25,3.95,R,0.2618,0;Part,37.44,44.79,-13.28,1.87,5.86,2.52,R,0.0873,0;Truss,38.33,50.69,-2.37,2,7.95,2,R,-3.0543,0;Part,38.86,54.62,2.93,8.97,0.41,2.93,R,0.0873,0;top,36.17,59.43,12.22,3.95,0.25,3.95,R,0.1745,0;LineSegment,21.06,52.85,25.59,1.55,1.65,1.55,L,0.6711,0;LineSegment,12.58,53.53,32.32,1.4,1.65,1.56,L,0.6709,0;Plank_Light,2.7,54.93,38.36,18.72,0.24,4.42,R,-1.0472,0;Part,-9.73,54.62,37.85,6.68,0.41,2.93,R,1.1343,0;top,-18.29,59.2,33.19,3.95,0.25,3.95,R,0.1745,0;Part,-31.72,70.69,21.9,21.46,0.41,2.93,R,0.6109,0;Part,-36.17,71,15.65,0.2,28.3,6.85,U,-2.5307,0",
_0x69E0 ="g0 0 0 0;g10 -24 0 -8;g10 -33 17 -6;j0 5 -17 1;a12 -42 110 -7;a10 -29 37 -12;a10 -30 -3 -11;a11 -36 -52 -11;g12 -38 -40 -6;g10 -33 16 -5;j3 -4 1 -1;a9 -31 88 -9;a11 -35 52 -12;g12 -36 -1 -11;g10 -32 16 -9;g12 -36 25 -11;j0 5 -18 2;a12 -40 113 -17;a11 -32 37 -17;a10 -22 5 -14;g12 -20 40 -23;j1 0 0 0;a10 -22 98 -29;a12 -19 48 -32;a10 -20 0 -25;a10 -15 -43 -29;g10 -5 -81 -27;j5 0 0 0;a7 0 75 0;a11 0 61 -1;a11 -6 8 -15;a11 -6 -39 -35;j10 4 -42 -28;a2 3 30 -8;a10 11 81 -32;c11 -4 38 -30;c12 0 27 0;c10 0 23 0;c12 0 26 0;c11 0 25 0;c11 0 23 0;c11 0 27 0;c12 1 25 0;g12 14 19 -23;j0 -3 -17 4;a11 27 108 -33;a12 29 37 -24;a11 31 -14 -17;a10 32 -58 -11;g11 26 -81 -18;j8 17 4 -13;a2 8 34 -7;a11 31 85 -21;a12 28 32 -25;a12 25 -22 -27;a11 25 -75 -28;g12 28 -44 -24;g10 30 -5 -12;g12 37 1 -2;g10 32 0 0;g11 37 0 0;j9 22 0 0;a3 16 48 1;a10 32 68 2;a12 37 30 -2;a11 37 -24 -5;a12 37 -77 -7;a12 26 -57 -4;g10 32 12 -2;g11 37 0 -1;g11 32 0 0;g11 36 0 11;g10 31 13 13;j0 -4 -13 -2;a12 39 106 14;a10 30 37 10;a10 28 -3 16;a11 33 -52 17;g10 28 -88 15;g12 34 -5 16;g12 35 0 13;g11 32 0 20;g12 24 0 28;g10 21 0 24;g12 24 0 29;j8 12 0 17;a2 6 34 9;a10 18 76 26;a12 19 39 32;a11 21 -14 32;g12 24 -47 28;j6 10 2 13;a4 10 48 12;a11 23 76 29;a10 19 22 26;a10 17 -17 27;g12 17 -42 33;g12 14 2 35;j5 3 0 10;a6 5 77 26;a11 3 57 32;a10 0 17 34;g11 0 -30 36;g12 0 -1 23;g10 -1 18 13;g11 -2 2 37;g11 0 2 32;g11 1 1 38;g10 -4 0 31;j3 0 0 6;a9 -8 89 31;a10 -12 50 29;a12 -14 8 35;g11 -15 -47 35;j8 -10 -7 20;a4 -6 45 13;a10 -19 72 26;a11 -29 33 23;a11 -25 -14 20;a11 -27 -66 26;a12 -23 -119 29;g10 -19 -52 26;j0 3 -17 -4;a10 -23 100 29;a11 -26 47 27;a11 -21 -3 23;a10 -24 -44 24;g11 -27 -85 24;j7 -12 -2 10;a3 -13 49 10;a10 -25 70 20;a12 -30 31 24;a12 -28 -22 22;a10 -27 -61 18;g11 -36 -56 18;j2 0 0 0;a8 -28 89 14;a12 -32 54 17;a10 -29 5 15;a12 -34 -45 18;g11 -36 -98 6;g12 -38 0 8;g10 -31 0 8;j2 0 0 0;a10 -35 97 8;a10 -33 46 4;a11 -37 1 1;a10 -32 -41 1;a12 -38 -98 0;g10 -33 -10 -5;j8 -20 -4 -4;g2 -11 34 -3;a12 -35 85 -11;a10 -29 31 -14;a11 -32 -15 -19;g10 -29 -43 -17;j9 -18 2 -11;a3 -14 49 -8;a10 -29 68 -14;a12 -34 29 -12;c10 -24 -2 -4;c10 0 23 0;c10 0 23 0;c11 0 26 0;g10 -6 13 -3;g10 -30 1 -15;g12 -30 2 -22;j8 -16 0 -14;a4 -12 49 -10;a11 -24 78 -29;a10 -20 23 -25;a12 -24 -22 -28;a12 -25 -75 -28;g11 -24 -56 -30;g10 -19 1 -26;g12 -21 5 -31;g12 -18 3 -33;g10 -12 0 -31",
},
{
_0x03CA ="Construct Course", _0x31DD = 1,
_0x0939 ="Floor,14.62,-3.53,28.77,82.85,1.07,82.8,R,3.1067,0;Conveyor,4.61,3.1,9.72,6.7,0.05,6.75,R,-1.1345,0;top,10.62,6.88,21.01,4.95,0.25,4.95,R,1.9010,0;Conveyor,20.67,9.23,29.02,6.6,0.05,6.75,R,-0.6109,0;Part,41.14,11.56,30.72,23.6,0.55,23.8,R,1.5708,0;Part,51.87,25.56,36.12,2.15,0.55,12.5,R,1.5708,0;Part,57.47,25.05,33.62,8.77,0.15,6.65,R,-1.5708,0;Part,57.47,25.11,33.96,3.31,1.33,0.16,R,1.8368,0;Part,59.3,25.16,33.11,0.06,0.66,0.66,U,-2.8754,0;Part,71.37,28.6,29.07,2.25,0.25,22.45,R,-2.7554,-0.08;Part,78.3,41.23,19.57,1.77,1.64,18.5,R,-0.3894,0;Part,67.28,45.85,15.04,1.77,1.64,7.5,R,-0.3894,0;Part,67.28,45.85,15.04,1.91,1.36,7.5,R,-0.3894,0;Part,53.44,21.31,5.1,23.97,65.82,18.46,R,2.6704,0;Part,59.02,68.78,-40.61,60.04,0.45,4.2,R,0.3491,0;Part,66.29,30.53,-20.76,10,77.2,10,R,-2.0071,0;LineSegment,65.32,77.41,-29.36,0.2,0.2,12.6,R,1.9202,0;Part,58.14,72.28,-43.02,60.17,0.45,4.2,R,0.3491,0;Part,44.23,41.43,-68.04,2.25,0.25,20,R,2.7319,0.17;Conveyor,25.96,-2.99,-71.56,9.9,0.05,31.6,R,0.5236,0;top,22.53,2.33,-57.01,4.95,0.25,4.95,R,1.6581,0;Conveyor,9.84,-2.99,-43.04,9.9,0.05,38.85,R,1.3090,0",
_0x69E0 ="g0 0 0 0;g10 4 0 13;g10 10 0 31;j2 0 0 0;a8 12 88 30;a10 12 48 30;a10 14 9 28;g12 22 -19 47;g11 32 6 62;j5 9 6 18;a7 21 75 39;a10 18 55 28;a10 18 16 26;a12 22 -32 30;g10 21 -57 26;g11 23 5 30;j2 0 0 0;a10 25 100 27;a12 30 47 22;a10 28 -3 16;a10 28 -41 16;g11 41 -54 19;g12 63 0 28;j7 27 7 11;a3 26 49 10;a10 36 68 8;a10 31 29 6;a10 33 -12 5;a12 36 -61 3;g11 39 -33 1;g11 33 1 2;g11 37 0 2;g10 34 0 3;g12 35 0 4;g10 33 0 5;g10 33 0 8;g10 30 0 8;j2 0 0 0;a9 33 95 15;g12 10 48 31;g12 0 -8 31;j1 0 0 0;a11 34 100 6;g11 3 25 1;g12 21 18 -18;g10 27 2 -20;g11 34 -2 -12;g10 33 -14 -4;g12 37 2 -3;g10 33 1 -5;j5 10 0 -1;a7 25 73 -4;a10 32 58 -5;a10 32 19 -10;a11 34 -27 -10;g10 32 -58 -6;g12 38 -6 -9;g12 35 22 -11;j0 -5 -18 2;a12 39 110 -16;a11 33 39 -17;a10 28 -9 -17;a10 27 -48 -16;g10 30 -43 -12;j9 17 -10 -12;a3 13 50 -10;a10 21 69 -24;a12 17 32 -32;g10 -3 36 -29;j0 1 -18 4;a11 -26 108 -31;a12 -32 38 -19;g10 -29 -11 -14;g12 -29 -13 -10;j3 -4 0 -1;a7 -24 75 -7;a10 -30 55 -11;a11 -34 14 -14;a10 -30 -30 -12;g12 -33 -64 -12;g10 -25 -16 -12;g12 -27 -14 -18;j1 0 0 0;a10 -30 100 -19;a10 -28 44 -16;g12 -34 9 -16;g12 -34 14 -16;j6 -14 1 -7;a4 -13 49 -9;a11 -22 77 -29;a12 -2 24 -37;a10 5 -5 -32;j5 2 18 -10;a7 6 75 -26;a10 10 55 -31;a11 12 15 -35;a10 10 -31 -31;a10 20 -69 -24;j9 17 -42 -13;a3 12 49 -11;a12 27 78 -26;a10 28 23 -16;a11 29 -22 -22;a10 22 -61 -23;g12 22 -47 -31;j0 -3 -18 5;a10 19 92 -19;g12 8 32 -32;g11 -10 4 -29;g10 -8 -1 4;g10 -1 1 -1;g10 12 0 -4;g12 13 0 -4;j5 1 0 0;a5 0 70 2;a12 -9 89 -20;a11 -17 35 -33;g10 -4 -12 -32;j5 1 -3 -4;a7 22 58 43;a12 22 36 28;a10 9 -12 -5;a11 -8 -64 -31;a10 -5 -97 -32;j9 -2 -39 -21;a1 -2 34 -11;a12 -18 85 -32;a10 -21 31 -24;g10 -16 -7 -20;a12 -26 -10 -27;a10 -17 -54 -26;g11 -17 -75 -33;j2 0 0 0;a8 -12 87 -30;a12 -4 53 -37;a12 -9 -1 -36;a10 -12 -43 -30;g11 -14 -98 -34;j5 -3 2 -11;a7 -8 76 -25;a10 -10 55 -31;a12 -12 14 -35;a10 -12 -30 -29;a10 -13 -70 -30;g12 -15 -42 -34;j1 0 0 0;a10 -15 100 -34;a12 -17 47 -33;a12 -18 -7 -33;a11 -18 -60 -33;g10 -12 -84 -29;g12 -17 5 -34;g12 -18 0 -32;g11 -20 0 -32;j5 -7 0 -8;a7 -18 76 -20;a11 -24 60 -28;a10 -20 9 -25;a11 -21 -30 -24;a11 -26 -85 -27;a12 -25 -138 -28;a10 -26 -169 -21;a12 -32 -230 -17;g11 -34 -144 -13;j7 -16 -6 -2;a5 -20 61 1;a10 -31 64 9;a10 -30 26 11;a12 -36 -22 14;a11 -34 -72 12;a10 -30 -105 8;a10 -33 -152 7;a12 -34 -211 11;a10 -30 -240 16;g10 -13 -215 15;j2 0 0 0;a10 -7 99 18;a11 -15 45 34;g12 -14 -9 35;g10 -16 -15 29;j2 0 0 0;a10 -21 98 30;a10 -20 46 26;a10 -19 4 26;a11 -20 -45 31;a10 -13 -81 29;g10 -16 -120 28;j7 -6 -12 2;a3 -5 50 1;a12 -15 77 26;a12 -15 24 34;a11 -15 -30 34;a10 -14 -68 29;g10 -8 -36 13;j0 1 -17 0;a10 -9 98 15;a12 -14 45 34;a12 -12 -9 36;a11 -12 -62 35;g11 -10 -75 23;j3 -1 3 0;a8 -7 88 10;a10 -11 48 30;a12 -13 7 35;a11 -13 -47 35;g10 -11 -82 30;g10 -13 -7 30",
},
{
_0x03CA ="Food Fright", _0x31DD = 1,
_0x0939 ="Team2,2.76,-3.2,1.55,16.69,0.41,7.82,R,-2.9671,0;grass,54.62,-4.41,-65.37,204.62,1.37,200.57,R,0.0000,0;Part,15.06,3.47,-4.48,9,9,9,R,1.3090,0;Part,24.06,5.92,2.03,9,9,9,R,0.8727,0;Part,25.96,5.87,15.5,9,9,9,R,1.3090,0;Part,35.98,8.34,15.91,10.13,0.22,1.86,R,-0.0000,0;Part,38.62,8.34,13.61,5.61,0.22,2.87,R,-3.1416,0;Part,50.12,8.34,16.74,8.47,0.22,2.27,R,-0.0000,0;Part,53.36,8.34,14.18,6.6,0.22,3.46,R,-3.1416,0;Part,56.72,8.34,13.06,4.51,0.22,2.99,R,-0.0000,0;Part,59.7,8.34,12.67,3.74,0.22,2.63,R,-0.0000,0;Meshes/rocks,73.38,0.28,9.86,13.85,20.55,8.07,R,-0.9599,0;Meshes/rocks,77.01,-1.72,8.89,15.85,22.55,12.07,R,-1.6581,0;top,86.88,11.35,2.25,3.95,0.25,3.95,R,-1.4835,0;Part,79.1,22.37,4.42,20.32,0.22,1.47,L,-2.1817,0;Part,67.03,24.17,2.91,9,9,9,R,2.4958,0;Part,59.7,25.04,-1.53,3.74,0.22,2.63,R,-0.0000,0;Part,49.2,25.11,-6.72,9.93,0.22,2.41,R,1.5708,0;Wedge,49.2,25.11,-16.24,0.22,0.33,9.93,U,3.1416,0;Part,49.2,25.11,-24.91,9.93,0.22,2.41,R,-1.5708,0;Part,49.2,25.11,-27.04,9.93,0.22,1.66,R,1.5708,0;Part,49.2,25.11,-28.59,9.93,0.22,1.16,R,1.5708,0;Part,49.2,25.11,-30.14,9.93,0.22,1.16,R,-1.5708,0;Part,49.2,25.11,-31.63,9.93,0.22,1.4,R,1.5708,0;Part,49.2,25.11,-33.19,9.93,0.22,1.4,R,-1.5708,0;Part,49.2,25.11,-35.22,9.93,0.22,2.01,R,1.5708,0;Pancakes,49.27,25.47,-40.98,9.2,0.85,9.2,R,-1.5708,0",
_0x69E0 ="g0 0 0 0;g10 5 0 -1;g12 36 0 -7;g11 36 0 -10;g10 30 -5 -11;g10 30 -10 -10;j5 10 0 -4;a7 24 77 -11;a10 28 57 -15;a12 9 18 -13;g10 14 35 1;g10 20 14 7;g11 30 19 14;j4 7 2 4;a8 27 85 14;a10 28 50 15;a12 34 8 16;a11 32 -44 19;g10 20 -52 22;g12 19 0 28;j8 9 -1 19;a4 6 50 15;a10 11 69 30;a11 13 32 35;a10 12 -16 30;a12 17 -67 33;g12 24 -66 24;j5 9 -2 5;a6 24 77 9;a12 37 62 5;a10 32 11 0;a10 32 -29 2;a12 37 -83 5;g11 35 -65 3;g10 34 3 2;j7 16 0 1;a3 16 49 1;a12 37 75 4;a12 38 22 1;a11 37 -31 -1;a10 32 -70 0;g12 37 -46 1;g10 32 1 0;g12 37 0 -3;g11 38 0 0;g12 37 0 2;g10 32 0 1;g10 32 17 1;j0 -5 -17 0;a12 42 108 -3;a10 32 35 -5;a10 31 -4 -8;a11 34 -55 -13;g12 34 -42 -16;g12 29 0 -23;g10 24 0 -23;g11 33 0 -19;g12 35 -3 -11;g10 31 -14 -7;g12 36 -3 -10;j10 25 -1 -7;a1 10 34 -3;a10 31 74 -10;a12 34 38 -15;a12 34 -17 -15;a10 28 -56 -16;g10 15 -35 -27;j1 0 0 0;a10 -14 99 -31;g12 -31 44 -21;g10 -19 -7 -25;j2 0 0 0;a10 -29 100 -16;a11 -21 47 20;a12 3 -6 36;g10 11 -49 30;j8 6 -13 20;a2 2 34 10;a10 -7 76 30;a12 -30 39 21;a11 -35 -14 14;g10 -31 -55 7;j7 -15 -4 0;a5 -21 64 -4;a12 -32 69 -18;a10 -27 18 -17;a11 -33 -30 -19;g12 -32 -56 -16;j8 -18 -13 -10;a4 -14 49 -7;a10 -30 67 -11;a11 -37 30 -8;a12 -37 -24 -4;a12 -34 -77 -14;g11 -32 -119 -19;j5 -9 3 -7;a7 -22 77 -15;a10 -25 57 -19;a12 -29 16 -24;a11 -28 -37 -25;g12 -21 -91 -30;j7 -5 -8 -15;a5 -6 63 -21;a10 -8 61 -31;a11 -8 22 -36;a10 1 -23 -32;a10 2 -63 -32;g12 -1 -70 -37;j2 0 0 0;a10 -2 100 -37;a10 -1 43 -32;a10 -1 4 -32;a10 -1 -35 -32;g11 -3 -90 -38;g10 -3 -22 -31;g12 -5 0 -37;g10 -4 0 -32;g12 -3 0 -37;g11 -1 0 -38;g10 -1 0 -32;g12 1 6 -37;g12 0 8 -23",
},
{
_0x03CA ="Lava Dash", _0x31DD = 1,
_0x0939 ="Part,1.9,-3.5,0.77,11.8,1,13.75,R,-0.5236,0;Meshes/rocks,-8.24,-15.42,-15.03,18.97,11.17,10.88,R,1.0472,0;Meshes/rocks,-23.46,-9.72,-14.26,18.97,11.17,10.88,R,-2.0071,0;Part,-29.26,7.66,-14.59,0.4,0.65,1,U,1.0821,0;Part,-30.49,7.62,-12.57,7.45,1.05,0.2,R,2.6180,0;Part,-37.98,11.09,1.03,7.5,1.95,0.2,U,-2.0991,0.02;Part,-38.94,10.87,0.41,0.25,6.9,0.25,R,-2.1293,0;Meshes/rock,-51.9,11.05,13.25,9.77,10.4,13.59,R,1.3963,0;Meshes/rocks,-62.56,15.47,0.26,6.2,11.95,17.22,U,-1.0472,0;Part,-61.82,18.75,-15.78,6.45,1.95,0.2,R,-3.1067,0;Part,-61.32,14.65,-34.46,12.5,1.05,0.2,R,2.6704,0;Part,-52.05,26.25,-40.49,6.45,1.95,0.2,R,2.3911,0;Meshes/rocks,-42.79,26.75,-53.54,6.2,11,13.87,U,-2.8798,0;Meshes/rock,-20.81,22.57,-54.58,14.87,9.4,14.09,R,1.3090,0;Part,-9.14,34.57,-48.01,6.45,1.65,0.2,R,2.2166,0;Part,-7.01,34.57,-45.29,6.45,1.95,0.2,R,2.2689,0;Part,-1.14,34.4,-33.07,6.45,1.95,0.2,R,0.5585,0;top,5.17,38.36,-35.25,3.95,0.25,3.95,R,-0.7505,0;Part,6.32,45.55,-24.2,7.45,1.05,0.2,R,0.3142,0;Wedge,11.84,58.4,-6.56,1,7.91,7.95,U,0.5262,0;Wedge,6.44,58.4,-3.42,1,7.91,4.54,U,0.5262,0;Part,4.34,58.4,2.19,11.8,1,11.1,R,-0.5236,0;Part,3.62,59,2.09,0.2,28.3,6.85,U,-0.5236,0",
_0x69E0 ="a0 0 0 0;g12 0 0 -2;g10 -10 0 -29;g10 -11 0 -32;g10 -11 17 -30;j0 2 -17 5;a11 -15 108 -40;a12 -14 37 -34;a12 -18 -16 -33;a11 -23 -70 -30;a10 -23 -102 -22;g12 -32 -96 -20;g12 -37 2 -8;g10 -31 -2 -3;j6 -15 -13 -2;a4 -14 49 -2;a12 -38 79 -6;a11 -36 22 -3;a12 -37 -29 -3;g10 -22 -20 -3;j10 -12 0 -8;g1 -5 34 -4;a12 -26 83 -25;a10 -25 29 -22;g12 -32 -16 -16;j10 -28 1 0;a1 -10 34 2;a12 -31 85 21;a10 -18 30 26;g12 -18 -10 34;g11 -18 -5 33;g12 -21 0 33;g10 -18 0 26;j5 -7 0 8;a7 -15 77 22;a10 -17 57 27;a11 -18 16 33;a10 -15 -29 28;a12 -19 -82 32;g10 -16 4 24;g12 -20 14 26;g11 -23 18 23;g10 -23 29 19;j0 4 -18 -3;a12 -34 108 25;a12 -30 37 22;a10 -22 -10 24;a10 -20 -50 24;a11 -33 -60 20;g10 -30 -20 6;g12 -36 -19 -2;j2 0 0 0;a8 -29 87 -14;a12 -22 53 -29;a11 -20 0 -31;g10 -18 -22 -29;g10 -18 -19 -26;g12 -22 5 -30;g12 -22 3 -32;g11 -18 2 -32;g10 -12 -2 -31;g12 -11 -4 -36;j5 -3 -2 -10;a7 -4 77 -26;a10 -1 57 -32;a11 -2 16 -38;a10 -4 -29 -31;g12 -7 -55 -37;g12 -7 -16 -38;g11 -2 0 -37;j7 -2 0 -17;a5 -2 63 -22;a12 -5 67 -37;a11 -3 15 -37;a12 -4 -39 -37;a10 -6 -76 -31;g10 -1 -116 -32;j5 2 0 -12;a7 12 77 -24;a11 26 62 -26;a12 29 8 -24;a10 27 -35 -16;j8 19 -31 -12;a2 8 34 -7;a10 14 76 -28;a12 20 40 -32;g11 30 6 -24;g12 30 -1 -22;g10 23 17 -22;j0 -3 -17 4;a10 25 100 -28;a12 27 47 -26;a11 29 -7 -22;a12 35 -60 -14;a10 31 -47 -13;g12 32 -9 -17;g11 32 5 -19;g12 35 0 -16;g12 36 -3 -11;j8 22 -2 -5;a3 15 48 -3;a12 37 76 -5;a10 32 22 -6;a12 36 -24 -8;a11 37 -77 -4;g10 31 -71 4;g12 33 8 2;g12 31 18 6;g11 33 8 14;g10 27 -13 14;g10 29 -15 10;g10 29 12 9;j0 -5 -18 -2;a12 39 110 16;a10 29 37 14;g10 30 -3 11;g12 12 8 5;g11 27 15 20;g12 27 1 26;j7 11 1 12;a5 15 62 15;a11 25 68 27;a12 23 14 30;a12 23 -39 30;a11 21 -92 30;g12 23 -21 31;g10 23 22 23;j0 -4 -17 -4;a12 39 110 15;a11 37 39 -1;a10 32 -9 -4;g12 36 -60 -2;j5 7 -4 9;a7 5 76 26;a10 -8 55 30;g11 -2 14 37;g10 6 -3 33;j7 3 3 16;a3 3 49 16;a10 4 68 31;g12 -14 29 33;j8 -19 10 4;a4 -15 53 5;a10 -29 86 15;a11 -16 49 29;a10 15 2 27;a12 35 -48 14;g10 24 -61 22;g10 13 14 29;j0 -2 -17 -5;a12 11 110 41;a10 9 37 30;a10 9 -3 31;a11 7 -52 37;g10 2 -64 33;g12 -5 4 37;g12 -11 0 36;g10 -12 0 31;g10 -13 1 29;g11 -17 4 32;g10 -2 1 -1",
},
{
_0x03CA ="Obstacle Course", _0x31DD = 1,
_0x0939 ="Part,0.12,-3.02,-0.14,8.8,0.05,16.5,R,-1.5708,0;Part,-11.48,6.28,-0.24,2,0.45,2,R,-1.5708,0;Part,-23.93,8.88,-0.24,2,0.45,2,R,-1.5708,0;Part,-36.48,11.93,-0.24,2,0.45,2,R,-1.5708,0;Part,-49.18,14.93,-0.24,2,0.45,2,R,-1.5708,0;Part,-61.48,16.28,-0.24,2,0.45,2,R,-1.5708,0;SecondaryGrass,-93.23,-11.49,6.95,38.52,0.02,32.31,R,1.6581,0;RopeShaftRoundSmoothBase,-101.85,8.43,11.45,0.9,1.75,0.65,R,1.1065,0;MeshPart,-104.92,4.41,17.58,8.75,19.59,9.45,R,0.1745,0;RopeShaftRoundSmoothBase,-105.29,12.95,18.61,0.25,2.05,0.25,R,1.2441,0;RopeShaftRoundSmoothBase,-108.38,15.17,27.72,0.25,2.82,0.25,R,1.2441,0;RopeShaftRoundSmoothBase,-110.14,21.72,32.91,0.25,6.65,0.25,R,1.2441,0;RopeShaftRoundSmoothBase,-110.12,21.61,32.85,0.7,6.4,0.1,R,1.2441,0;MeshPart,-110.6,12.22,34.62,11.91,26.68,12.87,R,0.1745,0;Part,-108.03,-5.06,49.62,3,0.6,3.07,R,-1.5708,0;Part,-109.2,-1.6,60.92,3,0.6,3.07,R,-1.5708,0;Part,-106.05,2.24,70.58,3,0.6,3.07,R,-1.5708,0;Part,-99.06,5.2,79.91,3,0.6,3.07,R,-1.5708,0;Part,-90.17,8.85,86.72,3,0.6,3.07,R,-1.5708,0;Part,-79.48,11.9,90,3,0.6,3.07,R,-1.5708,0;Part,-68.01,14.68,91.16,3,0.6,3.07,R,-1.5708,0;grass,-58.16,-12.82,40.26,177.96,1,175.96,R,0.0000,0;Part,-39.48,-3.34,91.11,0.6,8.31,6.03,U,-0.0000,0;Part,-25.88,-3,87.61,2.29,8.92,7.77,U,-0.0000,0;Part,-25.88,-2.09,87.61,0.6,8.31,6.03,U,-0.0000,0;Part,-14.18,-1.09,80.86,0.6,8.31,6.03,U,-0.0000,0;Part,-6.18,0,70.11,2.29,8.92,7.77,U,-0.0000,0;Part,-6.18,0.91,70.11,0.6,8.31,6.03,U,-0.0000,0",
_0x69E0 ="g0 0 0 0;g10 -12 0 -2;g10 -32 0 -8;g11 -31 0 -7;j8 -24 0 -3;a3 -14 45 -2;a10 -33 72 1;a12 -36 29 5;g10 -22 18 3;g12 -22 25 1;g10 -32 1 1;j3 -5 0 0;a7 -27 77 -1;a11 -37 62 1;a10 -32 11 1;a12 -37 -37 4;a11 -36 -87 3;g11 -19 -6 1;g10 -9 26 0;g11 -37 6 -2;g10 -32 -5 -2;j2 0 0 0;a10 -38 100 -1;a12 -37 47 -1;a10 -32 -3 -1;a10 -32 -41 0;g11 -35 -61 -1;g10 -22 23 1;g10 -32 1 1;j2 0 0 0;a10 -36 96 0;a10 -34 44 2;a12 -36 0 2;a10 -32 -42 0;a10 -32 -80 0;c10 -28 -53 -1;c11 -1 25 0;c10 0 22 0;c10 0 24 0;g12 -26 23 1;j7 -16 1 0;a3 -16 49 1;a10 -32 70 0;a12 -37 31 1;a11 -37 -22 0;a12 -38 -75 -2;a12 -37 -107 0;c11 -6 25 1;c10 0 23 0;g10 -9 27 0;j7 -16 5 0;a3 -16 49 0;a12 -36 76 1;a12 -39 26 0;a11 -37 -30 1;a12 -36 -79 2;a10 -33 -117 5;a12 -36 -175 4;a10 -33 -206 2;g11 -39 -116 3;g12 -36 13 1;g10 -33 1 0;g12 -39 0 0;g10 -32 0 -2;g11 -38 0 -1;g12 -35 0 10;g10 -32 0 12;j3 -5 0 2;a7 -25 77 9;a12 -35 62 14;g11 -31 9 18;j9 -10 8 6;a1 -2 34 2;a12 -23 83 14;g10 -10 27 13;a12 -10 24 11;j0 1 -22 -1;a11 -15 137 11;a10 -26 59 18;a12 -28 20 25;a12 -24 -33 28;g10 -21 -71 24;j8 -14 -4 17;a3 -8 45 12;a10 -16 72 29;a10 -13 29 30;g12 -9 -15 34;g10 -8 -55 31;j3 -3 -2 7;a9 -11 89 30;a11 -12 54 35;a12 -11 2 35;a10 -9 -42 32;g12 -14 -52 33;j1 0 0 0;a9 -12 89 28;a11 -12 53 33;g12 -9 2 38;g12 -1 3 21;g10 1 10 17;j1 0 0 0;a9 2 92 28;a10 2 48 32;a10 0 9 32;a11 2 -39 37;a10 4 -76 32;a12 5 -132 35;a10 5 -167 33;a12 5 -228 36;g11 2 -66 37;g10 -2 0 33;j5 0 0 10;a7 -3 79 28;a11 -1 57 36;a11 -1 9 33;a11 0 -41 37;g12 4 -35 39;g11 7 1 35;j9 6 0 22;a2 2 34 10;a11 8 83 35;a10 8 32 33;a12 11 -14 35;g12 18 -64 33;j6 10 5 14;a5 13 62 17;a10 21 62 25;a12 22 22 28;a12 24 -32 30;a11 20 -81 30;g10 18 26 29;g10 22 1 24;g12 27 -1 28;j1 0 0 0;a10 28 97 23;a12 30 49 22;a10 28 -2 17;g10 30 -41 12;g12 35 -29 13;g10 31 -1 12;j2 0 0 0;a10 35 98 13;a11 35 45 13;a12 33 -7 13;a10 32 -51 11;g12 38 -23 6;g11 36 0 3;j2 0 0 0;a10 38 101 4;a10 32 40 4;a11 36 -2 3;a11 33 -46 5;g11 37 -39 5;g10 32 19 4;j0 -5 -18 -1;a10 37 101 4;a12 37 46 2;a10 33 -3 1;a10 32 -43 1;a11 36 -96 0;a11 33 -133 -1;a11 36 -191 -5;g10 32 -212 -5;g10 33 -15 -5;g10 31 1 -5;g12 39 0 -6;j8 19 5 -3;a4 18 52 -1;a10 32 66 -1;a10 32 27 1;g11 38 33 0;g12 37 2 -3;g11 36 0 -7;j6 10 -1 -3;a5 21 63 -6;a11 36 68 -10;a10 31 15 -8;a10 32 -25 -8;g12 35 -75 -9;g10 32 -21 -8;g10 31 1 -10;g12 34 0 -11;j5 12 0 -5;a6 24 72 -8;a10 31 58 -13;a12 33 14 -17;a12 33 -39 -18;g11 30 -88 -20;g10 26 3 -22;g12 27 0 -26;j5 6 0 -7;a5 16 67 -16;a11 23 67 -28;a11 21 17 -26;a10 21 -24 -24;g11 23 -73 -27;g12 22 -14 -34;g10 13 0 -29;g11 13 0 -34;g11 11 -1 -32;j8 7 -2 -19;a3 6 49 -15;a10 12 72 -31;a10 10 28 -31;a12 12 -16 -35;a11 11 -66 -34;g11 10 -34 -32;g10 10 2 -29",
},
{
_0x03CA ="Rickety Rails", _0x31DD = 1,
_0x0939 ="Team1,1.95,-2.81,-0.25,16.69,0.41,7.82,R,1.9199,0;Team2,1.95,-2.81,-0.25,16.69,0.41,7.82,R,1.9199,0;Floor,11.95,-3.51,67.42,1.01,131.3,157.68,U,1.9199,0;top,-2.05,-1.29,29.53,4.95,0.25,4.95,L,0.7344,-0.47;top,-5.99,-1.12,41.48,4.95,0.25,4.95,L,0.3435,0.3;Meshes/brickybrick,-13.41,-3.17,49.61,6.23,0.83,4.68,U,-1.3908,0.3;top,-14.28,-1.12,50.81,4.95,0.25,4.95,L,1.3909,0.3;Floor,-29.12,-3.51,64.61,1.02,25.06,11.36,U,-2.7576,0;top,-37.6,-1.22,51.06,4.95,0.25,4.95,R,-1.7508,-0.3;Part,-37.47,-1.52,50.89,4.75,0.5,4.75,L,-1.7507,-0.3;Meshes/rocks,-33.09,-0.51,38.71,6.71,7.89,7.12,R,0.5236,0;Part,-32.17,6.92,28.22,6,0.1,1.3,R,0.1857,-0.09;Part,-17.5,11.35,20.58,6,0.1,1.3,R,0.7600,0.06;Part,-14,13.45,10.97,6,0.1,1.3,L,-3.0412,0.11;top,-17.39,18.9,7.64,4.95,0.25,4.95,L,0.6247,0.03;Part,-37.67,28.51,-2.33,28.89,0.93,29.7,L,-2.6180,0;Part,-33.43,27.11,16.4,7.06,1.06,9.06,R,3.0543,0;Part,-33.96,27.11,18.83,4.06,1.06,9.06,R,2.4260,0;top,-30.13,32.82,29,4.95,0.25,4.95,R,-0.8727,0;Part,-22.06,53.43,43.52,3.5,1.05,5.05,R,-1.6755,0;Part,-25.15,53.43,43.68,4.24,1.05,5.05,R,-1.3963,0;Part,-28.65,53.43,45.41,2.04,1.05,5.05,R,-0.3491,0;Part,-28.62,53.43,45.78,2.27,1.05,5.05,R,0.3142,0;Part,-33.07,52.75,47.59,6,0.1,1.3,R,0.3316,0;Part,-40.04,52.27,51.75,6,0.1,1.3,R,0.2984,-0.14;Part,-60.73,47.29,41.66,6,0.1,1.3,L,0.6198,0.01;Part,-68.59,45.53,36.45,6.46,0.1,1.3,L,1.2315,0.28;Part,-70.3,45.05,35.64,6,0.1,1.3,R,-0.0222,-0.28;Part,-72.11,44.37,35.4,6,0.1,1.3,R,-0.0222,-0.28;Part,-73.83,43.73,35.17,6,0.1,1.3,R,-0.0222,-0.28;top,-83.48,45.41,37.37,4.95,0.25,4.95,L,0.3850,-0.11;Part,-96.45,22.16,49.42,6,0.1,1.3,R,1.1429,0.15;Part,-110.9,31.19,56.21,17.2,0.15,1.7,R,0.1571,0;Part,-118.8,28.57,40.59,6,0.1,1.3,R,2.0944,0;Part,-119.71,28.57,39.28,6,0.1,1.3,R,2.1817,0;Part,-120.54,28.57,38.09,6,0.1,1.3,R,2.1817,0;Part,-121.68,28.64,33.9,5.13,1.05,5.05,R,2.8972,0;Part,-120.63,28.32,25.45,0.5,0.5,5.7,R,-1.5882,0;SecondaryGrass,-113.67,-2.98,-2.92,19.99,0.02,19.28,R,2.0944,0;Part,-111.59,-2.91,-10.48,0.2,28.3,6.85,U,-1.7104,0",
_0x69E0 ="g0 0 0 0;g12 -2 0 20;g10 -5 0 33;g10 -6 0 32;g12 -7 0 38;g10 -5 0 33;g10 -4 0 31;g11 -5 0 39;g12 -4 0 37;g12 -4 0 37;g10 -3 0 32;g10 -2 0 32;j5 -1 0 11;a6 -2 77 26;a12 -6 62 37;a11 -7 10 34;a11 -7 -37 34;a11 -4 -61 33;g12 -3 2 29;g10 -2 17 28;j9 -2 -5 20;a1 0 34 9;a12 -2 83 37;a10 -3 29 32;a10 -5 -11 32;a11 -7 -62 36;g12 -9 -67 37;g10 -11 -30 29;j7 -8 -4 13;a5 -13 64 17;a11 -23 70 29;a10 -20 17 25;a10 -23 -22 23;a10 -23 -61 21;g10 -24 -48 17;g12 -29 3 19;g10 -23 -19 14;g10 -20 3 16;j0 3 -18 -3;a12 -31 110 28;a11 -27 40 25;a11 -25 -9 20;a11 -30 -61 23;g10 -28 -93 16;g12 -36 -13 7;g12 -37 0 -4;g11 -35 0 -14;j2 0 0 0;a10 -32 100 -19;a12 -29 47 -24;a11 -29 -7 -22;a12 -31 -60 -21;g10 -16 -17 -22;g10 -2 2 -29;j7 3 -10 -13;a4 7 62 -18;a10 12 62 -29;a10 7 22 -31;a12 5 -24 -37;g10 4 -51 -32;g12 0 3 -36;j8 -1 0 -22;a2 0 33 -10;a10 -3 75 -32;a12 -2 37 -37;a11 10 -16 -36;g10 17 -46 -27;g10 18 2 -25;j0 -3 -18 4;a12 31 113 -31;a12 27 36 -23;g10 26 -10 -20;j8 18 10 -9;a3 14 49 -7;a10 29 70 -13;a10 29 30 -13;a10 28 -10 -18;a12 22 -59 -28;a12 20 -113 -32;g10 17 -10 -27;j0 -3 -17 5;a11 24 110 -35;a10 21 37 -24;a12 20 -7 -32;a12 13 -60 -35;g10 17 -37 -29;j2 0 0 0;a9 8 100 -36;g12 -18 47 -31;g10 -30 -7 -14;j2 0 0 0;a10 -35 98 -14;a12 -35 45 -13;a10 -32 -5 -6;j11 -31 -21 -2;a1 -5 17 0;a11 -37 93 4;a10 -31 37 9;a10 -31 -3 9;a12 -30 -49 19;g10 -22 -17 21;j0 2 -13 -3;a10 -28 98 25;a12 -26 45 26;a11 -12 -8 35;a10 -3 -50 32;g12 -2 -108 37;g12 0 -14 39;g10 2 0 32;g10 4 0 31;j6 4 -1 16;a4 6 49 15;a11 15 74 33;a10 15 24 29;g12 22 -24 31;g12 16 -16 34;j8 6 0 21;a3 2 49 16;a12 -4 78 37;a12 -6 24 37;g11 0 20 28;j5 5 8 8;a5 15 62 13;a12 37 68 3;a12 37 15 -5;g11 37 -40 -2;j7 11 16 3;a5 18 62 9;a10 8 62 27;a12 -18 22 32;g11 -22 -29 30;g10 -20 3 27;g12 -30 0 22;g12 -32 0 22;g11 -34 0 15;g10 -31 -4 9;g12 -38 -2 8;j0 6 -18 -1;a11 -42 110 9;a11 -31 37 8;a11 -36 -7 11;a12 -35 -57 6;g10 -33 -86 4;j5 -10 -2 0;a6 -26 77 2;a12 -37 62 6;a12 -36 10 0;a10 -32 -36 -10;a10 -29 -75 -13;g10 -29 -106 -14;j5 -9 2 -4;a6 -25 80 -11;a12 -31 59 -19;a10 -26 11 -21;a12 -26 -37 -24;a10 -22 -78 -25;g12 -26 -39 -29;j0 4 -21 5;a11 -32 110 -30;a10 -24 33 -21;a10 -28 -5 -16;a12 -34 -54 -11;a10 -32 -89 -4;g10 -32 -44 -6;g12 -35 -13 -7;g11 -34 -14 -2;g12 -36 13 1;j0 6 -22 0;a10 -38 101 -2;a11 -37 43 -1;a12 -37 -11 5;a12 -35 -60 10;g10 -31 -19 10;g11 -31 -24 12;j4 -4 -3 2;a6 -25 79 11;a12 -30 57 19;a12 -32 6 22;a12 -31 -49 21;a11 -30 -102 22;a12 -27 -149 23;a10 -24 -182 23;a11 -25 -84 27;g12 -24 -14 23;g12 -25 -23 21;g11 -30 -10 21;j5 -7 -7 5;a7 -22 76 15;a12 -29 61 25;a12 -31 5 20;g11 -35 -46 -1;j5 -12 -9 -3;a5 -20 59 -4;a12 -36 70 -8;a11 -34 16 -15;g12 -27 -32 -27;g12 -24 20 -29;j0 4 -18 4;a10 -25 103 -30;a11 -20 45 -31;a10 -17 -4 -27;a12 -21 -55 -32;a12 -13 -107 -34;g11 -13 -35 -35;g10 -11 0 -30;g10 -11 0 -32;g12 -4 9 -38;j8 1 2 -21;a4 2 45 -15;a10 3 72 -32;a10 -5 32 -33;a12 -11 -14 -35;a11 -10 -65 -35;g10 -6 -88 -32;g12 9 6 -35;j8 8 -2 -21;a2 3 33 -11;a10 8 75 -31;a11 7 37 -36;a11 5 -11 -32;a11 6 -61 -37;a10 6 -96 -31;a12 9 -161 -36;a10 9 -181 -31;a10 9 -220 -31;g12 10 -44 -36;g11 10 1 -36;g12 10 0 -36;g12 10 0 -37;g10 10 0 -31;g11 12 0 -35;g10 8 0 -31;g12 9 0 -36;g12 11 1 -36;g10 10 3 -30;g11 9 1 -36",
},
{
_0x03CA ="Rock Wall", _0x31DD = 1,
_0x0939 ="Team2,2.6,-2.44,-0.51,16.69,0.41,7.82,R,-0.6590,0;grass,-58.26,-3.8,-29.84,239.68,1.6,234.94,R,0.0000,0;Meshes/rocks,-24.71,2.35,-31.65,3.9,5.67,1.29,R,2.4435,0;Meshes/rocks,-25.95,8.93,-29.78,4.85,6.47,1.39,R,-0.6981,0;Meshes/rocks,-27.86,15.92,-27.86,3.9,6.02,2.54,R,2.4435,0;Part,-28.16,18.68,-38.54,20.16,1.03,14.05,R,2.2689,0;Meshes/rocks,-36.44,24.81,-35.62,4.85,6.32,1.39,R,2.5307,0;Meshes/rocks,-30.54,29.99,-40.47,3.9,5.67,1.29,R,-0.9599,0;Meshes/rocks,-23.72,36.37,-44.42,4.55,7.42,2.94,R,-0.9599,0;Part,-19.62,41.68,-53.62,19.85,1.02,8.44,R,2.0071,0;Meshes/rocks,-27.89,47.82,-53.27,3.9,5.67,1.29,R,2.1817,0;Meshes/rocks,-25.55,54.52,-54.42,4.85,6.47,1.39,R,-0.9599,0;Meshes/rocks,-22.91,61.53,-55.93,3.5,7.02,2.24,R,2.1817,0;Part,-28.27,65.68,-66.28,40.9,1.07,22.74,R,2.0071,0;SecondaryGrass,-66.02,66.25,-51.11,56.24,0.02,42.63,R,2.1468,0;Part,-58.95,66.21,-59.54,0.2,28.3,6.85,U,-0.6109,0",
_0x69E0 ="g0 0 0 0;g12 -14 0 -36;g10 -11 0 -30;g10 -12 0 -31;g10 -14 0 -30;g10 -19 0 -26;g12 -21 0 -31;g11 -22 0 -30;g12 -18 0 -33;g12 -16 0 -33;g10 -14 0 -29;g10 -17 0 -28;g10 -19 0 -26;g12 -22 0 -30;g11 -22 0 -32;g10 -21 0 -24;g10 -22 0 -23;g12 -27 0 -26;g11 -27 0 -27;j9 -15 0 -14;a1 -8 34 -7;a12 -30 85 -22;a12 -31 31 -22;g10 -24 -10 -20;j5 -9 -3 -7;a6 -19 77 -16;g12 -11 44 10;g10 -22 0 16;j2 0 0 0;c10 -8 86 8;c10 0 22 1;a11 -3 -22 -1;a12 7 -57 -15;g10 -2 -30 -2;j5 -4 -3 3;a5 -3 68 8;a12 0 76 0;a10 -10 23 3;g12 -22 1 18;j3 -7 -4 3;a8 -28 85 1;a10 -15 50 -22;a12 -1 8 -13;a10 0 -35 0;g10 0 -74 -6;j6 -7 -12 -14;a4 -9 49 -13;a11 -26 75 -27;g10 -27 22 -16;g12 -6 -18 -3;j8 2 2 -3;a4 4 49 -9;a10 15 68 -28;a11 21 29 -31;g10 24 -17 -22;g10 26 0 -18;j0 -4 -18 3;a12 35 110 -24;a10 27 37 -16;g12 32 1 -17;j3 5 -3 -2;a8 24 89 -20;a12 7 55 -36;a10 2 4 -32;a10 -1 -35 -28;g10 -1 -37 -4;j4 -3 1 1;a9 -31 93 3;a11 -34 47 -4;a11 -31 -1 -19;g12 -4 -38 -34;g12 5 38 -21;j1 0 0 0;g10 0 -15 1;g12 20 2 -10;g12 19 -3 -9;g11 -4 1 2;g10 -29 2 13;g12 -14 -2 6;j8 0 0 0;a4 0 50 0;a11 0 77 1;a10 2 24 -1;g12 24 -9 -11;j3 4 0 -2;a7 22 77 -11;g12 33 49 -13;g11 33 15 -16;j2 0 0 0;a10 21 97 -24;a10 -8 45 -30;a10 -24 5 -22;a12 -34 -42 -7;g11 -37 -31 10;g10 -29 0 14;g12 -37 0 14;g12 -36 0 10;g11 -37 0 8;g12 -36 0 6;g10 -32 0 -1;g10 -32 0 -4;g10 -33 0 -3;g12 -39 0 -4;j3 -5 0 0;a8 -31 86 -1;a10 -32 52 -1;a12 -37 10 0;a10 -32 -33 1;a10 -32 -73 1;g12 -37 -41 3;g11 -39 0 1;g10 -32 0 -2;g10 -33 1 -3;g12 -34 2 -4",
},
{
_0x03CA ="Tightrope", _0x31DD = 1,
_0x0939 ="Floor,50.66,-3.49,-49.55,0.96,170,32.4,U,-0.7854,0;Meshes/rocks,15,-2.44,-8.88,8.58,6.32,5.1,R,-1.7618,0.06;Meshes/rock,16.04,-3.4,-10.08,4.97,11.06,6.91,L,1.5055,0.06;Part,17.78,7.97,-16.84,0.29,2.52,1.27,U,0.7854,0;Part,28.1,3.94,-27,39.65,14.2,6.65,R,0.7854,0;Truss,31.59,1.97,-28.04,2,18.1,2,R,2.3562,0;Part,37.69,13.87,-36.74,0.29,2.52,1.27,U,0.7854,0;Part,48.31,15.24,-44.88,7.7,1.05,0.2,R,2.3911,0;Part,64.65,15.24,-61.21,7.7,1.05,0.2,R,2.3911,0;Part,74.14,12.49,-73.83,21.66,3.22,0.32,R,-2.3562,0;Part,81.44,15.24,-78.01,7.7,1.05,0.2,R,2.3911,0;Part,80.32,2.29,-79.22,39.65,25.6,6.65,R,0.7854,0;Part,97.56,-2.91,-96.17,0.2,28.3,6.85,U,-0.7854,0",
_0x69E0 ="g0 0 0 0;g22 17 0 -6;g10 30 0 -9;g10 31 0 -13;g12 34 17 -16;j0 -5 -17 2;a11 36 108 -23;a12 28 37 -24;a12 26 -16 -28;a10 21 -56 -23;g11 30 7 -23;g12 34 -3 -16;g12 35 0 -16;g10 26 16 -16;g10 20 1 -24;j6 7 -1 -16;a4 5 49 -15;a10 3 68 -32;a11 -7 29 -36;g10 -4 -18 -8;j7 1 1 0;a5 9 64 -3;a12 32 69 -15;a11 27 17 -23;a10 6 -29 -6;g12 5 -70 -15;j5 7 -3 -9;a7 19 77 -19;a11 29 62 -24;a10 24 11 -21;a12 28 -37 -25;g12 26 -91 -27;g10 22 -12 -25;g11 26 1 -26;g12 28 16 -24;j0 -4 -17 3;a12 32 108 -29;a11 26 37 -26;a11 19 -11 -26;g11 12 -62 -35;g10 14 1 -30;j0 -2 -13 3;a12 27 107 -31;a10 25 39 -20;a10 29 -1 -14;a11 16 -51 -5;g10 0 -71 0;j4 1 2 0;a8 10 85 -8;a10 25 51 -21;a12 28 7 -24;a11 29 -47 -24;g12 29 -85 -23;g11 30 -10 -23;g11 26 0 -20;j6 13 -1 -10;a4 13 49 -9;a10 26 68 -19;a11 29 29 -23;a10 25 -17 -20;a12 29 -69 -24;g12 28 -117 -24;j5 8 2 -7;a6 19 76 -18;a12 25 60 -28;a10 20 9 -25;a10 18 -30 -26;g12 19 -59 -34;g10 16 0 -27;g11 24 1 -29;j9 16 0 -17;a3 11 49 -11;a10 22 69 -23;a10 22 31 -23;a12 26 -15 -27;a10 22 -54 -24;a11 26 -114 -26;j10 17 -27 -15;g2 4 33 -4;a10 22 75 -21;a10 23 35 -22;a12 27 -9 -26;g10 21 -50 -24;g11 26 -24 -29;g12 26 0 -27;j3 3 0 -4;a9 22 87 -23;a10 22 49 -23;a10 23 9 -23;a11 26 -39 -26;a10 23 -76 -23;a11 24 -116 -22;a11 27 -184 -25;g10 24 -101 -23;g10 23 5 -22;g12 26 0 -27;g10 20 1 -26;g11 20 4 -32;g11 17 1 -27;g11 18 -1 -29",
},
{
_0x03CA ="Unstable Savannah", _0x31DD = 1,
_0x0939 ="Team2,-1.76,-2.85,1.01,16.69,0.41,7.82,R,-0.8727,0;SecondaryGrass,-27.54,-3.03,-17.5,55.1,0.03,58.44,R,3.1416,0;SecondaryGrass,-8.94,-3.03,-22,50.35,0.03,40.84,R,3.1416,0;top,-6.78,0.8,-13.77,3.95,0.25,3.95,R,0.0264,0;Part,-19.57,7.03,-11.26,6.45,1.65,0.2,R,1.9988,-0.01;top,-20.21,15.97,-6.08,3.95,0.25,3.95,L,2.4874,0;Part,-18.21,15.69,6.15,25.75,3.25,0.2,U,-1.5805,-0.02;Part,-17.57,14.79,20.14,6.45,1.95,0.2,U,2.6618,0;Part,-18.78,14.8,21.51,7.45,1.05,0.2,U,2.5922,0;Part,-19.27,14.8,23.14,6.45,1.65,0.2,U,2.6094,0;Part,-51.43,20.83,39.63,6.45,1.65,0.2,R,3.0459,0;Part,-63.02,20.29,40.08,12.45,1.05,0.2,R,1.5272,0;Part,-65.88,20.29,38.3,6.45,1.65,0.2,R,1.5446,0;Part,-81.6,-2.49,31.84,3.75,0.75,3.75,U,1.9199,0;Part,-84.06,-0.37,32.73,4.5,0.75,0.75,R,1.9199,0;Meshes/brickybrick,-84.14,-2.6,32.68,5.93,0.83,3.68,R,-0.9032,0.3;Part,-92.61,-0.37,24.81,4.5,0.75,0.75,R,1.0472,0;Meshes/brickybrick,-92.86,-1.95,25.29,5.78,0.83,3.58,R,-2.0944,0;Meshes/brickybrick,-92.62,-2.6,24.72,5.93,0.83,3.68,R,-1.7759,0.3;viewingarea1,-100.19,-1.59,14.34,7.78,9.33,4.97,R,1.6581,0;Meshes/brickybrick,-100.99,-2.49,3.72,5.88,0.83,3.68,R,-2.9365,0.3;viewingarea1,-112.69,-1.59,1.19,7.78,9.33,4.97,R,0.6109,0;grass,-52.67,-4.11,-3.68,177.01,1.18,173.51,R,0.0000,0;Truss,-111.57,10.27,-17.56,2,15,2,R,-1.3875,0;Part,-110.27,15.99,-17.97,3.75,0.5,3.75,R,-2.9583,0;Meshes/brickybrick,-108.58,16,-18.31,4.53,0.83,3.68,R,-0.7767,0;Part,-100.22,15.29,-29.78,13.8,1.05,0.2,R,-0.5323,0;Part,-96.97,15.29,-32.06,6.45,1.65,0.2,R,-0.5149,0;Part,-83.8,15.69,-37.11,7.45,1.05,0.2,R,1.9897,0;Part,-84.87,15.69,-38.44,6.45,1.65,0.2,R,2.0071,0;Part,-63.65,16.49,-51.43,6.16,1.01,8.01,R,1.3177,0;top,-54.55,21.32,-55.88,3.95,0.25,3.95,R,-0.5672,0;Part,-44.56,26.44,-54.73,6.17,1.02,9.92,R,-2.6791,0",
_0x69E0 ="g0 0 0 0;g30 -2 0 -27;g10 -5 0 -31;g10 -12 0 -32;g10 -11 0 -30;g12 -17 0 -33;j3 -2 0 -5;a7 -13 77 -23;a12 -16 62 -34;a10 -9 11 -31;a11 -23 -38 -28;g10 -30 -19 -12;j0 5 -17 2;a10 -37 100 -5;a12 -37 47 1;g12 -35 -2 12;g11 -31 -20 21;g10 -28 1 14;g12 -37 -3 9;g10 -30 3 8;j2 0 0 0;a10 -30 99 22;a10 -14 38 13;g10 0 20 3;g11 -2 17 17;j5 0 4 11;a7 1 76 26;a10 4 55 32;a12 5 14 37;a11 8 -39 36;g10 11 -76 30;j9 8 -31 20;a1 4 33 10;a10 7 75 31;a12 0 37 38;a12 -3 -16 37;a10 -2 -57 32;g10 -2 -85 32;j3 -1 1 5;a8 0 88 32;a12 2 52 37;a12 2 -1 37;a12 -7 -54 37;g11 -9 -97 36;g12 -14 3 35;g10 -13 0 29;j3 -2 0 5;a7 -10 77 25;a11 -20 62 31;a10 -23 11 22;a12 -32 -37 19;a10 -27 -75 17;j8 -17 -20 13;a2 -9 34 6;a12 -31 87 24;a12 -31 29 17;a11 -32 -22 20;a12 -31 -75 20;j8 -18 -20 12;a2 -9 34 5;a11 -32 85 18;a12 -34 32 16;a12 -34 -22 16;a10 -28 -61 15;j8 -19 -33 9;a2 -10 34 4;a10 -30 76 11;a12 -36 39 10;a11 -36 -14 7;a10 -32 -55 -5;g10 -31 -35 -7;j5 -11 -10 -1;a7 -26 77 -1;a12 -38 62 1;a10 -32 11 3;a11 -37 -37 2;a10 -32 -75 4;g12 -37 -46 4;g12 -37 -3 -1;g11 -35 0 -12;g10 -29 0 -14;g10 -29 1 -13;j7 -15 0 -6;a5 -20 64 -8;a10 -29 62 -12;a12 -35 24 -14;a11 -35 -29 -13;a10 -30 -68 -12;a10 -30 -107 -11;a12 -35 -175 -12;g10 -30 -170 -11;g12 -30 -11 -16;g10 -25 -24 -16;j5 -8 -10 -6;a6 -18 74 -16;a12 -28 64 -25;a10 -25 12 -22;a12 -29 -37 -24;g11 -26 -85 -24;g10 -25 -5 -21;g10 -22 -8 -22;j9 -13 -6 -17;a3 -7 45 -12;a10 -15 74 -30;a10 -15 30 -28;a12 -19 -14 -32;g11 -19 -56 -34;g12 -14 8 -34;g10 -8 0 -31;j2 0 0 0;a10 -6 101 -37;a10 -4 43 -32;a11 -4 1 -37;a10 -10 -42 -30;a10 -20 -81 -25;g10 -26 -107 -16;j4 -6 2 -2;a6 -25 76 -7;a10 -32 55 -5;a10 -31 15 -2;a12 -38 -31 -4;g10 -31 -33 -10;g12 -22 1 -30;j1 0 0 0;a10 -13 101 -35;a12 -6 46 -37;a10 -7 -2 -31;a10 -11 -42 -30;a10 -4 -81 -31;a10 7 -120 -32;g12 -2 -34 -38;j5 -2 1 -11;a6 -3 76 -26;a10 4 57 -31;a10 14 20 -26;c12 -2 26 2;c12 0 26 0;c10 0 22 0;c11 0 26 0;c12 0 26 0;c10 0 23 0;c12 0 26 0;c10 0 22 0;c10 0 23 0;c11 0 26 0;c10 1 22 0;g12 22 4 -17;g12 32 2 -20;g10 27 -1 -17;j3 5 0 -3;a7 19 76 -18;a11 19 60 -32;a10 18 9 -27;a11 20 -30 -25;a11 26 -85 -26;g10 22 -80 -23;g13 27 2 -32;g11 24 0 -28;g11 25 -1 -26;g10 22 1 -23;g10 28 0 -18;g12 36 -2 -11;j2 0 0 0;a10 36 100 -7;a11 36 47 -12;a10 29 -3 -13;a10 28 -41 -15;g10 27 -81 -18;g12 34 -13 -18;g10 28 1 -16;g10 28 0 -17;j7 13 0 -9;a5 18 64 -13;a11 28 69 -23;a12 30 17 -24;a12 29 -38 -23;g11 29 -48 -25;j7 12 2 -11;a5 16 64 -14;a12 34 69 -16;a11 35 17 -12;a10 30 -29 -12;a12 33 -83 -17;g10 29 -85 -13;g12 36 5 -14;g10 30 0 -13;j3 5 0 -2;a8 28 89 -14;a12 32 54 -19;a12 31 1 -22;g11 31 -52 -21;j5 10 -6 -5;a7 26 77 -5;a12 38 62 3;a10 31 10 5;g10 32 -28 4;g11 38 -8 5;g12 37 0 5;g12 38 4 6;g11 37 2 6;g10 13 0 3",
},
{
_0x03CA ="Hill Hike", _0x31DD = 1,
_0x0939 ="PlayerSpawn,0,-3.23,0,0.45,15.5,15.45,U,0.0873,0;Part,-16.26,-0.6,1.29,23.99,1.05,6,L,0.0698,0;Part,-29.04,3.97,2.18,3.44,0.05,6,R,-1.5010,0;Part,-31.99,3.97,2.16,3.44,0.05,6,R,-1.6581,0;Part,-31.97,4.02,4.7,0.05,0.55,1.05,U,-0.0873,0;top,-37.81,7.8,9.81,3.95,0.25,3.95,R,1.9024,0;Part,-34.55,16.04,17.81,7.45,1.05,0.2,R,0.8378,0;top,-34.37,20.5,19.37,3.95,0.25,3.95,R,1.5359,0;SecondaryGrass,-23.69,22.53,33.92,32.74,0.02,31.93,R,0.9070,0;Part,-17.05,21.99,24.92,8.63,1.03,9.38,R,-2.0246,0;Part,-8.67,22.69,18.08,6.45,1.65,0.2,R,2.8449,0;top,-3.92,31.14,17.76,3.95,0.25,3.95,R,1.5882,0;Part,2.38,34.09,27.43,7.45,1.05,0.2,R,-2.7751,0;SecondaryGrass,3.27,38.79,40.46,11.74,0.01,11.45,R,0.5061,0;Wedge,-9.16,41.4,49.85,1,7.3,25.34,U,0.7413,-0.1;Wedge,-16.45,43.81,56.85,1,5.67,6.46,L,-1.0968,0.18;Part,-16.64,24.12,57.69,8.6,40.35,2,R,1.3439,0;SecondaryGrass,-24.42,43.04,57.93,11.74,0.01,11.45,R,-2.3429,0;Wedge,-22.04,44.42,60.24,0.46,1.25,2.85,R,0.6807,0;Part,-39.28,45.44,63.82,6.45,1.95,0.2,R,-1.7279,0;Part,-58.53,47.34,55.8,6.45,1.95,0.2,R,0.7330,0;Part,-56.92,47.34,54.94,7.45,1.05,0.2,R,0.6632,0;Part,-60.55,-1.6,47.38,8.6,105.62,2,R,1.1694,0;Wedge,-60.1,50.73,46.34,1,8.33,2.12,U,-1.7314,-0.07;Wedge,-57.4,55.75,27.59,1,8.33,37.07,U,-1.7314,-0.07;Wedge,-61.75,55.76,27.72,1,7.95,34.71,U,-1.9128,0.11;Wedge,-55.09,60.78,10.65,1,7.95,3.28,U,-1.9128,0.11;Part,-55.12,32.6,9.79,8.6,57.31,2,R,-1.5359,0;top,-49.81,64.41,2.85,3.95,0.25,3.95,R,-0.6981,0;top,-48.28,68.9,2.74,3.95,0.25,3.95,R,-3.0543,0;Part,-36.13,57.99,16.61,9.9,1.05,0.2,R,-2.3038,0;Part,-28.48,63.84,25.57,8.64,1.04,9.39,R,-0.9772,0;SecondaryGrass,-22.04,64.38,24,11.74,0.01,11.45,R,1.0556,0;Part,-17.25,63.84,23.21,8.6,1,7.05,R,-2.1291,0;Part,-3.22,66.59,21.75,6.45,1.65,0.2,R,0.9948,0;Part,8.04,69.04,35.49,12.85,1.05,0.2,R,0.2443,0;Part,6.47,69.04,36.18,10.15,1.65,0.2,R,0.2618,0;Part,7.38,73.04,47.91,6.45,1.95,0.2,R,-1.7802,0;Part,6.54,73.04,51.26,6.45,1.65,0.2,R,-1.8326,0;Part,6.27,72.87,52.36,0.25,5.7,0.25,R,2.8972,0;top,1.11,79.51,57.78,3.95,0.25,3.95,R,2.3562,0;Part,-23.09,77.14,62.78,8.9,1.95,0.2,R,1.7279,0;Wedge,-33.19,78.46,58.24,1,7.63,3.97,U,1.4672,-0.1;Wedge,-31.09,81.76,41.17,1,7.63,31.05,U,1.4672,-0.1;Wedge,-35.01,81.76,42.73,1,7.04,34.3,U,1.6323,0.12;Wedge,-36.6,85.06,23.45,1,7.04,4.95,U,1.6323,0.12;Part,-36.13,44.74,22.68,8.6,81.6,2,R,-2.1118,0;top,-29.05,92.31,13.53,3.95,0.25,3.95,R,3.1154,0;Part,-20.13,92.25,17.55,6.45,1.65,0.2,R,0.3142,0;Part,-15.39,100.12,17.17,0.25,5.7,0.25,R,-1.6930,0;Part,-24.35,100.45,40.52,26.08,1.08,31.33,R,-1.2566,0;SecondaryGrass,-21.57,101.01,42.18,30.92,0.02,30.15,R,0.8058,0;Part,-14.83,101.13,43.2,0.2,28.3,6.85,U,0.8060,0",
_0x69E0 ="g0 0 0 0;g10 -32 0 -3;g10 -34 0 -1;j2 0 0 0;a8 -32 87 1;a12 -37 53 4;a10 -32 2 4;a12 -37 -46 -1;g10 -31 -53 -1;j3 -6 0 1;a8 -30 86 2;a10 -32 51 3;a12 -37 11 5;a12 -37 -43 6;g10 -31 -50 5;j3 -6 -3 2;a7 -26 75 4;a11 -37 60 7;a12 -37 7 7;a10 -29 -37 12;g12 -35 -62 16;g11 -35 2 12;j10 -26 0 7;g1 -5 18 2;a10 -27 82 17;a11 -30 47 22;a12 -33 -7 17;g11 -28 -60 25;g10 -6 -2 32;j5 1 1 11;a7 4 76 26;a12 9 62 36;g10 10 16 30;j5 5 7 11;a5 10 63 19;a10 18 61 27;a12 26 22 29;g11 27 -31 23;g10 23 -12 8;j0 -2 -13 0;a12 27 132 6;a11 36 73 12;a10 31 21 8;a12 36 -26 6;a12 35 -77 -6;g11 35 -86 -11;g12 34 3 -11;j10 25 0 -8;a2 11 40 -4;a11 34 90 -9;a12 37 38 -6;a10 33 -12 -4;a12 34 -59 9;g10 32 -93 7;j5 12 1 0;a5 20 62 -5;a10 27 62 -18;g11 30 40 -19;g10 31 6 -13;g12 36 0 4;j2 0 0 0;a10 24 100 27;a11 15 47 34;a12 15 -6 34;a10 14 -49 29;g10 15 -24 30;g10 16 -9 28;j5 3 0 10;a7 6 77 26;a10 10 56 30;a11 13 16 35;a11 9 -28 31;g11 -9 -30 37;g12 -16 19 34;j0 2 -18 -5;a11 -27 110 32;a10 -26 37 20;a12 -32 -7 18;a10 -28 -48 15;g10 -28 -44 18;j2 0 0 0;a10 -28 101 25;a11 -22 46 30;a12 -20 -6 31;a12 -23 -60 30;g10 -23 -61 22;j3 -4 -3 5;a7 -21 80 19;a11 -25 59 25;a10 -21 11 25;a10 -19 -29 25;g12 -25 -70 28;g10 -24 -9 22;g12 -28 3 25;g11 -31 -26 22;g12 -34 1 16;g10 -31 0 8;g12 -38 0 1;g10 -32 0 0;g11 -39 0 2;j7 -16 0 3;a5 -20 64 5;a10 -32 63 7;a12 -36 24 9;a10 -30 -22 10;a10 -31 -65 12;g11 -36 -15 12;j5 -10 1 4;a5 -20 63 5;a12 -37 70 -5;g10 -8 6 -3;g10 -20 33 -2;g12 -30 6 -8;j8 -5 0 -12;a3 -12 54 -9;a12 -35 92 -7;a12 -37 38 -7;a10 -31 -10 -7;a11 -35 -61 -13;a12 -33 -114 -18;a10 -27 -141 -17;g12 -28 2 -26;g10 -20 0 -26;g11 -12 17 -36;j0 1 -17 5;a10 -9 98 -36;a12 -16 45 -33;a10 -16 -4 -28;g12 -13 -54 -35;g10 0 8 -33;j0 -1 -18 5;a11 12 110 -41;a12 9 39 -36;a12 6 -14 -37;a10 5 -55 -31;g11 4 -13 -38;j0 -1 -18 5;a10 3 101 -37;a12 5 46 -37;a12 7 -6 -36;a10 2 -48 -32;g11 0 -47 -38;j4 0 1 -5;a6 0 77 -27;a10 1 56 -32;a12 4 17 -37;a10 8 -29 -31;g12 10 -56 -35;g11 5 -7 -37;g10 3 9 -31;g12 5 11 -36;g12 6 11 -36;g10 8 9 -31;g11 12 7 -34;j5 5 0 -10;a5 9 63 -19;a10 15 61 -28;a12 21 22 -31;a12 22 -31 -31;g10 1 -54 -15;j3 0 2 0;a8 0 89 0;a12 20 55 2;a10 32 4 4;g12 31 -45 18;g11 19 6 34;j0 -3 -17 -5;a12 28 110 32;a10 24 37 22;a10 22 -3 22;a10 23 -42 23;a12 24 -98 28;a10 20 -126 25;g11 25 -99 30;g12 28 3 24;g10 27 0 17;j7 15 0 9;a5 19 64 10;a10 28 63 15;a11 34 23 16;g10 30 -22 11;g12 38 -3 7;g12 37 1 6;g11 38 0 4;g10 32 0 1;g12 39 0 -2;g12 37 0 1;g10 28 -1 -1;g10 34 0 -2;j3 5 0 -1;a7 26 77 -2;a11 38 62 -2;a10 32 11 0;a12 37 -38 0;g12 39 -53 0;g11 37 -12 3;g10 29 0 13;g12 30 0 25;g10 24 0 21;j3 4 0 3;a9 25 87 20;a10 23 49 22;a11 26 6 27;a12 24 -46 28;g10 20 -49 27;g12 18 2 33;g10 7 0 31;g11 3 0 38;g10 -1 0 32;g12 -8 0 38;j8 -3 0 21;a2 -1 34 11;a10 -4 76 31;a12 -6 39 37;a10 -2 -9 32;g11 -6 -60 37;g10 -6 0 33;g12 -9 0 36;g12 -17 17 35;j0 3 -17 -5;a11 -23 108 37;a10 -13 35 28;g12 -14 -11 36;j8 -9 -3 20;a4 -10 50 12;a10 -30 69 10;a11 -37 32 0;g10 -32 -11 8;g12 -34 -1 16;a12 -36 -21 7;a10 -32 -59 2;a11 -37 -119 0;j9 -23 -33 1;a1 -10 34 1;a10 -32 73 4;a12 -35 36 11;a12 -35 -17 13;g10 -31 -58 9;g11 -39 -22 3;g12 -37 0 -1;g12 -38 0 -8;j6 -15 0 -6;a5 -20 64 -6;a10 -31 63 -8;a12 -33 23 -17;a10 -25 -22 -20;g12 -18 -75 -32;g11 -19 -13 -34;g12 -19 7 -31;g10 -16 7 -28;g12 -10 8 -35;g10 -2 7 -31;g11 -5 8 -38;j2 0 0 0;a10 -1 98 -37;a12 3 45 -37;a11 -3 -9 -37;a10 -6 -49 -32;g10 -6 -45 -32;g12 -8 -2 -36;g12 -8 6 -36;g11 -5 6 -38;g12 -3 6 -37;g10 -2 6 -32;g12 0 6 -37;g11 1 7 -38;g10 2 6 -32;g10 9 6 -30;g10 14 2 -30;g12 17 -9 -33;j3 2 -5 -5;a9 15 87 -28;a10 18 48 -27;g11 28 7 -24;g10 31 5 -12;j9 22 4 2;a2 9 30 2;a11 36 85 10;a12 37 31 7;a11 34 -22 14;a12 33 -75 18;g10 31 -36 12;j0 -5 -18 -2;a10 36 100 10;a10 31 43 7;g10 30 15 11;j3 6 3 3;a9 11 82 24;a11 -7 43 37;a12 -7 -11 37;a10 -5 -52 31;g10 -3 -48 33;g12 1 2 38;g10 2 0 32;g10 5 0 32;g11 8 1 37;g12 5 0 37;g12 1 0 37;g10 1 2 32;g11 3 3 38",
},
{
_0x03CA ="Pond Pier", _0x31DD = 1,
_0x0939 ="MainGrass,6.68,-18.5,4.54,38.11,31.01,28.09,R,-3.1416,0;Part,-9.32,-3.74,-2.06,9.93,0.22,2.41,R,-3.1416,0;Part,-11.94,-3.74,-2.06,9.93,0.22,2.16,R,-0.0000,0;Part,-14.06,-3.74,-2.06,9.93,0.22,2.01,R,-0.0000,0;Part,-22.41,-3.74,-2.06,9.93,0.22,1.81,R,-0.0000,0;Part,-24.82,-3.74,-2.06,9.93,0.22,2.41,R,-3.1416,0;Wedge,-26.19,-3.74,-2.06,0.22,0.23,9.93,U,1.5708,0;Part,-27.51,-3.74,-2.06,9.93,0.22,2.41,R,-0.0000,0;Part,-29.86,-3.74,-2.06,9.93,0.22,1.71,R,-0.0000,0;Part,-35.78,-3.74,1.65,9.93,0.22,1.16,R,1.5708,0;Wedge,-35.78,-3.74,2.36,0.22,0.33,9.93,U,-0.0000,0;top,-36.15,-1.02,9.6,4.95,0.25,4.95,R,1.7638,0;Part,-33.21,-8.79,18.49,21.83,0.22,1.61,L,-1.1694,-0.01;Part,-32.43,-3.83,36.06,18.13,0.22,1.61,L,-1.8579,-0.01;Meshes/rocks,-44.65,-10.13,39.72,9.54,13.98,5.56,R,1.9199,0;Meshes/rock,-55.62,-12.26,42.4,7.88,17.55,10.97,R,2.7053,0;Part,-65.93,-3.74,51.25,9.93,0.22,1.16,R,-3.1416,0;Part,-67.48,-3.74,51.25,9.93,0.22,1.16,R,0.0000,0;Part,-68.97,-3.74,51.25,9.93,0.22,1.4,R,-3.1416,0;Part,-70.53,-3.74,51.25,9.93,0.22,1.4,R,-0.0000,0;Meshes/leaf12,-72.55,3.52,44.62,2.38,0.05,6.23,R,-0.1372,0;Meshes/Bush,-73.81,5.23,43.03,1.68,2.1,1.79,L,-1.7952,0;Meshes/srgyehjk,-76.31,-0.99,42.65,3.22,14.11,1.89,L,2.9171,0;Part,-83.74,-3.74,38.63,15.21,0.17,10.03,R,3.1416,0;Meshes/bighay,-84.06,-0.35,32.54,6.54,9.98,6.54,U,-1.3320,0;Meshes/bighay,-84.22,-1.36,18.51,4.54,9.98,4.54,U,-1.8326,0;Part,-83.74,-3.74,9.35,9.93,0.22,2.16,R,-1.5708,0;Part,-83.74,-3.74,-0.95,9.93,0.22,1.66,R,-1.5708,0;Part,-83.74,-3.74,-3.08,9.93,0.22,2.41,R,1.5708,0;Wedge,-83.74,-3.74,-4.4,0.22,0.23,9.93,U,3.1416,0;Part,-83.74,-3.74,-5.7,9.93,0.22,2.16,R,-1.5708,0;Part,-83.74,-3.74,-2.2,44.66,0.17,10.03,R,3.1416,0;MainGrass,-73.84,-7.75,-15.44,6.82,14.76,3.92,R,2.3562,0;MainGrass,-71.34,-6.35,-15.44,6.82,14.76,3.92,R,-3.1416,0;Wedge,-64.57,-3.74,-29.54,0.22,0.33,9.93,U,-1.5708,0;Part,-63.55,-3.74,-29.54,9.93,0.22,1.71,R,0.0000,0;Part,-61.7,-3.74,-29.54,9.93,0.22,1.81,R,0.0000,0;RopeShaftRoundSmoothBase,-63.57,-4.86,-56.32,0.2,2.73,0.2,R,1.7064,0;Meshes/rocks,-76.13,-10.46,-65.38,9.54,13.98,5.56,R,1.9199,0;Meshes/rock,-85.28,-11.42,-60.62,7.88,17.55,10.97,R,3.1416,0;Part,-97.91,-3.74,-62.89,9.93,0.22,1.66,R,-0.0000,0;Part,-100.05,-3.74,-62.89,9.93,0.22,2.41,R,-3.1416,0;Wedge,-101.47,-3.74,-62.89,0.22,0.23,9.93,U,1.5708,0;Part,-102.66,-3.74,-62.89,9.93,0.22,2.16,R,-0.0000,0;Part,-116.48,-3.74,-56.55,9.93,0.22,2.56,R,-1.5708,0;Part,-116.48,-3.74,-54.22,9.93,0.22,2.01,R,-1.5708,0;Part,-116.48,-3.74,-52.2,9.93,0.22,1.4,R,1.5708,0;Part,-116.48,-3.74,-50.64,9.93,0.22,1.4,R,-1.5708,0;Part,-116.48,-3.74,-49.15,9.93,0.22,1.16,R,1.5708,0;Meshes/bighay,-115.91,-0.7,-40.14,6.54,9.98,6.54,U,0.7624,0;Meshes/bighay,-116.32,-1.36,-22.1,4.54,9.98,4.54,U,2.4435,0;MainGrass,-129.49,-6.47,-15.45,7.32,5.45,5.14,R,1.8326,0;Wedge,-137.05,-3.74,-2.05,0.22,0.28,9.93,U,1.5708,0;Part,-138.2,-3.74,-2.05,9.93,0.22,2.01,R,-3.1416,0;Part,-153.73,-2.9,-2.24,0.2,33.8,12.35,U,-0.0000,0",
_0x69E0 ="a0 0 0 0;g21 -24 0 -3;g10 -33 0 -3;g12 -39 0 -5;g11 -37 0 -5;g12 -36 -11 -6;g10 -34 -2 -3;g12 -35 0 -3;g10 -34 0 1;j6 -16 1 0;a5 -21 62 1;a12 -37 68 1;a12 -36 15 0;a10 -34 -31 2;g11 -36 -85 9;g12 -36 -30 8;g12 -37 1 6;g10 -31 0 6;g12 -37 -1 8;g11 -35 1 12;g12 -31 17 20;j0 4 -18 -3;a11 -31 110 29;a11 -18 37 27;a11 -9 -6 36;g12 -2 -60 37;g11 7 -26 37;j9 6 0 20;a3 4 49 16;a10 7 68 31;a12 11 29 35;a11 13 -23 35;a12 13 -78 36;a10 8 -108 31;g12 6 -26 30;j1 0 0 0;a9 5 88 30;a11 9 52 36;a12 11 0 35;a12 5 -55 37;g10 -6 -44 31;g11 -10 -12 36;g11 -13 2 29;g11 -27 1 26;j3 -4 0 3;a9 -28 87 16;a12 -33 53 17;a11 -34 -1 16;a12 -34 -55 15;g12 -37 -77 4;g10 -32 5 2;g11 -37 0 3;j9 -21 -5 3;a1 -10 34 1;a10 -32 77 5;a10 -32 36 4;a12 -37 -6 5;a10 -31 -49 6;g11 -36 -105 11;g12 -34 -8 13;j5 -10 1 4;a5 -19 64 9;a12 -34 70 17;a10 -28 17 15;a11 -29 -30 24;a10 -23 -67 21;g10 -27 -40 17;g12 -36 1 10;g12 -37 1 -2;g11 -34 0 -14;j2 0 0 0;g10 -30 100 -22;g10 -25 43 -19;g12 -24 -2 -20;g10 -15 -50 -10;g12 -14 -30 -8;a10 -14 -25 -8;g11 -16 -35 -12;g12 -23 -6 -20;j2 0 0 0;a10 -23 100 -29;a11 -18 47 -34;g12 -13 -7 -34;g10 -4 -20 -29;g12 0 3 -30;g12 1 0 -38;j9 2 -14 -24;g1 0 18 -4;a11 5 88 -34;a12 4 39 -37;a10 3 -9 -32;a10 3 -48 -32;g12 2 -90 -38;g11 4 -2 -35;j0 -1 -13 4;a10 4 100 -38;a12 1 47 -37;a10 -1 -3 -32;a10 -4 -41 -32;a10 -4 -81 -31;g11 -2 -118 -36;j7 -1 7 -18;a3 0 49 -16;a10 3 70 -31;a10 5 30 -32;a12 6 -13 -36;a10 2 -53 -31;g10 0 -87 -34;g10 1 5 -33;g12 5 0 -36;g10 7 0 -32;g12 14 0 -36;j4 5 0 -10;a7 14 73 -21;a10 19 58 -27;a12 20 14 -32;a11 19 -39 -32;g11 19 -44 -27;g11 31 24 -21;j8 18 7 -12;a2 8 33 -6;a12 27 83 -26;a11 24 30 -28;a11 21 -17 -25;a11 23 -70 -29;a10 20 -102 -25;g10 19 -52 -28;g12 19 2 -31;g11 20 0 -32;g12 1 1 -38;j7 -4 -1 -15;a5 -4 64 -21;a11 4 70 -37;g11 7 23 -18;j4 2 15 -4;a7 6 88 -11;a12 5 97 -31;a11 2 43 -38;a12 4 -11 -37;a12 1 -64 -37;a12 -10 -117 -36;a11 -3 -171 -37;j8 0 -53 -21;a2 -1 34 -10;a12 -3 85 -37;a12 -6 31 -37;a11 -8 -22 -37;a12 -12 -75 -35;g10 -5 -54 -32;g12 -8 26 -36;g10 -17 12 -27;j0 3 -17 5;a11 -32 108 -29;a12 -31 37 -20;a10 -27 -10 -17;a12 -32 -62 -20;g12 -34 -77 -19;g11 -35 4 -6;g12 -37 0 4;j6 -16 -1 5;a4 -15 49 5;a11 -38 77 10;a12 -35 20 8;a10 -31 -24 7;a10 -31 -63 8;g10 -31 -48 9;g10 -32 -11 4;j8 -20 5 1;a4 -15 49 2;a10 -32 67 6;a11 -38 30 9;a12 -35 -24 3;a10 -34 -66 0;g12 -37 -65 1;g10 -33 1 3;g11 -35 0 7;g12 -39 1 9;j7 -15 0 3;a5 -21 63 3;a11 -37 70 7;a12 -34 16 13;a12 -34 -37 17;g11 -28 -91 24;g12 -24 -22 31;g10 -18 1 27;g10 -15 -1 29;g12 -12 0 35;g10 -6 0 31;j5 -2 0 12;a6 -2 73 26;a10 -2 56 31;a11 0 17 34;g11 7 -18 34;g10 9 -16 32;g12 9 3 35;g10 1 -1 33;g10 1 -9 32;j2 0 0 0;a8 -1 88 32;a11 -3 51 36;a10 -3 4 32;a12 -1 -44 37;a10 3 -85 33;g12 -3 -21 32;g10 -5 -15 32;g11 -17 2 31;g12 -32 -2 23;j5 -9 -2 5;a7 -23 74 11;a11 -33 64 18;a10 -28 12 16;a11 -28 -28 18;a11 -32 -83 19;g12 -31 -128 17;g11 -31 6 23;g11 -26 -2 22;j4 -6 -7 6;a6 -14 64 13;a11 -26 69 27;a12 -26 16 26;a12 -26 -37 28;a10 -22 -74 23;g11 -28 -27 25;g12 -31 1 19;j6 -15 0 5;a4 -16 49 4;a10 -31 69 8;a11 -34 32 11;a11 -32 -16 11;a10 -30 -54 10;g10 -31 -70 9;g11 -36 8 8",
},
{
_0x03CA ="Boot Camp",
_0x0939 ="Team2,-2.43,-2.86,1.08,16.69,0.41,7.82,R,2.7053,0;Team1,-2.43,-2.86,1.08,16.69,0.41,7.82,R,2.7053,0;Part,-2.34,-3.02,0.98,0.05,34.2,31.65,U,-0.6109,0;Meshes/grassformoj,14.97,-3.04,17.46,43.99,0.03,42.91,R,0.2618,0;top,16.39,2.33,22.76,4.95,0.25,4.95,R,1.5708,0;Meshes/grasspatch3,18.29,-3.02,39.17,22.84,0.05,12.85,R,-3.0543,0;Part,18.76,5.05,44.24,12.3,0.6,3,R,-1.7453,0;top,11.43,8.93,51.25,0.1,2.5,2.5,U,2.0071,0;top,3.29,13.98,57.35,0.1,2.5,2.5,U,-2.0071,0;RopeShaftRoundSmoothBase,10.48,13.14,66.61,1.1,2.72,0.8,R,-0.9090,0;RopeShaftRoundSmoothBase,13.83,18.38,70.92,1.1,5.29,0.8,R,-0.9090,0;top,14.79,22.13,72.13,0.1,2.5,2.5,U,-1.9199,0;top,9.77,24.32,80.95,0.1,2.5,2.5,U,1.1345,0;Part,-12.64,-3.02,97.84,0.06,34.21,27.24,U,-0.0000,0;Union,-22.01,5.68,93.5,0.68,7.14,7.14,R,-1.5708,0;Meshes/grassformoj,-34.43,-3.03,91.8,44,0.04,42.91,R,-2.6180,0;Part,-41.15,-1.36,94.05,1.75,7.2,7.55,U,2.9843,-0.04;Union,-41.18,-2.2,94.15,3.43,7.14,7.14,U,-2.1893,0.09;Union,-59.05,-2.2,84.6,3.43,7.14,7.14,U,0.6032,0.09;Meshes/grassformoj,-62.96,-3.03,73.15,44,0.04,42.91,R,3.0543,0;top,-66.98,2.36,59.98,4.95,0.25,4.95,R,1.8326,0;top,-68.08,6.86,58.93,3.95,0.25,3.95,R,1.4835,0;top,-71.44,12.88,59.91,0.1,2.5,2.5,U,-2.3562,0;RopeShaftRoundSmoothBase,-78.81,11.12,52.4,1.1,2.01,0.8,R,1.5345,0;top,-78.46,22.13,39,0.1,2.5,2.5,U,0.5236,0;top,-72.57,24.32,29.82,0.1,2.5,2.5,U,-1.5708,0;top,-73.27,13.98,17.44,0.1,2.5,2.5,U,0.0000,0;Part,-63.08,12.9,12.14,22.3,0.6,3,R,-2.5307,0;Meshes/grassformoj,-57.87,-3.03,6.93,44,0.04,42.92,R,-1.5708,0;Part,-43.03,5.05,13.52,12.3,0.6,3,R,-0.5236,0;top,-37.87,8.93,16.05,0.1,2.5,2.5,U,2.0071,0;Meshes/log1,-30.11,24.54,25.49,0.97,9.66,1.02,L,1.4856,0",
_0x69E0 ="g0 0 0 0;g12 2 0 2;g10 26 0 19;g10 26 0 18;g12 33 0 22;g11 31 0 19;g10 29 0 17;g10 28 0 18;g12 30 0 24;g12 26 0 27;g11 16 0 33;g10 17 0 29;g11 14 0 29;g11 11 0 37;j5 2 0 10;a5 4 62 21;a12 11 67 34;a10 10 17 32;g10 9 -24 31;j5 4 -15 11;a6 12 77 24;a10 13 56 29;a12 13 16 35;a12 16 -37 34;a12 15 -34 32;a11 8 -35 24;a10 -4 -74 31;g10 -11 -73 30;g12 -18 -4 34;g12 -21 1 32;j1 0 0 0;a10 -16 98 33;a12 -10 45 36;g10 -8 -4 31;g10 -7 23 32;g10 -12 -4 29;j5 -5 -3 9;a6 -16 77 21;a11 -17 57 28;a11 -16 16 33;g12 -21 -37 31;g11 -28 -28 26;j7 -12 -1 10;a3 -13 49 11;a11 -24 70 21;a10 -24 30 20;g10 -26 -9 19;g10 -23 -23 23;j6 -3 -14 16;a5 6 64 20;a12 21 69 31;a10 20 18 25;a10 19 -22 25;a10 23 -62 23;g12 26 -84 25;j3 4 0 4;a8 21 88 24;a12 27 52 26;a10 24 3 20;c10 21 -21 19;c12 -1 29 0;g10 -2 23 23;j8 -11 4 19;a2 -6 34 9;a10 -16 76 28;a11 -13 40 35;a12 -11 -15 36;a10 -11 -55 30;g10 -14 -37 30;j5 -8 1 6;a5 -20 64 8;a11 -37 69 1;a11 -32 18 0;a12 -39 -32 1;a11 -36 -81 -1;a12 -37 -136 1;g10 -31 -114 9;j3 -6 3 2;a8 -28 87 16;a12 -31 53 20;a12 -32 -1 20;a11 -31 -54 20;a10 -27 -89 17;a12 -33 -154 18;g10 -26 -174 19;g12 -26 -6 26;g10 -25 0 20;g10 -30 0 15;j3 -6 0 3;a8 -28 85 13;a12 -34 54 15;g10 -32 4 5;a12 -37 -45 2;g10 -32 -80 2;g11 -38 -18 5;g10 -32 0 1;j9 -23 0 1;g1 -9 29 -1;a10 -33 79 -1;a12 -38 37 -2;a10 -31 -11 -4;a10 -31 -49 -10;g12 -34 -34 -13;g11 -36 -4 -11;g10 -27 3 -18;j2 0 0 0;a10 -26 98 -25;a12 -28 49 -27;g11 -28 1 -21;j10 -20 -16 -16;a1 -4 18 -3;a11 -34 92 -17;a12 -35 40 -11;a12 -36 -15 -11;a11 -35 -67 -11;a10 -30 -101 -12;g10 -31 -93 -10;g10 -28 -5 -17;g12 -22 -3 -30;j3 -2 0 -5;a8 -17 89 -27;a12 -19 54 -32;a10 -15 4 -28;a10 -11 -35 -30;a10 -2 -74 -32;g12 4 6 -37;a11 6 -15 -36;g10 3 -58 -33;g11 -2 -21 -32;j1 0 0 0;a10 -10 100 -36;a12 -16 46 -33;g12 -22 -6 -30;g10 -12 -31 -30;g11 4 2 -17;j5 1 0 -2;a7 -7 84 -5;a11 -7 75 -1;a10 -3 22 2;a11 -23 -17 11;g11 -26 -70 6;j9 0 -5 0;a1 0 34 -1;a10 -19 74 2;g12 -35 37 5;g12 -6 -21 1;g10 -7 -3 -2;j9 -26 0 -10;a2 -9 33 -5;a12 -29 83 -23;a10 -22 29 -24;a10 -21 -11 -24;a12 -16 -62 -34;g10 -8 -95 -31;j6 -3 -4 -15;a4 -2 53 -17;a11 0 74 -36;a10 -2 23 -32;a10 -4 -15 -32;g12 -1 -45 -35;j5 1 0 -8;a7 1 76 -24;a10 -1 55 -31;g11 0 13 -13;g10 0 -24 0;g12 15 2 -23;g10 20 17 -25;j0 -4 -17 4;a12 26 108 -34;a10 18 35 -27;a10 16 -4 -27;a11 19 -55 -32;g12 16 -42 -34;j7 5 1 -15;a5 3 64 -21;a10 -1 63 -32;a12 -4 24 -39;a11 -7 -30 -35;a12 -9 -83 -36;a10 -3 -113 -32;g11 15 -137 -34;j7 10 5 -12;a5 14 63 -16;a10 21 63 -25;a12 23 24 -28;a10 22 -24 -26;a11 25 -73 -26;g10 26 -70 -18;g12 34 -4 -13;j2 0 0 0;a8 31 89 -8;a12 36 54 -10;a10 31 4 -8;a10 31 -35 -7;a11 37 -90 -4;a12 37 -144 -1;a10 32 -166 5;g12 34 -32 15;g10 24 1 20;j1 0 0 0;a10 28 100 25;a12 28 47 25;a10 26 -3 19;g10 30 37 13;j0 -5 -17 -2;a12 40 108 11;a11 36 41 10;a10 26 -8 9;g11 6 -49 2;g11 34 5 11;j0 -7 -22 -2;a12 42 110 9;a11 37 39 4;g10 33 -10 2;a12 29 -28 11;j5 5 20 4;a7 11 72 14;a12 -7 64 35;g11 -7 7 34;j10 0 -8 22;a2 0 33 7;a11 -2 83 37;a12 -1 30 37;g10 0 -12 32;j5 -1 -4 12;a7 0 73 26;a11 -2 62 37;a10 0 10 32;a12 2 -37 37;a12 4 -90 37;a10 4 -120 32;a11 3 -190 37;a10 3 -205 32;g12 4 -134 38;g12 3 3 24",
},
{
_0x03CA ="Cave Chaos",
_0x0939 ="Team1,0.72,-2.83,-2.55,16.69,0.41,7.82,L,-1.1278,0;Part,4.38,-11.18,-3.22,14.5,16.35,18.65,R,0.9646,0;Part,-5.33,-11.2,-1.3,26.65,16.35,9.7,R,1.1741,0;Part,-11.59,-11.1,1.61,17.38,16.38,1.53,R,1.1741,0;Part,-19.57,-7.75,8.2,12.23,16.38,1.53,R,-2.5347,0;Part,-23.68,-7.9,15.78,12.21,16.36,10.51,R,2.7187,0;Part,-18.66,-7.75,18.04,12.24,16.39,1.54,R,2.7187,0;Part,-17.54,0.35,29.98,0.25,5.7,0.25,R,-2.4126,0;Part,-16.76,0.53,30.84,6.45,1.95,0.2,R,-0.8069,0;Part,-14.46,0.53,33.42,6.45,1.65,0.2,R,-0.8592,0;Part,-12.23,-7.75,45.26,12.24,16.39,1.54,R,-1.4875,0;top,-5.73,4.2,52.27,3.95,0.25,3.95,R,1.7413,0;Meshes/rock,3.04,-7.26,54.43,8.01,17.83,11.14,R,-2.7091,0;Part,18.3,-12.1,62.95,12.29,16.44,1.59,R,-0.4403,0;Part,24.44,0.13,43.52,6.45,1.65,0.2,R,-0.2482,0;Meshes/rocks,30.62,-4.38,37,11.83,10.81,6.89,L,1.2006,0.08;Meshes/rocks,34.93,-5.52,26.06,6.11,10.5,3.99,R,2.9575,0;Part,40.82,-7.25,18.1,12.23,16.38,1.53,R,0.9210,0;Part,44.38,-7.4,10.04,12.62,16.37,14.57,R,-0.1087,0;Part,48.31,-7.4,3.19,15.87,16.37,14.62,R,-0.7894,0;SecondaryGrass,49.28,0.86,5.74,13.25,0.25,10.84,R,1.7413,0;Part,53.62,-7.38,1.37,11.78,16.36,16.87,R,-0.3705,0;Meshes/rocks,65.67,-7.3,1.31,12.96,6.85,7.99,R,1.8286,0;Part,76.75,-5.04,-0.66,31.82,1.22,1.57,L,-2.9711,0;Part,75.49,-5.58,0.6,34.25,1.85,1.55,L,-2.9711,0;Part,73.79,-1.7,20.64,31.3,1.85,1.55,L,0.6941,0;Part,74.42,-1.54,21.44,31.82,1.22,1.57,L,0.6941,0;Part,64.28,-4.15,33.33,5.7,16.42,1.57,R,0.1705,0",
_0x69E0 ="g0 0 0 0;g21 -21 0 1;g10 -35 0 2;g11 -36 0 -4;g11 -31 0 -8;g11 -35 0 10;g10 -30 0 11;g12 -33 1 16;g11 -30 1 23;j5 -8 -3 7;a5 -17 64 13;a10 -24 63 21;a12 -28 24 25;a12 -25 -30 28;g11 -11 -54 35;j2 0 0 0;a10 -9 100 36;a12 -10 47 36;a12 -7 -8 38;a10 -4 -50 32;g11 -1 -93 36;g10 0 5 32;g12 4 2 37;j1 0 0 0;a9 9 90 32;a11 11 50 35;a10 13 2 29;a10 16 -36 27;g10 16 -76 28;g12 17 -27 33;g12 13 1 35;g10 8 0 31;g10 9 -2 32;j6 3 0 15;a5 6 64 20;a12 11 70 36;a10 12 17 31;a12 13 -32 35;a10 14 -69 29;g12 23 -54 27;j6 13 1 12;a5 15 63 15;a12 25 70 28;a10 21 17 25;a12 24 -31 30;g11 23 -42 27;a10 22 2 27;a12 24 -28 28;g12 30 -36 24;g11 29 -4 23;g12 27 -7 26;j3 4 0 4;a9 21 89 24;a11 22 55 31;a10 18 4 25;a12 25 -45 29;a10 26 -81 19;j11 30 -71 10;a1 5 17 1;a11 38 91 3;a12 36 37 -6;a12 32 -16 -19;a10 29 -57 -14;g11 30 -115 -21;g12 19 2 -34;g12 17 0 -33;g11 17 0 -35;g12 14 0 -34;g10 11 -9 -30;j3 2 -5 -5;a7 8 77 -26;a12 8 62 -36;a11 6 9 -37;a12 3 -45 -37;g12 1 -7 -39;g10 9 1 -30;j4 6 0 -9;a7 16 72 -20;a10 22 58 -25;a10 20 16 -25;a12 19 -32 -32;a10 13 -69 -28;g12 10 -28 -37;j3 2 1 -5;a7 9 76 -25;a11 17 60 -33;a12 19 7 -32;a12 22 -47 -31;a11 20 -100 -31;g10 17 -32 -29;g10 17 19 -27;j0 -2 -18 5;a11 19 98 -32;a11 19 45 -32;a12 17 -8 -33;a10 16 -50 -28;g10 16 -57 -29;g12 17 0 -33;g11 15 0 -35;g12 16 0 -35;g10 16 0 -27;g10 23 0 -25;g11 29 1 -23;g10 26 0 -19;g12 32 0 -22;g12 32 0 -19;g10 29 0 -16;g11 35 0 -13;g10 30 -1 -9;g10 32 0 -10;j10 26 0 -7;a2 11 34 -2;a10 31 76 -7;a12 36 39 -9;a10 31 -9 -7;a11 37 -60 -5;a10 32 -94 -3;g10 33 -68 -3;g10 32 -17 -3;g11 32 -4 -3;g11 37 -21 -4;g10 31 9 1;g12 34 11 17;g10 23 5 21;j7 10 3 12;a4 13 63 17;a10 20 63 25;a11 22 24 24;a11 25 -22 27;g10 17 -50 23;g10 0 -5 23;j2 0 0 0;a10 -16 99 33;a12 -19 44 33;a10 -19 -5 27;a11 -23 -53 28;a10 -23 -89 22;g10 -24 -11 22;j0 4 -17 -4;a12 -31 110 29;a11 -30 39 23;a11 -24 -9 20;a11 -30 -60 24;g10 -26 -26 21;j2 0 0 0;a10 -26 97 24;a12 -26 49 27;a10 -24 -2 23;a11 -25 -49 26;g10 -14 -43 30;g12 -6 11 38;j5 0 2 10;a7 -1 74 26;a11 -4 65 38;a10 -5 11 32;a12 -6 -35 35;a10 -4 -76 33;j8 0 -40 22;a2 0 34 10;a12 5 83 36;a10 6 32 33;a10 7 -9 31;a11 8 -60 36;g10 7 -78 31;g10 4 -4 18",
},
{
_0x03CA ="Colosseum Climb",
_0x0939 ="Floor,-0.43,-21.36,-0.79,36.7,107.2,107.8,U,1.6581,0;Part,-15.95,-3.5,-6.64,12.12,8.23,8.85,R,2.7053,0;Part,-16.86,-3,-7.06,12.12,9.23,6.85,R,2.7053,0;Part,-19.36,7.5,-8.79,11.12,2.23,0.85,R,2.7053,0;top,-32.48,19.44,-12.77,4.95,0.25,4.95,R,-0.9601,0;Truss,-32.22,31.81,-25.5,2,14.2,2,R,-0.9601,0;Part,-23.06,38.54,-31.9,21.46,0.41,2.93,R,-0.9601,0;Plank_Light,-15.79,38.86,-38.27,12.72,0.24,3.52,L,-3.0932,0;Plank_Light,8.71,38.88,-38.43,14.67,0.24,4.07,L,3.0152,0;Part,15.35,38.55,-35.26,21.46,0.41,2.93,R,1.1343,0;Part,26.25,38.56,-28.69,6.16,0.41,2.93,R,0.6109,0;top,32.65,43.12,-19.25,3.95,0.25,3.95,R,0.2618,0;Part,36.62,44.79,-13.37,1.87,5.86,2.52,R,0.0873,0;Part,38.04,54.62,2.84,8.97,0.41,2.93,R,0.0873,0;top,35.35,59.43,12.13,3.95,0.25,3.95,R,0.1745,0;LineSegment,26.4,52.97,20.61,1.7,1.65,1.55,L,0.6709,0;LineSegment,20.25,53.58,25.49,1.55,0.2,0.55,L,0.6711,0;LineSegment,11.76,53.53,32.23,1.4,1.65,1.56,L,0.6709,0;Plank_Light,1.88,54.93,38.27,18.72,0.24,4.42,R,-1.0472,0;Part,-3.04,54.6,38.58,10.51,0.41,2.93,R,-1.4835,0;Part,-10.55,54.62,37.76,6.68,0.41,2.93,R,1.1343,0;top,-19.11,59.2,33.1,3.95,0.25,3.95,R,0.1745,0;Truss,-25.71,68.91,31.27,2,3.7,2,R,0.6109,0;Part,-32.54,70.69,21.81,21.46,0.41,2.93,R,0.6109,0;InvisibleWall,-32.59,36.42,21.81,22.11,68.07,3.22,R,0.6109,0;Part,-36.99,71.02,15.56,0.25,28.3,4.65,U,-2.5307,0",
_0x69E0 ="g0 0 0 0;g11 -19 0 -9;g10 -28 0 -15;j8 -21 0 -12;a2 -10 33 -5;a11 -31 81 -18;a11 -28 31 -14;a10 -31 -11 -13;a10 -30 -49 -12;g11 -35 -30 -16;j9 -19 14 -10;g3 -14 48 -7;a10 -29 68 -13;a10 -31 29 -10;a10 -32 -11 -2;j10 -28 21 1;g2 -10 33 1;a10 -32 75 3;a11 -38 37 2;a10 -31 -11 -3;j9 -22 -18 -6;a3 -14 49 -7;a12 -20 72 -30;a11 -27 18 -25;g10 -29 -29 -16;g10 -26 18 -19;j0 4 -17 4;a11 -22 100 -30;a11 4 47 -36;a10 -9 -3 -31;a10 -11 -41 -30;j10 -6 -44 -27;a2 -2 34 -10;a10 -4 79 -33;a11 17 38 -30;c12 4 26 -3;c10 0 22 0;c12 0 26 0;c10 0 23 0;c10 0 22 0;c12 0 26 0;c10 0 23 0;g11 15 9 -9;g10 28 -2 -17;g12 31 -1 -21;j5 8 0 -6;a5 18 64 -13;a11 29 69 -24;a11 24 17 -20;a10 24 -22 -21;a11 28 -75 -25;g10 25 -56 -23;g10 24 3 -20;g12 29 0 -23;g10 29 0 -17;g10 30 2 -12;g12 36 1 -8;g11 39 2 -5;g10 32 0 -1;g12 38 0 2;j5 11 0 0;a7 27 75 -1;a10 31 55 -4;a11 37 15 -4;a12 38 -40 -4;a10 31 -76 -4;g12 39 -30 -5;g10 31 1 -3;g11 38 0 -2;g10 33 0 1;g10 32 0 2;g12 37 0 11;j2 0 0 0;a10 34 100 16;a10 27 44 16;a13 36 -3 22;a10 28 -49 18;g12 30 -103 21;g11 32 6 22;g10 25 0 20;g12 32 0 21;g10 28 0 17;g10 25 0 19;g12 28 0 29;j1 0 0 0;a10 21 98 29;a12 19 48 32;a10 20 0 25;g12 24 -51 29;g10 19 -5 28;j1 0 0 0;a10 20 97 31;a10 19 45 25;a10 19 5 28;g12 11 -42 34;g10 4 -16 33;g10 3 -10 33;j2 0 0 0;a10 4 98 36;a10 4 46 33;a10 4 4 32;g11 1 -19 34;g10 -2 19 10;g10 -3 3 32;g12 1 2 39;g12 6 0 36;j5 2 0 11;a6 3 75 26;a12 -2 59 36;a10 -4 10 33;a12 -9 -36 35;g10 -11 -16 32;g10 -14 2 29;j8 -14 0 16;a2 -7 34 7;a11 -29 83 22;a10 -26 32 21;a10 -25 -9 20;a11 -24 -48 21;a11 -28 -106 25;g10 -23 -107 22;j3 -4 2 4;a7 -19 76 18;a10 -22 55 23;a12 -28 14 25;a10 -25 -30 21;g11 -28 -85 24;j9 -15 -21 15;a1 -8 33 7;a10 -24 75 21;a12 -28 37 25;a10 -24 -11 21;a12 -28 -62 24;g10 -26 -61 20;j3 -4 -2 3;a7 -22 76 15;a11 -31 60 21;a12 -31 6 21;a10 -27 -36 17;g12 -31 -93 20;g10 -30 -2 13;j3 -5 0 2;a8 -31 87 7;a11 -31 49 4;a11 -38 6 4;a10 -31 -36 3;a10 -32 -76 0;g12 -37 -36 -8;g10 -30 1 -9;g11 -35 1 -13;j9 -22 0 -10;a3 -13 45 -7;a10 -29 71 -14;a12 -35 34 -14;a10 -29 -14 -11;g12 -35 -49 -14;j1 0 0 0;a10 -35 100 -12;a10 -30 43 -11;g12 -35 1 -14;c12 -8 17 -5;c11 0 26 0;c11 0 23 0;g11 -4 20 -2;g10 -26 1 -13;g11 -32 2 -18;g11 -28 1 -16;g11 -32 -4 -19;j5 -8 -1 -7;a7 -19 77 -19;a10 -19 57 -26;a12 -22 16 -30;a11 -18 -37 -32;a10 -13 -75 -30;g12 -15 -35 -34;g12 -13 5 -35;g10 -11 3 -30;g10 -11 0 -30;g11 -5 0 -12",
},
{
_0x03CA ="Food Fright",
_0x0939 ="Team2,2.76,-3.2,1.55,16.69,0.41,7.82,R,-2.9671,0;Part,15.06,3.47,-4.48,9,9,9,R,1.3090,0;Part,24.06,5.92,2.03,9,9,9,R,0.8727,0;Part,35.98,8.34,15.91,10.13,0.22,1.86,R,-0.0000,0;Part,47.2,8.34,15.89,10.13,0.22,2.39,R,-0.0000,0;Part,56.72,8.34,13.06,4.51,0.22,2.99,R,-0.0000,0;Part,59.7,8.34,12.67,3.74,0.22,2.63,R,-0.0000,0;Meshes/rocks,73.38,0.28,9.86,13.85,20.55,8.07,R,-0.9599,0;Meshes/rocks,77.01,-1.72,8.89,15.85,22.55,12.07,R,-1.6581,0;top,86.88,11.35,2.25,3.95,0.25,3.95,R,-1.4835,0;Part,79.1,22.37,4.42,20.32,0.22,1.47,L,-2.1817,0;Part,67.03,24.17,2.91,9,9,9,R,2.4958,0;Part,56.72,25.04,-1.14,4.51,0.22,2.99,R,-0.0000,0;Part,49.25,25.04,-24.8,42.73,0.17,10.01,R,3.1416,0;Part,49.2,25.11,-20.17,9.93,0.22,2.01,R,1.5708,0;Wedge,49.2,25.11,-29.4,0.22,0.33,9.93,U,0.0000,0;Part,49.2,25.11,-31.63,9.93,0.22,1.4,R,1.5708,0;Part,49.2,25.11,-33.19,9.93,0.22,1.4,R,-1.5708,0;Part,49.2,25.11,-35.22,9.93,0.22,2.01,R,1.5708,0;Pancakes,49.27,25.47,-40.98,9.2,0.85,9.2,R,-1.5708,0",
_0x69E0 ="g0 0 0 0;g35 20 0 -8;g12 34 0 -15;g11 35 0 -14;j5 12 0 -5;a5 19 60 -7;a12 36 72 -9;g10 31 19 -7;g12 20 5 -3;g11 15 10 5;g12 21 16 2;g10 27 19 6;g10 28 3 17;j2 0 0 0;a8 25 91 21;a12 26 52 25;a10 25 3 22;a11 29 -44 21;g10 23 -39 21;g12 25 -30 31;j10 11 -18 16;a2 3 34 6;a10 15 77 28;a11 17 35 32;a10 14 -11 29;a12 22 -62 30;g10 23 -14 21;j0 -4 -18 -3;a12 36 108 21;a10 31 35 10;a10 32 -5 9;a12 37 -56 7;g11 37 -110 -2;j8 20 -3 -2;a4 16 48 -1;a10 32 68 -2;a12 38 30 -2;a11 36 -24 -3;a12 37 -77 -3;g10 32 -32 -2;j0 -5 -18 1;a11 43 110 -2;a10 32 37 -1;a10 32 -2 -2;a12 36 -53 -6;g10 32 -87 -5;g10 31 0 -6;g12 37 0 -8;g10 31 0 -6;j6 19 0 -3;a4 15 49 -3;a11 36 76 -6;a12 38 26 -9;a12 35 -30 -12;g10 29 -68 -13;g12 35 -11 -18;g11 33 0 -13;g10 32 0 -13;g10 30 -15 -11;g10 32 -5 -4;g12 37 0 -4;j5 11 -5 -2;a5 20 63 -5;a12 34 70 -15;a11 33 16 -19;a10 28 -28 -14;g10 20 -68 -24;j7 -1 -12 -17;a3 -4 50 -16;a12 -27 77 -25;g10 -29 24 -12;j8 -22 0 -1;g2 -9 34 1;a12 -30 85 22;a11 -19 32 32;g10 -18 -16 27;g12 -19 -23 26;g10 -23 1 17;j2 0 0 0;a10 -35 99 -6;a11 -33 45 -17;a12 -29 -9 -23;g10 -27 -50 -18;g12 -32 -7 -13;g11 -36 1 -9;j7 -15 -4 -2;a3 -16 50 -1;a12 -37 77 -7;a12 -36 24 -8;a11 -35 -30 -12;a12 -35 -83 -14;g10 -29 -107 -14;j7 -14 5 -10;a5 -15 63 -15;a11 -14 70 -35;a12 -9 16 -36;a10 -1 -28 -32;a10 3 -68 -31;g10 1 -41 -32;j0 0 -13 4;a12 -6 107 -41;a11 -8 41 -37;a12 -7 -12 -36;a12 -6 -66 -37;g10 -5 -72 -32;j3 -1 3 -6;a8 -7 86 -30;a12 -9 56 -37;a10 -7 6 -31;a10 -8 -34 -31;a10 -7 -72 -31;g10 -5 -41 -33;g10 -1 1 -32;g12 -3 0 -37;g11 -4 0 -38;g12 -4 5 -37;g12 -2 4 -18",
},
{
_0x03CA ="Lava Dash",
_0x0939 ="Team1,0.82,-2.8,4.1,16.69,0.41,7.82,R,-0.5236,0;Part,0.79,-3.5,3.96,11.8,1,13.75,R,-0.5236,0;Meshes/rocks,-9.35,-15.42,-11.84,18.97,11.17,10.88,R,1.0472,0;Meshes/rocks,-24.57,-9.72,-11.07,18.97,11.17,10.88,R,-2.0071,0;Part,-31.6,7.62,-9.38,7.45,1.05,0.2,R,2.6180,0;Part,-40.05,10.87,3.6,0.25,6.9,0.25,R,-2.1293,0;Meshes/rock,-53.01,11.05,16.44,9.77,10.4,13.59,R,1.3963,0;Meshes/rocks,-63.67,15.47,3.45,6.2,11.95,17.22,U,-1.0472,0;Part,-62.93,18.75,-12.59,6.45,1.95,0.2,R,-3.1067,0;Part,-62.43,14.65,-31.27,12.5,1.05,0.2,R,2.6704,0;top,-57.45,18.61,-33.04,3.95,0.25,3.95,R,-0.3142,0;Part,-53.16,26.25,-37.3,6.45,1.95,0.2,R,2.3911,0;Meshes/rocks,-43.9,26.75,-50.35,6.2,11,13.87,U,-2.8798,0;Meshes/rocks,-25.38,25.08,-53.2,6.5,9.05,8.17,L,-1.8326,0;Meshes/rock,-21.92,22.57,-51.39,14.87,9.4,14.09,R,1.3090,0;Part,-10.25,34.57,-44.82,6.45,1.65,0.2,R,2.2166,0;Part,-8.93,34.57,-43.74,7.45,1.05,0.2,R,2.1991,0;Part,-8.12,34.57,-42.1,6.45,1.95,0.2,R,2.2689,0;top,4.06,38.36,-32.06,3.95,0.25,3.95,R,-0.7505,0;Part,5.21,45.55,-21.01,7.45,1.05,0.2,R,0.3142,0;top,3.38,53.5,-17.65,3.95,0.25,3.95,R,-0.4887,0;top,3.48,57.48,-16.12,3.95,0.25,3.95,R,0.2094,0;Wedge,10.73,58.4,-3.37,1,7.91,7.95,U,0.5262,0;Wedge,5.33,58.4,-0.23,1,7.91,4.54,U,0.5262,0;Part,3.23,58.4,5.38,11.8,1,11.1,R,-0.5236,0;Part,2.51,59,5.28,0.2,28.3,6.85,U,-0.5236,0;Team2,0.82,-2.8,4.1,16.69,0.41,7.82,R,-0.5236,0",
_0x69E0 ="g0 0 0 0;g10 -27 0 -24;g10 -21 0 -24;j2 0 0 0;a8 -16 87 -28;a10 -15 49 -28;a10 -21 8 -26;a12 -28 -38 -22;a12 -28 -93 -25;g10 -24 -128 -24;g11 -30 -22 -19;g10 -31 18 -6;j0 5 -18 1;a12 -42 108 1;a12 -38 38 3;a11 -37 -17 4;a10 -32 -56 2;g10 -20 -15 -1;g12 -16 33 -10;j0 2 -17 2;a10 -23 100 -21;a10 -25 44 -22;a12 -27 0 -24;g10 -28 -23 -15;j5 -11 18 0;a5 -20 62 4;a11 -24 68 27;g12 -23 15 30;g10 -22 -7 25;g12 -20 0 32;g10 -17 0 27;g11 -19 0 31;j9 -12 0 18;a1 -6 34 9;a12 -20 83 31;a10 -17 28 28;a10 -15 -12 30;a12 -19 -60 30;g10 -16 -15 23;g11 -21 1 25;g10 -21 16 20;g10 -24 13 16;j2 0 0 0;a10 -26 96 23;a12 -26 46 27;a11 -24 -7 30;a12 -28 -59 23;a10 -30 -47 9;g12 -37 -45 3;g10 -33 2 -6;j0 7 -21 1;a11 -40 110 -14;a12 -27 39 -25;g10 -21 -9 -24;g10 -21 -16 -25;g12 -19 0 -33;g10 -6 1 -31;g11 -12 1 -35;g10 -16 1 -28;g11 -16 -2 -31;g11 -7 -5 -34;j5 0 -1 -11;a7 -2 77 -26;a11 -6 62 -37;a10 -7 10 -32;a11 -6 -30 -32;g11 -3 -54 -36;g10 -4 -15 -32;g10 -3 1 -32;j3 0 0 -5;a9 -6 87 -32;a11 -8 53 -36;a11 -8 2 -32;a11 -8 -46 -36;a12 -6 -100 -36;g10 -3 -83 -32;g11 3 5 -39;g10 19 17 -25;j0 -4 -17 4;a12 35 110 -24;a12 34 39 -16;a10 29 -9 -13;g11 33 -60 -17;j5 6 -4 -9;a5 11 63 -18;a12 5 60 -18;g12 12 26 -22;g11 32 7 -19;g12 32 0 -19;g10 25 0 -20;j5 8 0 -7;a7 19 77 -18;a11 27 62 -26;a12 28 9 -25;a10 24 -36 -22;g12 30 -76 -22;g11 29 -8 -23;g10 25 5 -19;g10 28 0 -15;g10 31 -3 -8;g12 36 -4 -5;j5 11 -2 -1;a5 21 63 -3;a12 37 70 -6;a11 37 16 -5;a10 31 -28 -4;a12 38 -83 -1;g11 33 -37 0;g10 30 -10 3;g11 29 9 5;g10 29 -4 7;g11 33 -16 9;g10 23 -2 10;j7 13 -9 7;a5 18 70 7;a12 35 89 14;a10 30 33 11;g11 33 -2 17;g12 33 -18 17;g10 27 2 18;g12 20 0 31;g10 12 -1 29;j5 4 -1 10;a6 13 77 24;a12 19 62 32;a10 18 11 27;a12 19 -38 32;a11 22 -82 26;j7 17 -19 12;a3 14 46 5;a12 37 79 4;a12 36 26 -10;a10 30 -20 -11;g11 32 -69 8;j3 2 1 5;a9 1 89 31;a11 -10 54 36;a11 -3 4 31;a10 -3 -35 32;g10 -3 38 15;j0 2 -17 -5;a10 -12 98 35;g10 -2 42 32;j10 2 18 21;g1 1 33 11;g12 0 83 37;a12 0 30 37;g11 10 -24 35;g10 24 -12 21;j0 -4 -17 -3;a10 30 98 22;a10 14 42 28;a12 -9 -1 35;a10 -10 -44 30;a10 -3 -82 32;g11 0 -15 6;g11 0 28 28;g10 -1 2 32;g10 -3 0 32;g10 -4 0 32;g11 -8 0 36;g10 -9 3 31;g12 1 0 9;g11 -1 1 -2",
},
{
_0x03CA ="Obstacle Course",
_0x0939 ="Part,2.29,-3.02,-0.12,8.8,0.05,16.5,R,-1.5708,0;Part,-9.31,6.28,-0.22,2,0.45,2,R,-1.5708,0;Part,-21.76,8.88,-0.22,2,0.45,2,R,-1.5708,0;Part,-34.31,11.93,-0.22,2,0.45,2,R,-1.5708,0;Part,-47.01,14.93,-0.22,2,0.45,2,R,-1.5708,0;Part,-59.31,16.28,-0.22,2,0.45,2,R,-1.5708,0;grass,-55.99,-12.82,40.28,177.96,1,175.96,R,0.0000,0;SecondaryGrass,-91.06,-11.49,6.97,38.52,0.02,32.31,R,1.6581,0;RopeShaftRoundSmoothBase,-100.48,9.04,13.07,0.9,1.95,0.65,R,1.1065,0;RopeShaftRoundSmoothBase,-104.3,12.36,22.11,0.9,1.79,0.65,R,1.2439,0;RopeShaftRoundSmoothBase,-106.99,17.46,30.03,0.25,3.9,0.25,R,1.2441,0;RopeShaftRoundSmoothBase,-107.97,21.72,32.93,0.25,6.65,0.25,R,1.2441,0;Part,-105.86,-5.06,49.64,3,0.6,3.07,R,-1.5708,0;Part,-107.03,-1.6,60.94,3,0.6,3.07,R,-1.5708,0;Part,-103.88,2.24,70.6,3,0.6,3.07,R,-1.5708,0;Part,-96.89,5.2,79.93,3,0.6,3.07,R,-1.5708,0;Part,-88,8.85,86.74,3,0.6,3.07,R,-1.5708,0;Part,-77.31,11.9,90.02,3,0.6,3.07,R,-1.5708,0;Part,-65.84,14.68,91.18,3,0.6,3.07,R,-1.5708,0;Part,-37.31,-4.25,91.13,2.29,8.92,7.77,U,-0.0000,0;Part,-37.31,-3.34,91.13,0.6,8.31,6.03,U,-0.0000,0;Part,-23.71,-2.09,87.63,0.6,8.31,6.03,U,-0.0000,0;Part,-12.01,-2,80.88,2.29,8.92,7.77,U,-0.0000,0;Part,-12.01,-1.09,80.88,0.6,8.31,6.03,U,-0.0000,0;Part,-4.01,0.91,70.13,0.6,8.31,6.03,U,-0.0000,0;Part,0.49,2.6,54.88,0.2,28.3,6.85,U,-0.0000,0",
_0x69E0 ="g0 0 0 0;g10 -35 17 3;j0 6 -17 0;a12 -43 108 0;a10 -32 35 2;g10 -31 -4 6;c12 -24 7 3;c10 0 23 0;g11 -27 21 -16;j7 -15 0 -5;a5 -21 63 -3;a10 -31 61 -6;a12 -38 22 -3;a10 -31 -24 2;a11 -37 -77 7;a12 -36 -131 11;c12 -12 22 4;c10 0 23 0;c11 0 26 0;c12 0 26 0;c12 0 26 0;g10 -17 12 -5;j5 -11 2 -2;a6 -26 76 -5;a12 -37 60 -5;a10 -32 9 -3;a10 -32 -30 -1;a12 -37 -85 2;a12 -38 -144 6;c11 -23 -29 7;c12 0 26 0;c10 0 23 0;c11 0 25 0;c10 0 23 0;c10 0 23 0;c11 0 22 0;c10 0 23 0;c11 0 25 0;g12 -37 15 -5;g11 -38 -5 -7;j6 -10 -9 -2;a6 -27 77 -4;a12 -35 60 -5;a10 -32 13 1;a10 -33 -29 5;a10 -31 -68 7;g12 -36 20 7;g11 -36 0 0;j5 -12 -5 -1;a5 -21 64 -1;a12 -38 69 1;a11 -37 17 1;a11 -32 -29 0;a10 -32 -68 3;a10 -18 -40 3;g11 -30 36 -1;j0 6 -17 0;a12 -43 108 -3;a10 -32 35 0;a10 -32 -4 2;a12 -37 -54 6;a10 -31 -89 5;a11 -38 -154 4;a10 -31 -174 1;g12 -38 -253 2;g10 -32 21 3;g12 -37 6 4;g10 -31 0 6;g11 -36 0 9;g10 -31 0 8;g12 -38 0 9;g10 -31 0 7;g10 -33 0 12;j2 0 0 0;a10 -33 95 14;a10 -29 44 12;g10 -31 4 9;j8 -8 4 2;a3 -2 53 0;a10 -14 92 3;a12 -36 58 10;g10 -21 6 15;j5 -3 -5 5;a7 -14 79 13;a10 -23 59 22;a11 -21 20 31;a11 -19 -26 26;g11 -22 -53 29;j3 -2 0 4;a9 -16 87 27;a10 -14 49 28;a10 -12 9 30;a11 -9 -39 36;g12 -8 -38 37;j0 1 -18 -5;a10 -10 100 35;a12 -13 47 35;a10 -11 -2 30;a10 -13 -42 30;g10 -11 -7 24;j0 1 -18 -3;a11 -15 111 37;g12 -11 39 36;g10 -5 0 25;j2 0 0 0;a10 4 98 30;a11 9 45 37;a10 5 -4 31;a11 3 -46 33;a11 4 -97 36;a10 5 -129 32;a10 6 -167 31;a12 5 -245 37;c11 2 -79 10;c10 0 22 0;g11 2 20 18;j3 0 3 4;a8 2 87 32;a10 2 49 32;a12 1 6 12;a10 0 -39 -16;g11 1 -90 -21;g11 -3 -8 26;j8 0 -8 20;a3 0 49 16;a10 0 68 32;a10 -2 28 32;a12 -6 -17 38;g12 -4 -54 36;g10 2 3 33;j3 1 0 5;a8 6 87 32;a10 10 50 31;a12 16 5 34;a11 15 -46 33;g11 15 -20 28;a10 19 22 29;j0 -4 -22 -6;a11 25 110 35;a12 23 39 30;a10 20 -10 26;a12 22 -59 29;g10 21 -21 26;g10 20 1 26;j6 10 0 12;a4 11 49 12;a11 29 75 24;a12 30 22 19;a10 30 -24 16;a10 29 -52 14;g12 33 3 19;g10 27 0 17;j5 10 -2 5;a6 24 75 11;a12 34 59 12;a10 32 10 10;a10 30 -30 11;g12 37 -53 10;g11 37 2 5;j4 5 0 1;a8 32 89 2;a12 36 54 2;a10 33 5 0;a10 32 -35 1;g11 39 -60 3;j7 16 2 1;a5 21 63 0;a10 32 61 0;a10 32 22 0;a10 32 -17 1;a12 38 -70 -2;a10 32 -102 -1;a10 32 -141 0;a10 32 -181 1;g10 32 -197 1;g11 38 16 -1;g10 31 1 -8;g12 38 0 -13;j3 4 0 -2;a9 30 89 -8;a10 32 50 -4;a10 32 10 0;g11 38 34 5;g10 32 2 2;g11 32 0 -1;j9 28 0 -3;a2 11 34 -2;a12 38 86 -6;a11 36 30 -5;a10 31 -16 -7;a12 35 -67 -11;g10 32 -44 -11;g10 29 2 -14;g12 32 0 -18;j5 11 -1 -5;a6 23 76 -13;a10 28 55 -16;a10 29 15 -15;a12 33 -31 -17;g10 28 -70 -16;g12 34 -24 -18;g10 25 0 -22;g11 25 -1 -27;j5 8 0 -9;a7 16 74 -20;a12 21 64 -31;a11 20 10 -31;a11 17 -33 -27;g10 18 -73 -27;g10 18 -1 -28;g11 19 0 -33;g12 16 -2 -34;j6 7 -5 -15;a4 6 50 -14;a12 14 77 -35;a11 13 24 -35;a10 9 -22 -31;g12 9 -75 -36;g12 9 -16 -36",
},
{
_0x03CA ="Rock Wall",
_0x0939 ="Team2,2.6,-2.44,-0.51,16.69,0.41,7.82,R,-0.6590,0;grass,-58.26,-3.8,-29.84,239.68,1.6,234.94,R,0.0000,0;Meshes/rocks,-16.04,11.15,-37.23,3.9,5.67,1.29,R,2.0944,0;Part,-28.16,18.68,-38.54,20.16,1.03,14.05,R,2.2689,0;Meshes/rocks,-25.47,26.12,-44.57,2.3,5.47,1.19,R,2.1817,0;Meshes/rocks,-30.54,29.99,-40.47,3.9,5.67,1.29,R,-0.9599,0;Meshes/rocks,-23.72,36.37,-44.42,4.55,7.42,2.94,R,-0.9599,0;Part,-33.43,41.68,-44.83,19.85,1.02,8.44,R,2.2689,0;Meshes/rocks,-22.91,61.53,-55.93,3.5,7.02,2.24,R,2.1817,0;Part,-28.27,65.68,-66.28,40.9,1.07,22.74,R,2.0071,0;SecondaryGrass,-66.02,66.25,-51.11,56.24,0.02,42.63,R,2.1468,0;Part,-58.95,66.21,-59.54,0.2,28.3,6.85,U,-0.6109,0;Team1,2.6,-2.44,-0.51,16.69,0.41,7.82,R,-0.6590,0",
_0x69E0 ="g0 0 0 0;g11 -4 0 -35;g11 -5 0 -34;g11 -5 0 -36;g12 -6 0 -37;g11 -6 0 -37;g12 -6 0 -37;g12 -8 0 -36;g10 -6 0 -33;g10 -8 0 -31;g11 -20 0 -31;g10 -18 0 -26;g11 -19 0 -30;g10 -12 0 -29;g11 -7 0 -35;g12 -8 0 -37;g10 -10 0 -30;g10 -12 0 -30;g12 -18 0 -36;j8 -9 0 -19;a3 -7 46 -13;a11 -15 73 -30;a11 -19 31 -30;g10 -13 -10 -29;j7 -3 -12 -18;a3 -4 50 -15;a11 -25 74 -15;g12 -23 36 9;j5 -9 4 5;a7 -18 81 8;a10 -27 68 8;g12 -19 25 -23;g11 -11 -24 -39;g10 -13 2 -29;g12 -22 0 -30;j5 -9 0 -6;a7 -22 77 -16;a10 -24 56 -21;g11 -28 16 -4;g10 -19 2 14;g12 -21 -11 18;j2 0 0 0;a10 -26 102 23;a11 -29 40 21;a12 -27 -12 22;g10 -19 -48 11;j3 -2 0 0;a8 -6 98 6;a11 6 54 -2;a11 18 13 -15;a10 21 -32 -18;a10 16 -70 -14;a12 4 -52 -6;a10 1 -18 1;j68 0 -1 0;a9 2 87 -1;a10 20 48 -11;g11 27 11 -16;g12 14 -4 -6;g10 0 -9 0;j55 0 1 0;a10 -1 100 -2;a10 -11 43 -19;a12 -25 1 -28;g10 -16 -35 -29;j1 0 0 0;a10 -16 98 -34;a10 -4 42 -31;g12 17 0 -22;j7 8 -1 -6;a5 5 67 -2;a10 11 64 -5;g11 26 23 -13;j7 14 -2 -6;a3 13 49 -6;g12 32 69 -14;g11 28 14 -15;j7 8 -6 -8;a4 6 53 -5;a10 -2 81 -27;a10 -22 41 -23;a11 -32 0 -18;a12 -35 -55 -14;g10 -33 -56 -6;g12 -37 2 -5;g10 -32 0 0;g10 -33 0 -3;g11 -36 0 -8;g10 -33 0 -7;g10 -32 0 -4;g10 -32 0 -3;g11 -33 0 -3;g11 -37 0 0;g11 -33 0 2;g11 -37 0 5;g10 -32 1 4;g11 -38 0 7;g10 -32 0 5;g12 -37 0 6;g12 -38 0 5;g10 -33 1 4;g11 -37 2 6;g11 -29 0 4",
},
{
_0x03CA ="Tightrope",
_0x0939 ="Floor,47.52,-3.49,-49.12,0.96,170,32.4,U,-0.7854,0;Meshes/rocks,11.86,-2.44,-8.45,8.58,6.32,5.1,R,-1.7618,0.06;Meshes/rock,12.9,-3.4,-9.65,4.97,11.06,6.91,L,1.5055,0.06;Part,24.96,3.94,-26.57,39.65,14.2,6.65,R,0.7854,0;Part,45.17,15.24,-44.45,7.7,1.05,0.2,R,2.3911,0;Part,61.51,15.24,-60.78,7.7,1.05,0.2,R,2.3911,0;Part,60.38,2.29,-61.99,39.65,25.6,6.65,R,0.7854,0;Part,60.51,15.24,-62.14,6.45,1.65,0.2,R,2.3736,0;Part,77.31,15.24,-78.93,6.45,1.65,0.2,R,2.3736,0;Part,94.42,-2.91,-95.74,0.2,28.3,6.85,U,-0.7854,0",
_0x69E0 ="g0 0 0 0;g11 34 0 -19;g10 29 0 -14;g10 29 0 -16;g11 25 0 -20;j4 8 0 -7;a7 18 77 -19;a12 24 62 -29;a11 26 9 -26;a10 24 -36 -22;g10 25 -40 -22;g11 23 13 -22;j5 7 1 -8;a6 12 76 -23;a10 7 55 -31;g12 11 15 -36;g11 22 -10 -31;j2 0 0 0;a8 23 89 -23;a12 28 54 -25;a10 13 4 -21;a10 2 -35 -2;g12 2 -73 -8;j3 3 2 -6;a8 21 89 -24;a12 31 54 -21;a12 32 1 -19;a11 33 -52 -16;g10 29 -78 -14;j7 15 3 -9;a5 17 63 -13;a10 19 61 -26;a10 15 22 -28;a12 16 -24 -34;a10 7 -63 -15;g10 8 -25 -11;j0 -3 -17 4;a11 30 110 -30;a12 28 39 -25;a12 16 -14 -15;a10 0 -55 0;g10 9 -27 -18;j1 0 0 0;a10 22 100 -31;a12 20 47 -22;a10 2 -3 -2;a12 1 -52 0;g10 16 -56 -13;j3 6 -3 -4;a8 25 87 -18;a12 30 53 -23;a10 26 2 -19;a12 30 -47 -22;g12 30 -100 -22;g10 27 -13 -20;g11 29 -1 -23;j2 0 0 0;a10 30 101 -22;a10 25 43 -20;a12 30 1 -23;a11 29 -53 -23;a12 30 -105 -22;j8 17 -25 -14;a4 12 49 -9;a10 25 70 -21;a11 26 31 -27;a12 17 -22 -33;g10 8 -61 -31;g12 8 -28 -37;g11 17 3 -33;g12 23 -3 -32;j7 11 -6 -13;a3 9 46 -11;a10 23 71 -23;a12 26 34 -27;a10 23 -14 -22;a11 26 -66 -26;g10 24 -99 -22;j7 12 -6 -12;a3 12 53 -11;a12 26 74 -25;a10 24 24 -22;a10 23 -16 -21;g12 27 -67 -26;g11 28 -27 -27;j5 7 0 -8;a5 15 64 -15;a12 27 71 -28;a12 26 14 -27;a11 25 -37 -25;a11 23 -78 -24;a11 26 -132 -26;a10 23 -167 -24;g12 26 -104 -27;g11 26 3 -26;g12 26 0 -27;g10 22 2 -23;g10 23 3 -23;g12 25 1 -28;g11 15 -1 -17",
},
{
_0x03CA ="Unstable Savannah",
_0x0939 ="Team1,-3.23,-2.85,0.36,16.69,0.41,7.82,R,-0.8727,0;Team2,-3.23,-2.85,0.36,16.69,0.41,7.82,R,-0.8727,0;SecondaryGrass,-29.01,-3.03,-18.15,55.1,0.03,58.44,R,3.1416,0;top,-8.25,0.8,-14.42,3.95,0.25,3.95,R,0.0264,0;Part,-19.68,15.69,5.5,25.75,3.25,0.2,U,-1.5805,-0.02;Part,-19.04,14.79,19.49,6.45,1.95,0.2,U,2.6618,0;Part,-20.25,14.8,20.86,7.45,1.05,0.2,U,2.5922,0;Part,-20.74,14.8,22.49,6.45,1.65,0.2,U,2.6094,0;LineSegment,-27.71,15.2,28.05,1.55,0.4,0.75,L,-2.6150,0.01;LineSegment,-35.64,16.65,32.67,1.55,0.2,1.85,L,-2.6150,0.01;LineSegment,-43.45,18.8,37.23,1.56,0.4,0.76,L,-2.6150,0.01;Part,-51.21,20.82,38.73,7.45,1.05,0.2,R,3.0283,0;Part,-52.9,20.83,38.98,6.45,1.65,0.2,R,3.0459,0;Part,-64.49,20.29,39.43,12.45,1.05,0.2,R,1.5272,0;Part,-85.53,-0.37,32.08,4.5,0.75,0.75,R,1.9199,0;Meshes/brickybrick,-85.33,-1.95,32.58,5.78,0.83,3.58,R,-1.2217,0;Part,-94.08,-0.37,24.16,4.5,0.75,0.75,R,1.0472,0;Meshes/brickybrick,-94.09,-2.6,24.07,5.93,0.83,3.68,R,-1.7759,0.3;viewingarea1,-98.69,-3.44,15.1,7.78,9.33,4.97,R,-2.3562,0;viewingarea1,-101.66,-1.59,13.69,7.78,9.33,4.97,R,1.6581,0;viewingarea1,-114.16,-1.59,0.54,7.78,9.33,4.97,R,0.6109,0;grass,-54.14,-4.11,-4.33,177.01,1.18,173.51,R,0.0000,0;Truss,-113.04,10.27,-18.21,2,15,2,R,-1.3875,0;Meshes/brickybrick,-110.13,15.96,-19.01,4.03,0.83,3.58,R,-1.3875,0;Meshes/brickybrick,-110.28,15.97,-19.82,4.03,0.83,3.58,R,-1.3875,0;Part,-108.17,15.99,-19.28,3.75,0.75,3.75,U,1.7541,0;Part,-101.69,15.29,-30.43,13.8,1.05,0.2,R,-0.5323,0;Part,-98.44,15.29,-32.71,6.45,1.65,0.2,R,-0.5149,0;Part,-86.34,15.69,-39.09,6.45,1.65,0.2,R,2.0071,0;Part,-65.12,16.49,-52.08,6.16,1.01,8.01,R,1.3177,0;top,-56.02,21.32,-56.53,3.95,0.25,3.95,R,-0.5672,0;Part,-46.03,26.44,-55.38,6.17,1.02,9.92,R,-2.6791,0;Part,-42.6,27.08,-54.22,0.25,28.3,4.65,U,-1.4923,0",
_0x69E0 ="g0 0 0 0;g10 -17 0 -30;g10 -16 0 -29;g10 -13 0 -29;g10 -15 0 -29;j7 -10 0 -14;a4 -10 52 -15;a11 -20 72 -29;a10 -12 22 -30;a12 -6 -24 -36;g10 -17 -47 -29;g10 -26 4 -20;j5 -9 0 -5;a6 -25 77 -8;a11 -33 57 2;a11 -35 15 9;g12 -34 -17 19;g11 -33 -9 16;g10 -29 1 16;j7 -9 -1 8;a5 -15 61 14;a10 -19 66 27;a12 4 13 13;j7 -1 31 16;a4 -1 59 20;a10 3 65 33;a10 5 22 32;a12 2 -24 37;a12 0 -77 37;g10 0 -38 32;j1 0 0 0;a10 0 100 37;a10 -1 44 32;a12 0 1 38;a10 0 -42 32;g12 -3 -98 37;g11 -2 -16 37;g12 1 -2 37;g10 0 -2 32;g10 -2 -2 32;g12 -7 -4 37;g10 -13 -1 29;g10 -20 0 25;j1 0 0 0;a10 -24 100 29;a12 -19 47 31;a10 -20 -2 26;a12 -28 -53 24;g10 -26 -72 19;j5 -9 -2 6;a6 -22 76 15;a11 -26 57 18;a11 -30 16 22;a12 -31 -37 20;g11 -33 -77 18;j5 -10 -2 4;a5 -19 64 9;a12 -33 70 18;a12 -32 16 19;a11 -34 -37 16;g10 -29 -75 13;j7 -14 -3 7;a5 -19 63 10;a12 -33 70 16;a11 -35 16 12;a10 -32 -28 7;g12 -37 -70 1;g12 -37 -16 2;j3 -6 0 1;a7 -26 77 -2;a12 -37 62 -4;a10 -32 10 -2;a11 -37 -37 -4;a12 -38 -90 -4;g10 -32 -34 0;g11 -37 1 3;g10 -32 0 2;g11 -31 0 -4;g11 -36 -1 -15;j9 -19 -1 -9;a1 -9 34 -5;a12 -34 83 -16;a12 -35 29 -13;a11 -36 -24 -12;a10 -30 -62 -10;a12 -35 -123 -13;a10 -29 -148 -13;a10 -28 -188 -15;g10 -24 -5 -14;g10 -26 -11 -19;j3 -4 -2 -2;a9 -22 89 -20;a11 -30 55 -25;a12 -28 0 -22;a10 -25 -41 -21;g10 -21 -81 -23;g12 -19 -16 -31;g10 -15 -14 -26;j3 -3 -2 -5;a8 -18 87 -26;a12 -24 53 -28;a10 -22 1 -25;a12 -22 -46 -29;g10 -18 -40 -26;g11 -16 19 -33;g10 -10 8 -31;g10 -7 18 -31;j0 1 -18 5;a12 -10 111 -41;a10 -6 36 -32;a12 -2 -6 -37;a10 -9 -51 -32;a11 -24 -108 -28;j10 -21 -73 -8;a2 -9 34 -1;a10 -32 74 -1;a10 -32 35 -1;a12 -36 -8 -9;g10 -30 -46 -17;g11 -25 2 -26;j4 -2 0 -5;a6 -12 76 -24;a12 -14 60 -34;a12 -13 7 -35;a10 -9 -37 -31;a11 -9 -92 -36;g10 -6 -128 -33;g12 -3 -18 -36;j5 0 1 -13;a5 2 63 -21;a12 8 68 -35;g10 22 19 -25;c11 9 24 -8;c10 0 23 0;c12 0 26 0;c10 0 23 0;c12 0 25 0;c10 0 23 0;c11 0 27 0;c12 0 26 0;c12 0 25 0;c10 0 24 0;c12 0 25 0;g11 25 4 -16;g12 31 1 -21;g11 30 -1 -22;g10 26 19 -20;j0 -4 -17 3;a12 26 110 -33;a10 16 37 -28;a10 17 -3 -27;a12 25 -52 -28;a10 21 -88 -24;g10 21 -54 -26;g11 25 1 -28;g10 22 0 -23;g12 27 0 -28;g12 30 0 -21;j8 22 0 -5;a3 16 49 -3;a10 31 67 -7;a10 31 29 -8;a12 36 -16 -12;a10 29 -56 -13;a12 34 -52 -19;g10 28 -14 -14;g12 31 1 -21;g10 25 17 -22;j0 -4 -17 3;a11 28 110 -32;a10 18 37 -26;a12 24 -7 -29;a12 28 -60 -25;g11 30 -16 -25;j7 12 1 -10;a3 12 49 -10;a12 30 77 -23;a12 32 24 -19;a11 33 -29 -17;a10 30 -68 -10;g10 32 -101 -7;g12 37 7 -10;g10 30 0 -10;j8 21 0 -7;a2 10 34 -3;a12 35 83 -12;a10 30 28 -10;a10 28 -10 -16;g10 29 -49 -15;j3 6 0 -2;a8 31 89 -5;a10 32 50 3;a12 37 9 6;g10 32 -35 4;g12 38 0 3;g10 34 0 2;g11 37 4 5",
},
{
_0x03CA ="Hill Hike",
_0x0939 ="PlayerSpawn,-0.67,-3.23,-0.16,0.45,15.5,15.45,U,0.0873,0;Part,-16.93,-0.6,1.13,23.99,1.05,6,L,0.0698,0;Part,-29.71,3.97,2.02,3.44,0.05,6,R,-1.5010,0;top,-38.48,7.8,9.65,3.95,0.25,3.95,R,1.9024,0;Part,-35.22,16.04,17.65,7.45,1.05,0.2,R,0.8378,0;top,-35.04,20.5,19.21,3.95,0.25,3.95,R,1.5359,0;SecondaryGrass,-24.36,22.53,33.76,32.74,0.02,31.93,R,0.9070,0;Part,-23.91,21.99,23.02,8.61,1.01,8.86,R,-1.5882,0;Part,-17.72,21.99,24.76,8.63,1.03,9.38,R,-2.0246,0;Part,-7.64,22.69,18.02,7.45,1.05,0.2,R,2.8274,0;Part,0.33,34.09,28.27,6.45,1.65,0.2,R,-2.7576,0;Part,1.25,34.13,30.5,0.4,1.2,1,U,1.9722,0;SecondaryGrass,2.6,38.79,40.3,11.74,0.01,11.45,R,0.5061,0;Part,1.96,21.72,39.34,8.6,35.55,2,R,-2.9496,0;Wedge,0.89,39,39.55,1,7.3,4.55,U,0.7413,-0.1;Wedge,-9.83,41.4,49.69,1,7.3,25.34,U,0.7413,-0.1;Wedge,-5.58,41.41,50.77,1,5.67,19.91,L,2.0448,-0.18;SecondaryGrass,-25.09,43.04,57.77,11.74,0.01,11.45,R,-2.3429,0;Part,-30.65,42.49,57.57,8.62,1.01,9.36,R,1.1170,0;Part,-39.95,45.44,63.66,6.45,1.95,0.2,R,-1.7279,0;top,-44.76,54.39,64.95,3.95,0.25,3.95,R,1.2741,0;Part,-56.18,47.38,56.68,0.4,0.65,1,U,-0.8727,0;Part,-57.59,47.34,54.78,7.45,1.05,0.2,R,0.6632,0;Wedge,-60.77,50.73,46.18,1,8.33,2.12,U,-1.7314,-0.07;Wedge,-58.07,55.75,27.43,1,8.33,37.07,U,-1.7314,-0.07;Wedge,-62.42,55.76,27.56,1,7.95,34.71,U,-1.9128,0.11;Wedge,-55.76,60.78,10.49,1,7.95,3.28,U,-1.9128,0.11;Part,-55.79,32.6,9.63,8.6,57.31,2,R,-1.5359,0;Part,-55.89,59.95,7.35,6.45,1.95,0.2,R,1.6406,0;Part,-36.8,57.99,16.45,9.9,1.05,0.2,R,-2.3038,0;Part,-34.45,57.99,16.14,6.45,1.95,0.2,R,-2.2340,0;Part,-29.15,63.84,25.41,8.64,1.04,9.39,R,-0.9772,0;SecondaryGrass,-22.71,64.38,23.84,11.74,0.01,11.45,R,1.0556,0;Part,-17.92,63.84,23.05,8.6,1,7.05,R,-2.1291,0;Part,-5.23,66.59,23.4,6.45,1.95,0.2,R,0.9599,0;Part,7.37,69.04,35.33,12.85,1.05,0.2,R,0.2443,0;Part,5.8,69.04,36.02,10.15,1.65,0.2,R,0.2618,0;Part,6.71,73.04,47.75,6.45,1.95,0.2,R,-1.7802,0;Part,5.91,73.04,49.39,7.45,1.05,0.2,R,-1.8500,0;Part,5.87,73.04,51.1,6.45,1.65,0.2,R,-1.8326,0;top,0.44,79.51,57.62,3.95,0.25,3.95,R,2.3562,0;Part,-3.23,86.53,59.9,0.25,5.7,0.25,U,0.5585,0;Part,-23.76,77.14,62.62,8.9,1.95,0.2,R,1.7279,0;Part,-24.94,77.14,61,7.2,1.05,0.2,R,1.6581,0;Wedge,-33.86,78.46,58.08,1,7.63,3.97,U,1.4672,-0.1;Wedge,-31.76,81.76,41.01,1,7.63,31.05,U,1.4672,-0.1;Wedge,-35.68,81.76,42.57,1,7.04,34.3,U,1.6323,0.12;Part,-36.8,44.74,22.52,8.6,81.6,2,R,-2.1118,0;Part,-34.21,83.31,18.66,6.45,1.65,0.2,R,1.0647,0;top,-29.72,92.31,13.37,3.95,0.25,3.95,R,3.1154,0;Part,-20.8,92.25,17.39,6.45,1.65,0.2,R,0.3142,0;Part,-15.18,100.33,19.62,0.4,1.2,1,U,-1.6930,0;Part,-25.02,100.45,40.36,26.08,1.08,31.33,R,-1.2566,0;SecondaryGrass,-22.24,101.01,42.02,30.92,0.02,30.15,R,0.8058,0;Part,-15.5,101.13,43.04,0.2,28.3,6.85,U,0.8060,0",
_0x69E0 ="g0 0 0 0;g11 -35 0 2;g11 -39 0 0;j4 -5 0 -1;a6 -27 76 -1;a10 -32 54 0;a10 -32 16 1;a10 -32 -24 2;g12 -37 -77 1;g10 -31 -14 0;g12 -35 11 -2;g11 -37 14 0;g12 -35 12 3;g12 -34 13 6;g10 -30 11 9;g11 -33 13 12;g12 -35 13 11;g12 -33 12 12;g11 -35 9 15;g12 -34 1 14;j7 -15 0 6;a3 -15 48 6;a10 -30 68 12;a12 -35 30 13;a11 -31 -24 21;g10 -21 -45 25;g12 -14 2 35;j8 -2 0 21;a2 0 33 10;a12 7 83 37;g11 13 42 32;j9 9 5 19;a1 3 34 9;g12 4 70 20;g12 27 16 25;g11 31 -31 23;g11 30 2 11;j3 7 -1 1;a8 30 84 3;a10 32 50 2;a12 36 9 8;a10 33 -38 7;g12 36 -70 1;g11 38 3 -5;g10 31 0 -8;g10 32 0 -9;j5 12 0 -3;a7 25 73 -5;a10 31 56 -5;a10 33 17 2;a10 31 -23 10;a10 29 -63 11;j11 32 -58 2;g1 4 13 0;a11 28 93 -14;a10 4 38 -2;g12 9 -9 -6;g10 28 36 -1;g10 28 2 16;j2 0 0 0;a9 30 97 20;a12 27 49 25;a10 16 -2 30;a10 7 -42 31;g10 5 -30 31;g12 15 -14 34;g10 12 2 30;j5 4 1 11;a5 7 63 20;a10 10 60 28;a12 13 17 26;g11 11 -29 34;g12 3 -23 36;g10 -28 7 13;g12 -36 9 9;g11 -36 6 9;j5 -10 2 4;a5 -19 62 8;a10 -29 62 14;a12 -27 20 25;a10 -21 -24 24;g12 -24 -79 28;j10 -18 -10 20;a1 -7 34 8;a12 -26 85 27;a12 -21 31 30;a12 -21 -24 33;g11 -21 -73 29;j7 -10 -4 12;a3 -11 49 12;a12 -25 77 27;a10 -23 24 22;a11 -29 -22 24;a12 -32 -75 18;g10 -28 -74 16;g10 -31 4 12;g12 -35 0 7;g10 -32 0 4;g10 -32 0 3;g11 -37 0 3;g10 -32 -1 5;j4 -5 0 1;a6 -26 76 7;a12 -34 60 14;a10 -29 9 14;a12 -33 -39 18;g10 -30 -59 7;j1 0 0 0;a11 -36 98 -8;a11 -21 39 -7;a12 0 -22 -10;a10 -13 -61 -10;a10 -9 -53 -3;a11 1 0 0;j34 0 0 0;a10 2 115 2;a11 -1 65 15;g12 -5 12 21;g12 0 -10 0;g10 -7 0 -2;g11 -26 3 -17;g11 -12 -3 -19;j3 -5 0 -3;a7 -26 79 -11;a11 -33 57 -14;a10 -30 9 -12;a12 -34 -39 -14;a10 -29 -76 -14;a12 -31 -138 -21;g10 -28 -33 -20;g11 -27 1 -23;g12 -23 0 -30;g10 -18 17 -26;j0 3 -17 5;a12 -16 108 -39;a11 -2 37 -38;a10 -3 -12 -33;g12 -1 -39 -36;j3 0 -2 -5;a7 -2 77 -26;a12 -2 62 -38;a11 1 8 -37;a12 6 -44 -37;g12 12 -54 -35;j1 0 0 0;a9 10 89 -30;a11 11 54 -35;a12 8 1 -37;a10 7 -41 -31;g10 7 -56 -31;j5 2 -2 -10;a5 3 64 -21;a10 4 63 -32;a12 3 24 -37;a11 5 -30 -37;g12 6 -70 -37;g12 1 -8 -37;g10 0 9 -31;g11 -2 11 -35;g10 -5 10 -33;g12 -3 10 -35;g10 1 6 -32;g12 16 -22 -35;g10 22 15 -24;j0 -4 -17 4;a11 31 108 -27;a10 22 38 -24;a11 23 4 -23;j6 14 24 -10;a5 19 63 -9;a10 32 62 -3;a12 22 22 0;a10 0 -24 0;a11 -7 -77 17;g12 4 -41 38;j3 3 0 4;a7 18 77 20;a12 27 62 26;a11 27 9 26;a12 25 -45 27;a12 24 -98 29;a10 20 -127 25;a10 21 -100 25;g11 28 4 26;g12 31 0 19;g12 36 0 16;j8 19 0 8;a2 10 34 5;a11 34 85 16;a12 33 31 17;g12 34 -23 18;g11 35 -1 12;g11 32 0 2;g11 39 0 -4;g10 32 0 -2;g12 38 0 1;g12 31 0 -3;g11 37 16 3;j0 -5 -17 -1;a12 42 127 3;a10 32 53 3;a10 32 14 4;a11 37 -33 3;g12 37 -87 7;g10 31 -28 10;g10 28 1 16;g12 31 0 22;g10 26 -1 20;j3 5 0 3;a7 21 77 16;a11 29 62 23;a12 30 9 22;a12 30 -45 22;g12 29 -54 26;g11 18 1 34;g12 5 0 36;g10 -1 0 33;g10 -2 0 32;g11 -5 0 38;g12 -4 0 37;j2 0 0 0;a8 -2 88 32;a12 -2 52 38;a12 -3 -1 37;g10 -12 -43 29;g11 -19 -16 34;g10 -15 0 28;j9 -10 0 20;a1 -4 30 9;a10 -14 78 29;a12 -15 41 34;g12 -18 -17 34;j6 -12 -3 13;a5 -16 60 11;a10 -29 65 14;g12 -35 25 12;g12 -38 -4 10;a10 -31 -5 4;a11 -37 -51 -7;a10 -31 -85 -4;g12 -36 -98 9;j5 -9 2 2;a7 -26 77 7;a11 -35 61 12;a10 -30 10 11;a10 -31 -29 10;g12 -36 -79 6;g12 -39 4 -1;g10 -32 0 -5;g10 -32 0 -7;g10 -31 21 -12;j0 6 -21 2;a11 -40 108 -15;a12 -33 37 -18;a12 -26 -16 -25;g11 -16 -70 -34;g10 -10 -16 -31;g10 -9 6 -32;g12 -9 7 -35;g12 -13 8 -34;g11 -13 8 -34;j2 0 0 0;a10 -11 100 -35;a10 -8 44 -32;a12 -6 1 -36;a11 -5 -53 -37;g10 -7 -44 -33;g12 -6 -10 -36;g12 -2 7 -37;g10 2 6 -32;g11 5 7 -37;g10 3 6 -32;g11 2 6 -33;g11 7 7 -35;g12 12 8 -37;g11 10 7 -34;g10 12 2 -31;a10 16 -3 -29;g10 17 -35 -27;j7 8 -6 -14;a5 8 64 -20;a12 15 70 -34;a10 12 8 -7;g10 18 37 -22;g11 33 3 -16;j5 10 0 -1;a7 25 73 -4;a10 33 60 1;a10 23 17 21;a10 22 -22 23;a12 26 -75 27;g10 24 -58 21;j1 0 0 0;a11 35 100 9;g11 37 47 -2;g10 25 13 12;j2 0 0 0;a10 8 112 32;a12 -6 62 37;a10 3 11 32;a10 3 -29 32;a10 2 -68 32;g11 -3 -76 37;g10 -5 4 31;g12 -8 0 37;g10 -7 1 31;g11 -8 0 37;g12 -6 0 36;g10 -3 1 32;g10 0 3 32;g12 1 2 23",
},
{
_0x03CA ="Pond Pier",
_0x0939 ="MainGrass,6.17,-18.5,4.91,38.11,31.01,28.09,R,-3.1416,0;Part,-9.83,-3.74,-1.69,9.93,0.22,2.41,R,-3.1416,0;Part,-12.45,-3.74,-1.69,9.93,0.22,2.16,R,-0.0000,0;Part,-14.57,-3.74,-1.69,9.93,0.22,2.01,R,-0.0000,0;Part,-17.11,-3.74,-1.69,9.93,0.22,2.36,R,-3.1416,0;Wedge,-18.43,-3.74,-2.32,0.22,0.28,8.68,U,-1.5708,0;Wedge,-20.05,-3.74,-1.69,0.22,0.33,9.93,U,1.5708,0;Part,-21.07,-3.74,-1.69,9.93,0.22,1.71,R,-0.0000,0;Part,-22.92,-3.74,-1.69,9.93,0.22,1.81,R,-0.0000,0;Part,-25.33,-3.74,-1.69,9.93,0.22,2.41,R,-3.1416,0;Wedge,-26.7,-3.74,-1.69,0.22,0.23,9.93,U,1.5708,0;Part,-28.02,-3.74,-1.69,9.93,0.22,2.41,R,-0.0000,0;Part,-30.37,-3.74,-1.69,9.93,0.22,1.71,R,-0.0000,0;Part,-36.29,-3.74,-0.35,12.71,0.17,10.03,R,0.0000,0;Part,-36.29,-3.74,2.02,9.93,0.22,1.16,R,1.5708,0;top,-36.66,-1.02,9.97,4.95,0.25,4.95,R,1.7638,0;Part,-33.72,-8.79,18.86,21.83,0.22,1.61,L,-1.1694,-0.01;Part,-32.94,-3.83,36.43,18.13,0.22,1.61,L,-1.8579,-0.01;Meshes/rocks,-45.16,-10.13,40.09,9.54,13.98,5.56,R,1.9199,0;Meshes/rock,-56.13,-12.26,42.77,7.88,17.55,10.97,R,2.7053,0;Wedge,-65.83,-3.74,51.62,0.22,0.13,9.93,U,1.5708,0;Part,-67.99,-3.74,51.62,9.93,0.22,1.16,R,0.0000,0;Part,-69.48,-3.74,51.62,9.93,0.22,1.4,R,-3.1416,0;Part,-71.04,-3.74,51.62,9.93,0.22,1.4,R,-0.0000,0;Part,-73.06,-3.74,51.62,9.93,0.22,2.01,R,-3.1416,0;Part,-84.25,-3.74,42.95,9.93,0.22,2.01,R,1.5708,0;Part,-84.25,-3.74,40.92,9.93,0.22,1.4,R,-1.5708,0;Part,-84.25,-3.74,39.36,9.93,0.22,1.4,R,1.5708,0;Meshes/bighay,-84.57,-0.35,32.91,6.54,9.98,6.54,U,-1.3320,0;Meshes/bighay,-84.73,-1.36,18.88,4.54,9.98,4.54,U,-1.8326,0;Part,-84.25,-3.74,7.6,9.93,0.22,2.01,R,-1.5708,0;Part,-84.25,-3.74,-2.71,9.93,0.22,2.41,R,1.5708,0;Part,-84.25,-3.74,-5.33,9.93,0.22,2.16,R,-1.5708,0;Part,-84.25,-3.74,-7.45,9.93,0.22,2.01,R,-1.5708,0;MainGrass,-74.35,-7.75,-15.07,6.82,14.76,3.92,R,2.3562,0;MainGrass,-71.85,-6.35,-15.07,6.82,14.76,3.92,R,-3.1416,0;Part,-65.89,-3.74,-29.17,9.93,0.22,1.16,R,0.0000,0;Part,-64.06,-3.74,-29.17,9.93,0.22,1.71,R,0.0000,0;Meshes/srgyehjk,-63.38,4.55,-35.42,5.11,30.23,3.01,L,3.0397,0;RopeShaftRoundSmoothBase,-62.82,-4.25,-46.69,0.2,2.66,0.2,R,1.7062,0;RopeShaftRoundSmoothBase,-64.09,-5.12,-56.03,1.4,2.73,0.65,R,1.7064,0;Meshes/rocks,-76.64,-10.46,-65.01,9.54,13.98,5.56,R,1.9199,0;Meshes/rock,-85.79,-11.42,-60.25,7.88,17.55,10.97,R,3.1416,0;Part,-98.42,-3.74,-62.52,9.93,0.22,1.66,R,-0.0000,0;Part,-107.83,-3.74,-62.52,9.93,0.22,2.36,R,-3.1416,0;Part,-116.99,-3.74,-51.83,9.93,0.22,1.4,R,1.5708,0;Part,-116.99,-3.74,-50.27,9.93,0.22,1.4,R,-1.5708,0;Wedge,-116.99,-3.74,-48.07,0.22,0.33,9.93,U,-0.0000,0;Meshes/bighay,-116.42,-0.7,-39.77,6.54,9.98,6.54,U,0.7624,0;Meshes/bighay,-116.83,-1.36,-21.73,4.54,9.98,4.54,U,2.4435,0;MainGrass,-130,-6.47,-15.08,7.32,5.45,5.14,R,1.8326,0;Part,-136.17,-3.74,-1.68,9.93,0.22,2.36,R,-0.0000,0;Wedge,-137.56,-3.74,-1.68,0.22,0.28,9.93,U,1.5708,0;Part,-138.71,-3.74,-1.68,9.93,0.22,2.01,R,-3.1416,0;Part,-140.83,-3.74,-1.68,9.93,0.22,2.16,R,-3.1416,0;Part,-154.24,-2.9,-1.87,0.2,33.8,12.35,U,-0.0000,0",
_0x69E0 ="g0 0 0 0;g11 -35 0 -8;g10 -32 0 -6;g10 -31 0 -6;g10 -33 0 -5;g10 -32 -1 -5;g10 -31 -12 -5;g10 -34 0 -7;g12 -37 1 -6;g11 -36 0 -4;g10 -32 -1 -3;g11 -34 0 -4;g11 -36 1 0;g10 -32 -1 6;g10 -31 0 3;g12 -38 0 2;g10 -31 1 5;g11 -36 0 12;g12 -30 -1 22;g10 -25 1 20;g10 -23 -1 22;j7 -10 0 13;a5 -12 64 18;a10 -17 63 27;a10 -16 24 27;a10 -11 -16 30;g11 -2 -68 37;g10 5 -12 32;j7 5 0 15;a5 7 63 20;a10 10 61 31;a10 10 22 30;a12 16 -24 34;a10 13 -63 29;a10 11 -102 30;g10 8 -51 27;g12 9 13 29;j3 1 2 4;a8 5 88 30;a10 1 48 32;a12 1 6 37;a11 -3 -44 36;g11 -4 -71 32;g10 -6 -6 32;g10 -17 1 28;j9 -21 0 15;a2 -9 34 5;a10 -29 74 13;a10 -32 36 9;a10 -30 -5 8;a12 -35 -54 13;g10 -30 -79 11;g10 -31 6 9;g12 -36 0 6;g11 -39 -4 1;j7 -12 -6 0;a4 -12 53 0;a11 -35 72 3;a10 -33 25 5;a12 -37 -21 6;a11 -34 -72 11;g12 -36 -59 16;g11 -33 -11 15;j4 -6 1 2;a7 -24 77 11;a10 -28 57 15;a11 -31 16 22;a12 -29 -37 22;g12 -30 -91 23;g11 -34 -10 19;g10 -31 1 8;g10 -33 0 -1;g12 -32 13 -15;j0 3 -14 2;a10 -29 99 -23;a12 -28 44 -22;a10 -30 -3 -15;a11 -33 -55 -18;g10 -26 -89 -18;g10 -22 4 -25;g12 -12 1 -35;j8 2 -1 -21;a4 2 49 -16;a10 1 68 -32;a11 -1 30 -37;g12 0 -11 -37;g10 5 -12 -32;g12 6 -16 -31;j6 1 -6 -13;a4 0 49 -14;a11 -2 75 -37;a10 -1 22 -32;a12 2 -23 -37;a12 2 -78 -37;g11 0 -46 -38;j0 0 -18 5;a10 0 99 -37;a12 -3 44 -38;a10 -3 -4 -31;a12 -5 -54 -37;a11 -5 -108 -37;g11 -4 -62 -33;g11 -3 2 -38;j3 0 0 -5;a9 0 88 -32;a11 1 52 -37;a12 0 -1 -38;a12 2 -54 -37;g10 4 -89 -31;g11 6 4 -39;g12 10 0 -35;g12 19 1 -34;g10 19 16 -26;j0 -3 -17 4;a11 25 108 -34;a12 22 38 -32;a12 18 -17 -31;g10 18 -46 -27;g12 24 -1 -29;g10 24 11 -22;j6 13 1 -10;a5 15 62 -14;a10 22 62 -24;a10 19 22 -25;a10 20 -19 -27;a12 23 -68 -28;g12 23 -123 -29;g11 12 -30 -37;g12 1 1 -37;j8 0 0 -21;a2 0 33 -11;a10 1 74 -32;g10 13 36 -29;g10 12 7 -22;j1 0 0 0;a11 2 119 -15;a11 1 73 -36;a11 -3 20 -33;a11 -1 -25 -36;a11 6 -79 -37;a11 6 -111 -32;g11 0 -162 -36;j5 0 3 -11;a5 0 67 -22;a12 -2 66 -36;a10 -3 17 -32;a12 -6 -29 -37;a11 -4 -87 -38;g12 -4 -39 -37;j8 1 12 -20;a4 1 49 -16;a10 5 68 -32;a10 8 29 -32;a11 5 -17 -35;a10 -7 -59 -33;a12 -18 -69 -33;g12 -32 38 -19;j0 5 -17 1;a11 -39 107 1;a12 -36 41 12;a10 -30 -7 9;a10 -32 -46 4;g10 -33 -91 3;g12 -37 -19 8;g11 -35 1 13;j5 -11 -2 5;a6 -19 63 8;a11 -33 66 14;a10 -30 18 13;a10 -31 -24 12;a12 -34 -74 12;g10 -30 -41 11;g11 -35 -5 10;j4 -6 2 2;a6 -26 77 8;a12 -36 62 10;a10 -30 10 9;a12 -35 -35 11;a10 -31 -76 10;j11 -31 -46 9;g1 -5 17 2;a10 -33 85 5;a11 -36 44 -1;a12 -37 -6 -5;a11 -37 -60 -5;g12 -37 -83 -5;j5 -11 3 -2;a7 -25 77 3;a10 -20 57 25;a11 -15 16 34;a10 -13 -29 29;a10 -15 -68 28;g11 -16 -54 28;g11 -18 2 33;g10 -8 0 30;j4 -1 0 6;a8 -3 88 32;a10 -3 48 31;a10 -6 9 32;g11 -5 -17 34;g11 4 -15 30;g11 6 3 37;g10 0 -3 33;j7 -1 -5 15;a5 -4 64 21;a10 -5 63 31;a12 -1 23 37;a11 2 -29 38;a12 2 -83 37;g10 0 -55 28;g11 -3 -10 35;g10 -6 4 31;g12 -9 -3 36;g10 -12 -6 29;g10 -14 -7 28;j10 -19 4 14;g2 -9 34 3;a10 -33 76 3;a11 -36 35 7;a11 -31 -10 7;a10 -31 -50 9;a11 -35 -108 12;g10 -31 -55 8;g10 -28 2 15;j4 -5 -2 5;a8 -20 85 22;a11 -22 54 30;a12 -19 1 32;a10 -15 -42 29;a12 -18 -96 33;g12 -23 3 29;g10 -24 1 23;g10 -28 -1 15;g10 -31 0 5;j1 0 0 0;a9 -34 91 2;a11 -36 49 1;a10 -31 3 3;a10 -32 -37 4;g10 -32 -76 4;g12 -37 -12 5;g10 -33 1 5;g12 -27 0 4",
},
{
_0x03CA ="Break the Ice", _0x31DD = 1, _0xB608 = 18,
_0x0939 ="SecondaryGrass,-10.7,-2.96,0.65,20.75,0,15.99,R,2.2864,0;Part,3.6,-3.52,15.13,38.03,1.03,62.03,R,2.2864,0;ResetTp,-52.2,-7.01,-59.76,179.51,0.01,179.36,R,3.1416,0;SecondaryGrass,-70.43,-2.99,-105.69,22.14,0.03,22.95,R,-0.2443,0;Part,-55.37,-3.52,-89.78,33.01,1.01,18.01,R,0.7156,0;Part,4.98,-3.52,-98.81,23.29,1.02,48.02,R,-2.1468,0",
_0x69E0 ="g0 0 0 0;g12 -57 1 -27;g12 -44 0 -25;g11 -39 0 -25;g10 -35 0 -19;g10 -37 0 -19;g12 -43 0 -19;g11 -41 -1 -24;j4 -6 0 -4;a8 -30 89 -26;a12 -34 54 -32;a12 -34 0 -33;a11 -34 -53 -31;a12 -37 -106 -29;g10 -33 -21 -25;g10 -33 0 -23;j2 0 0 0;a9 -38 99 -26;a11 -34 43 -22;a10 -32 4 -23;a10 -32 -35 -24;a11 -38 -91 -29;g12 -38 -20 -29;g11 -33 0 -23;g11 -41 0 -17;g10 -38 0 -12;g10 -40 0 -16;g12 -38 0 -25;j4 -11 0 -7;a8 -27 75 -20;a10 -31 54 -25;a11 -37 14 -32;a12 -41 -41 -21;g11 -43 -102 -9;j2 0 0 0;a8 -36 70 -8;a9 -36 43 -7;a8 -36 14 -8;a9 -36 -14 -7;a8 -36 -43 -8;g22 -36 -70 -7;g10 -36 0 -20;g11 -39 0 -29;g12 -38 0 -30;g12 -37 0 -26;g10 -34 0 -22;g10 -35 0 -25;g11 -36 0 -27;g10 -32 0 -23;g12 -45 0 -14;j11 -39 0 -8;a1 -6 17 -1;a11 -46 92 -9;a10 -39 37 -8;a10 -25 -3 -6;a12 -6 -53 -5;g10 -30 -90 -11;g12 -42 0 -19;j7 -23 0 -12;a4 -18 48 -10;a10 -30 68 -27;a10 -25 28 -31;a12 -33 -17 -32;a10 -32 -56 -23;g12 -31 -71 -39;j5 -4 2 -18;a6 3 63 -25;a10 25 63 -30;a12 32 24 -33;a12 23 -32 -43;a11 11 -82 -24;g10 -4 -38 -22;j1 0 -1 0;a11 -12 102 -46;a12 -9 44 -44;a11 -11 -7 -46;a12 -8 -60 -46;g10 -2 -78 -40;g12 4 0 -46;g10 9 0 -39;g11 25 0 -39;g12 31 0 -37;g10 26 0 -31;j6 14 0 -14;a6 20 63 -18;a10 32 63 -24;a11 35 23 -31;a10 31 -22 -25;a12 39 -76 -25;g12 43 -51 -21;g11 44 0 -16;j9 32 0 -10;a1 8 21 -3;a12 46 88 -8;a12 45 35 1;a10 39 -11 8;a11 46 -62 9;g10 37 -35 13;g12 40 2 24;g10 32 0 24;g12 39 0 28;g11 40 0 24;g10 34 0 21;g12 39 -2 25;g10 33 1 24;g12 33 0 35;g10 25 0 31;g10 29 0 30;g11 35 0 31;g12 42 0 18;g10 40 0 2;g12 49 0 -2;g11 46 0 0;g10 40 0 1;j8 27 0 2;a2 13 34 2;a12 46 84 10;a12 46 31 5;a10 40 -16 -3;a10 39 -55 -6;g11 47 -115 -2;g12 45 0 -4;g12 45 0 -9;j10 39 0 -10;a1 6 17 -2;a12 47 92 -6;a10 39 37 3;a12 47 -7 7;a10 39 -49 4;g11 32 -41 16;g10 20 -12 19;j6 14 0 11;a4 3 76 9;a10 1 57 -1;a10 14 16 -19;a10 14 -22 -37;g10 12 -50 -39;g12 8 -19 -28",
},
{
_0x03CA ="Laser Laps", _0x31DD = 1, _0xB608 = 20,
_0x0939 ="Part,-33.4,10.1,-6.5,37,35.2,1,U,-1.5708,0;Part,-33.5,10.1,6.5,37,35,1,U,-1.5708,0;Part,-65.5,10.1,-18.5,37,21.1,1,U,0.0000,0;Part,-52.5,10.1,-18.5,37,21,1,U,0.0000,0;Part,-46.4,10.1,-43.5,37,9.2,1,U,-1.5708,0;Part,-46.5,10.1,-30.5,37,9,1,U,-1.5708,0;Part,-40.5,10.1,-48.5,37,7.1,1,U,0.0000,0;Part,-27.5,10.1,-48.5,37,7,1,U,0.0000,0;Part,-21.5,10.1,-53.5,37,9,1,U,-1.5708,0;Part,-21.4,10.1,-66.5,37,9.2,1,U,-1.5708,0;Part,51.5,10.1,-42.5,37,7.1,1,U,-1.5708,0;Part,56.4,10.1,1,37,58,1,U,3.1416,0;Part,69.4,10.1,1.1,37,58.2,1,U,3.1416,0;Part,46.4,10.1,49.6,37,7.1,1,U,3.1416,0;Part,33.4,10.1,49.5,37,7,1,U,3.1416,0;Part,2.9,10.1,54.5,37,58,1,U,1.5708,0;Part,2.8,10.1,67.5,37,58.2,1,U,1.5708,0;Part,-54.8,10.1,-3.9,37,9.8,1,U,2.3562,0;Part,-55.1,10.1,-32.7,37,9.8,1,U,-2.3562,0;Part,-37.8,10.1,-41,37,9.8,1,U,-2.3562,0;Part,-30.1,10.1,-55.8,37,9.8,1,U,-2.3562,0;Part,35.8,10.1,-56,37,9.8,1,U,2.3562,0;Part,44.2,10.1,-40.1,37,9.8,1,U,2.3562,0;Part,43.8,10.1,41.9,37,9.8,1,U,0.7854,0;Part,36,10.1,56.8,37,9.8,1,U,0.7854,0;Part,27.6,10.1,-53.5,37,8.9,1,U,-1.5708,0;Part,2.9,10.1,-53.5,37,7.7,1,U,-1.5708,0;Part,2.9,10.1,-66.4,37,7.7,1,U,-1.5708,0;Part,27.6,10.1,-66.4,37,8.9,1,U,-1.5708,0;Part,33.6,10.1,-48.3,37,8.9,1,U,3.1416,0;Part,46.5,10.1,-48.3,37,8.9,1,U,3.1416,0;Part,51.3,10.1,44.3,37,7.2,1,U,-1.5708,0;Part,51.3,10.1,31.4,37,7.1,1,U,-1.5708,0;Part,62.9,-9,1,12,58,12,U,3.1416,0;Part,2.9,-9,61,12,58,12,U,1.5708,0;Part,-26,-9,0,12,50,12,U,-1.5708,0;Part,56.4,-2.5,1,1,58,1,U,3.1416,0;Part,2.9,-2.5,54.5,1,58,1,U,1.5708,0",
_0x69E0 ="g0 0 0 0;g10 -40 0 1;g10 -40 0 1;g10 -40 0 0;g10 -40 0 1;g10 -40 0 1;g10 -40 0 1;g10 -40 0 0;g10 -40 0 1;g10 -40 0 1;g10 -40 0 1;g10 -40 0 0;g10 -40 0 1;g10 -40 0 1;g10 -40 0 1;g10 -40 0 1;g10 -40 0 0;g10 -40 0 1;g10 -40 0 1;g10 -40 0 1;g10 -40 0 0;g10 -40 0 1;g10 -40 0 1;g10 -40 0 1;g10 -40 0 0;g10 -40 0 1;g10 -40 0 1;g9 -30 0 16;g8 -30 0 16;g8 -30 0 14;g9 -30 0 14;g10 -38 0 -12;g10 -38 0 -12;g9 -12 0 -38;g10 -12 0 -38;g9 14 0 -30;g8 14 0 -30;g9 16 0 -30;g8 16 0 -30;g10 0 0 -38;g9 0 0 -39;g10 0 0 -38;g9 0 0 -38;g10 0 0 -39;g10 0 0 -38;g9 0 0 -38;g10 0 0 -39;g9 0 0 -38;g10 0 0 -38;g9 0 0 -39;g10 0 0 -38;g9 -16 0 -30;g8 -16 0 -30;g8 -14 0 -30;g9 -14 0 -30;g10 12 0 -38;g9 12 0 -38;g10 38 0 -12;g10 38 0 -12;g9 30 0 14;g8 30 0 14;g8 30 0 16;g9 30 0 16;g9 37 0 7;g10 36 0 6;g9 37 0 7;g9 37 0 7;g10 36 0 6;g9 37 0 7;g8 30 0 16;g9 30 0 16;g8 30 0 14;g8 30 0 14;g10 38 0 -12;g10 38 0 -12;g10 12 0 -38;g10 12 0 -38;g9 -14 0 -30;g8 -14 0 -30;g8 -16 0 -30;g9 -16 0 -30;g9 -8 0 -36;g9 -8 0 -36;g9 -8 0 -36;g10 -8 0 -36;g9 -8 0 -36;g8 -16 0 -30;g9 -16 0 -30;g8 -14 0 -30;g8 -14 0 -30;g10 12 0 -38;g10 12 0 -38;g10 38 0 -12;g10 38 0 -12;g9 30 0 14;g8 30 0 14;g8 30 0 16;g9 30 0 16;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 39 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g10 40 0 0;g8 30 0 -16;g9 30 0 -16;g8 30 0 -14;g8 30 0 -14;g10 38 0 12;g10 38 0 12;g10 12 0 38;g10 12 0 38;g8 -14 0 30;g9 -14 0 30;g8 -16 0 30;g9 -16 0 30;g10 -8 0 40;g10 -8 0 40;g10 -8 0 40;g10 -8 0 40;g11 -8 0 40;g8 -16 0 30;g9 -16 0 30;g8 -14 0 30;g8 -14 0 30;g10 12 0 38;g10 12 0 38;g10 38 0 12;g10 38 0 12;g8 30 0 -14;g9 30 0 -14;g8 30 0 -16;g9 30 0 -16;g10 42 0 -3;g10 41 0 -4;g11 42 0 -3;g10 41 0 -3;g11 42 0 -4;g10 41 0 -3;g12 35 0 35;g13 35 0 35;g10 0 0 39;g9 0 0 40;g10 0 0 39;g10 0 0 40;g10 0 0 39;g10 0 0 39;g10 0 0 40;g10 0 0 39;g9 0 0 40;g10 0 0 39;g10 0 0 40;g10 0 0 39;g10 0 0 39;g10 0 0 40;g10 0 0 39;g9 0 0 40;g10 0 0 39;g10 0 0 39;g10 0 0 40;g10 0 0 39;g10 0 0 40;g9 0 0 39;g10 0 0 39;g10 0 0 40;g10 0 0 39;g10 0 0 40;g10 0 0 39;g10 0 0 40;g9 0 0 39;g10 0 0 39;g10 0 0 40;g10 0 0 39;g10 0 0 40;g10 0 0 39;g12 -35 0 35;g12 -35 0 35;g11 -42 0 -3;g10 -41 0 -4;g11 -42 0 -3;g10 -42 0 -3;g11 -41 0 -4;g10 -42 0 -3;g9 -30 0 -16;g8 -30 0 -16;g8 -30 0 -14;g9 -30 0 -14;g10 -38 0 12;g10 -38 0 12;g10 -12 0 38;g10 -12 0 38;g8 14 0 30;g8 14 0 30;g9 16 0 30;g8 16 0 30;g9 8 0 36;g10 8 0 36;g9 8 0 36;g9 8 0 36;g9 8 0 36;g9 16 0 30;g8 16 0 30;g8 14 0 30;g9 14 0 30;g10 -12 0 38;g10 -12 0 38;g10 -38 0 12;g10 -38 0 12;g8 -30 0 -14;g8 -30 0 -14;g9 -30 0 -16;g8 -30 0 -16;g10 -39 0 -1;g10 -40 0 0;g10 -39 0 -1;g10 -40 0 0;g9 -39 0 -1;g10 -39 0 -1;g10 -40 0 0;g10 -39 0 -1;g10 -40 0 0;g10 -39 0 -1;g10 -40 0 0;g9 -39 0 -1;g10 -39 0 -1;g10 -40 0 0;g10 -39 0 -1;g10 -40 0 0;g10 -39 0 -1;g10 -39 0 -1;g9 -40 0 0;g10 -39 0 -1;g10 -40 0 0;g10 -39 0 -1;g10 -39 0 -1;g10 -40 0 0;g10 -39 0 -1;g9 -40 0 0;g10 -39 0 -1;g10 -40 0 0;g10 -39 0 -1;g10 -39 0 -1;g10 -40 0 0;g10 -39 0 -1;g9 -40 0 0;g10 -39 0 -1",
},
}
local _0xE5B1 = 16local _0x5112, _0x9915 = 16, 20
local _0x1C5D = _0x5112
local _0x4AA1 = math.sqrt(2 * 196.2 * 7.2)
local _0xAA75 = 0.55
local _0x9A1E = 1.5
local _0x94FA = 0.12
local _0x3CAF = 12
local _0x1C86 = 1.2
local _0x4F7A = 0.3local _0xF28A = 0.3
local _0xDA71 = 0.12
local _0x641A, _0x0A8E = 0.7, 1.35
local _0xFAD3, _0x3D13 = 0.6, 0.4
local _0x5971, _0x00E8 = 0.12, 0local _0x02E8 = _0xE5B1 * 1.15
local _0x70DA = 0.03
local _0x4E08 = 0.5
local _0x8A3C = 9
local _0x497F = 7
local _0xB543 = 2.5
local _0xB29D = 8local _0xF1EC = 3
local _0xB492 = 4
local _0x06FB = 20
local _0xBD06 = 2.5
local _0xAB87 = 6
local _0x8FE4 = 0.8local _0x84BE = 6local _0xFFFC = 0
local _0x9CB1 = 8
local _0x2B2D = 0local _0x2965 = 1
local _0xB33C = 1local _0x4E4C, _0x67CD = 0.88, 11local _0xB51B = 1.2
local _0x62AF = 30
local _0x9825 = math.huge
local _0x2138 = _0xE5B1 * 1.1local _0x5299, _0x6891 = 0.06, 0.4
local _0x000A = 0.125
local _0x8F0D = 0.12local _0x0506 = 0.03
local _0x1787 = 0.15
local _0x017D, _0xCA89 = 0.12, 1
local _0xC4E2 = 3
local _0x49A5 = 6
local _0x8260 = 0.4
local _0x7ED9 = 0.6
local _0x92F4 = 5
type Point = { _0x5184: string, _0xB246: _0x3033, _0x87F1: Vector3 }
type Anchor = { _0x59CC: string, _0x87F1: Vector3, _0x6A33: Vector3, _0x18B4: string, _0xAE91: _0x3033, slope: _0x3033 }type Source = { _0x03CA: string, _0x0939: string, _0x69E0: string, _0xB6D5: _0x3033?, _0xB608: _0x3033?, _0x856D: boolean?, _0x31DD: _0x3033? }
type Recording = { _0x03CA: string, _0x20AC: { Point }, _0x0939: { Anchor }, _0xB6D5: _0x3033, _0xB608: _0x3033, _0x856D: boolean }
type Fit = { _0x9CCE: Recording, _0xAE91: _0x3033, _0x3E8D: Vector3, _0xC9ED: _0x3033 }
local _0x72E6: { [any]: Recording } = {}local _0x66B9: { Source } = {}local function _0x31FE(_0x20AC: { Point }): { Point }
local _0x43B8: { Point } = {}
local _0x7D29 = false
for _0x05B2, _0x4CB4 in _0x20AC do
local _0x1972 = _0x20AC[_0x05B2 - 1]
if _0x4CB4.kind =="j"then
_0x7D29 = true
elseif _0x4CB4.kind ~="a"then
_0x7D29 = false
elseif _0x1972 and _0x1972.kind ~="c"and not _0x7D29 then
local _0x0B77 = (_0x4CB4.position.Y - _0x1972.position.Y) / math.max(_0x4CB4.time - _0x1972.time, 0.01)
if _0x0B77 > 25 thenlocal _0x05AD = #_0x43B8
while _0x05AD > 1 and _0x43B8[_0x05AD].kind =="a"and _0x43B8[_0x05AD].position.Y - _0x43B8[_0x05AD - 1].position.Y > 0.3 do
_0x05AD -= 1
end
table.insert(_0x43B8, _0x05AD + 1, { _0x5184 ="j", _0xB246 = _0x43B8[_0x05AD].time + 0.01, _0x87F1 = _0x43B8[_0x05AD].position })
_0x7D29 = true
end
end
table.insert(_0x43B8, _0x4CB4)
end
return _0x43B8
endlocal function _0x901A(_0x20AC: { Point }): { Point }
local _0xAF7F: { Point } = {}
local _0x05B2, _0x084D = 1, 0
while _0x05B2 <= #_0x20AC do
local _0x4CB4 = _0x20AC[_0x05B2]
table.insert(_0xAF7F, { _0x5184 = _0x4CB4.kind, _0xB246 = _0x4CB4.time - _0x084D, _0x87F1 = _0x4CB4.position })
local _0xEDB2 = _0x05B2 + 1
if _0x4CB4.kind =="g"then
for _0x81BD = #_0x20AC, _0x05B2 + 2, -1 do
local _0xF2E5 = _0x20AC[_0x81BD]
local _0x3E8D = _0xF2E5.position - _0x4CB4.position
local _0x9516 = math.sqrt(_0x3E8D.X * _0x3E8D.X + _0x3E8D.Z * _0x3E8D.Z)
if _0xF2E5.kind =="g"and _0xF2E5.time - _0x4CB4.time > 0.7 and _0xF2E5.time - _0x4CB4.time < 8 and _0x9516 < 1.9 and math.abs(_0x3E8D.Y) < 0.4 then
local _0xF3FC = false
for _0x17AF = _0x05B2 + 1, _0x81BD - 1 do
_0xF3FC = _0xF3FC or _0x20AC[_0x17AF].kind ~="g"end
if _0xF3FC then
_0x084D += _0xF2E5.time - _0x4CB4.time - math.max(_0x9516 / 16, 0.03)
_0xEDB2 = _0x81BD
end
break
end
end
end
_0x05B2 = _0xEDB2
end
return _0xAF7F
end
local function _0xF78B(_0x30A5: any): Recording
if _0x72E6[_0x30A5] then
return _0x72E6[_0x30A5]
end
local _0x9CCE = {
_0x03CA = _0x30A5.title, _0x20AC = {}, _0x0939 = {},
_0xB6D5 = _0x30A5.jump or _0x4AA1, _0xB608 = _0x30A5.speed or _0xE5B1, _0x856D = _0x30A5.is_own == true,
}
local _0xB246, _0x2A0C, _0xDD81, _0xB52E = 0, 0, 0, 0
for _0x5184, dt, dx, dy, dz in _0x30A5.path:gmatch("(%a)(%-?%d+) (%-?%d+) (%-?%d+) (%-?%d+)") do
_0xB246, _0x2A0C, _0xDD81, _0xB52E = _0xB246 + tonumber(dt), _0x2A0C + tonumber(dx), _0xDD81 + tonumber(dy), _0xB52E + tonumber(dz)
table.insert(_0x9CCE.points, { _0x5184 = _0x5184, _0xB246 = _0xB246 / 100, _0x87F1 = Vector3.new(_0x2A0C / 20, _0xDD81 / 20, _0xB52E / 20) })
end
if _0x9CCE.is_own then
_0x9CCE.points = _0x31FE(_0x901A(_0x9CCE.points))
end
for _0x5CD3, _0x21CB in _0x30A5.anchors:split(";") do
local _0x318D = _0x21CB:split(",")
local function _0xC95A(_0x2B06: _0x3033): Vector3
return Vector3.new(tonumber(_0x318D[_0x2B06]) :: _0x3033, tonumber(_0x318D[_0x2B06 + 1]) :: _0x3033, tonumber(_0x318D[_0x2B06 + 2]) :: _0x3033)
end
table.insert(_0x9CCE.anchors, {
_0x59CC = _0x318D[1], _0x87F1 = _0xC95A(2), _0x6A33 = _0xC95A(5), _0x18B4 = _0x318D[8],
_0xAE91 = tonumber(_0x318D[9]) :: _0x3033, slope = tonumber(_0x318D[10]) :: _0x3033,
})
end
_0x72E6[_0x30A5] = _0x9CCE
return _0x9CCE
end
local function _0x7A32(_0xC95A: Vector3, _0xAE91: _0x3033): Vector3
local _0xD405, _0x5BF5 = math.sin(_0xAE91), math.cos(_0xAE91)
return Vector3.new(_0xC95A.X * _0x5BF5 + _0xC95A.Z * _0xD405, _0xC95A.Y, _0xC95A.Z * _0x5BF5 - _0xC95A.X * _0xD405)
endlocal _0xC72D = 0
local function _0x82D0()
if os.clock() - _0xC72D > 0.004 then
task.wait()
_0xC72D = os.clock()
end
end
local function _0xD90F(_0x1ED2: Instance): { [string]: { BasePart } }
local _0x05B2: { [string]: { BasePart } } = {}
for _0x5CD3, _0x628C in _0x1ED2:GetDescendants() do
if _0x628C:IsA("BasePart") then
_0x05B2[_0x628C.Name] = _0x05B2[_0x628C.Name] or {}
table.insert(_0x05B2[_0x628C.Name], _0x628C)
end
end
return _0x05B2
end
local function _0xCFA7(_0x4EE4: Vector3, _0x0D63: Vector3): boolean
return math.abs(_0x4EE4.X - _0x0D63.X) < _0x94FA and math.abs(_0x4EE4.Y - _0x0D63.Y) < _0x94FA and math.abs(_0x4EE4.Z - _0x0D63.Z) < _0x94FA
endlocal function _0x2DEA(_0x9CCE: Recording, _0x05B2: { [string]: { BasePart } }, _0x5F2C: Vector3): Fit?
local _0x5605: { [Anchor]: { BasePart } } = {}
local _0xC14E = 0
for _0x5CD3, anchor in _0x9CCE.anchors do
local _0x9923 = {}
for _0x5CD3, _0x628C in _0x05B2[anchor.name] or {} do
if _0xCFA7(_0x628C.Size, anchor.size) then
table.insert(_0x9923, _0x628C)
end
end
_0x5605[anchor] = _0x9923
_0xC14E += if #_0x9923 > 0 then 1 else 0
end
if _0xC14E < #_0x9CCE.anchors * _0xAA75 then
return nil
end
local _0x5FCC: Fit?, _0xD127 = nil, -math.huge
for _0x5CD3, anchor in _0x9CCE.anchors do
if #_0x5605[anchor] > _0x3CAF then
continue
end
_0x82D0()
for _0x5CD3, _0x628C in _0x5605[anchor] do
local _0x18B4 = if anchor.side =="R"then _0x628C.CFrame.RightVector elseif anchor.side =="U"then _0x628C.CFrame.UpVector else _0x628C.CFrame.LookVector
if math.abs(_0x18B4.Y - anchor.slope) > 0.05 then
continue
end
local _0xAE91 = math.atan2(_0x18B4.X, _0x18B4.Z) - anchor.angle
local _0x3E8D = _0x628C.Position - _0x7A32(anchor.position, _0xAE91)
local _0x8F3B, _0xEF3F = 0, Vector3.zero
local _0xEF75: { { _0x05AD: Vector3, _0x48DE: Vector3 } } = {}
for _0x5CD3, _0xF2E5 in _0x9CCE.anchors do
local _0x46B2 = _0x7A32(_0xF2E5.position, _0xAE91) + _0x3E8D
for _0x5CD3, _0xD32D in _0x5605[_0xF2E5] do
local _0xE29F = _0xD32D.Position - _0x46B2
if _0xE29F.Magnitude < _0x9A1E then
_0x8F3B += 1
_0xEF3F += _0xE29F
table.insert(_0xEF75, { _0x05AD = _0xF2E5.position, _0x48DE = _0xD32D.Position })
break
end
end
end
local _0xC9ED = _0x8F3B / #_0x9CCE.anchors
if _0xC9ED >= _0xAA75 then_0x3E8D += _0xEF3F / _0x8F3B
local _0x05AD, _0x48DE = Vector3.zero, Vector3.zero
for _0x5CD3, _0x6BA3 in _0xEF75 do
_0x05AD += _0x6BA3.from / _0x8F3B
_0x48DE += _0x6BA3.to / _0x8F3B
end
local _0x7FB0, _0x3426 = 0, 0
for _0x5CD3, _0x6BA3 in _0xEF75 do
local _0x4EE4, _0x0D63 = _0x6BA3.from - _0x05AD, _0x6BA3.to - _0x48DE
_0x7FB0 += _0x4EE4.X * _0x0D63.X + _0x4EE4.Z * _0x0D63.Z
_0x3426 += _0x4EE4.Z * _0x0D63.X - _0x4EE4.X * _0x0D63.Z
end
if _0x7FB0 * _0x7FB0 + _0x3426 * _0x3426 > 100 then
_0xAE91 = math.atan2(_0x3426, _0x7FB0)
_0x3E8D = _0x48DE - _0x7A32(_0x05AD, _0xAE91)
end
local _0x4A85 = math.floor(_0xC9ED * 10 + 0.5) * 1000 - (_0x3E8D - _0x5F2C).Magnitude
if _0x4A85 > _0xD127 then
_0x5FCC, _0xD127 = { _0x9CCE = _0x9CCE, _0xAE91 = _0xAE91, _0x3E8D = _0x3E8D, _0xC9ED = _0xC9ED }, _0x4A85
end
end
end
end
return _0x5FCC
end
local function _0xFE55(): { Instance }
local _0x1ED2 = _0xA93B()
if _0x1ED2 then
return { _0x1ED2 }
endlocal _0xA58A = {}
local _0x9FA9 = _0x9B43:FindFirstChild("Maps")
for _0x5CD3, _0x988A in if _0x9FA9 then _0x9FA9:GetChildren() else {} do
for _0x5CD3, _0xB912 in _0x988A:GetChildren() do
table.insert(_0xA58A, _0xB912)
end
end
return _0xA58A
endlocal function _0xB6DD(): { Instance }
local _0xA58A = _0xFE55()
local _0x5CD3, _0x8DC9 = _0xA834()
if #_0xA58A <= 1 or not _0x8DC9 then
return _0xA58A
end
local _0x421A: { [Instance]: boolean } = {}
for _0x5CD3, _0x1ED2 in _0xA58A do
_0x421A[_0x1ED2] = true
end
local _0x5F2C: { [Instance]: boolean } = {}
pcall(function()
for _0x5CD3, _0x628C in _0x9B43:GetPartBoundsInRadius(_0x8DC9.Position, 45) do
local _0x17F5: Instance? = _0x628C
while _0x17F5 and not _0x421A[_0x17F5] do
_0x17F5 = _0x17F5.Parent
end
if _0x17F5 then
_0x5F2C[_0x17F5] = true
end
end
end)
local _0xC14E = {}
for _0x1ED2 in _0x5F2C do
table.insert(_0xC14E, _0x1ED2)
end
return if #_0xC14E > 0 or _0x78D5.only_near then _0xC14E else _0xA58A
end
local _0xE08B: Instance?, last_name, last_fits = nil,"", {} :: { Fit }
local _0xED04 = 0local _0xCAFB: Vector3? = nillocal _0x7BF0: Instance? = nil
function _0x78D5.forget_fits()
last_fits = {}
endlocal _0x25D0: thread? = nil
local _0xF9BB = 0
local _0x1702 = 8
local function _0xC7AF(is_fresh: boolean?): { Fit }
local _0x5CD3, _0x8DC9 = _0xA834()
if not _0x8DC9 then
return {}
end
local _0x6AE5, _0x8689 = _0xA93B()local _0x85C7 = if _0x6AE5 then #_0x6AE5:GetDescendants() else 0
local function _0x0755(): booleanreturn _0x6AE5 ~= nil and _0x6AE5 == _0xE08B and _0x8689 == last_name and #last_fits > 0
and (if is_fresh then math.abs(_0x85C7 - _0xED04) <= _0xED04 * 0.01 else _0x85C7 >= _0xED04 * 0.75)
and (not _0x7BF0 or _0x7BF0:IsDescendantOf(_0x6AE5)) and (not _0xCAFB or (_0xCAFB - _0x8DC9.Position).Magnitude < 12)
end
if _0x0755() then
return last_fits
end
while _0x25D0 and _0x25D0 ~= coroutine.running() and os.clock() - _0xF9BB < _0x1702 do
task.wait()
end
if _0x0755() then
return last_fits
end
_0xCAFB = nilif _0x6AE5 and _0x01C7(_0x8689, {"grandma","grandmas","footstep","footsteps"}) then
return {}
end
local _0x161A = table.clone(_0x104E) :: { any }
table.move(_0x66B9, 1, #_0x66B9, #_0x161A + 1, _0x161A)local _0x5140: { _0x3033 } = {}
local _0x1A88 = _0x8689:lower():gsub("[^%a]","")
local function _0xBC4B(_0x30A5: any): boolean
local _0x03CA = _0x30A5.title:lower():gsub("[^%a]","")
return #_0x03CA > 3 and #_0x1A88 > 3 and (_0x03CA:find(_0x1A88, 1, true) ~= nil or _0x1A88:find(_0x03CA, 1, true) ~= nil)
end
for _0x3033, _0x30A5 in _0x161A do
if _0xBC4B(_0x30A5) then
table.insert(_0x5140, _0x3033)
end
end
local _0x622A = #_0x5140
for _0x3033, _0x30A5 in _0x161A do
if not _0xBC4B(_0x30A5) then
table.insert(_0x5140, _0x3033)
end
end
local _0xC14E: { { _0x894B: Fit, _0x4A85: _0x3033 } } = {}
local _0x7170: { [Instance]: _0x3033 } = {}
local _0x1C29: { [Instance]: { { _0x894B: Fit, _0x4A85: _0x3033 } } } = {}
_0xC72D = os.clock()
for _0x5CD3, _0x1ED2 in _0xB6DD() do
local _0x05B2 = _0xD90F(_0x1ED2)
for _0x0EB9, _0x3033 in _0x5140 do
local _0x30A5 = _0x161A[_0x3033]
_0x82D0()
local _0x5FCC = _0x1C29[_0x1ED2] and _0x1C29[_0x1ED2][1]
if _0x0EB9 == _0x622A + 1 and _0x5FCC and _0x1ED2 == _0x6AE5 and _0xE08B ~= _0x6AE5 thenfor _0x5CD3, _0xEC84 in _0x1C29[_0x1ED2] do
_0x5FCC = if _0xEC84.score > _0x5FCC.score then _0xEC84 else _0x5FCC
end
_0xE08B, last_name, last_fits, _0xED04 = _0x6AE5, _0x8689, { _0x5FCC.fit }, _0x85C7
_0x7BF0 = _0x6AE5:FindFirstChildWhichIsA("BasePart", true)
end
local _0x894B = _0x2DEA(_0xF78B(_0x30A5), _0x05B2, _0x8DC9.Position)
local _0x9516 = if _0x894B then (_0x894B.offset - _0x8DC9.Position).Magnitude else 0if _0x894B and (_0x6AE5 or _0x9516 < 150) thenlocal _0x31DD = if _0x30A5.is_own then 10 + _0x3033 else _0x30A5.rank or 0
_0x1C29[_0x1ED2] = _0x1C29[_0x1ED2] or {}
table.insert(_0x1C29[_0x1ED2], { _0x894B = _0x894B, _0x4A85 = _0x31DD * 2 + _0x894B.share })
_0x7170[_0x1ED2] = math.max(_0x7170[_0x1ED2] or -math.huge, -_0x9516)
end
end
end
local _0xD127 = -math.huge
for _0x1ED2, _0x4A85 in _0x7170 do
if _0x4A85 > _0xD127 then
_0xC14E, _0xD127 = _0x1C29[_0x1ED2], _0x4A85
end
endlocal _0xD9D4 = false
for _0x5CD3, _0xEC84 in _0xC14E do
_0xD9D4 = _0xD9D4 or (not _0xEC84.fit.recording.is_own and _0xEC84.score >= 2)
end
if _0xD9D4 and not _0x78D5.own_first then
for _0x5CD3, _0xEC84 in _0xC14E do
if _0xEC84.fit.recording.is_own then
_0xEC84.score = 1 + _0xEC84.score / 100
end
end
end
table.sort(_0xC14E, function(_0x4EE4, _0x0D63)
return _0x4EE4.score > _0x0D63.score
end)
local _0x259C = {}
for _0x5CD3, _0xEC84 in _0xC14E do
table.insert(_0x259C, _0xEC84.fit)
end
_0xE08B, last_name, last_fits, _0xED04 = _0x6AE5, _0x8689, _0x259C, _0x85C7
_0x7BF0 = if _0x6AE5 then _0x6AE5:FindFirstChildWhichIsA("BasePart", true) else nil
return _0x259C
endlocal _0xA4D7, _0xAD52, _0x8587 = 0, -1, nil :: Instance?
function _0x78D5.get_ready()
if os.clock() - _0xA4D7 < 1.5 then
return
end
_0xA4D7 = os.clock()
if _0x25D0 and os.clock() - _0xF9BB < _0x1702 then
return
end
local _0x1ED2 = _0xA93B()
local _0x85C7 = if _0x1ED2 then #_0x1ED2:GetDescendants() else 0
local _0x5CD3, _0x9E8D = _0xA834()
local _0xEC46 = _0x9E8D ~= nil and _0xCAFB ~= nil and (_0xCAFB - _0x9E8D.Position).Magnitude > 10
if _0x1ED2 == _0x8587 and math.abs(_0x85C7 - _0xAD52) <= _0xAD52 * 0.01 and not _0xEC46 then
return
end
_0x8587, _0xAD52 = _0x1ED2, _0x85C7
_0xF9BB = os.clock()
task.spawn(function()
local _0x2F47 = coroutine.running()
_0x25D0 = _0x2F47
local _0xC14E, _0x259C = pcall(_0xC7AF, true)
local _0x5CD3, _0x8DC9 = _0xA834()
if _0xC14E and #_0x259C > 0 and _0x8DC9 then
_0xCAFB = _0x8DC9.Position
end
if _0x25D0 == _0x2F47 then
_0x25D0 = nil
end
end)
endlocal function _0xDB63(_0xC95A: Vector3): _0x3033
return math.sqrt(_0xC95A.X * _0xC95A.X + _0xC95A.Z * _0xC95A.Z)
endlocal _0xEEA6: { string } = {}
local _0xE87C = 60
local function _0x98B2(_0x8882: string)
table.insert(_0xEEA6, string.format("%.1f %s", os.clock() % 10000, _0x8882))
if #_0xEEA6 > _0xE87C then
table.remove(_0xEEA6, 1)
end
end
function _0x78D5.get_report(): string
local _0x5CD3, _0x59CC, _0x05DF = _0xA93B()
local _0x5509 ="?"pcall(function()
local _0x5CD3, _0x9E8D = _0xA834()
local _0x6B38 = _0xCA81()
_0x5509 = string.format("%s | on %s | says: %s | team %s | host talking %s | anchored %s | walk speed %s | camera %s | maps %d",
table.concat({ _0x59CC, _0x05DF }," "), tostring(_0x78D5.enabled), tostring(_0x78D5.last_status), tostring(_0xBA74(_0x0FB9.Name)),
tostring(_0xE5F1.is_explaining()), tostring(_0x9E8D and _0x9E8D.Anchored), tostring(_0x6B38 and _0x6B38.WalkSpeed),
tostring(_0x9B43.CurrentCamera and _0x9B43.CurrentCamera.CameraType), #_0xFE55())
end)
return"NOW: ".. _0x5509 .."\nALI AUTOPLAY REPORT | version ".. _0xCD81 .." | place ".. tostring(game.PlaceId) .." | now: ".. _0x59CC .." | ".. _0x05DF .."\n".. table.concat(_0xEEA6,"\n")
end
_0x78D5.last_status =""_0x78D5.catch = true
_0x78D5.own_first = falselocal _0x9BDA: { [any]: { [_0x3033]: _0x3033 } } = {}local _0x3384 = 2
local _0x4B84 = 16
local _0x7D38 = 3local _0x25C7 = 1
local _0x7A3D = 1.5
local _0xF7BF = 22
local _0x0FE6 = 10
local _0x462A = {"kill","lava","death","reset"}local function _0x8E20(): () -> ()
local _0x5BB7: { BasePart } = {}
local function _0xD3EE(_0x628C: any)
if _0x628C and _0x628C:IsA("BasePart") and _0x628C.CanTouch then
_0x628C.CanTouch = false
table.insert(_0x5BB7, _0x628C)
end
end
for _0x5CD3, _0x1ED2 in _0xB6DD() do
for _0x5CD3, _0xD786 in _0x1ED2:GetDescendants() do
local _0x59CC = _0xD786.Name
if _0x59CC =="ResetBricks"or _0x59CC =="ResetTp"or _0x59CC =="HealResetTp"then
_0xD3EE(_0xD786)
for _0x5CD3, _0x628C in _0xD786:GetDescendants() do
_0xD3EE(_0x628C)
end
elseif _0xD786.ClassName =="TouchTransmitter"and _0xD786.Parent and _0x01C7(_0xD786.Parent.Name, _0x462A) then
_0xD3EE(_0xD786.Parent)
end
end
end
return function()
for _0x5CD3, _0x628C in _0x5BB7 do
if _0x628C.Parent then
_0x628C.CanTouch = true
end
end
table.clear(_0x5BB7)
end
endlocal function _0x2C80(_0x22A8: () -> boolean): () -> ()
local _0x8D67 = true
local _0x5C87 = _0x8E20()
task.spawn(function()
local _0xC292: Vector3?, stands_since = nil, math.huge
local _0xE1C7, _0xAA8C = 0, Vector3.zero
local _0xD5A5 = RaycastParams.new()
_0xD5A5.FilterType = Enum.RaycastFilterType.Exclude
while _0x8D67 and _0x22A8() do
local _0x8F43, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
if _0x8F43 and _0x8DC9 and _0x19C1 then
_0xD5A5.FilterDescendantsInstances = { _0x8F43 }
local _0x563A = _0x9B43:Raycast(_0x8DC9.Position, Vector3.new(0, -500, 0), _0xD5A5)local _0x73D8 = _0x563A ~= nil and _0xA359(_0x563A.Instance) and _0x8DC9.Position.Y - _0x563A.Position.Y < 30
if _0x19C1.FloorMaterial ~= Enum.Material.Air and not _0x73D8 then
stands_since = math.min(stands_since, os.clock())if os.clock() - stands_since > 0.05 and _0x563A and _0x8DC9.Position.Y - _0x563A.Position.Y < 4 then
_0xC292 = _0x8DC9.Position
end
else
stands_since = math.huge
if _0xC292 and _0x8DC9.Position.Y < _0xC292.Y - 6 and (_0x73D8 or not _0x563A) then
_0xE1C7 = if (_0xC292 - _0xAA8C).Magnitude < 3 then _0xE1C7 + 1 else 1
_0xAA8C = _0xC292
if _0xE1C7 <= _0x7D38 then
_0x8DC9.CFrame = CFrame.new(_0xC292 + Vector3.new(0, 0.3, 0)) * _0x8DC9.CFrame.Rotation
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
_0x98B2(string.format("caught at %.1f,%.1f,%.1f", _0xC292.X, _0xC292.Y, _0xC292.Z))
end
end
end
end
task.wait()
end
end)
return function()
_0x8D67 = false
_0x5C87()
end
endtype Rod = { _0x628C: BasePart, _0x3C92: Vector3, _0x6065: _0x3033, _0xAE91: _0x3033, _0xB608: _0x3033, _0xBD41: _0x3033, samples: _0x3033, _0x245D: _0x3033 }
function _0x78D5.play_lasers(_0x20AC: { Point }, _0x22A8: () -> boolean): (boolean, string)
local _0xB879, _0x38CE, _0x92A6 = _0x1C5D, 0.06, 34
local _0xBCD8 = _0xB879 * _0x38CE
local _0xAF90 = 1.9local _0x0536 = 0.03
local _0xC2DA, _0x686F, _0x1676, _0xDA0F = 400, 900, 1, 0.6
local _0x998A = 12
local _0x5F87 = 25
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
if not _0x8DC9 or not _0x19C1 then
return false,"You are not in play right now"endlocal _0xDBE7: { Vector3 } = { _0x20AC[1].position }
local _0x94D9 = 0
for _0x05B2 = 2, #_0x20AC do
local _0x05AD, _0x48DE = _0x20AC[_0x05B2 - 1].position, _0x20AC[_0x05B2].position
local _0xA781 = (_0x48DE - _0x05AD).Magnitude
local _0xBD41 = _0xBCD8 - _0x94D9
while _0xBD41 <= _0xA781 do
table.insert(_0xDBE7, _0x05AD:Lerp(_0x48DE, _0xBD41 / _0xA781))
_0xBD41 += _0xBCD8
end
_0x94D9 = _0xA781 - (_0xBD41 - _0xBCD8)
end
table.insert(_0xDBE7, _0x20AC[#_0x20AC].position)
local _0x85C7 = #_0xDBE7
local _0x32D5: { Rod } = {}
local _0x5BB7: { BasePart } = {}
for _0x5CD3, _0x1ED2 in _0xB6DD() do
local _0x3FD1 = _0x1ED2:FindFirstChild("Spinners", true)
for _0x5CD3, _0x628C in if _0x3FD1 then _0x3FD1:GetDescendants() else {} do
if _0x628C:IsA("BasePart") and _0x628C:FindFirstChildWhichIsA("TouchTransmitter") then
local _0x6A33 = _0x628C.Size
if _0x6A33.X > 8 and _0x6A33.Y < 2 and _0x6A33.Z < 2 then
local _0x0DA4 = _0x628C.CFrame.RightVector
table.insert(_0x32D5, {
_0x628C = _0x628C, _0x3C92 = _0x628C.Position, _0x6065 = _0x6A33.X / 2, _0xAE91 = math.atan2(_0x0DA4.Z, _0x0DA4.X), _0xB608 = 0, _0xBD41 = os.clock(),
samples = 0, _0x245D = _0x628C.Position.Y + math.min(_0x6A33.Y, _0x6A33.Z) / 2,
})
endif _0x628C.CanTouch then
_0x628C.CanTouch = false
table.insert(_0x5BB7, _0x628C)
end
end
end
end
local _0x5C87 = if _0x78D5.catch then _0x8E20() else function() end
local _0x4779 = RaycastParams.new()
_0x4779.FilterType = Enum.RaycastFilterType.Exclude
_0x4779.RespectCanCollide = true
local _0xF51F: { [_0x3033]: _0x3033 } = {}
local function _0xB6AB(_0x05B2: _0x3033): boolean
if not _0xF51F[_0x05B2] then
_0x4779.FilterDescendantsInstances = { _0x8DC9.Parent :: Instance }
local _0x6BD2 = 0
for _0x5CD3, _0x18B4 in { -0.5, 0.5 } do
local _0xCAB9 = _0xDBE7[math.clamp(_0x05B2 + 1, 1, _0x85C7)] - _0xDBE7[math.clamp(_0x05B2 - 1, 1, _0x85C7)]
local _0x7FB0 = if _0xCAB9.Magnitude > 0.1 then _0xCAB9.Unit * _0x18B4 else Vector3.zero
_0x6BD2 += if _0x9B43:Raycast(_0xDBE7[_0x05B2] + _0x7FB0, Vector3.new(0, -4.5, 0), _0x4779) then 1 else 0
end
_0xF51F[_0x05B2] = _0x6BD2
end
return _0xF51F[_0x05B2] == 2
end
local _0x5600, _0x939A = _0x19C1.WalkSpeed, _0x19C1.AutoRotate
_0xFAC4.is_held, _0x78D5.is_playing = true, true
_0x19C1.WalkSpeed = _0xB879
local _0x7744 = _0x9B43.Gravity
local _0x4FB7 = if _0x19C1.UseJumpPower then _0x19C1.JumpPower else math.sqrt(2 * _0x7744 * _0x19C1.JumpHeight)local _0xD480, _0x1AB9 = 0.04, 0
local _0x85D7 = 2 * _0x4FB7 / _0x7744
local _0xEB0D = 0
local _0xA98E = _0xDBE7[1].Y
local _0x8C15 = _0xDBE7[1].Y - 3
local function _0x2C79()
for _0x5CD3, rod in _0x32D5 do
if rod.part.Parent then
local _0x0DA4 = rod.part.CFrame.RightVector
local _0xAE91 = math.atan2(_0x0DA4.Z, _0x0DA4.X)
local _0xD349 = os.clock() - rod.atlocal _0xA033 = (_0xAE91 - rod.angle + math.pi / 2) % math.pi - math.pi / 2
rod.middle = rod.part.Position
if _0xD349 > 0.03 then
local _0xB608 = _0xA033 / _0xD349
rod.samples += 1
rod.speed = if rod.samples <= 3 then _0xB608 else rod.speed * 0.85 + _0xB608 * 0.15
rod.angle, rod.at = _0xAE91, os.clock()
end
end
end
endlocal function _0x5A04(_0x87F1: Vector3, _0x81BD: _0x3033, _0xEF91: _0x3033, _0x5F2C: { Rod }): boolean
for _0x5CD3, rod in _0x5F2C do
if _0xEF91 < rod.top - _0x8C15 + 0.3 then
local _0x2A0C, _0xB52E = _0x87F1.X - rod.middle.X, _0x87F1.Z - rod.middle.Z
local _0xAE91 = rod.angle + rod.speed * (_0x81BD + os.clock() - rod.at)
local _0x5BF5, _0xD405 = math.cos(_0xAE91), math.sin(_0xAE91)
if math.abs(_0x2A0C * _0x5BF5 + _0xB52E * _0xD405) < rod.reach + 1 and math.abs(_0xB52E * _0x5BF5 - _0x2A0C * _0xD405) < _0xAF90 then
return true
end
end
end
return false
end
local function _0xEE0D(_0xB246: _0x3033): _0x3033
return if _0xB246 <= 0 then 0 else math.max(_0x4FB7 * _0xB246 - _0x7744 * _0xB246 * _0xB246 / 2, 0)
endlocal function _0x69FC(_0xDBC8: _0x3033, layer: _0x3033, start_phase: _0x3033): _0x3033
if _0xDBC8 <= 0 then
return 0
elseif start_phase > 0 and _0xDBC8 == start_phase + layer then
return _0xEE0D(_0x1AB9 + layer * _0x38CE)
end
local _0xB246 = _0xDBC8 * _0x38CE - _0xD480
return math.min(_0xEE0D(_0xB246 - _0x0536), _0xEE0D(_0xB246 + _0x0536))
endlocal function _0x456A(_0x6605: _0x3033, start_phase: _0x3033): { { _0x0548: boolean, _0xB6D5: boolean } }
local _0x5F2C = {}
for _0x5CD3, rod in _0x32D5 do
if rod.part.Parent and (rod.middle - _0xDBE7[_0x6605]).Magnitude < _0x92A6 * _0xBCD8 + rod.reach + 2 then
table.insert(_0x5F2C, rod)
end
end
local _0x4019 = _0xEB0D + 1
local _0x32D7: { [_0x3033]: _0x3033 } = { [_0x6605 * _0x4019 + start_phase] = 0 }
local _0x7C57: { { [_0x3033]: _0x3033 } } = {}
local _0x6BD2: { [_0x3033]: boolean } = {}
for layer = 1, _0x92A6 do
local _0x5C54: { [_0x3033]: _0x3033 }, _0x05AD: { [_0x3033]: _0x3033 } = {}, {}
table.clear(_0x6BD2)
local _0xB580 = math.huge
for _0x5CD3, _0xE0AA in _0x32D7 do
_0xB580 = math.min(_0xB580, _0xE0AA)
end
for _0x572F, _0xE0AA in _0x32D7 do
if _0xE0AA > _0xB580 + _0x5F87 thencontinue
end
local _0x05B2, _0xDBC8 = _0x572F // _0x4019, _0x572F % _0x4019
for choice = 0, if _0xDBC8 == 0 then 3 else 1 dolocal _0xA641 = choice == 0 or choice == 3
local _0xEDB2 = if _0xA641 then _0x05B2 else math.min(_0x05B2 + 1, _0x85C7)
local _0x1A4B = if _0xDBC8 > 0 then (if _0xDBC8 + 1 >= _0xEB0D then 0 else _0xDBC8 + 1) elseif choice >= 2 then 1 else 0
local _0xA324 = _0xEDB2 * _0x4019 + _0x1A4B
local _0xF338 = _0x6BD2[_0xA324]
if _0xF338 == nil then
local _0x81BD = layer * _0x38CE
local _0x3C92 = if _0xEDB2 > 1 and not _0xA641 then (_0xDBE7[_0xEDB2] + _0xDBE7[_0xEDB2 - 1]) / 2 else _0xDBE7[_0xEDB2]
_0xF338 = _0x5A04(_0xDBE7[_0xEDB2], _0x81BD, _0x69FC(_0x1A4B, layer, start_phase), _0x5F2C)
or _0x5A04(_0x3C92, _0x81BD - _0x38CE / 2, math.min(_0x69FC(_0x1A4B, layer, start_phase), _0x69FC(math.max(_0x1A4B - 1, 0), layer - 1, start_phase)), _0x5F2C)
_0x6BD2[_0xA324] = _0xF338
end
local _0x60D8 = _0xE0AA + (if _0xF338 then _0xC2DA else 0) + (if _0xA641 then _0x1676 else 0) + (if choice >= 2 then _0xDA0F else 0)
+ (if _0x1A4B == 0 and not _0xB6AB(_0xEDB2) then _0x686F else 0)
if _0x60D8 < (_0x5C54[_0xA324] or math.huge) then
_0x5C54[_0xA324], _0x05AD[_0xA324] = _0x60D8, _0x572F
end
end
end
_0x32D7 = _0x5C54
_0x7C57[layer] = _0x05AD
end
local _0x5FCC, _0xD920 = nil :: _0x3033?, math.huge
for _0x572F, _0xE0AA in _0x32D7 do
if _0xE0AA < _0xD920 then
_0x5FCC, _0xD920 = _0x572F, _0xE0AA
end
end
local _0x7509 = {}
local _0x572F = _0x5FCC
for layer = _0x92A6, 1, -1 do
local _0x1972 = if _0x572F then _0x7C57[layer][_0x572F] else nil
if not _0x572F or not _0x1972 then
break
end
_0x7509[layer] = { _0x0548 = _0x572F // _0x4019 > _0x1972 // _0x4019 or _0x1972 // _0x4019 >= _0x85C7, _0xB6D5 = _0x1972 % _0x4019 == 0 and _0x572F % _0x4019 == 1 }
_0x572F = _0x1972
end
return _0x7509
end
local function _0xC137(_0xEB22: boolean, _0x693B: string): (boolean, string)
_0x5C87()
for _0x5CD3, _0x628C in _0x5BB7 do
if _0x628C.Parent then
_0x628C.CanTouch = true
end
end
_0xFAC4.is_held, _0x78D5.is_playing = false, false
if _0x19C1.Parent then
_0x19C1.WalkSpeed, _0x19C1.AutoRotate = _0x5600, _0x939A
if _0x8DC9.Parent then
_0x19C1:MoveTo(_0x8DC9.Position)
end
end
return _0xEB22, _0x693B
end
_0x78D5.on_status("Playing Laser Laps","Looks at the lasers first")
local _0x05B2, _0x6BD2 = 1, 0
do
local _0x5FCC = math.huge
for _0x3033, _0x0D45 in _0xDBE7 do
local _0x9516 = (_0x0D45 - _0x8DC9.Position).Magnitude
if _0x9516 < _0x5FCC then
_0x05B2, _0x5FCC = _0x3033, _0x9516
end
end
end
local _0x3EFE = os.clock()
while os.clock() - _0x3EFE < 0.4 and _0x22A8() do
_0x2C79()
task.wait()
end
local _0x7509: { { _0x0548: boolean, _0xB6D5: boolean } }, planned_at = {}, -math.huge
local _0x2F5A, _0x2EB5, _0x5D0E = -math.huge, true, _0x8DC9.Position.Y
local _0xFEAF, _0x9F39 = os.clock(), _0x05B2
_0x78D5.on_status("Playing Laser Laps","Runs, waits and jumps over the lasers")
while _0x22A8() do
if not _0x8DC9.Parent or _0x19C1.Health <= 0 then
return _0xC137(false,"You died")
end
_0x2C79()
local _0x87F1 = _0x8DC9.Positionlocal _0x5FCC = math.huge
for _0x3033 = math.max(_0x05B2 - 4, 1), math.min(_0x05B2 + 6, _0x85C7) do
local _0x3E8D = _0xDBE7[_0x3033] - _0x87F1
local _0x9516 = _0x3E8D.X * _0x3E8D.X + _0x3E8D.Z * _0x3E8D.Z
if _0x9516 < _0x5FCC then
_0x05B2, _0x5FCC = _0x3033, _0x9516
end
end
if _0x5FCC > 100 then
_0x6BD2 += 1
_0x98B2(string.format("sent back at step %d of %d", _0x05B2, _0x85C7))
if _0x6BD2 > _0x998A then
return _0xC137(false,"Too many hits")
end
for _0x3033, _0x0D45 in _0xDBE7 do
local _0x9516 = (_0x0D45 - _0x87F1).Magnitude ^ 2
if _0x9516 < _0x5FCC then
_0x05B2, _0x5FCC = _0x3033, _0x9516
end
end
_0x7509 = {}
end
if _0x78D5.catch and _0x87F1.Y < _0x8C15 - 2 then
local _0x0D45 = _0x05B2
while _0x0D45 > 1 and not _0xB6AB(_0x0D45) do
_0x0D45 -= 1
end
_0x05B2 = _0x0D45
_0x98B2(string.format("caught at step %d of %d", _0x05B2, _0x85C7))
_0x8DC9.CFrame = CFrame.new(_0xDBE7[_0x0D45] + Vector3.new(0, 0.3, 0)) * _0x8DC9.CFrame.Rotation
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
_0x2F5A, planned_at, _0x7509 = -math.huge, -math.huge, {}
task.wait()
continue
end
if _0x05B2 >= _0x85C7 - 1 then
return _0xC137(true,"You are at the finish")
end
local _0xE9C3 = _0x19C1.FloorMaterial ~= Enum.Material.Air
local _0x7B1D = os.clock() - _0x2F5A
local _0xEF91 = _0x87F1.Y - _0xA98E
if _0xE9C3 and _0x7B1D > 0.3 and math.abs(_0xEF91) < 0.6 then
_0xA98E = _0x87F1.Y
end
if not _0x2EB5 and _0xEF91 > 0.4 then
_0x2EB5 = true
_0xD480 = _0xD480 * 0.6 + math.clamp(_0x7B1D - 0.4 / _0x4FB7, 0, 0.25) * 0.4
end
_0xEB0D = math.ceil((_0xD480 + _0x85D7) / _0x38CE) + 1
local _0xDBC8 = 0
if not _0xE9C3 and _0xEF91 > 0.05 thenlocal _0x747F = math.sqrt(math.max(_0x4FB7 * _0x4FB7 - 2 * _0x7744 * _0xEF91, 0))
_0x1AB9 = (if _0x87F1.Y >= _0x5D0E then _0x4FB7 - _0x747F else _0x4FB7 + _0x747F) / _0x7744
_0xDBC8 = math.clamp(math.round((_0x1AB9 + _0xD480) / _0x38CE), 1, _0xEB0D - 1)
elseif _0x7B1D < _0xD480 + 0.06 then
_0x1AB9 = _0x7B1D - _0xD480
_0xDBC8 = math.clamp(math.round(_0x7B1D / _0x38CE), 1, _0xEB0D - 1)
end
_0x5D0E = _0x87F1.Ylocal _0x14B6 = _0xDBC8 == 0
for _0x3033 = _0x05B2, math.min(_0x05B2 + 14, _0x85C7) do
if not _0x14B6 then
break
end
_0x14B6 = _0xB6AB(_0x3033)
for _0x5CD3, rod in _0x32D5 do
local _0x3E8D = _0xDBE7[_0x3033] - rod.middle
if _0x3E8D.X * _0x3E8D.X + _0x3E8D.Z * _0x3E8D.Z < (rod.reach + 3) ^ 2 then
_0x14B6 = false
break
end
end
end
if _0x14B6 then
_0x7509, planned_at = {}, -math.huge
elseif os.clock() - planned_at >= 0.12 then
planned_at = os.clock()
_0x7509 = _0x456A(_0x05B2, _0xDBC8)
end
local _0x17AF = _0x7509[math.clamp(math.floor((os.clock() - planned_at) / _0x38CE) + 1, 1, _0x92A6)]
local _0xB0A9 = not _0x17AF or _0x17AF.run
if _0x17AF and _0x17AF.jump and _0xDBC8 == 0 and _0xE9C3 then
_0x1584(_0x19C1)
_0x2F5A, _0x2EB5 = os.clock(), false
end
if _0xB0A9 then
local _0xA661 = _0xDBE7[math.min(_0x05B2 + 2, _0x85C7)]
local _0x3E8D = Vector3.new(_0xA661.X - _0x87F1.X, 0, _0xA661.Z - _0x87F1.Z)
_0x19C1.WalkSpeed = _0xB879
if _0x3E8D.Magnitude > 0.05 then
_0x19C1:MoveTo(_0x87F1 + _0x3E8D.Unit * 4)
end
else
_0x19C1.WalkSpeed = 0
_0x19C1:MoveTo(_0x87F1)
end
if _0x05B2 ~= _0x9F39 then
_0x9F39, _0xFEAF = _0x05B2, os.clock()
elseif os.clock() - _0xFEAF > 6 then_0xFEAF = os.clock()
_0x19C1.WalkSpeed = _0xB879
_0x1584(_0x19C1)
_0x2F5A = os.clock()
end
task.wait()
end
return _0xC137(false,"Stopped")
end
local function _0x25C3(_0x894B: Fit, max_falls: _0x3033, _0x22A8: () -> boolean): (boolean, string)
local _0x20AC: { Point } = {}
for _0x5CD3, _0x4CB4 in _0x894B.recording.points do
table.insert(_0x20AC, { _0x5184 = _0x4CB4.kind, _0xB246 = _0x4CB4.time, _0x87F1 = _0x7A32(_0x4CB4.position, _0x894B.angle) + _0x894B.offset })
end
if _0x894B.recording.title =="Laser Laps"then
return _0x78D5.play_lasers(_0x20AC, _0x22A8)
end
local _0x1FA6 = _0x20AC[#_0x20AC]
local function _0xC37E(_0xB246: _0x3033): _0x3033
local _0xE8A6, _0x3070 = 1, #_0x20AC
while _0xE8A6 < _0x3070 do
local _0x3C92 = (_0xE8A6 + _0x3070 + 1) // 2
if _0x20AC[_0x3C92].time <= _0xB246 then
_0xE8A6 = _0x3C92
else
_0x3070 = _0x3C92 - 1
end
end
return _0xE8A6
end
local function _0xDFF6(_0xB246: _0x3033): Vector3
local _0x05B2 = _0xC37E(_0xB246)
local _0x05AD, _0x48DE = _0x20AC[_0x05B2], _0x20AC[_0x05B2 + 1]
if not _0x48DE or _0x48DE.time <= _0x05AD.time then
return _0x05AD.position
end
return _0x05AD.position:Lerp(_0x48DE.position, math.clamp((_0xB246 - _0x05AD.time) / (_0x48DE.time - _0x05AD.time), 0, 1))
end
local function _0x792C(_0xB246: _0x3033): Point?
for _0x05B2 = _0xC37E(math.max(_0xB246, 0)), #_0x20AC do
if _0x20AC[_0x05B2].kind =="j"and _0x20AC[_0x05B2].time > _0xB246 then
return _0x20AC[_0x05B2]
end
end
return nil
end
local _0x55E0 = RaycastParams.new()
_0x55E0.FilterType = Enum.RaycastFilterType.Exclude
_0x55E0.RespectCanCollide = truelocal function _0xC29D(_0x0D45: Vector3): (BasePart?, Vector3?)
local _0x8F43 = _0x0FB9.Character
_0x55E0.FilterDescendantsInstances = if _0x8F43 then { _0x8F43 } else {}
local _0x9D87 = _0x9B43:Raycast(_0x0D45 + Vector3.new(0, 0.5, 0), Vector3.new(0, -_0xAB87, 0), _0x55E0)
local _0x628C = _0x9D87 and _0x9D87.Instance :: any
if _0x628C and _0x628C:IsA("BasePart") and not _0x5C97(_0x628C) and not _0xA359(_0x628C) then
return _0x628C, (_0x9D87 :: any).Position
end
return nil, nil
endlocal function _0xC770(_0x0D45: Vector3, _0xEF91: _0x3033): Vector3?
local _0x6A33 = _0x92F4 * 2 + 1
local _0x0D33: { [_0x3033]: _0x3033 } = {}
for _0x2A0C = -_0x92F4, _0x92F4 do
for _0xB52E = -_0x92F4, _0x92F4 do
local _0x5CD3, _0xB4B8 = _0xC29D(_0x0D45 + Vector3.new(_0x2A0C * _0x7ED9, 0, _0xB52E * _0x7ED9))
if _0xB4B8 and math.abs(_0xB4B8.Y - _0xEF91) < 2.5 then
_0x0D33[_0x2A0C * _0x6A33 + _0xB52E] = _0xB4B8.Y
end
end
end
local _0x7BB6, _0xB254, _0xD127 = 0, 0, -math.huge
for _0x2A0C = -_0x92F4, _0x92F4 do
for _0xB52E = -_0x92F4, _0x92F4 do
local _0x7928 = _0x0D33[_0x2A0C * _0x6A33 + _0xB52E]
if not _0x7928 then
continue
end
local _0x6E7B = 0
for dx = -1, 1 do
for dz = -1, 1 do
local _0xF2E5 = if math.abs(_0xB52E + dz) <= _0x92F4 then _0x0D33[(_0x2A0C + dx) * _0x6A33 + _0xB52E + dz] else nil
_0x6E7B += if _0xF2E5 and math.abs(_0xF2E5 - _0x7928) < 0.5 then 1 else 0
end
end
local _0x4A85 = _0x6E7B - math.sqrt(_0x2A0C * _0x2A0C + _0xB52E * _0xB52E) * _0x7ED9 * 1.1 - math.abs(_0x7928 - _0xEF91) * 2.5
if _0x4A85 > _0xD127 then
_0x7BB6, _0xB254, _0xD127 = _0x2A0C, _0xB52E, _0x4A85
end
end
end
if _0xD127 == -math.huge then
return nil
endlocal _0xEF3F, _0x85C7 = Vector3.zero, 0
local _0x569F = _0x0D33[_0x7BB6 * _0x6A33 + _0xB254]
for dx = -2, 2 do
for dz = -2, 2 do
local _0x2A0C, _0xB52E = _0x7BB6 + dx, _0xB254 + dz
local _0xF2E5 = if math.abs(_0xB52E) <= _0x92F4 then _0x0D33[_0x2A0C * _0x6A33 + _0xB52E] else nil
if _0xF2E5 and math.abs(_0xF2E5 - _0x569F) < 0.4 and dx * dx + dz * dz <= 4 then
_0xEF3F += Vector3.new(_0x2A0C, 0, _0xB52E) * _0x7ED9
_0x85C7 += 1
end
end
end
local _0x3C92 = _0x0D45 + _0xEF3F / _0x85C7
local _0x5CD3, _0xB4B8 = _0xC29D(_0x3C92)
if _0xB4B8 and math.abs(_0xB4B8.Y - _0x569F) < 0.4 then
return _0x3C92
end
return _0x0D45 + Vector3.new(_0x7BB6, 0, _0xB254) * _0x7ED9
end
local _0x1D0C: { BasePart } = {}
for _0x5CD3, _0x1ED2 in _0xB6DD() do
for _0x5CD3, _0x628C in _0x1ED2:GetDescendants() do
if _0x628C:IsA("TrussPart") and _0x628C.Size.Y >= 3 then
table.insert(_0x1D0C, _0x628C)
end
end
endlocal _0xF887: { [BasePart]: boolean } = {}
for _0x5CD3, _0x628C in _0x1D0C do
for _0x5CD3, _0x4CB4 in _0x20AC do
if _0x4CB4.kind =="c"then
local _0x535C = _0x628C.CFrame:PointToObjectSpace(_0x4CB4.position)
local _0x6A33 = _0x628C.Size / 2
local _0x2A0C, _0xB52E = math.max(math.abs(_0x535C.X) - _0x6A33.X, 0), math.max(math.abs(_0x535C.Z) - _0x6A33.Z, 0)
if _0x2A0C * _0x2A0C + _0xB52E * _0xB52E < 1.7 * 1.7 and math.abs(_0x535C.Y) < _0x6A33.Y + 4 then
_0xF887[_0x628C] = true
break
end
end
end
end
local function _0x4A66(_0x0D45: Vector3): Vector3?
local _0x5FCC: Vector3?, _0x14C3 = nil, 3
for _0x5CD3, _0x628C in _0x1D0C do
if not _0xF887[_0x628C] then
continue
end
local _0x6EB5 = _0x628C.Size.Magnitude / 2
if (_0x628C.Position - _0x0D45).Magnitude < _0x6EB5 + 4 then
local _0x535C = _0x628C.CFrame:PointToObjectSpace(_0x0D45)
local _0x6A33 = _0x628C.Size / 2
local _0x6DFF = _0x628C.CFrame:PointToWorldSpace(Vector3.new(
math.clamp(_0x535C.X, -math.max(_0x6A33.X - 1, 0), math.max(_0x6A33.X - 1, 0)),
math.clamp(_0x535C.Y, -_0x6A33.Y, _0x6A33.Y),
math.clamp(_0x535C.Z, -math.max(_0x6A33.Z - 1, 0), math.max(_0x6A33.Z - 1, 0))))
local _0x3E8D = _0x6DFF - _0x0D45
if math.abs(_0x3E8D.Y) < 3.5 and _0xDB63(_0x3E8D) < _0x14C3 and _0xDB63(_0x3E8D) > 0.1 then
_0x5FCC, _0x14C3 = Vector3.new(_0x3E8D.X, 0, _0x3E8D.Z).Unit, _0xDB63(_0x3E8D)
end
end
end
return _0x5FCC
endlocal function _0xEA55(_0x8DC9: BasePart, _0xDBE7: Vector3)
local _0x0DA4 = _0x8DC9.CFrame.LookVector
if _0x0DA4.X * _0xDBE7.X + _0x0DA4.Z * _0xDBE7.Z < 0.9 then
_0x8DC9.CFrame = CFrame.lookAt(_0x8DC9.Position, _0x8DC9.Position + _0xDBE7)
end
end
local _0xF7AE: { [_0x3033]: Vector3 } = {}
local _0xF306: { [_0x3033]: boolean } = {}
local _0x1996: { [Point]: Vector3 } = {}local _0x3C9C: { [_0x3033]: _0x3033 } = _0x9BDA[_0x894B.recording.title .. #_0x20AC] or {}
_0x9BDA[_0x894B.recording.title .. #_0x20AC] = _0x3C9Clocal function _0x43D7(_0x05B2: _0x3033): Vector3
if not _0xF7AE[_0x05B2] then
local _0x2B06 = _0x20AC[_0x05B2].position
local _0x4A92 = _0x20AC[_0x05B2].kind =="c"or (_0xF306[_0x05B2] and _0xC29D(_0x2B06) ~= nil)
local _0xD9C3 = if _0x4A92 then _0x2B06 else _0xC770(_0x2B06, _0x2B06.Y - 3)
if not _0xD9C3 then
_0x98B2(string.format("no floor at %.1f s near %.1f,%.1f,%.1f", _0x20AC[_0x05B2].time, _0x2B06.X, _0x2B06.Y, _0x2B06.Z))
end
_0xF7AE[_0x05B2] = _0xD9C3 or _0x2B06
end
return _0xF7AE[_0x05B2]
endtype Flight = { _0x2B06: _0x3033, _0xB18B: _0x3033, stop: _0x3033 }
local _0x90D7: { [_0x3033]: Flight } = {}
for _0x2B06, _0x4CB4 in _0x20AC do
local _0x1972 = _0x20AC[_0x2B06 - 1]
if _0x4CB4.kind ~="j"and not (_0x4CB4.kind =="a"and _0x1972 and _0x1972.kind =="g"and not _0x90D7[_0x2B06]) then
continue
endlocal function _0x1B34(_0x05AD: _0x3033, _0x17AF: _0x3033): _0x3033?
local _0xF2E5 = _0x05AD + _0x17AF
while _0x20AC[_0xF2E5] and math.abs(_0x20AC[_0xF2E5].time - _0x20AC[_0x05AD].time) < 0.04 do
_0xF2E5 += _0x17AF
end
if not _0x20AC[_0xF2E5] then
return nil
end
return (_0x20AC[_0xF2E5].position.Y - _0x20AC[_0x05AD].position.Y) / (_0x20AC[_0xF2E5].time - _0x20AC[_0x05AD].time)
end
for _0x05B2 = _0x2B06 + 1, #_0x20AC do
local _0x7928, _0x7F35 = _0x20AC[_0x05B2], _0x20AC[_0x05B2 + 1]
local _0x89E1, _0x5A10 = _0x1B34(_0x05B2, -1), _0x1B34(_0x05B2, 1)
if _0x7928.time - _0x4CB4.time > 0.2 and _0x7928.kind ~="j"and _0x7928.kind ~="c"and _0x89E1 and _0x5A10 and _0x89E1 < -3 and _0x5A10 > _0x89E1 - 8 thenlocal _0xB18B = if _0x7F35 and _0x7F35.kind =="c"then _0x05B2 + 1 elseif _0x5A10 > -12 or not _0x7F35 then _0x05B2 else _0x05B2 + 1
for _0x17AF = _0x2B06, _0xB18B - 1 do
_0x90D7[_0x17AF] = { _0x2B06 = _0x2B06, _0xB18B = _0xB18B, stop = _0x20AC[_0xB18B].time - (if _0x20AC[_0xB18B].kind =="j"then 0.01 else 0) }
end
if _0x20AC[_0xB18B].kind ~="j"then
_0x90D7[_0xB18B] = _0x90D7[_0x2B06]
end
break
end
if _0x7928.kind =="j"and _0x7928.time - _0x4CB4.time <= 0.2 then
break
elseif _0x7928.kind =="j"thenfor _0x17AF = _0x2B06, _0x05B2 - 1 do
_0x90D7[_0x17AF] = { _0x2B06 = _0x2B06, _0xB18B = _0x05B2, stop = _0x7928.time - 0.01 }
end
break
elseif _0x7928.time - _0x4CB4.time > 0.2 and _0x7F35 and _0x7F35.time - _0x7928.time > 0.3 and (_0x7F35.position - _0x7928.position).Magnitude < 0.5 thenfor _0x17AF = _0x2B06, _0x05B2 do
_0x90D7[_0x17AF] = { _0x2B06 = _0x2B06, _0xB18B = _0x05B2, stop = _0x7928.time }
end
break
elseif (_0x7928.kind =="c"or _0x7928.kind =="g") and _0x7928.time - _0x4CB4.time > 0.2
and (_0x7928.kind =="c"or not _0x7F35 or _0x7F35.kind =="j"or math.abs(_0x7F35.position.Y - _0x7928.position.Y) < 1) then
for _0x17AF = _0x2B06, _0x05B2 do
_0x90D7[_0x17AF] = { _0x2B06 = _0x2B06, _0xB18B = _0x05B2, stop = _0x7928.time }
end
break
end
end
endlocal function _0x4CF5(_0x87F1: Vector3, _0x1972: _0x3033): _0x3033?
local _0x5FCC: _0x3033?, _0x14C3 = nil, _0x497F
for _0x5CD3, _0x4CB4 in _0x20AC do
local _0x3E8D = _0x4CB4.position - _0x87F1
if _0x4CB4.kind =="g"and _0x4CB4.time <= _0x1972 and math.abs(_0x3E8D.Y) < 2 and _0xDB63(_0x3E8D) < _0x14C3 then
_0x5FCC, _0x14C3 = _0x4CB4.time, _0xDB63(_0x3E8D)
end
end
return _0x5FCC
end
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
if not _0x8DC9 or not _0x19C1 then
return false,"You are not in play right now"end
local _0x5600, _0x4179 = if _0x19C1.WalkSpeed > 0 then _0x19C1.WalkSpeed else _0x5112, _0x19C1.WalkSpeed
local _0xE43D = { UseJumpPower = _0x19C1.UseJumpPower, JumpPower = _0x19C1.JumpPower }
local _0xF40B = if _0x19C1.UseJumpPower then _0x19C1.JumpPower else math.sqrt(2 * _0x9B43.Gravity * _0x19C1.JumpHeight)
local _0x939A = _0x19C1.AutoRotate
_0xFAC4.is_held = true
_0x78D5.is_playing = trueif _0xF40B < _0x894B.recording.jump - 0.1 then
_0x19C1.UseJumpPower, _0x19C1.JumpPower = true, _0x894B.recording.jump
end
local function _0x5D40(_0xB608: _0x3033)
if math.abs(_0x19C1.WalkSpeed - _0x4179) > 0.05 then_0x5600 = _0x19C1.WalkSpeed
end
_0x19C1.WalkSpeed = _0xB608
_0x4179 = _0x19C1.WalkSpeed
end
local _0x266D = if _0x78D5.catch then _0x8E20() else function() endlocal _0x5280, _0xE1C7 = -1, 0
local _0xE97A = os.clock()
for _0x2B06, _0x85C7 in _0x3C9C do
local _0x862D = _0x90D7[_0x2B06]
if _0x862D then
_0xF306[_0x862D.landing] = _0x85C7 % 2 == 1
end
end
local function _0xC137(_0xEB22: boolean, _0x693B: string): (boolean, string)
_0x266D()
_0xFAC4.is_held = false
_0x78D5.is_playing = false
if _0x19C1.Parent then
if math.abs(_0x19C1.WalkSpeed - _0x4179) < 0.05 then
_0x19C1.WalkSpeed = _0x5600
end
_0x19C1.UseJumpPower, _0x19C1.JumpPower = _0xE43D.UseJumpPower, _0xE43D.JumpPower
_0x19C1.AutoRotate = _0x939A
if _0x8DC9.Parent then
_0x19C1:MoveTo(_0x8DC9.Position)
end
end
return _0xEB22, _0x693B
end
local _0x740F = math.min(math.max(_0x1C5D, _0x894B.recording.speed) + _0xB33C, _0x9825)local _0x54E9 = math.min(math.max(_0x1C5D, _0x894B.recording.speed), _0x9825)
local _0x8F8D = math.min(math.max(_0x894B.recording.speed, _0x02E8), _0x740F)
local _0xCC6A, _0x2540 = _0x8DC9.Position, Vector3.zero
local _0x4C72: Vector3?, played_at = _0x8DC9.Position, os.clock()
_0x78D5.on_status("Playing ".. _0x894B.recording.title, if _0x894B.recording.is_own then"Your own run"else"Walks and jumps like the recording")
local _0xB246: _0x3033? = nil
local _0x6D4E = 0local _0x003C, _0x5DD2 = -math.huge, math.huge
local _0xA80C, _0xA269 = -1, 0
local _0x0966 = false
local _0x8D31: Vector3?, jump_line: Vector3? = nil, nil
local _0xEA49, _0x2F5A, _0xF413 = false, -math.huge, -1
local _0x018E, _0x7A0A = -1, os.clock()
local _0xEDA4 = 0local _0xB445 = falselocal _0xCA4C = false
local _0x1ECC = -math.huge
local _0x75B1: _0x3033?, took_off_height = nil, 0
local _0x794E: { [_0x3033]: _0x3033 } = {}local _0x9765 = falselocal _0x1D07, _0xAA9D = -1, 0
local _0xCE59, _0x4910 = 0, 0
local _0x26A4: { string } = {}
local _0xA4BA = 0
local _0x3E68, _0xD19A = math.huge, os.clock()local _0x2829 = -1
local _0x5D0E = _0x8DC9.Position.Y
local _0x08D1 = -math.huge
local _0xD39F, _0x23AD = _0x8DC9.Position, os.clock()
local _0xA6DC, _0xAC69 = 0, -1local function _0xDF58(_0x87F1: Vector3, _0x05AD: _0x3033): Point?
_0x05AD += if math.abs(_0x05AD - _0xAC69) < 1.5 then 0.8 else 0.2
for _0x5CD3, _0x4CB4 in _0x20AC do
local _0x9516 = (_0x4CB4.position - _0x87F1).Magnitude
if _0x4CB4.time > _0x05AD and _0x4CB4.kind =="g"and _0x9516 < _0xF7BF and _0x9516 > _0x7A3D and _0xC29D(_0x4CB4.position) then
return _0x4CB4
end
end
return nil
endlocal function _0x3B85(_0xA661: Vector3, goal_time: _0x3033)
_0x8DC9.CFrame = CFrame.new(_0xA661 + Vector3.new(0, 0.3, 0)) * _0x8DC9.CFrame.Rotation
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
_0xCC6A, _0x2540 = _0x8DC9.Position, Vector3.zero
_0xB246, _0xF413 = goal_time, goal_time - 0.001
_0xEA49, _0xCA4C, _0xB445, _0x9765 = false, false, false, false
_0x018E, _0x7A0A = goal_time, os.clock()
_0xD39F, _0x23AD = _0x8DC9.Position, os.clock()
_0x5D0E = _0x8DC9.Position.Yfor _0x05B2 = _0xC37E(goal_time), 1, -1 do
local _0x862D = _0x90D7[_0x05B2]
if _0x862D and _0x20AC[_0x862D.first].time < goal_time - 0.01 and _0x20AC[_0x862D.landing].time <= goal_time + 0.05 then
_0x2829 = _0x862D.first
_0x1D07, _0xAA9D = _0x20AC[_0x862D.first].time, _0xC4E2
break
end
end
end
local _0xD5A5 = RaycastParams.new()
_0xD5A5.FilterType = Enum.RaycastFilterType.Exclude
local function _0xE254(_0x87F1: Vector3): boolean
_0xD5A5.FilterDescendantsInstances = { _0x8DC9.Parent :: Instance }
return _0x9B43:Raycast(_0x87F1, Vector3.new(0, -4.5, 0), _0xD5A5) ~= nil
endlocal function _0x84A3(_0xB6D5: Point): Vector3
if _0x1996[_0xB6D5] then
return _0x1996[_0xB6D5]
end
if (_0x3C9C[_0xC37E(_0xB6D5.time)] or 0) % 2 == 1 and _0xC29D(_0xB6D5.position) ~= nil then_0x1996[_0xB6D5] = _0xB6D5.position
return _0xB6D5.position
end
local _0xEF91 = _0xB6D5.position.Y - 3
local _0x05B2 = _0xC37E(_0xB6D5.time)
local _0x862D = _0x90D7[_0x05B2]
local function _0x4E3C(_0x0D45: Vector3): boolean
local _0x5CD3, _0xB4B8 = _0xC29D(_0x0D45)
return _0xB4B8 ~= nil and math.abs(_0xB4B8.Y - _0xEF91) < 1.5
end
local _0xDB24 = _0xB6D5.position
local _0xA661 = if _0x862D and _0x20AC[_0x862D.first] == _0xB6D5 then _0x43D7(_0x862D.landing) else nil
local function _0x2F9A(_0x0D45: Vector3): boolean
if not _0x4E3C(_0x0D45) then
return false
end
local _0xCAB9 = if _0xA661 then _0xA661 - _0x0D45 else Vector3.zeroreturn _0xDB63(_0xCAB9) < 0.1 or _0x4E3C(_0x0D45 + Vector3.new(_0xCAB9.X, 0, _0xCAB9.Z).Unit * _0x8260)
end
if not _0x2F9A(_0xDB24) then
local _0xC14E: Vector3? = nil
for _0x17AF = 1, 20 do
local _0xB246 = _0xB6D5.time - _0x17AF * 0.03
local _0x5184 = _0x20AC[_0xC37E(math.max(_0xB246, 0))].kind
if _0xB246 < 0 or _0x5184 =="a"or _0xC14E then
break
elseif _0x2F9A(_0xDFF6(_0xB246)) then
_0xC14E = _0xDFF6(_0xB246)
end
end
_0xC14E = _0xC14E or _0xC770(_0xB6D5.position, _0xEF91)
if _0xC14E and _0xA661 and _0x862D thenlocal _0x1505 = math.max(_0x20AC[_0x862D.landing].time - _0xB6D5.time, 0.1)
if _0xDB63(_0xA661 - _0xC14E) / _0x1505 > (_0x740F + _0xFFFC) * 0.95 then
_0xC14E = nil
end
end
_0xDB24 = _0xC14E or _0xDB24
end
_0x1996[_0xB6D5] = _0xDB24
return _0xDB24
end
local _0xBBAD = Vector3.zero
local _0xF770: Vector3?, air_velocity = nil, Vector3.zerolocal _0x3847 = 0
local _0x3104 = false
local function _0xAA72(_0x78F6: Vector3, extra: _0x3033?)
local _0xA6BA = if extra then _0x740F + _0x2B2D + _0x3847 elseif _0x3104 then _0x740F else _0x54E9
local _0x5C9A = _0x8DC9.AssemblyLinearVelocity
local _0x6DDE = Vector3.new(_0x5C9A.X, 0, _0x5C9A.Z)
_0x78F6 = Vector3.new(_0x78F6.X, 0, _0x78F6.Z)
local _0xDC93 = extra ~= nil
if _0xDC93 and _0xF770 and _0xEDA4 > 0 and _0xEDA4 < 0.1 thenlocal _0x9D89 = _0xF770 - air_velocity
local _0x9134 = _0x6DDE - air_velocity
if _0x9D89.Magnitude > 4 and _0x9134.Magnitude < 12 then
local _0x628C = _0x9134:Dot(_0x9D89) / _0x9D89.Magnitude ^ 2
_0x017D = _0x017D * 0.97 + _0xEDA4
_0xCA89 = _0xCA89 * 0.97 + math.clamp(_0x628C, 0, 1)
_0x8F0D = math.clamp(_0x017D / math.max(_0xCA89, 0.01), _0x5299, _0x6891)
end
end
local _0xF94C = _0x78F6 + (_0x78F6 - _0x6DDE) * (if _0xDC93 then _0x8F0D / _0x000A else _0x8FE4)
local _0xB608 = _0xF94C.Magnitude
local _0x3584 = _0x6DDE.Magnitude
local _0xDBE7 = if _0xB608 > 0.05 then _0xF94C.Unit else _0xBBADlocal _0xCAB9 = if _0x3584 > 3 then _0x6DDE.Unit else _0xBBAD
if not _0xDC93 and _0xCAB9.Magnitude > 0.5 and _0xDBE7:Dot(_0xCAB9) < 0 then
if _0x78F6.Magnitude > _0x84BE and _0x78F6.Unit:Dot(_0xCAB9) < 0 then
_0xDBE7, _0xB608 = _0x78F6.Unit, _0x78F6.Magnitude
else
_0xDBE7, _0xB608 = _0xCAB9, 0
end
endlocal _0x908F = _0xDC93 and _0xCAB9.Magnitude > 0.5 and _0xDBE7:Dot(if _0xBBAD.Magnitude > 0.5 then _0xBBAD else _0xCAB9) < 0.3
if _0x908F and _0x3584 > _0x9CB1 and _0xDBE7:Dot(_0xCAB9) > 0.7 then_0x908F = false
end
_0x19C1.AutoRotate = not _0x908F
if not _0x908F then
_0xBBAD = _0xDBE7
end
_0x5D40(math.clamp(_0xB608, 0, _0xA6BA))
_0xF770, air_velocity = if _0xDC93 then _0xDBE7 * math.clamp(_0xB608, 0, _0xA6BA) else nil, _0x6DDE
if _0xDBE7.Magnitude > 0.5 then
_0x19C1:MoveTo(_0x8DC9.Position + _0xDBE7 * 4)
end
endlocal function _0xC0A5(_0x87F1: Vector3, _0x1972: _0x3033): boolean
local _0xC091: { { _0x87F1: Vector3, _0x9516: _0x3033, _0xB246: _0x3033 } } = {}
for _0x5CD3, _0x4CB4 in _0x20AC do
if _0x4CB4.kind =="g"and _0x4CB4.time < _0x1972 and math.abs(_0x4CB4.position.Y - _0x87F1.Y) < 3 then
table.insert(_0xC091, { _0x87F1 = _0x4CB4.position, _0x9516 = (_0x4CB4.position - _0x87F1).Magnitude, _0xB246 = _0x4CB4.time })
end
end
table.sort(_0xC091, function(_0x4EE4, _0x0D63)
return _0x4EE4.distance < _0x0D63.distance
end)
local _0xDC87: { { _0x87F1: Vector3, _0xB246: _0x3033 } } = {}
for _0x5CD3, _0x0D45 in _0xC091 do
local _0xE06D = #_0xDC87 < 3
for _0x5CD3, _0xA661 in _0xDC87 do
_0xE06D = _0xE06D and math.abs(_0xA661.time - _0x0D45.time) > 1
end
if _0xE06D then
table.insert(_0xDC87, { _0x87F1 = _0x0D45.position, _0xB246 = _0x0D45.time })
end
end
table.insert(_0xDC87, { _0x87F1 = _0x20AC[1].position, _0xB246 = 0 })local _0xC239: { _0x87F1: Vector3, _0xB246: _0x3033 }? = nil
local _0x51DB = math.huge
for _0x5CD3, _0x4CB4 in _0x20AC do
local _0x9516 = (_0x4CB4.position - _0x87F1).Magnitude
if _0x4CB4.kind =="g"and _0x4CB4.time >= _0x1972 and math.abs(_0x4CB4.position.Y - _0x87F1.Y) < 3 and _0x9516 < _0x51DB then
_0xC239, _0x51DB = { _0x87F1 = _0x4CB4.position, _0xB246 = _0x4CB4.time }, _0x9516
end
end
if _0xC239 then
table.insert(_0xDC87, _0xC239)
end
for _0x5CD3, _0xA661 in _0xDC87 do
if not _0x22A8() then
return false
elseif _0xE5F1.walk_to(_0xA661.position - Vector3.new(0, 3, 0), _0x22A8) then
return true
end
endfor _0x5CD3, _0xA661 in _0xDC87 do
local _0xDA80 = os.clock() + _0x49A5
local _0x4532, _0xAE3B = math.huge, os.clock()
while _0x22A8() and os.clock() < _0xDA80 and _0x8DC9.Parent and _0x19C1.Health > 0 do
local _0x3E8D = _0xA661.position - _0x8DC9.Position
local _0x9516 = _0xDB63(_0x3E8D)
if _0x9516 < 2 and math.abs(_0x3E8D.Y) < 3 then
return true
elseif _0x9516 < _0x4532 - 0.5 then
_0x4532, _0xAE3B = _0x9516, os.clock()
elseif os.clock() - _0xAE3B > 0.35 then
_0xAE3B = os.clock()
_0x1584(_0x19C1)
end
_0x19C1:MoveTo(_0x8DC9.Position + (if _0x9516 > 0.05 then Vector3.new(_0x3E8D.X, 0, _0x3E8D.Z).Unit * 4 else Vector3.zero))
task.wait()
end
end
return false
end
while true do
if not _0x22A8() then
return _0xC137(false,"Stopped")
elseif not _0x8DC9.Parent or _0x19C1.Health <= 0 then_0x6D4E += 1
if _0x6D4E > max_falls then
return _0xC137(false,"Too many falls")
end
task.wait(0.5)
local _0x5CD3, _0xF051 = _0xA834()
local _0x7A87 = _0xCA81()
if _0xF051 and _0x7A87 then
_0x8DC9, _0x19C1 = _0xF051, _0x7A87
_0x5600, _0x4179 = _0x19C1.WalkSpeed, _0x19C1.WalkSpeed
_0xB246 = nil
end
continue
end
if max_falls < _0xB29D and os.clock() - _0xE97A > _0x1FA6.time * 1.8 + 10 then
return _0xC137(false,"Taking too long")
end
if _0x8DC9.Anchored then
local _0x5BB7 = task.wait()
_0xE97A += _0x5BB7
_0x7A0A, _0xD19A, _0xEDA4 = os.clock(), os.clock(), _0x5BB7
_0xD39F, _0x23AD = _0x8DC9.Position, os.clock()
_0xCC6A, _0x2540, _0x5D0E = _0x8DC9.Position, Vector3.zero, _0x8DC9.Position.Y
continue
end
_0x19C1.AutoRotate = true
local _0x87F1 = _0x8DC9.Position
if _0x4C72 and (_0x87F1 - _0x4C72).Magnitude > 0.7 then
_0x98B2(string.format("first step after %.2f s", os.clock() - played_at))
_0x4C72 = nil
end
local _0xE24E = _0x87F1 - _0xCC6A
if _0xDB63(_0x2540) > 5 and _0xDB63(_0xE24E) > _0xB51B and _0xDB63(_0xE24E) < _0x62AF and math.abs(_0xE24E.Y) < 5 and _0xE24E.X * _0x2540.X + _0xE24E.Z * _0x2540.Z < 0 thenif _0x740F > _0xE5B1 then
_0x9825 = if _0x740F > _0x2138 then _0x2138 else _0xE5B1
_0x740F, _0x8F8D, _0x54E9 = _0x9825, _0x9825, math.min(_0x54E9, _0x9825)
end
_0x98B2(string.format("the game moved you back %.1f studs, now at speed %.0f", _0xDB63(_0xE24E), _0x740F))
_0xB246 = nil
end
_0xCC6A, _0x2540 = _0x87F1, _0x8DC9.AssemblyLinearVelocity
local _0x372D = _0x19C1:GetState() == Enum.HumanoidStateType.Climbingif math.abs(_0x87F1.Y - _0x3E68) > 0.05 then
_0x3E68, _0xD19A = _0x87F1.Y, os.clock()
end
local _0xF2AA = _0x19C1.FloorMaterial ~= Enum.Material.Air or (not _0x372D and os.clock() - _0xD19A > 0.2)
if not _0xF2AA and not _0x372D and _0xEA49 and not _0xCA4C and os.clock() - _0x2F5A > 0.2 and _0x0966 and math.abs(_0xE24E.Y) < 0.02 and _0xE254(_0x87F1) then_0xF2AA = true
end
_0x0966 = not _0xF2AA and (_0x0966 or _0xE24E.Y < -0.1)
if _0xB246 and os.clock() - _0xA4BA > 0.12 then
_0xA4BA = os.clock()
table.insert(_0x26A4, string.format("%.2f:%.1f,%.1f,%.1f%s", _0xB246, _0x87F1.X - _0x20AC[1].position.X, _0x87F1.Y - _0x20AC[1].position.Y, _0x87F1.Z - _0x20AC[1].position.Z,
if _0x372D then"c"elseif _0xCA4C then"j"elseif _0xF2AA then"g"else"a"))
if #_0x26A4 > 16 then
table.remove(_0x26A4, 1)
end
end
local _0x38AE = if _0xB246 then _0x87F1 - _0xDFF6(_0xB246) else Vector3.zerolocal _0xF935 = if not _0xF2AA and _0x38AE.Y > 0 then _0xDB63(_0x38AE) > _0x8A3C else _0x38AE.Magnitude > _0x8A3C
local _0xCB03 = if _0xB246 and (_0xEA49 or _0xCA4C or not (_0xF2AA or _0x372D)) then _0x90D7[_0xC37E(math.max(_0xB246, _0xF413 + 0.001))] else nil
if _0xCB03 and _0x20AC[_0xCB03.first].kind =="j"and _0x20AC[_0xCB03.first].time > _0xF413 then_0xCB03 = nil
end
if _0xCB03 and _0xF935 and _0xDB63(_0x38AE) <= _0x8A3C then_0xF935 = _0x87F1.Y < math.min(_0x20AC[_0xCB03.first].position.Y, _0x20AC[_0xCB03.landing].position.Y) - 5
end
if (_0x87F1 - _0xD39F).Magnitude > _0x7A3D or not _0xB246 then
_0xD39F, _0x23AD = _0x87F1, os.clock()
elseif _0x78D5.catch and os.clock() - _0x23AD > _0x25C7 and _0xA6DC < _0x0FE6 and _0xB246 < _0x1FA6.time - 0.1 then
local _0xA661 = _0xDF58(_0x87F1, _0xB246)
_0x23AD = os.clock()
if not _0xA661 thenlocal _0x862D = _0x90D7[_0xC37E(_0xB246 + 0.05)] or _0x90D7[_0xC37E(_0xB246 + 0.4)]
local _0xB18B = if _0x862D then _0x20AC[_0x862D.landing] else nil
_0xA661 = if _0xB18B and (_0xB18B.position - _0x87F1).Magnitude < _0xF7BF then _0xB18B else nil
end
if _0xA661 then
_0xA6DC += 1
_0xAC69 = _0xA661.time
_0x98B2(string.format("stuck at %.1f s, put on the run at %.1f s", _0xB246, _0xA661.time))
_0x3B85(_0xA661.position, _0xA661.time)
_0xEDA4 = task.wait()
continue
end
end
if _0x78D5.catch and _0xB246 and not _0xF2AA and not _0x372D and (_0xE24E.Y < 0 or _0xF935) and os.clock() - _0x2F5A > 0.25 thenlocal _0xA661: Vector3, goal_time: _0x3033, _0x2B06: _0x3033? = Vector3.zero, _0xB246, nil
if _0xCB03 then
_0xA661, goal_time, _0x2B06 = _0x43D7(_0xCB03.landing), _0x20AC[_0xCB03.landing].time, _0xCB03.first
else
_0xA661 = _0xDFF6(_0xB246)
end
local _0xD6B8 = _0x20AC[_0xC37E(goal_time)].kind =="c"if not _0xD6B8 and not _0xC29D(_0xA661) thenlocal _0xD9C3 = _0xC770(_0xA661, _0xA661.Y - 3)
if _0xD9C3 then
_0xA661 = Vector3.new(_0xD9C3.X, _0xA661.Y, _0xD9C3.Z)
else
for _0x5CD3, _0x4CB4 in _0x20AC do
if _0x4CB4.kind =="g"and _0x4CB4.time > goal_time - 0.05 and _0x4CB4.time < goal_time + 0.8 and _0xC29D(_0x4CB4.position) then
_0xA661, goal_time = _0x4CB4.position, _0x4CB4.time
break
end
end
end
endlocal _0x5422 = if _0xD6B8 and (_0x4A66(_0x87F1) or _0xDB63(_0xA661 - _0x87F1) < 1.5) then _0x3384 * 2.5 else _0x3384
if (_0xF935 or _0x87F1.Y < _0xA661.Y - _0x5422) and _0xDB63(_0xA661 - _0x87F1) < _0x4B84 and (_0xD6B8 or _0xC29D(_0xA661) ~= nil) then
_0xE1C7 = if math.abs(goal_time - _0x5280) < 0.5 then _0xE1C7 + 1 else 1
_0x5280 = goal_time
if _0xE1C7 <= _0x7D38 then
if _0x2B06 then
_0x3C9C[_0x2B06] = (_0x3C9C[_0x2B06] or 0) + 1
_0x1996[_0x20AC[_0x2B06]] = nil
_0x2829 = _0x2B06
end
_0x98B2(string.format("caught at %.1f s, %.1f studs from the landing", goal_time, (_0xA661 - _0x87F1).Magnitude))
_0x3B85(_0xA661, goal_time)
_0xEDA4 = task.wait()
continue
end
end
end
if _0xB246 and (_0xF935 or os.clock() - _0x7A0A > _0xB543) then
_0x6D4E += 1
local _0x78F6 = _0xDFF6(_0xB246)
_0x98B2(string.format("missed at %.1f s: is %.1f,%.1f,%.1f should be %.1f,%.1f,%.1f from the start %.1f,%.1f,%.1f | speed %.1f jump %.1f | %s", _0xB246,
_0x87F1.X, _0x87F1.Y, _0x87F1.Z, _0x78F6.X, _0x78F6.Y, _0x78F6.Z, _0x20AC[1].position.X, _0x20AC[1].position.Y, _0x20AC[1].position.Z,
_0x19C1.WalkSpeed, _0x19C1.JumpPower, if _0xF2AA then"on the ground"else"in the air"))
local _0x862D = _0x90D7[_0xC37E(math.max(_0xB246, _0xF413 + 0.001))]
local _0xB18B = if _0x862D then _0x862D.landing else nil
local _0x628C = if _0xB18B then _0xC29D(_0x43D7(_0xB18B)) else nil
if _0xB18B then
local _0x0D45 = _0x43D7(_0xB18B)
_0x98B2(string.format("  air %.2f | it aimed at %.1f,%.1f,%.1f | floor there: %s", _0x8F0D, _0x0D45.X, _0x0D45.Y, _0x0D45.Z, if _0x628C then _0x628C.ClassName .." ".. _0x628C.Name .." ".. tostring(_0x628C.Size) else"none"))
end
local _0x7F19 = _0x90D7[_0xC37E(math.min(math.max(_0xB246, _0xF413 + 0.001), _0x1FA6.time))]
if _0x7F19 then
local _0x85C7 = (_0x3C9C[_0x7F19.first] or 0) + 1
_0x3C9C[_0x7F19.first] = _0x85C7
_0xF306[_0x7F19.landing] = _0x85C7 % 2 == 1
_0xF7AE[_0x7F19.landing] = nil
_0x1996[_0x20AC[_0x7F19.first]] = nil
end
_0x98B2("  way: ".. table.concat(_0x26A4," "))
table.clear(_0x26A4)_0x5DD2 = if math.abs(_0xB246 - _0x003C) < 1 then _0xB246 - 1.5 else math.huge
_0x003C = _0xB246_0xA269 = if _0xA80C == _0xF413 then math.min(_0xA269 + _0xF28A, 0.9) else 0
_0xA80C = _0xF413
local _0x3FAC = if _0x78D5.catch and _0xA6DC < _0x0FE6 then _0xDF58(_0x87F1, _0xB246) else nil
if _0x3FAC then
_0xA6DC += 1
_0xAC69 = _0x3FAC.time
_0x98B2(string.format("put back on the run at %.1f s", _0x3FAC.time))
_0x3B85(_0x3FAC.position, _0x3FAC.time)
_0xEDA4 = task.wait()
continue
end
_0xB246 = nil
end
if not _0xB246 then
if _0x6D4E > max_falls then
return _0xC137(false,"Too many falls")
elseif not _0xF2AA then
_0xEDA4 = task.wait()
continue
end
_0xB246 = _0x4CF5(_0x87F1, _0x5DD2)
if not _0xB246 then
_0x5D40(_0x740F)
_0x78D5.on_status("Playing ".. _0x894B.recording.title,"Going back to the start")
if not _0xC0A5(_0x87F1, math.min(_0x003C, _0x5DD2)) then
_0x98B2(string.format("no way back from %.1f,%.1f,%.1f", _0x87F1.X, _0x87F1.Y, _0x87F1.Z))
if _0x78D5.catch and _0x4910 < _0xB29D and (_0x20AC[1].position - _0x8DC9.Position).Magnitude < 60 then
_0x4910 += 1
_0x3B85(_0x20AC[1].position, _0x20AC[1].time)
_0xEDA4 = task.wait()
continue
end
return _0xC137(false,"Could not get back to the start")
end
_0xCC6A, _0x2540 = _0x8DC9.Position, Vector3.zero
_0xB246 = _0x4CF5(_0x8DC9.Position, if _0x003C > 0 then _0x003C else math.huge) or _0x4CF5(_0x8DC9.Position, math.huge)
if not _0xB246 then_0x4910 += 1
if _0x78D5.catch and _0x4910 > 1 and (_0x20AC[1].position - _0x8DC9.Position).Magnitude < 60 then
_0x98B2("put at the start")
_0x3B85(_0x20AC[1].position, _0x20AC[1].time)
elseif _0x4910 > _0xB29D then
return _0xC137(false,"Could not get back to the start")
end
_0xEDA4 = task.wait()
continue
end
end
_0x018E, _0x7A0A = -1, os.clock()
_0xEA49, _0xF413 = false, _0xB246 - 0.001
_0xB445, _0xCA4C = false, false
_0x78D5.on_status("Playing ".. _0x894B.recording.title, if _0x6D4E > 0 then _0x6D4E .." falls so far"elseif _0x894B.recording.is_own then"Your own run"else"Walks and jumps like the recording")
end
local _0xC068 = _0xB246 :: _0x3033
if _0xC068 > _0x018E + 0.02 then
_0x018E, _0x7A0A = _0xC068, os.clock()
end
local _0xCAEB = _0x1FA6.time
if _0xC068 >= _0xCAEB - 0.05 and _0xDB63(_0x1FA6.position - _0x87F1) < 1.5 then
return _0xC137(true,"Finished")
end
local _0x0B77 = if _0xEDA4 > 0 then (_0x87F1.Y - _0x5D0E) / _0xEDA4 else 0
_0x5D0E = _0x87F1.Y
if _0x372D then
_0x1ECC = os.clock()
end
if _0xCA4C then
if _0x0B77 > (if os.clock() - _0x1ECC < 0.25 then 27 else 12) then
_0xCA4C = false
_0x75B1, took_off_height = os.clock(), _0x87F1.Y
_0x0506 = _0x0506 * 0.6 + math.clamp(os.clock() - _0x2F5A, 0, _0x1787) * 0.4
_0x2F5A, _0xC068 = os.clock(), _0xF413
elseif os.clock() - _0x2F5A > 0.4 then
_0xCA4C = false
if _0xF2AA and _0xCE59 < _0xC4E2 then
_0xCE59 += 1
_0xC068, _0xF413 = _0xF413, _0xF413 - 0.001
_0xEA49 = false
_0x98B2(string.format("jump at %.1f s did not start, pressing again", _0xC068))
end
else
_0x1584(_0x19C1)
end
end
if _0x75B1 and os.clock() - _0x75B1 > 0.07 thenif os.clock() - _0x75B1 < 0.2 and _0x87F1.Y - took_off_height < 1.2 and _0xE254(_0x87F1) and _0xEA49 then
_0xCA4C = true
_0x2F5A = os.clock()
_0x1584(_0x19C1)
end
_0x75B1 = nil
end
if _0xB445 then
if _0x0B77 > 12 and _0x8DC9.AssemblyLinearVelocity.Y > 18 then_0xB445 = false
local _0x7357 = _0x792C(_0xF413)
_0x2F5A, _0xF413 = os.clock(), if _0x7357 then _0x7357.time else _0xC068
_0xC068 = math.max(_0xC068, _0xF413)
_0xEA49 = true
elseif _0xF2AA and os.clock() - _0x2F5A > 0.12 then
_0xB445 = false
end
end
local _0xB6D5 = _0x792C(_0xF413)
local _0xA6BA = if _0xB6D5 then _0xB6D5.time else _0xCAEBlocal _0x88F9 = _0x20AC[_0xC37E(_0xC068 + _0xDA71)].kind =="c"and _0xA6BA - _0xC068 > _0xDA71
if _0x372D or _0x88F9 thenlocal _0x5050 = _0xC37E(_0xC068 + _0xDA71)
if _0x372D thenwhile _0x20AC[_0x5050].kind ~="c"and _0x20AC[_0x5050 + 1] and _0x20AC[_0x5050 + 1].time < _0xC068 + 0.6 do
_0x5050 += 1
end
end
if _0x20AC[_0xC37E(_0xC068)].kind ~="c"and _0x20AC[_0x5050].kind =="c"and (_0x372D or _0xF2AA) thenwhile _0x20AC[_0x5050 - 1] and _0x20AC[_0x5050 - 1].kind =="c"do
_0x5050 -= 1
end
_0xC068 = math.max(_0xC068, math.min(_0x20AC[_0x5050].time, _0xA6BA))
end
while _0xC068 < _0xA6BA and (_0x20AC[_0xC37E(_0xC068)].kind =="c"or _0x20AC[_0xC37E(_0xC068 + _0xDA71)].kind =="c") and _0xDFF6(_0xC068).Y < _0x87F1.Y + 0.2
and (_0x372D or (_0xF2AA and _0xDB63(_0xDFF6(_0xC068) - _0x87F1) < 4)) do
_0xC068 += 0.02
end
_0xC068 = math.min(_0xC068, _0xA6BA)
local _0xCAB9 = _0xC068
local _0x0D45 = _0xDFF6(_0xC068)
while _0xCAB9 < _0xCAEB and _0xDB63(_0xDFF6(_0xCAB9) - _0x0D45) < 1 do
_0xCAB9 += 0.05
endlocal _0x94DD = _0xDFF6(_0xCAB9) - _0x0D45
local _0x31AD = _0xDFF6(_0xCAB9) - _0x87F1
if _0x372D and _0xDB63(_0x94DD) > 0.5 then
_0x94DD = Vector3.new(_0x94DD.X, 0, _0x94DD.Z).Unit
local _0x18B4 = Vector3.new(_0x0D45.X - _0x87F1.X, 0, _0x0D45.Z - _0x87F1.Z)
_0x18B4 -= _0x94DD * _0x18B4:Dot(_0x94DD)
_0x31AD = _0x94DD * 4 + _0x18B4 * 4
endlocal _0xB5F3 = if _0xF2AA then nil else _0x4A66(_0x87F1)
if _0xB5F3 then
local _0x245D = _0xC37E(_0xC068)
while _0x20AC[_0x245D + 1] and _0x20AC[_0x245D + 1].kind =="c"do
_0x245D += 1
endif _0x20AC[_0x245D].position.Y > _0x87F1.Y + (if _0x372D then 2 else 0.5) then
_0x31AD = _0xB5F3 * 4
if not _0x372D then
_0xEA55(_0x8DC9, _0xB5F3)
end
end
end
_0x5D40(_0x740F)
if _0xDB63(_0x31AD) > 0.05 then
_0x19C1:MoveTo(_0x87F1 + Vector3.new(_0x31AD.X, 0, _0x31AD.Z).Unit * 4)
end
if _0xF2AA and os.clock() - _0x7A0A > _0x4E08 and os.clock() - _0x2F5A > _0x4E08 then
_0x1584(_0x19C1)
_0x2F5A = os.clock()
end
_0xEA49 = false
if _0x372D and _0xB6D5 and _0xC068 >= _0xA6BA - 0.01 and _0x87F1.Y > _0xB6D5.position.Y - 0.6 and _0xDB63(_0xB6D5.position - _0x87F1) < 2.5 and os.clock() - _0x2F5A > 0.3 then_0x1584(_0x19C1)
_0x2F5A, _0xF413 = os.clock(), _0xA6BA
_0xEA49, _0xCA4C, _0x2829 = true, true, -1
_0x8D31, jump_line = nil, nil
_0xC068 = _0xA6BA - _0x70DA
end
elseif _0xF2AA and not _0xCA4C and os.clock() - _0x2F5A > 0.12 then
if _0xEA49 then_0xEA49, _0x9765 = false, false
local _0x862D = _0x90D7[_0xC37E(math.max(_0xC068, _0xF413 + 0.001))]
local _0xD801 = _0xC068 - 0.25
if _0x862D and _0x862D.first ~= _0x2829 then
local _0xA661 = _0x20AC[_0x862D.landing]
if math.abs(_0xA661.position.Y - _0x87F1.Y) < 2.5
and (_0xDB63(_0xA661.position - _0x87F1) < 4.5 or _0xDB63(_0x43D7(_0x862D.landing) - _0x87F1) < 3) then_0x2829 = _0x862D.first
_0xC068, _0xD801 = math.min(_0xA661.time, _0xA6BA), _0xA661.time
end
end
local _0x5FCC, _0x14C3 = _0xC068, math.huge
for _0x3E8D = -0.25, 0.3, 0.02 do
local _0xD32D = math.clamp(_0xC068 + _0x3E8D, 0, _0xA6BA)
local _0x9516 = _0xDB63(_0xDFF6(_0xD32D) - _0x87F1)
if _0xD32D > _0xF413 and _0xD32D >= _0xD801 and _0x9516 < _0x14C3 and math.abs(_0xDFF6(_0xD32D).Y - _0x87F1.Y) < 3 then
_0x5FCC, _0x14C3 = _0xD32D, _0x9516
end
end
_0xC068 = _0x5FCC
endlocal _0x862D = _0x90D7[_0xC37E(_0xC068)]
local _0xB814 = if _0x862D then _0x20AC[_0x862D.first] else nil
if _0xB814 and _0x862D and _0x862D.first ~= _0x2829 and _0xB814.kind =="j"and os.clock() - _0x2F5A > 0.25 and _0xDFF6(_0xC068).Y > _0x87F1.Y + 2.5
and math.abs(_0xB814.position.Y - _0x87F1.Y) < 2 and _0xDB63(_0xB814.position - _0x87F1) < 8 then
if _0x1D07 ~= _0xB814.time then
_0x1D07, _0xAA9D = _0xB814.time, 0
end
if _0xAA9D < _0xC4E2 then
_0xAA9D += 1
_0xF413 = _0xB814.time - 0.001
_0xB6D5, _0xA6BA = _0xB814, _0xB814.time
_0xC068 = math.max(_0xB814.time - 0.25, 0)
_0x018E, _0x7A0A = _0xC068, os.clock()
end
end
while _0xC068 < _0xA6BA and _0xDFF6(_0xC068).Y < _0x87F1.Y + 3 and _0xDB63(_0xDFF6(_0xC068) - _0x87F1) < _0x1C86 do
_0xC068 += 0.02
end
_0xC068 = math.min(_0xC068, _0xA6BA)
local _0x9084 = if _0xB6D5 then _0x84A3(_0xB6D5) else nillocal _0x92B1 = if os.clock() - _0x7A0A > _0x4E08 then 0 else _0xDB63(_0x8DC9.AssemblyLinearVelocity) * _0x0506
if _0xB6D5 and _0x9084 and _0xA6BA - _0xC068 < 0.7 and _0xDB63(_0x9084 - _0x87F1) < _0x1C86 + 0.3 + _0x92B1 and math.abs(_0x9084.Y - _0x87F1.Y) < 3 then
_0xC068 = _0xA6BA
end
local _0x7C16 = if _0xB6D5 and _0x9084 and _0xC068 >= _0xA6BA then _0x9084 else _0xDFF6(_0xC068)
local _0x3E8D = _0x7C16 - _0x87F1local _0x6F4F = _0x9084 ~= nil and _0xDB63(_0x9084 - _0x87F1) < 3
_0x3104 = _0x6F4F
local _0xAA4C = _0xB6D5 ~= nil and (_0x3C9C[_0xC37E(_0xB6D5.time)] or 0) >= 2
_0x5D40(_0x54E9)local _0x626E = false
if _0xB6D5 and _0xA6BA - _0xC068 < 0.2 and _0xDB63(_0xB6D5.position - _0x87F1) < 2.4 then
if _0xE254(_0x87F1) then
_0x08D1 = os.clock()
end
local _0xCAB9 = _0xB6D5.position - _0x87F1
local _0x17AF = if _0xDB63(_0xCAB9) > 0.05 then Vector3.new(_0xCAB9.X, 0, _0xCAB9.Z).Unit * (_0x19C1.WalkSpeed * 0.04) else Vector3.zero
_0x626E = os.clock() - _0x08D1 < 0.1 and os.clock() - _0x7A0A < _0x4E08 and not _0xE254(_0x87F1 + _0x17AF)
end
if _0xB6D5 and (_0xC068 >= _0xA6BA or _0x626E) then
local _0x1972 = _0xDFF6(_0xA6BA - 0.1)
local _0x7FB0 = Vector3.new(_0x7C16.X - _0x1972.X, 0, _0x7C16.Z - _0x1972.Z)
local _0x74BF = _0x90D7[_0xC37E(_0xA6BA)]
if _0x74BF and _0x20AC[_0x74BF.first] == _0xB6D5 then
_0x7FB0 = _0x43D7(_0x74BF.landing) - _0x7C16
end
local _0xA3EC = _0xDB63(_0x7FB0) > 0.1 and _0x3E8D.X * _0x7FB0.X + _0x3E8D.Z * _0x7FB0.Z <= 0 and _0xDB63(_0x3E8D) < 1.5local _0x09EA = os.clock() - _0x7A0A > _0x4E08local _0x964C = _0x8DC9.AssemblyLinearVelocity
local _0xA1AD = _0xDB63(_0x3E8D) > 0.05 and (_0x964C.X * _0x3E8D.X + _0x964C.Z * _0x3E8D.Z) / _0xDB63(_0x3E8D) > _0x67CD
local _0x2D0C = _0x740F * math.min(_0xEDA4, 0.05)
local _0x6065 = if _0xA1AD and _0xA269 == 0 then math.max(_0x92B1 + _0x2D0C * 0.5 - 0.35, 0.25) else _0x4F7A + _0xA269 + _0x92B1 + _0x2D0C
if _0x626E or _0xDB63(_0x3E8D) < (if _0x09EA then 0.2 else _0x6065) or (_0xA3EC and not _0x09EA) then
_0x1584(_0x19C1)
_0x2F5A, _0xF413 = os.clock(), _0xA6BA
_0xEA49, _0xCA4C, _0x2829 = true, true, -1
_0x8D31, jump_line = nil, _0x7C16
if not _0x09EA and _0x74BF and _0x20AC[_0x74BF.first] == _0xB6D5 and _0xDB63(_0x7FB0) > 0.5 thenlocal _0x4314 = math.max(_0x20AC[_0x74BF.landing].time - _0xA6BA, 0.2)
_0x8D31 = Vector3.new(_0x7FB0.X, 0, _0x7FB0.Z).Unit * math.min(_0xDB63(_0x7FB0) / _0x4314, _0x740F)
end
_0xC068 = _0xA6BA - _0x70DA
_0x3E8D = _0xDFF6(_0xC068 + _0xDA71) - _0x87F1
end
end
if not _0xEA49 and os.clock() - _0x7A0A > _0x4E08 * 2 and os.clock() - _0x2F5A > _0x4E08 then_0x1584(_0x19C1)
_0x2F5A = os.clock()
if _0xB6D5 and _0xDB63(_0xB6D5.position - _0x87F1) < 2 then
_0xF413 = _0xA6BA
_0xC068 = _0xA6BA - _0x70DA
_0xEA49 = true
else
_0x9765 = true
end
end
if _0xDB63(_0x3E8D) > 0.05 thenlocal _0xAFA3 = _0xB6D5 ~= nil and _0xC068 >= _0xA6BA or _0xC068 >= _0xCAEBlocal _0xB608 = if _0xAFA3 and _0xDB63(_0x3E8D) < 0.8 then math.clamp(_0xDB63(_0x3E8D) * 10, 3, _0x8F8D)
elseif _0x6F4F and _0xAA4C then math.min(_0xE5B1, _0x54E9) else _0x54E9
_0xAA72(Vector3.new(_0x3E8D.X, 0, _0x3E8D.Z).Unit * _0xB608)
end
else_0xEA49 = true
if _0xB6D5 and not _0x9765 and _0xC068 >= _0xA6BA and _0x87F1.Y > _0xB6D5.position.Y + 3 and os.clock() - _0x2F5A > 0.3 then_0xF413 = _0xB6D5.time
local _0xFF57 = _0x792C(_0xF413)
_0xA6BA = if _0xFF57 then _0xFF57.time else _0xCAEB
end
local _0x862D: Flight? = _0x90D7[_0xC37E(math.max(_0xC068, _0xF413 + 0.001))]
if _0x862D and (_0x862D.first == _0x2829 or (_0x20AC[_0x862D.first].kind =="j"and _0x20AC[_0x862D.first].time > _0xF413)) then_0x862D = nil
end
local _0xB18B = if _0x862D then _0x862D.landing else nil
local _0x3C7C = if _0x862D then _0x20AC[_0x862D.first].time else 0local _0xB091 = if _0x862D then math.min(_0x862D.stop, _0xA6BA) else _0xA6BA
local _0x1C8D = _0xB091
if _0x862D and _0xB18B and not _0xCA4C and _0x20AC[_0xB18B].kind ~="c"then
if not _0x794E[_0xB18B] thenlocal _0x8325, _0x6065 = _0x20AC[_0xB18B], 0
local _0x7678 = math.min(_0xA6BA, _0xCAEB)
while _0x6065 < _0x5971 and _0x8325.time + _0x6065 + 0.03 <= _0x7678 do
local _0x0D45 = _0xDFF6(_0x8325.time + _0x6065 + 0.03)
if _0x20AC[_0xC37E(_0x8325.time + _0x6065 + 0.03)].kind ~="g"or math.abs(_0x0D45.Y - _0x8325.position.Y) > 1.6 or not _0xC29D(_0x0D45) then
break
end
_0x6065 += 0.03
end
_0x794E[_0xB18B] = _0x6065
end
_0xB091 = math.min(math.max(_0xB091, _0x20AC[_0xB18B].time + _0x794E[_0xB18B]), _0xA6BA)
end
local _0x34B2 = 0
if _0xB18B and not _0xCA4C and (_0x20AC[_0xB18B].kind ~="c"or _0xB091 - _0xC068 > 0.2) then
local _0xFDB1 = _0x8DC9.AssemblyLinearVelocity.Y
local _0x535C = _0xFDB1 * _0xFDB1 + 2 * _0x9B43.Gravity * (_0x87F1.Y - _0x20AC[_0xB18B].position.Y)
_0x34B2 = if _0x535C > 0 then (_0xFDB1 + math.sqrt(_0x535C)) / _0x9B43.Gravity else 0
endlocal _0x373A = if _0x34B2 > 0.08 and _0xB091 > _0xC068 then math.clamp((_0x1C8D + (_0xB091 - _0x1C8D) * _0x00E8 - _0xC068) / _0x34B2, _0x641A, _0x0A8E) else 1
_0xC068 = math.min(_0xC068 + _0xEDA4 * _0x373A, _0xB091)
if not _0xB18B and _0xB6D5 and _0xA6BA - _0xC068 < 0.05 and _0x0B77 < 5 and _0xDB63(_0xB6D5.position - _0x87F1) < 2 then
_0xB445 = true
_0x1584(_0x19C1)
end
local _0xCAB9 = math.min(_0xC068 + _0xDA71, _0xB091)
if _0xCA4C then_0xC068 = _0xF413 - _0x70DA
_0xCAB9 = _0xF413 + 0.02
end
local _0x3E8D = _0xDFF6(_0xCAB9) - _0x87F1
if _0xB18B and _0xB091 > _0x3C7C then
_0x3E8D += (_0x43D7(_0xB18B) - _0x20AC[_0xB18B].position) * math.clamp((_0xCAB9 - _0x3C7C) / (_0x1C8D - _0x3C7C), 0, 1)
end
if _0xB18B and _0x20AC[_0xB18B].kind =="c"and _0xC068 >= _0xB091 - 0.06 thenlocal _0x22D3 = _0xB18B
while _0x20AC[_0x22D3 + 1] and _0x22D3 < _0xB18B + 60 and _0xDB63(_0x20AC[_0x22D3].position - _0x20AC[_0xB18B].position) < 1 do
_0x22D3 += 1
end
local _0x94DD = _0x20AC[_0x22D3].position - _0x20AC[_0xB18B].position
local _0xB5F3 = _0x4A66(_0x87F1)
if _0xB5F3 then
_0xEA55(_0x8DC9, _0xB5F3)
_0x3E8D = _0xB5F3 * 1.5
elseif _0xDB63(_0x94DD) > 0.3 then
_0x3E8D += Vector3.new(_0x94DD.X, 0, _0x94DD.Z).Unit * 1.5
end
end
local _0x9516 = _0xDB63(_0x3E8D)
_0x3847 = 0
local _0xBEF7: Vector3? = nil
if _0xB18B and not _0xCA4C and _0x9825 == math.huge and _0x20AC[_0xB18B].kind ~="c"thenlocal _0x6F65 = _0x87F1.Y - _0x20AC[_0xB18B].position.Y
local _0xFDB1 = _0x8DC9.AssemblyLinearVelocity.Y
local _0x535C = _0xFDB1 * _0xFDB1 + 2 * _0x9B43.Gravity * _0x6F65
local _0x1505 = if _0x535C > 0 then (_0xFDB1 + math.sqrt(_0x535C)) / _0x9B43.Gravity else 0
local _0xC3A4 = math.min(_0xDB63(_0x20AC[_0xB18B].position - _0x87F1), _0xDB63(_0x43D7(_0xB18B) - _0x87F1)) - 0.3
if _0x1505 > 0.08 and _0xC3A4 / _0x1505 > _0x740F * _0x4E4C then
local _0x48DE, _0x728B = _0x43D7(_0xB18B) - _0x87F1, _0x20AC[_0xB18B].position - _0x87F1
_0x48DE = if _0xDB63(_0x728B) < _0xDB63(_0x48DE) then _0x728B else _0x48DE
_0xBEF7 = Vector3.new(_0x48DE.X, 0, _0x48DE.Z).Unit
end
if _0x1505 > 0.08 and _0xC3A4 / _0x1505 > _0x740F * 0.97 then
_0x3847 = math.clamp(_0xC3A4 / _0x1505 * 1.12 - _0x740F, 0, _0x2965)
end
end
if _0xCA4C and _0x8D31 and jump_line thenlocal _0xDBE7 = _0x8D31.Unit
local _0x2209 = jump_line - _0x87F1
local _0x1A8E = Vector3.new(_0x2209.X, 0, _0x2209.Z)
_0x1A8E -= _0xDBE7 * _0x1A8E:Dot(_0xDBE7)
_0xAA72(_0x8D31 + _0x1A8E * 6, _0xFFFC)
elseif _0x34B2 > 0.08 then
local _0x2B06, _0x1F21 = math.max(_0xC068 - 0.06, _0x3C7C), math.min(_0xC068 + 0.06, _0xB091)
local _0x0548 = if _0x1F21 - _0x2B06 > 0.02 then (_0xDFF6(_0x1F21) - _0xDFF6(_0x2B06)) / (_0x1F21 - _0x2B06) * _0x373A else Vector3.zero
local _0x38AE = _0xDFF6(_0xC068) - _0x87F1
if _0xB091 > _0x3C7C then
_0x38AE += (_0x43D7(_0xB18B :: _0x3033) - _0x20AC[_0xB18B :: _0x3033].position) * math.clamp((_0xC068 - _0x3C7C) / math.max(_0x1C8D - _0x3C7C, 0.01), 0, 1)
end
local _0x78F6 = _0x0548 + _0x38AE / math.clamp(_0x34B2 * _0xFAD3, _0xDA71, _0x3D13)
_0x78F6 = Vector3.new(_0x78F6.X, 0, _0x78F6.Z)
local _0x6EDE = _0x740F + _0x3847
_0xAA72(if _0xBEF7 then _0xBEF7 * _0x6EDE elseif _0x78F6.Magnitude > _0x6EDE then _0x78F6.Unit * _0x6EDE else _0x78F6, _0xFFFC)
else
_0xAA72(if _0x9516 > 0.05
then Vector3.new(_0x3E8D.X, 0, _0x3E8D.Z).Unit * math.clamp(_0x9516 / math.max(_0xCAB9 - _0xC068, 0.05), 0, _0x740F + _0x3847 + (if _0x9825 == math.huge then _0xFFFC else 0))
else Vector3.zero, _0xFFFC)
end
end
_0xB246 = _0xC068
_0xEDA4 = task.wait()
end
end
local _0x267D ="No recording for this obby"local _0x06C6: { Vector3 } = {}
for _0x2A0C, _0xDD81, _0xB52E in ("505.7,15.6,-27.8;506.1,15.7,-24.1;506.7,15.8,-20.4;507.1,16.0,-16.8;509.0,16.9,-3.9;510.1,18.8,5.5;510.0,23.9,13.3;510.3,32.0,19.0;509.8,40.4,24.0;512.5,48.7,28.4;514.6,57.4,33.1;513.0,65.8,38.3;511.2,74.4,43.6;509.8,82.9,49.5;512.1,91.6,55.7;514.5,100.5,62.1;516.3,109.3,68.6;518.1,118.2,75.1;519.9,127.0,81.5;520.9,135.7,87.8;521.7,143.1,93.0;522.3,150.5,98.5;523.1,157.2,105.4;523.9,163.8,111.7;524.8,170.7,118.1;525.7,177.4,125.0;527.3,185.1,132.4;529.3,191.9,141.3;530.1,198.3,151.4;533.2,204.7,161.1;536.4,208.0,170.5;538.7,210.3,179.7;541.4,211.1,189.2"):gmatch("([^,;]+),([^,;]+),([^,;]+)") do
table.insert(_0x06C6, Vector3.new(tonumber(_0x2A0C) :: _0x3033, tonumber(_0xDD81) :: _0x3033, tonumber(_0xB52E) :: _0x3033))
end
local _0xD95A, _0x8BA4, _0x4157 = 60, 16, 4
local _0x15E2, _0x7838, _0x601A = 1.2, 12, 60local function _0x0375(_0x87F1: Vector3): (_0x3033, _0x3033)
local _0x5FCC, _0x14C3 = 1, math.huge
for _0x05B2, _0x0D45 in _0x06C6 do
local _0x9516 = (_0x0D45 - _0x87F1).Magnitude
if _0x9516 < _0x14C3 then
_0x5FCC, _0x14C3 = _0x05B2, _0x9516
end
end
return _0x5FCC, _0x14C3
endlocal function _0x4BF1(): boolean
local _0x8F43, _0x8DC9 = _0xA834()
if not _0x8F43 or not _0x8DC9 then
return false
end
local _0x6DFF, _0x9516 = _0x0375(_0x8DC9.Position)
if _0x9516 > _0xD95A then
return false
end
local _0x4779 = RaycastParams.new()
_0x4779.FilterType = Enum.RaycastFilterType.Exclude
_0x4779.FilterDescendantsInstances = { _0x8F43 }
_0x4779.RespectCanCollide = true
local _0xBA4C, _0x2B69 = 0, 0
for _0x05B2 = _0x6DFF, math.min(_0x6DFF + 5, #_0x06C6) do
local _0x9D87 = _0x9B43:Raycast(_0x06C6[_0x05B2] + Vector3.new(0, 5, 0), Vector3.new(0, -16, 0), _0x4779)
_0x2B69 += 1
_0xBA4C += if _0x9D87 and math.abs(_0x9D87.Position.Y + 3 - _0x06C6[_0x05B2].Y) < 4 then 1 else 0
end
return _0xBA4C >= math.max(_0x2B69 - 2, 1)
end
local function _0x1F45(_0xB608: _0x3033, _0x22A8: () -> boolean): (boolean, string)
local _0x5CD3, _0xD091 = _0xA834()
if not _0xD091 then
return false,"You are not in play right now"end
local _0xEDB2 = _0x0375(_0xD091.Position)
local _0xC295 = os.clock() + _0x601A
local _0x5FCC, _0x3DA1, _0x87D8, _0x18B4 = math.huge, os.clock(), 0, 1
local _0x6820, _0x5B1D = 0, Vector3.zero
while _0x22A8() do
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
if not _0x8DC9 or not _0x19C1 then
return false,"You died"elseif os.clock() > _0xC295 then
return false,"The way up takes too long"end
local _0x87F1 = _0x8DC9.Positionif (_0x06C6[_0xEDB2] - _0x87F1).Magnitude > _0x8BA4 + _0x4157 * 2 then
local _0x05B2, _0x9516 = _0x0375(_0x87F1)
if _0x9516 > _0xD95A then
return false,"Too far away from the way up"end
if _0x05B2 ~= _0xEDB2 then
_0xEDB2, _0x5FCC, _0x3DA1 = _0x05B2, math.huge, os.clock()
end
end
local _0xA661 = _0x06C6[_0xEDB2]
local _0x3E8D = Vector3.new(_0xA661.X - _0x87F1.X, 0, _0xA661.Z - _0x87F1.Z)
while _0xEDB2 < #_0x06C6 and _0x3E8D.Magnitude < _0x4157 and _0x87F1.Y > _0xA661.Y - 6 do
_0xEDB2 += 1
_0xA661 = _0x06C6[_0xEDB2]
_0x3E8D = Vector3.new(_0xA661.X - _0x87F1.X, 0, _0xA661.Z - _0x87F1.Z)
_0x5FCC, _0x3DA1 = math.huge, os.clock()
end
if _0xEDB2 == #_0x06C6 and _0x3E8D.Magnitude < _0x4157 and _0x87F1.Y > _0xA661.Y - 4 then
return true,"You are on top"end
local _0x9516 = _0x3E8D.Magnitude
if _0x9516 < _0x5FCC - 0.4 then
_0x5FCC, _0x3DA1 = _0x9516, os.clock()
elseif os.clock() - _0x3DA1 > _0x15E2 then_0x87D8 += 1
_0x5FCC, _0x3DA1 = math.huge, os.clock()
if _0x87D8 > _0x7838 then
return false,"Something is in the way"elseif _0x87D8 % 4 == 0 and _0x78D5.catch then
_0x8DC9.CFrame = CFrame.new(_0xA661 + Vector3.new(0, 1.5, 0)) * _0x8DC9.CFrame.Rotation
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
_0x98B2(string.format("stuck on the cliff at place %d, put a bit further", _0xEDB2))
else
_0x18B4 = -_0x18B4
local _0xDBE7 = if _0x9516 > 0.1 then _0x3E8D.Unit else Vector3.zAxis
_0x5B1D, _0x6820 = Vector3.new(_0xDBE7.Z, 0, -_0xDBE7.X) * _0x18B4, os.clock() + 0.5
end
end
local _0xDBE7 = if _0x9516 > 0.1 then _0x3E8D.Unit else Vector3.zero
if os.clock() < _0x6820 then
_0xDBE7 = (_0xDBE7 * 0.4 + _0x5B1D).Unit
end
_0x19C1.WalkSpeed = _0xB608
_0x19C1:MoveTo(_0x87F1 + _0xDBE7 * 6)local _0x73A8 = _0xA661.Y - _0x87F1.Y > math.max(_0x9516, 1) * 0.35
if _0x19C1.FloorMaterial ~= Enum.Material.Air and (_0x73A8 or os.clock() < _0x6820) then
_0x1584(_0x19C1)
end
task.wait()
end
return false,"Stopped"endlocal _0x8917 = 30
local function _0x9449(): Vector3?
local _0x5CD3, _0x8DC9 = _0xA834()
return if _0x8DC9 then _0x8DC9.Position else nil
end
local function _0x2F85(_0x22A8: () -> boolean): (boolean, string)
local _0x19C1 = _0xCA81()
if not _0x19C1 then
return false,"You are not in play right now"end
local _0x5600 = _0x19C1.WalkSpeedlocal _0xE0B8 = math.max(_0x1C5D, math.min(_0x5600, 18))
_0xFAC4.is_held, _0x78D5.is_playing = true, true
_0xE5F1.max_drop = 300
_0x19C1.WalkSpeed = _0xE0B8
local _0xC295 = os.clock() + _0x8917
local function _0x7CCD(): boolean
return _0x22A8() and os.clock() < _0xC295
end
local _0x5C87 = _0x8E20()
local _0x83A1, _0xEB22, _0x693B = true, false,""if _0xE5F1.get_height_over_finish() <= 40 or select(2, _0x0375((_0x9449() or _0x06C6[1]) :: Vector3)) < _0x8BA4 then
local _0x7EE9, _0x498B = pcall(_0x4BF1)
if _0x7EE9 and _0x498B then
_0x78D5.on_status("Playing Cliff Diving","Up the cliff like your recording")
local _0x71E5, _0x407F, _0x8400 = pcall(_0x1F45, _0xE0B8, _0x22A8)
_0x98B2("cliff diving, the way up: ".. tostring(if _0x71E5 then _0x8400 else _0x407F))
_0xC295 = os.clock() + _0x8917
end
end
if _0xE5F1.get_height_over_finish() > 40 then
_0x78D5.on_status("Playing Cliff Diving","Runs to the edge and dives onto the finish")
_0x83A1, _0xEB22, _0x693B = pcall(_0xE5F1.dive_to_finish, _0xE0B8, _0x7CCD)
_0xEB22 = _0x83A1 and _0xEB22
_0x98B2("cliff diving by jumping: ".. tostring(if _0x83A1 then _0x693B else _0xEB22))
else
_0x78D5.on_status("Playing Cliff Diving","Looks for a way over the platforms")
local _0x2A5C = if _0x78D5.catch then _0x2C80(_0x7CCD) else function() end
_0x83A1, _0xEB22, _0x693B = pcall(_0xE5F1.walk_obby, _0x7CCD)
_0x2A5C()
_0xEB22 = _0x83A1 and _0xEB22
_0x98B2("cliff diving on foot: ".. tostring(if _0x83A1 then _0x693B else _0xEB22))
end
if not _0xEB22 and _0x22A8() then
_0x78D5.on_status("Playing Cliff Diving","That did not work, so it glides to the finish")
_0x83A1, _0xEB22, _0x693B = pcall(_0xE5F1.glide_to_finish, _0x22A8)
_0x98B2("cliff diving through the air: ".. tostring(if _0x83A1 then _0x693B else _0xEB22))
_0xEB22 = _0x83A1 and _0xEB22
end
if _0xEB22 then
_0xE5F1.step_on_finish(_0x22A8)
end
_0x5C87()
_0xE5F1.max_drop = 40
_0xFAC4.is_held, _0x78D5.is_playing = false, false
if _0x19C1.Parent then
_0x19C1.WalkSpeed = _0x5600
end
return _0xEB22 == true, tostring(_0x693B)
end
function _0x78D5.play(_0x22A8: () -> boolean): (boolean, string)
local _0xC14E, _0x259C = pcall(_0xC7AF)
if _0xC14E and #_0x259C == 0 then
local _0x1ED2, _0xA1C4 = _0xA93B()
if _0x1ED2 and _0xA1C4:lower():find("cliff div") then
return _0x2F85(_0x22A8)
end
end
if not _0xC14E or #_0x259C == 0 then
return false, if _0xC14E then _0x267D else tostring(_0x259C)
end
local _0x5CD3, _0x8689 = _0xA93B()
local _0xEB22, _0x693B = false,""for _0x3033, _0x894B in _0x259C do
_0x98B2(string.format("%s with %s, choice %d of %d (%d%% of the map matches)", _0x8689, _0x894B.recording.title, _0x3033, #_0x259C, _0x894B.share * 100))
_0xEB22, _0x693B = _0x25C3(_0x894B, if _0x3033 < #_0x259C then _0xF1EC else _0xB29D, _0x22A8)
_0x98B2("result: ".. _0x693B)
if _0xEB22 or not _0x22A8() then
break
end
end
if _0xEB22 and _0xA93B() then
_0xE5F1.step_on_finish(_0x22A8)
end
return _0xEB22, _0x693B
endlocal _0xE244: Instance?, seen_since = nil, 0
local function _0xA833(_0x22A8: () -> boolean)
if _0xE244 and _0xE244 == _0xA93B() and os.clock() - seen_since > _0xBD06 * 2 thenreturn
end
local _0x3EFE, _0x85C7, _0xF91B = os.clock(), -1, os.clock()
while _0x22A8() and os.clock() - _0x3EFE < _0x06FB do
local _0xC14E, _0x259C = pcall(_0xC7AF)
if _0xC14E and #_0x259C > 0 then
return
end
local _0x1ED2 = _0xA93B()
local _0xBC6B = if _0x1ED2 then #_0x1ED2:GetDescendants() else 0
if _0xBC6B ~= _0x85C7 then
_0x85C7, _0xF91B = _0xBC6B, os.clock()
elseif _0xBC6B > 5 and os.clock() - _0xF91B > _0xBD06 then
return
end
_0x78D5.on_status("Waiting for the map","It is still loading")
task.wait(0.5)
end
end
local function _0x9033(_0x22A8: () -> boolean): (boolean, string)
_0xA833(_0x22A8)
local _0xEB22, _0x693B = false,""for _0x5CD3 = 1, _0xB492 do
_0xEB22, _0x693B = _0x78D5.play(_0x22A8)
if _0xEB22 or _0x693B == _0x267D or not _0x22A8() then
break
end
_0x78D5.on_status("Trying again", _0x693B)
task.wait(1.5)
end
local _0x5CD3, _0x59CC, _0x05DF = _0xA93B()
if not _0xEB22 and _0x22A8() and _0x05DF =="Obby"and not _0x01C7(_0x59CC, {"grandma","grandmas","footstep","footsteps"}) then
_0x98B2("walks without a recording: ".. _0x693B)
_0x78D5.on_status("Finding a way", _0x59CC .." | no recording that works")
local _0x19C1 = _0xCA81()
local _0x5600 = if _0x19C1 then _0x19C1.WalkSpeed else _0x1C5D
if _0x19C1 and _0x5600 > 0 then
_0xFAC4.is_held = true
_0x19C1.WalkSpeed = _0x1C5D
end
local _0x2A5C = if _0x78D5.catch then _0x2C80(_0x22A8) else function() end
local _0xA96F, _0x14EF, _0x1436 = pcall(_0xE5F1.walk_obby, _0x22A8)
_0x2A5C()
_0xEB22, _0x693B = _0xA96F and _0x14EF, tostring(if _0xA96F then _0x1436 else _0x14EF)
_0xFAC4.is_held = false
if _0x19C1 and _0x19C1.Parent and _0x5600 > 0 then
_0x19C1.WalkSpeed = _0x5600
end
_0x98B2("result: ".. _0x693B)
if _0xEB22 then
_0xE5F1.step_on_finish(_0x22A8)
end
end
return _0xEB22, _0x693B
end_0xE5F1.replay = _0x78D5.playfunction _0x78D5.play_to_task(_0x22A8: () -> boolean): boolean
if _0xE5F1.solve_push and _0xE5F1.has_push() then
_0x78D5.on_status("Playing Block Push","Breaks the barriers and pushes the block to the finish")
_0xE5F1.solve_push(_0x22A8)
return true
end
local _0xC14E, _0x259C = pcall(_0xC7AF)
local _0xE485 = nil
for _0x5CD3, _0x894B in if _0xC14E then _0x259C else {} do
_0xE485 = _0xE485 or _0x78D5.on_arrival[(_0x894B.recording.title:gsub(" %d+$",""))]
end
if not _0xE485 then
return false
end
if _0x9033(_0x22A8) then
_0xE485(_0x22A8)
end
return true
end
_0xE5F1.replay_to_task = _0x78D5.play_to_task
local _0x367B = 6function _0x78D5.recover(_0x693B: string)
_0xFAC4.is_held, _0x78D5.is_playing = false, false
local _0x19C1 = _0xCA81()
if _0x19C1 then
_0x19C1.AutoRotate = true
end
_0x98B2("error: ".. _0x693B)
end
local _0x2ED1 = 16
local _0xA6CE = 6
local _0xFB25 = 0.35
local _0x8216 = 6
local _0x9107 = { _0x87F1 = nil :: Vector3?, since = 0, scanned = nil :: Vector3?, again_at = math.huge, wait = 1 }local function _0xB390(): boolean
local _0x5CD3, _0x8DC9 = _0xA834()
if not _0x8DC9 then
_0x9107.position = nil
return false
end
if not _0x9107.position or (_0x8DC9.Position - _0x9107.position).Magnitude > 1 then
_0x9107.position, _0x9107.since = _0x8DC9.Position, os.clock()
return false
elseif os.clock() - _0x9107.since < _0xFB25 then
return false
end
if _0x9107.scanned and (_0x8DC9.Position - _0x9107.scanned).Magnitude < _0x8216 then
if os.clock() < _0x9107.again_at then
return false
end
_0x9107.wait = math.min(_0x9107.wait * 1.5, _0xA6CE)
else
_0x9107.wait = 1
end
_0x9107.scanned = _0x8DC9.Position
_0x78D5.only_near = true
local _0xC14E, _0x259C = pcall(_0xC7AF)
_0x78D5.only_near = false
for _0x5CD3, _0x894B in if _0xC14E then _0x259C else {} do
local _0x38AE = _0x894B.offset - _0x8DC9.Position
if _0x38AE.Magnitude < _0x2ED1 and math.abs(_0x38AE.Y) < 6 then
return true
end
end
_0x9107.again_at = os.clock() + _0x9107.wait
return false
end
local _0x0DD4 ="AliTRDAutoplay.txt"local _0xCAF1 ="AliTRDSpeed.txt"function _0x78D5.get_speed(): _0x3033
return _0x1C5D
end
function _0x78D5.set_speed(_0xB608: _0x3033)
_0x1C5D = math.clamp(math.round(_0xB608), _0x5112, _0x9915)
if writefile then
pcall(writefile, _0xCAF1, tostring(_0x1C5D))
end
end
pcall(function()
if readfile and isfile and isfile(_0xCAF1) then
_0x1C5D = math.clamp(math.round(tonumber(readfile(_0xCAF1)) or _0x5112), _0x5112, _0x9915)
end
end)
function _0x78D5.was_on(): boolean
local _0xEB22, _0x8882 = pcall(function()
return if readfile and isfile and isfile(_0x0DD4) then readfile(_0x0DD4) else""end)return not (_0xEB22 and tostring(_0x8882):find("off") ~= nil)
end
function _0x78D5.remember(enabled: boolean)
if writefile then
pcall(writefile, _0x0DD4, if enabled then"on"else"off")
end
end
function _0x78D5.set(enabled: boolean)
_0x78D5.enabled = enabled
_0x9107.position, _0x9107.scanned = nil, nil
_0x78D5.run_id += 1
if not enabled then
_0x78D5.on_status("Off","Turn it on and it plays the obbies for you")
return
end
local _0xC1F1 = _0x78D5.run_id
task.spawn(function()
local _0xB78B: Instance?, _0x71A5 = nil,""local _0x571F, _0x40D2 = 0, nil :: Instance?local _0xEA46: Instance? = nil
local _0x0590 = -math.huge
local function _0xD08E()
while _0x78D5.enabled and _0x78D5.run_id == _0xC1F1 do
local _0x1ED2, _0x59CC = _0xA93B()
if _0xE244 ~= _0x1ED2 then
_0xE244, seen_since = _0x1ED2, os.clock()
end
local function _0x22A8(): boolean
local _0xDFD2, _0xFD6B = _0xA93B()
return _0x78D5.enabled and _0x78D5.run_id == _0xC1F1 and not _0xE5F1.enabled and not (_0xE5F1.plays_final and _0x81CC())
and not _0xE5F1.is_explaining() and _0xDFD2 == _0x1ED2 and _0xFD6B == _0x59CC
and (_0xBA74(_0x0FB9.Name) ~= nil or (_0x1ED2 ~= nil and _0xEA46 == _0x1ED2))
end
if _0x1ED2 and _0xEA46 ~= _0x1ED2 and _0xBA74(_0x0FB9.Name) == nil and not _0xE5F1.is_explaining() and _0xB390() then
_0xEA46 = _0x1ED2
end
if _0xE5F1.enabled then
_0x78D5.on_status("Waiting","Auto Farm is playing")
elseif _0xE5F1.plays_final and _0x81CC() then
_0x78D5.on_status("Waiting","Final Challenge is playing")
elseif _0x1ED2 and _0xE5F1.is_explaining() then
_0xB78B = nil
_0xE5F1.can_move()
_0x78D5.on_status("Waiting for the start","The host is still explaining ".. _0x59CC)
_0x78D5.get_ready()
elseif not _0x1ED2 and #_0xFE55() > 0 then_0xB78B = nil
if _0xB390() then
local _0x83A1, _0xEB22, _0x693B = pcall(_0x78D5.play, function()
return _0x78D5.enabled and _0x78D5.run_id == _0xC1F1 and not _0xE5F1.enabled and _0xA93B() == nil
end)
if not _0x83A1 then
_0x78D5.recover(tostring(_0xEB22))
end
if not _0x78D5.enabled or _0x78D5.run_id ~= _0xC1F1 then
break
end
_0x78D5.on_status(if _0x83A1 and _0xEB22 then"Finished"else"Not finished", tostring(if _0x83A1 then _0x693B else"Something went wrong"))local _0x5CD3, _0x8DC9 = _0xA834()
_0x9107.position, _0x9107.scanned = nil, if _0x8DC9 and not (_0x83A1 and _0xEB22) then _0x8DC9.Position else nil
_0x9107.again_at = math.huge
task.wait(1)
elseif os.clock() - _0x9107.since > _0xFB25 then
_0x78D5.on_status("Waiting","Stand at the start of an obby and it goes by itself")
end
elseif not _0x1ED2 or not _0x22A8() then
_0xB78B = nil
_0x78D5.on_status("Waiting","Plays as soon as you are in an obby")
elseif _0xB78B ~= _0x1ED2 or _0x71A5 ~= _0x59CC then
if _0xE5F1.can_move() then
_0xB78B, _0x71A5 = _0x1ED2, _0x59CC
_0x0590 = os.clock()
if _0x40D2 ~= _0x1ED2 then
_0x571F, _0x40D2 = 0, _0x1ED2
end
_0x571F += 1
if _0x571F == 1 then
local _0xBBDF, _0xEDA4 = _0xE5F1.get_start_sign()
if _0xBBDF ~=""then
_0x98B2(string.format("%s starts: %s, %.1f s after the host | %s", _0x59CC, _0xBBDF, _0xEDA4, _0xE5F1.get_start_log()))
end
endlocal _0xC243, _0x16D7 = pcall(_0x78D5.play_to_task, _0x22A8)
if not _0xC243 then
_0x78D5.recover(tostring(_0x16D7))
_0xB78B = if _0x571F < _0x367B then nil else _0xB78B
task.wait(1)
elseif not _0x16D7 then
local _0x83A1, _0xEB22, _0x693B = pcall(_0x9033, _0x22A8)
if not _0x83A1 then
_0x78D5.recover(tostring(_0xEB22))
_0xEB22, _0x693B = false,"Something went wrong"end
if not _0xEB22 and _0x22A8() and _0x571F < _0x367B then_0xB78B = nil
_0x78D5.on_status("Trying again", _0x693B)
task.wait(1.5)
continue
end
if _0x78D5.run_id ~= _0xC1F1 then
break
end
_0x0590 = os.clock()
local _0x5CD3, _0xF5AB = _0xA834()
_0x9107.position, _0x9107.scanned, _0x9107.again_at = nil, if _0xF5AB then _0xF5AB.Position else nil, math.huge
_0x78D5.on_status(if _0xEB22 then"Finished"else"Not finished", if _0xEB22 then _0x59CC else _0x693B)
if _0xEB22 thentask.wait(2)
if _0x22A8() then
_0xE5F1.step_on_finish(_0x22A8)
end
end
if not _0xEB22 and _0xE5F1.is_explaining() then_0xB78B = nil
end
end
else
_0x78D5.on_status("Waiting for the start", _0x59CC)
_0x78D5.get_ready()
end
elseif os.clock() - _0x0590 > 3 and _0xB390() then_0xB78B = nil
if os.clock() - _0x0590 > 12 then
_0x571F = 0
end
elseif os.clock() - _0x0590 > 3 then
_0x78D5.on_status("Waiting","Done with ".. _0x59CC ..". The next round goes by itself")
end
task.wait()
end
endwhile _0x78D5.enabled and _0x78D5.run_id == _0xC1F1 do
local _0x83A1, _0x693B = pcall(_0xD08E)
if _0x83A1 then
break
end
_0x78D5.recover("while waiting: ".. tostring(_0x693B))
task.wait(0.5)
end
end)
endfunction _0x78D5.play_once()
if _0x78D5.enabled then
if _0x78D5.is_playing then
return
end
elseif _0x78D5.is_playing then
_0x78D5.run_id += 1
return
end
_0x78D5.run_id += 1
local _0xC1F1 = _0x78D5.run_id
task.spawn(function()
_0x78D5.on_status("Looking at the map","Takes a moment")
local _0xC243, _0xEB22, _0x693B = pcall(_0x78D5.play, function()
return _0x78D5.run_id == _0xC1F1
end)
if not _0xC243 then
_0xFAC4.is_held, _0x78D5.is_playing = false, false
end
_0x78D5.on_status(if _0xC243 and _0xEB22 then"Finished"else"Not finished", tostring(if _0xC243 then _0x693B else _0xEB22))
if _0x78D5.enabled and _0x78D5.run_id == _0xC1F1 thentask.wait(1)
if _0x78D5.enabled and _0x78D5.run_id == _0xC1F1 then
_0x78D5.set(true)
end
end
end)
endlocal _0x6A7F ="AliTRDRuns.txt"local _0xADF5 = 0.1
local _0xEF63 = 5 * 60
local _0x1542 = 2
local _0x97A4 = 25
local _0x3BFC = 14
local _0x1CC7 = 60
local _0x7F5A = 40
local _0x2AD0 = {
is_recording = false, _0x03CA ="", on_status = function(_0x5CD3: string, _0x5CD3: string) end, on_stop = function() end, on_change = function() end,
}
_0x78D5.recorder = _0x2AD0
type Take = { _0x20AC: { Point }, _0xF51F: { [BasePart]: Vector3 }, _0x3EFE: _0x3033, _0xB6D5: _0x3033, _0xB608: _0x3033 }
local _0x701F: Take? = nil
local _0x4679: { RBXScriptConnection } = {}
local function _0xAC7E(_0x0260: _0x3033): string
return (string.format("%.2f", _0x0260):gsub("%.?0+$",""):gsub("^%-0$","0"))
endlocal function _0x555A(_0x0548: Source): string
return table.concat({ _0x0548.title, _0xAC7E(_0x0548.jump or 0), _0xAC7E(_0x0548.speed or 0), _0x0548.anchors, _0x0548.path },"|")
end
local function _0x1F58(_0x21CB: string): Source?
local _0x247B = _0x21CB:gsub("[\r\n]",""):split("|")
local _0xB6D5, _0xB608 = tonumber(_0x247B[2]), tonumber(_0x247B[3])
if #_0x247B ~= 5 or not _0xB6D5 or not _0xB608 then
return nil
end
local _0x0548 = { _0x03CA = _0x247B[1], _0xB6D5 = math.clamp(_0xB6D5, 20, 300), _0xB608 = math.clamp(_0xB608, 10, 200), _0x0939 = _0x247B[4], _0x69E0 = _0x247B[5], _0x856D = true }
local _0xEB22, _0x9CCE = pcall(_0xF78B, _0x0548)
return if _0xEB22 and #_0x9CCE.points > 5 and #_0x9CCE.anchors > 0 then _0x0548 else nil
end
local function _0x2B6F(): boolean
local _0x4231 = {}
for _0x5CD3, _0x0548 in _0x66B9 do
table.insert(_0x4231, _0x555A(_0x0548))
end
_0x78D5.forget_fits()
_0x2AD0.on_change()
return writefile ~= nil and pcall(writefile, _0x6A7F, table.concat(_0x4231,"\n"))
end
local function _0x315F(_0x78F6: string): string
local _0x8325 = _0x78F6:gsub("[|\r\n]"," "):match("^%s*(.-)%s*$") :: string
_0x8325 = if _0x8325 ==""then"My run"else _0x8325:sub(1, 40)
local _0x03CA, _0x3033 = _0x8325, 1
local _0xDFD7 = true
while _0xDFD7 do
_0xDFD7 = false
for _0x5CD3, _0x0548 in _0x66B9 do
_0xDFD7 = _0xDFD7 or _0x0548.title == _0x03CA
end
if _0xDFD7 then
_0x3033 += 1
_0x03CA = _0x8325 .." ".. _0x3033
end
end
return _0x03CA
endlocal function _0x1D17(_0xF51F: { [BasePart]: Vector3 }): (Instance?, string)
local _0x6AE5, _0x8689 = _0xA93B()
if _0x6AE5 then
return _0x6AE5, _0x8689
end
local _0x5FCC: Instance?, best_count = nil, 0
for _0x5CD3, _0x1ED2 in _0xFE55() do
local _0x85C7 = 0
for _0x628C in _0xF51F do
_0x85C7 += if _0x628C:IsDescendantOf(_0x1ED2) then 1 else 0
end
if _0x85C7 > best_count then
_0x5FCC, best_count = _0x1ED2, _0x85C7
end
end
return _0x5FCC, if _0x5FCC then (_0x5FCC.Name:gsub("(%l)(%u)","%1 %2")) else""end
local function _0x216B(_0x628C: BasePart, _0x6605: Vector3): string
local _0x10FC, _0xF897, _0xC8AA ="R", Vector3.xAxis, -1
for _0x18B4, _0xC95A in { R = _0x628C.CFrame.RightVector, U = _0x628C.CFrame.UpVector, L = _0x628C.CFrame.LookVector } do
if _0xDB63(_0xC95A) > _0xC8AA + 0.001 then
_0x10FC, _0xF897, _0xC8AA = _0x18B4, _0xC95A, _0xDB63(_0xC95A)
end
end
local _0x87F1, _0x6A33 = _0x628C.Position - _0x6605, _0x628C.Size
return table.concat({
(_0x628C.Name:gsub("[,;|\r\n]"," ")), _0xAC7E(_0x87F1.X), _0xAC7E(_0x87F1.Y), _0xAC7E(_0x87F1.Z),
_0xAC7E(_0x6A33.X), _0xAC7E(_0x6A33.Y), _0xAC7E(_0x6A33.Z), _0x10FC,
string.format("%.4f", math.atan2(_0xF897.X, _0xF897.Z)), _0xAC7E(_0xF897.Y),
},",")
endlocal function _0x2F34(_0xC243: Take): (Source?, string)
local _0x20AC = _0xC243.points
while #_0x20AC > 1 and _0x20AC[#_0x20AC].kind =="a"do
table.remove(_0x20AC)
end
if #_0x20AC < 10 or _0x20AC[#_0x20AC].time - _0x20AC[1].time < _0x1542 then
return nil,"That was too short"end
local _0x1ED2, _0xA1C4 = _0x1D17(_0xC243.floors)
if not _0x1ED2 then
return nil,"You were not on an obby"end
local _0x6605 = _0x20AC[1].position
local function _0x34C7(_0x628C: BasePart): booleanreturn _0x628C:IsDescendantOf(_0x1ED2) and _0x628C.Anchored and not _0x628C:FindFirstChildWhichIsA("TouchTransmitter") and not _0xA359(_0x628C)
end
local _0x0939: { BasePart } = {}
local _0x4A51: { [BasePart]: boolean } = {}
for _0x628C, first_place in _0xC243.floors do
if #_0x0939 < _0x1CC7 and _0x34C7(_0x628C) and (_0x628C.Position - first_place).Magnitude < 0.05 then
_0x4A51[_0x628C] = true
table.insert(_0x0939, _0x628C)
end
end
if #_0x0939 < _0x3BFC thenlocal _0xFDB3: { { _0x628C: BasePart, _0x85C7: _0x3033 } } = {}
local _0x44E4: { [string]: _0x3033 } = {}
local function _0xC700(_0x628C: BasePart): string
return _0x628C.Name .. _0xAC7E(_0x628C.Size.X) ..",".. _0xAC7E(_0x628C.Size.Y) ..",".. _0xAC7E(_0x628C.Size.Z)
end
for _0x5CD3, _0x628C in _0x1ED2:GetDescendants() do
if _0x628C:IsA("BasePart") and not _0x4A51[_0x628C] and _0x34C7(_0x628C) then
_0x44E4[_0xC700(_0x628C)] = (_0x44E4[_0xC700(_0x628C)] or 0) + 1
for _0x05B2 = 1, #_0x20AC, 10 do
if (_0x20AC[_0x05B2].position - _0x628C.Position).Magnitude < _0x7F5A then
table.insert(_0xFDB3, { _0x628C = _0x628C, _0x85C7 = 0 })
break
end
end
end
end
for _0x5CD3, _0xF2E5 in _0xFDB3 do
_0xF2E5.count = _0x44E4[_0xC700(_0xF2E5.part)]
end
table.sort(_0xFDB3, function(_0x4EE4, _0x0D63)
return _0x4EE4.count < _0x0D63.count
end)
for _0x5CD3, _0xF2E5 in _0xFDB3 do
if #_0x0939 >= _0x3BFC then
break
end
table.insert(_0x0939, _0xF2E5.part)
end
end
if #_0x0939 < 3 then
return nil,"This map has nothing to recognize it by"end
local _0x2717, _0xF9EC = {}, {}
for _0x5CD3, _0x628C in _0x0939 do
table.insert(_0x2717, _0x216B(_0x628C, _0x6605))
end
local _0xCAEB, _0x8F98, _0x2FA5, _0xF58B = math.round(_0x20AC[1].time * 100), 0, 0, 0
for _0x5CD3, _0x4CB4 in _0x20AC do
local _0x3E8D = _0x4CB4.position - _0x6605
local _0xB246, _0x2A0C, _0xDD81, _0xB52E = math.round(_0x4CB4.time * 100), math.round(_0x3E8D.X * 20), math.round(_0x3E8D.Y * 20), math.round(_0x3E8D.Z * 20)
table.insert(_0xF9EC, _0x4CB4.kind .. table.concat({ _0xB246 - _0xCAEB, _0x2A0C - _0x8F98, _0xDD81 - _0x2FA5, _0xB52E - _0xF58B }," "))
_0xCAEB, _0x8F98, _0x2FA5, _0xF58B = _0xB246, _0x2A0C, _0xDD81, _0xB52E
end
return {
_0x03CA = _0x315F(if _0x2AD0.title ~=""then _0x2AD0.title else _0xA1C4), _0xB6D5 = _0xC243.jump, _0xB608 = _0xC243.speed,
_0x0939 = table.concat(_0x2717,";"), _0x69E0 = table.concat(_0xF9EC,";"), _0x856D = true,
},""end
local function _0x9955(_0x19C1: Humanoid)
_0x701F = {
_0x20AC = {}, _0xF51F = {}, _0x3EFE = os.clock(), _0xB608 = 0,
_0xB6D5 = if _0x19C1.UseJumpPower then _0x19C1.JumpPower else math.sqrt(2 * _0x9B43.Gravity * _0x19C1.JumpHeight),
}
end
function _0x2AD0.stop(should_save: boolean)
if not _0x2AD0.is_recording then
return
end
_0x2AD0.is_recording = false
for _0x5CD3, connection in _0x4679 do
connection:Disconnect()
end
table.clear(_0x4679)
local _0xC243 = _0x701F
_0x701F = nil
if should_save and _0xC243 then
local _0xEB22, _0x0548, _0x910D = pcall(_0x2F34, _0xC243)
if _0xEB22 and _0x0548 then
table.insert(_0x66B9, _0x0548)
local _0xADA8 = _0x2B6F()
local _0x1505 = _0xC243.points[#_0xC243.points].time - _0xC243.points[1].time
_0x2AD0.on_status("Saved ".. _0x0548.title, string.format("%.1f seconds. ", _0x1505)
.. (if _0xADA8 then"Turn on My Recordings First to always use it"else"Your executor cannot save files, so it is gone when you leave"))
else
_0x2AD0.on_status("Not saved", tostring(if _0xEB22 then _0x910D else _0x0548))
end
else
_0x2AD0.on_status("Not saved","Recording stopped")
end
_0x2AD0.on_stop()
end
function _0x2AD0.start(): boolean
if _0xFAC4.noclip or _0xFAC4.infinite_jump then
_0x2AD0.on_status("Turn off Noclip and Infinite Jump","Autoplay cannot copy those")
return false
end
local _0x8F43, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
if not _0x8F43 or not _0x8DC9 or not _0x19C1 then
_0x2AD0.on_status("Not recording","You are not in play right now")
return false
elseif #_0xFE55() == 0 then
_0x2AD0.on_status("Not recording","Go to an obby first")
return false
end
_0x2AD0.is_recording = true
_0x9955(_0x19C1)
_0x2AD0.on_status("Recording","Play the obby, then turn it off")
local _0x0515 = _0x8DC9.Position
local _0x311D: BasePart?, last_trigger_at = nil, -math.huge
local _0xB449 = 0
local _0xD5A5 = RaycastParams.new()
_0xD5A5.FilterType = Enum.RaycastFilterType.Exclude
_0xD5A5.FilterDescendantsInstances = { _0x8F43 }
table.insert(_0x4679, _0x19C1.StateChanged:Connect(function(_0x5CD3: any, _0x572F: any)
if _0x701F and _0x572F == Enum.HumanoidStateType.Jumping then
table.insert(_0x701F.points, { _0x5184 ="j", _0xB246 = os.clock() - _0x701F.started, _0x87F1 = _0x8DC9.Position })
end
end))
table.insert(_0x4679, _0x19C1.Touched:Connect(function(_0x628C: BasePart)
if _0x628C:FindFirstChildWhichIsA("TouchTransmitter") then
_0x311D, last_trigger_at = _0x628C, os.clock()
end
end))
table.insert(_0x4679, _0xEBE5.Heartbeat:Connect(function()
local _0x5EF4 = _0x701F
if not _0x5EF4 then
return
elseif not _0x8DC9.Parent or _0x19C1.Health <= 0 then
task.defer(_0x2AD0.stop, false)
return
end
local _0x87F1 = _0x8DC9.Position
if (_0x87F1 - _0x0515).Magnitude > _0x97A4 thenlocal _0xE8D8 = _0x311D ~= nil and not _0xA359(_0x311D) and os.clock() - last_trigger_at < 5
_0x0515 = _0x87F1
if _0xE8D8 then
task.defer(_0x2AD0.stop, true)
else
_0x9955(_0x19C1)
_0x2AD0.on_status("You fell, it starts over","Play it again from the start")
end
return
end
_0x0515 = _0x87F1
local _0xB246 = os.clock() - _0x5EF4.started
if _0xB246 > _0xEF63 then
task.defer(_0x2AD0.stop, true)
return
elseif os.clock() < _0xB449 or _0x8DC9.Anchored then
return
end
_0xB449 = os.clock() + _0xADF5
local _0x372D = _0x19C1:GetState() == Enum.HumanoidStateType.Climbing
local _0x5184 = if _0x372D then"c"elseif _0x19C1.FloorMaterial ~= Enum.Material.Air then"g"else"a"local _0x20AC = _0x5EF4.points
local _0x1972 = _0x20AC[#_0x20AC]
if #_0x20AC == 0 and _0x5184 ~="g"then
return
elseif _0x1972 and _0x1972.kind ~="j"and (_0x1972.position - _0x87F1).Magnitude < 0.05 thenreturn
end
if _0x1972 then
_0x5EF4.speed = math.max(_0x5EF4.speed, math.min(_0x19C1.WalkSpeed, 200))
end
table.insert(_0x20AC, { _0x5184 = _0x5184, _0xB246 = _0xB246, _0x87F1 = _0x87F1 })
local _0x9D87 = _0x9B43:Raycast(_0x87F1, Vector3.new(0, -4.5, 0), _0xD5A5)
local _0xB4B8 = _0x9D87 and _0x9D87.Instance :: any
if _0xB4B8 and not _0x5EF4.floors[_0xB4B8] and not _0x5C97(_0xB4B8) then
_0x5EF4.floors[_0xB4B8] = _0xB4B8.Position
end
_0x2AD0.on_status("Recording", string.format("%.0f seconds. Turn it off to save", _0xB246 - _0x20AC[1].time))
end))
return true
end
function _0x2AD0.get_titles(): { string }
local _0x14A6 = {}
for _0x05B2 = #_0x66B9, 1, -1 do
table.insert(_0x14A6, _0x66B9[_0x05B2].title)
end
return _0x14A6
end
function _0x2AD0.delete(_0x03CA: string): boolean
for _0x05B2, _0x0548 in _0x66B9 do
if _0x0548.title == _0x03CA then
table.remove(_0x66B9, _0x05B2)
_0x2B6F()
return true
end
end
return false
end
function _0x2AD0.get_text(_0x03CA: string): string?
for _0x5CD3, _0x0548 in _0x66B9 do
if _0x0548.title == _0x03CA then
return _0x555A(_0x0548)
end
end
return nil
end
function _0x2AD0.add(_0x8882: string): string?
local _0x0548 = _0x1F58(_0x8882)
if not _0x0548 then
return nil
end
_0x0548.title = _0x315F(_0x0548.title)
table.insert(_0x66B9, _0x0548)
_0x2B6F()
return _0x0548.title
end
if readfile and isfile then
local _0xEB22, _0x8882 = pcall(function()
return if isfile(_0x6A7F) then readfile(_0x6A7F) else""end)
for _0x5CD3, _0x21CB in (if _0xEB22 then _0x8882 else""):split("\n") do
local _0x0548 = _0x1F58(_0x21CB)
if _0x0548 then
table.insert(_0x66B9, _0x0548)
end
end
end
function _0x78D5.get_titles(): string
local _0x14A6 = {"Cliff Diving"}
for _0x5CD3, _0x30A5 in _0x104E do
if not table.find(_0x14A6, _0x30A5.title) then
table.insert(_0x14A6, _0x30A5.title)
end
end
table.sort(_0x14A6)
return table.concat(_0x14A6,", ")
end
endlocal function _0x4082(_0x83B8: Instance, _0x628C: BasePart, _0x8882: string, _0x5582: Color3): (Highlight, BillboardGui, TextLabel)
local _0xECDA = if gethui then gethui() else _0x0FB9:FindFirstChild("PlayerGui")
local _0xD304 = Instance.new("Highlight")
_0xD304.Adornee, _0xD304.FillColor, _0xD304.OutlineColor = _0x83B8, _0x5582, _0x5582
_0xD304.FillTransparency = 0.6
_0xD304.Parent = _0xECDA
local _0x57D5 = Instance.new("BillboardGui")
_0x57D5.Adornee, _0x57D5.AlwaysOnTop = _0x628C, true
_0x57D5.Size = UDim2.fromOffset(120, 30)
local _0xCC99 = Instance.new("TextLabel")
_0xCC99.BackgroundTransparency, _0xCC99.Size = 1, UDim2.fromScale(1, 1)
_0xCC99.Font, _0xCC99.TextSize, _0xCC99.TextColor3, _0xCC99.Text = Enum.Font.GothamBold, 18, _0x5582, _0x8882
_0xCC99.TextStrokeTransparency = 0.3
_0xCC99.Parent = _0x57D5
_0x57D5.Parent = _0xECDA
return _0xD304, _0x57D5, _0xCC99
endlocal _0x4699 = {
pushing = false, _0xC1F1 = 0, showing = false, _0x858C = 0,
_0x9FD7 = function(_0x5CD3: Instance, _0x5CD3: Instance): _0x3033 return 0 end,
manual_block = nil :: BasePart?, manual_goal = nil :: Vector3?, manual_map = nil :: Instance?,
on_status = function(_0x5CD3: string, _0x5CD3: string) end,
}
do
local _0xBB82 = {"block","crate","box","cube","boulder","push","pushable"}
local _0x83D7 = {"goal","finish","target","button","plate","pad","zone","socket","slot","destination","spot","hole","end"}
local _0xBAC7 = 1.5
local _0x7B2B = 60
local _0xB367 = 60
local _0x84C3 = 1.8
local _0xB543 = 3
local _0x9632 = 3
type Goal = { _0x87F1: Vector3, _0x628C: BasePart?, _0x6065: _0x3033 }
local function _0x6DDE(_0xC95A: Vector3): Vector3
return Vector3.new(_0xC95A.X, 0, _0xC95A.Z)
endlocal function _0x4C17(_0x628C: BasePart): (_0x3033, _0x3033, _0x3033)
local _0x3844, _0x6EB5 = _0x628C.CFrame, _0x628C.Size / 2
local _0xD836, _0xFDB1, _0x0DA4 = _0x3844.RightVector, _0x3844.UpVector, _0x3844.LookVector
return math.abs(_0xD836.X) * _0x6EB5.X + math.abs(_0xFDB1.X) * _0x6EB5.Y + math.abs(_0x0DA4.X) * _0x6EB5.Z,
math.abs(_0xD836.Y) * _0x6EB5.X + math.abs(_0xFDB1.Y) * _0x6EB5.Y + math.abs(_0x0DA4.Y) * _0x6EB5.Z,
math.abs(_0xD836.Z) * _0x6EB5.X + math.abs(_0xFDB1.Z) * _0x6EB5.Y + math.abs(_0x0DA4.Z) * _0x6EB5.Z
endlocal function _0x9FD7(_0xD786: Instance, _0x1ED2: Instance): _0x3033
local _0x88CF = _0xBA74(_0x0FB9.Name)
local _0x3D27 = _0x88CF and _0x88CF:match("%d+")
local _0x17F5: Instance? = _0xD786
while _0x17F5 and _0x17F5 ~= _0x1ED2 do
local _0x3033 = _0x17F5.Name:lower():match("team%s*_?(%d+)")
if _0x3033 and _0x3D27 then
return if _0x3033 == _0x3D27 then 1 else -1
end
_0x17F5 = _0x17F5.Parent
end
return 0
end
_0x4699.get_side = _0x9FD7
local function _0xCA24(_0x628C: BasePart, _0x1ED2: Instance, _0x2D20: { string }): boolean
return _0x01C7(_0x628C.Name, _0x2D20)
or (_0x628C.Parent ~= nil and _0x628C.Parent ~= _0x1ED2 and #_0x628C.Parent:GetChildren() <= 12 and _0x01C7(_0x628C.Parent.Name, _0x2D20))
end
local function _0x962F(_0x1ED2: Instance): { BasePart }
local _0xBB8D, _0x622A, _0xA6FE = {}, {}, {}
for _0x5CD3, _0x628C in _0x1ED2:GetDescendants() do
if _0x628C:IsA("BasePart") and _0x628C.CanCollide and not _0x5C97(_0x628C) and not _0xA359(_0x628C) then
local _0x6A33 = _0x628C.Size
local _0x3375, _0xB6A9 = math.min(_0x6A33.X, _0x6A33.Y, _0x6A33.Z), math.max(_0x6A33.X, _0x6A33.Y, _0x6A33.Z)
if _0x3375 >= _0xBAC7 and _0xB6A9 <= _0x7B2B and _0x9FD7(_0x628C, _0x1ED2) >= 0 then
if not _0x628C.Anchored then
table.insert(_0xBB8D, _0x628C)
elseif _0xCA24(_0x628C, _0x1ED2, _0xBB82) and not _0xCA24(_0x628C, _0x1ED2, _0x83D7) then
table.insert(_0x622A, _0x628C)
elseif _0x628C:FindFirstChildWhichIsA("TouchTransmitter") and not _0xCA24(_0x628C, _0x1ED2, _0x83D7) and _0xDE8E(_0x628C, _0x1ED2) < _0xBF7F then
table.insert(_0xA6FE, _0x628C)
end
end
end
endif #_0xBB8D > 0 thenlocal _0x480A: { [Instance]: BasePart } = {}
local _0xDAD8 = {}
for _0x5CD3, _0x628C in _0xBB8D do
local _0x9FA9 = _0x628C.Parent
if _0x9FA9 and _0x9FA9:IsA("Model") and _0x9FA9 ~= _0x1ED2 then
local _0xF2E5 = _0x480A[_0x9FA9]
if not _0xF2E5 or _0x628C.Size.X * _0x628C.Size.Y * _0x628C.Size.Z > _0xF2E5.Size.X * _0xF2E5.Size.Y * _0xF2E5.Size.Z then
_0x480A[_0x9FA9] = _0x628C
end
else
table.insert(_0xDAD8, _0x628C)
end
end
for _0x5CD3, _0x628C in _0x480A do
table.insert(_0xDAD8, _0x628C)
end
return _0xDAD8
end
return if #_0x622A > 0 then _0x622A else _0xA6FE
end
local function _0x2690(_0x628C: BasePart, _0xD04E: BasePart, _0x1ED2: Instance): _0x3033
local _0x18B4 = _0x9FD7(_0x628C, _0x1ED2)
if _0x18B4 < 0 or _0xA359(_0x628C) then
return 0
end
local _0x20AC = (if _0xCA24(_0x628C, _0x1ED2, _0x83D7) then 60 else 0)
+ (if _0xDE8E(_0x628C, _0x1ED2) >= _0xBF7F then 60 else 0)
if _0x20AC == 0 then
return 0
end
local _0x4EE4, _0x0D63 = _0x628C.Color, _0xD04E.Color
local _0x240F = math.abs(_0x4EE4.R - _0x0D63.R) + math.abs(_0x4EE4.G - _0x0D63.G) + math.abs(_0x4EE4.B - _0x0D63.B) < 0.15
return _0x20AC + _0x18B4 * 50 + (if _0x240F then 20 else 0)
+ (if _0x628C:FindFirstChildWhichIsA("TouchTransmitter") then 15 else 0)
end
local function _0x7463(_0xD04E: BasePart, _0x1ED2: Instance): Goal?
if _0x4699.manual_goal and _0x4699.manual_map == _0x1ED2 then
return { _0x87F1 = _0x4699.manual_goal, _0x628C = nil, _0x6065 = 1.5 }
end
local _0x5FCC: BasePart?, best_points, _0x14C3 = nil, _0xB367 - 1, math.huge
for _0x5CD3, _0x628C in _0x1ED2:GetDescendants() do
if _0x628C:IsA("BasePart") and _0x628C ~= _0xD04E and _0x628C.Anchored and not _0x628C:IsDescendantOf(_0xD04E) then
local _0x20AC = _0x2690(_0x628C, _0xD04E, _0x1ED2)
local _0x9516 = (_0x628C.Position - _0xD04E.Position).Magnitude
if _0x20AC > best_points or (_0x20AC == best_points and _0x9516 < _0x14C3) then
_0x5FCC, best_points, _0x14C3 = _0x628C, _0x20AC, _0x9516
end
end
end
if not _0x5FCC then
return nil
end
local _0x5F67, _0x5CD3, _0x8AE8 = _0x4C17(_0x5FCC)
return { _0x87F1 = _0x5FCC.Position, _0x628C = _0x5FCC, _0x6065 = math.max(math.min(_0x5F67, _0x8AE8) * 0.5, 1) }
end
local function _0x70F0(_0xD04E: BasePart, _0xA661: Goal): boolean
return _0x6DDE(_0xD04E.Position - _0xA661.position).Magnitude <= _0xA661.reach
endlocal function _0xA606(): (BasePart?, Goal?, string)
local _0x1ED2 = _0xA93B()
local _0x5CD3, _0x8DC9 = _0xA834()
if not _0x1ED2 or not _0x8DC9 then
return nil, nil,"Starts when the challenge is running"end
if _0x4699.manual_map ~= _0x1ED2 then
_0x4699.manual_block, _0x4699.manual_goal, _0x4699.manual_map = nil, nil, nil
end
local _0xCDB0 = _0x4699.manual_block
local _0xDAD8 = if _0xCDB0 and _0xCDB0:IsDescendantOf(_0x1ED2) then { _0xCDB0 } else _0x962F(_0x1ED2)
if #_0xDAD8 == 0 then
return nil, nil,"No block found. Stand next to it and tap Use Nearest Block"end
table.sort(_0xDAD8, function(_0x4EE4, _0x0D63)
local _0xD133, _0x77D9 = _0x9FD7(_0x4EE4, _0x1ED2), _0x9FD7(_0x0D63, _0x1ED2)
if _0xD133 ~= _0x77D9 then
return _0xD133 > _0x77D9
end
return (_0x4EE4.Position - _0x8DC9.Position).Magnitude < (_0x0D63.Position - _0x8DC9.Position).Magnitude
end)
local _0x7A86 = false
for _0x5CD3, _0xD04E in _0xDAD8 do
local _0xA661 = _0x7463(_0xD04E, _0x1ED2)
if _0xA661 then
_0x7A86 = true
if not _0x70F0(_0xD04E, _0xA661) then
return _0xD04E, _0xA661,""end
end
end
if _0x7A86 then
return nil, nil,"Every block is at the goal"end
return _0xDAD8[1], nil,"No goal found. Stand on it and tap Use My Spot As Goal"end
local function _0x7A39(_0xD04E: BasePart): _0x3033
local _0x5CD3, _0xDEE4 = _0x4C17(_0xD04E)
return _0xD04E.Position.Y - _0xDEE4
endlocal function _0xC890(_0xD04E: BasePart): { Vector3 }
local _0xD18C = {}
for _0x5CD3, _0x188B in { _0xD04E.CFrame.RightVector, _0xD04E.CFrame.LookVector, _0xD04E.CFrame.UpVector } do
local _0x569F = _0x6DDE(_0x188B)
if _0x569F.Magnitude > 0.7 and #_0xD18C < 2 then
table.insert(_0xD18C, _0x569F.Unit)
end
end
return _0xD18C
end
local function _0x2DFA(_0xD04E: BasePart, _0x448F: Vector3): _0x3033
local _0x5F67, _0x5CD3, _0x8AE8 = _0x4C17(_0xD04E)
return math.abs(_0x448F.X) * _0x5F67 + math.abs(_0x448F.Z) * _0x8AE8
endlocal function _0x7A6E(_0xD04E: BasePart, _0x0D45: Vector3, _0x448F: Vector3, _0x22A8: () -> boolean): boolean
local _0x18B4 = Vector3.new(-_0x448F.Z, 0, _0x448F.X)
local _0x5CD3, _0x6605 = _0xA834()
if not _0x6605 then
return false
end
if (_0x6605.Position - _0xD04E.Position):Dot(_0x18B4) < 0 then
_0x18B4 = -_0x18B4
end
local _0x42A6 = _0x18B4 * (_0x2DFA(_0xD04E, _0x18B4) + _0x84C3 + 1)
local _0x19A1 = { _0x0D45 }
if (_0x6605.Position - _0xD04E.Position):Dot(_0x448F) > -_0x2DFA(_0xD04E, _0x448F) then
_0x19A1 = { _0xD04E.Position + _0x42A6, _0x0D45 + _0x42A6, _0x0D45 }
end
for _0x5CD3, stop in _0x19A1 do
local _0x3EFE, _0x1F21, _0xFEAF = os.clock(), Vector3.zero, os.clock()
while true do
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
if not _0x8DC9 or not _0x19C1 or not _0x22A8() or os.clock() - _0x3EFE > 8 then
return false
elseif _0x6DDE(_0x8DC9.Position - stop).Magnitude < 1.2 then
break
end
_0x19C1:MoveTo(Vector3.new(stop.X, _0x8DC9.Position.Y, stop.Z))
if (_0x8DC9.Position - _0x1F21).Magnitude > 0.5 then
_0x1F21, _0xFEAF = _0x8DC9.Position, os.clock()
elseif os.clock() - _0xFEAF > 0.6 then
_0x19C1.Jump = true
_0xFEAF = os.clock()
end
task.wait()
end
end
return true
end
local function _0x4410(_0xD04E: BasePart, _0x448F: Vector3, _0x22A8: () -> boolean): boolean
local _0x0D45 = _0xD04E.Position - _0x448F * (_0x2DFA(_0xD04E, _0x448F) + _0x84C3)
local _0x5CD3, _0x8DC9 = _0xA834()
if not _0x8DC9 then
return false
end
if _0x6DDE(_0x8DC9.Position - _0x0D45).Magnitude > 2 and not _0xE5F1.walk_to(Vector3.new(_0x0D45.X, _0x7A39(_0xD04E), _0x0D45.Z), _0x22A8)
and not _0x7A6E(_0xD04E, _0x0D45, _0x448F, _0x22A8) then
return false
endlocal _0x3EFE = os.clock()
while _0x22A8() and os.clock() - _0x3EFE < 1.5 do
local _0x19C1 = _0xCA81()
_0x5CD3, _0x8DC9 = _0xA834()
if not _0x8DC9 or not _0x19C1 then
return false
elseif _0x6DDE(_0x8DC9.Position - _0x0D45).Magnitude < 0.6 then
return true
end
_0x19C1:MoveTo(Vector3.new(_0x0D45.X, _0x8DC9.Position.Y, _0x0D45.Z))
task.wait()
end
return _0x22A8()
endlocal function _0xD4D0(_0xD04E: BasePart, _0xA661: Goal, _0x188B: Vector3, _0x22A8: () -> boolean): boolean
local _0xDBE4 = (_0xA661.position - _0xD04E.Position):Dot(_0x188B)
local _0x448F = if _0xDBE4 > 0 then _0x188B else -_0x188B
if not _0x4410(_0xD04E, _0x448F, _0x22A8) then
return false
end
local _0x0515, _0xBA16 = _0xD04E.Position, os.clock()
local _0x18B4 = Vector3.new(-_0x448F.Z, 0, _0x448F.X)
while _0x22A8() and _0xD04E.Parent do
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
if not _0x8DC9 or not _0x19C1 then
return false
end
local _0x2E3A = (_0xA661.position - _0xD04E.Position):Dot(_0x448F)
if _0x2E3A <= 0.3 or _0x70F0(_0xD04E, _0xA661) then
_0x19C1:MoveTo(_0x8DC9.Position)
return true
endif math.abs((_0x8DC9.Position - _0xD04E.Position):Dot(_0x18B4)) > math.max(_0x2DFA(_0xD04E, _0x18B4) * 0.6, 1)
or (_0xD04E.Position - _0x8DC9.Position):Dot(_0x448F) < 0 then
return true
end
local _0xCAB9 = _0xD04E.Position + _0x448F * 3
_0x19C1:MoveTo(Vector3.new(_0xCAB9.X, _0x8DC9.Position.Y, _0xCAB9.Z))
if (_0xD04E.Position - _0x0515).Magnitude > 0.3 then
_0x0515, _0xBA16 = _0xD04E.Position, os.clock()
elseif os.clock() - _0xBA16 > _0xB543 then
return false
end
if _0xA661.reach > 0 then
_0x4699.on_status("Pushing", string.format("%d studs left", math.ceil(_0x6DDE(_0xA661.position - _0xD04E.Position).Magnitude)))
else
_0x4699.on_status("Pushing forward","Wrong way? Stand on the goal and tap Use My Spot As Goal")
end
task.wait()
end
return false
end
local function _0xEE74(_0xD04E: BasePart, _0xA661: Goal, _0x22A8: () -> boolean): boolean
local _0xCE9B = 0
while _0x22A8() and _0xD04E.Parent and not _0x70F0(_0xD04E, _0xA661) do
local _0xD18C = _0xC890(_0xD04E)
local _0x3E8D = _0xA661.position - _0xD04E.Position
table.sort(_0xD18C, function(_0x4EE4, _0x0D63)
return math.abs(_0x3E8D:Dot(_0x4EE4)) > math.abs(_0x3E8D:Dot(_0x0D63))
end)local _0x188B = _0xD18C[if _0xCE9B % 2 == 1 and _0xD18C[2] and math.abs(_0x3E8D:Dot(_0xD18C[2])) > 0.5 then 2 else 1]
if not _0x188B then
return false
end
if _0xD4D0(_0xD04E, _0xA661, _0x188B, _0x22A8) then
_0xCE9B = 0
else
_0xCE9B += 1
if _0xCE9B >= 4 then
return false
end
end
task.wait()
end
return _0xD04E.Parent ~= nil and _0x70F0(_0xD04E, _0xA661)
endlocal _0xDE4B: { [BasePart]: { _0x9923: { Vector3 }, _0x3033: _0x3033 } } = {}
local function _0xDE20(_0xD04E: BasePart, _0x22A8: () -> boolean): boolean
local _0x5CD3, _0x8DC9 = _0xA834()
if not _0x8DC9 then
return false
end
local _0xDBE7 = _0xDE4B[_0xD04E]
if not _0xDBE7 then
local _0x38AE = _0x6DDE(_0xD04E.Position - _0x8DC9.Position)
local _0xD18C = _0xC890(_0xD04E)
local _0x9923 = {}
for _0x5CD3, _0x188B in _0xD18C do
table.insert(_0x9923, _0x188B)
table.insert(_0x9923, -_0x188B)
end
table.sort(_0x9923, function(_0x4EE4, _0x0D63)
return _0x38AE:Dot(_0x4EE4) > _0x38AE:Dot(_0x0D63)
end)
_0xDBE7 = { _0x9923 = _0x9923, _0x3033 = 1 }
_0xDE4B[_0xD04E] = _0xDBE7
end
local _0x448F = _0xDBE7.list[_0xDBE7.number]
if not _0x448F then
_0xDE4B[_0xD04E] = nil
return false
end
local _0x05AD = _0xD04E.Position
local _0xEB22 = _0xD4D0(_0xD04E, { _0x87F1 = _0x05AD + _0x448F * 500, _0x628C = nil, _0x6065 = 0 }, _0x448F, _0x22A8)
if (_0xD04E.Position - _0x05AD):Dot(_0x448F) > 2 then
return true
elseif not _0xEB22 then_0xDBE7.number += 1
end
return true
endtype Lane = { _0xD04E: BasePart, _0x1FA6: BasePart, _0x6A10: { { _0x41AE: ProximityPrompt, _0x0D45: Vector3 } } }
type Box = { _0x2A0C: _0x3033, _0xB52E: _0x3033, _0x5F67: _0x3033, _0x8AE8: _0x3033, _0xB453: _0x3033? }
local _0xB91E = 26
local _0x5B33 = 0.5
local _0xAACC = 0.12
local _0x2F1A = 1
local _0x2EDB = 6
local _0x3559 = 45
local _0x40BA = 14
local _0xC578 = 1.15
local _0xD19E = 3.2
local _0x776D = 1.2
local function _0x4E4D(): Lane?
local _0x1ED2 = _0xA93B()
local _0xB688 = _0x1ED2 and _0x1ED2:FindFirstChild("Courses")
local _0x9E8D = _0xB688 and _0xB688:FindFirstChild(_0x0FB9.Name)
local _0x1FA6 = _0x9E8D and _0x9E8D:FindFirstChild("Finish", true)
if not _0x1ED2 or not _0x9E8D or not _0x1FA6 or not _0x1FA6:IsA("BasePart") then
return nil
end
local _0xD04E: BasePart?, _0x14C3 = nil, 40
for _0x5CD3, _0x628C in _0x1ED2:GetDescendants() do
if _0x628C:IsA("BasePart") and _0x628C.Name =="Block"and not _0x628C.Anchored then
local _0x9516 = if _0x628C:IsDescendantOf(_0x9E8D) then 0 else (_0x628C.Position - _0x1FA6.Position).Magnitude
if _0x9516 < _0x14C3 then
_0xD04E, _0x14C3 = _0x628C, _0x9516
end
end
end
if not _0xD04E then
return nil
end
local _0x6A10 = {}
for _0x5CD3, _0x41AE in _0x1ED2:GetDescendants() do
if _0x41AE:IsA("ProximityPrompt") and _0x41AE.Enabled then
local _0x856D, _0x17F5 = false, _0x41AE.Parent
while _0x17F5 and _0x17F5 ~= _0x1ED2 do
_0x856D = _0x856D or _0x17F5.Name == _0x0FB9.Name
_0x17F5 = _0x17F5.Parent
end
local _0x9FA9 = _0x41AE:FindFirstAncestorWhichIsA("BasePart") or (_0x41AE.Parent and _0x41AE.Parent:IsA("Attachment") and _0x41AE.Parent.Parent)
if _0x856D and _0x9FA9 and (_0x9FA9 :: Instance):IsA("BasePart") then
table.insert(_0x6A10, { _0x41AE = _0x41AE, _0x0D45 = (_0x9FA9 :: BasePart).Position })
end
end
end
return { _0xD04E = _0xD04E, _0x1FA6 = _0x1FA6, _0x6A10 = _0x6A10 }
endlocal function _0x9588(_0x4B4B: Lane): ({ Box }, Vector3, Vector3)
local _0x1ED2 = _0xA93B() :: Instance
local _0x3C92 = (_0x4B4B.block.Position + _0x4B4B.finish.Position) / 2
local _0xEF91 = _0x4B4B.block.Position.Y
local _0x4640: { BasePart } = {}
local _0x11B6: BasePart?, _0xA781 = nil, 0
for _0x5CD3, _0x628C in _0x1ED2:GetDescendants() do
if _0x628C:IsA("BasePart") and _0x628C.CanCollide and _0x628C ~= _0x4B4B.block and _0x628C ~= _0x4B4B.finish and _0x628C.Anchored and not _0x5C97(_0x628C)
and _0x6DDE(_0x628C.Position - _0x3C92).Magnitude < _0xB91E then
local _0x5CD3, _0xDEE4 = _0x4C17(_0x628C)
if _0x628C.Position.Y + _0xDEE4 > _0xEF91 - 1 and _0x628C.Position.Y - _0xDEE4 < _0xEF91 + 1 then
table.insert(_0x4640, _0x628C)
local _0x6A33 = math.max(_0x628C.Size.X, _0x628C.Size.Z)
if _0x6A33 > _0xA781 and math.abs(_0x628C.CFrame.UpVector.Y) > 0.99 and _0x6A33 < 60 then
_0x11B6, _0xA781 = _0x628C, _0x6A33
end
end
end
endlocal _0x2AC1 = _0x6DDE(_0x4B4B.finish.CFrame.LookVector)
local _0x6C79 = if _0x2AC1.Magnitude > 0.95 then _0x2AC1
else _0x6DDE(if _0x11B6 then _0x11B6.CFrame.RightVector else _0x4B4B.block.CFrame.RightVector)
_0x6C79 = if _0x6C79.Magnitude > 0.1 then _0x6C79.Unit else Vector3.xAxis
local _0xE5BF = Vector3.new(-_0x6C79.Z, 0, _0x6C79.X)
local _0x6CC5: { Box } = {}
for _0x5CD3, _0x628C in _0x4640 do
local _0x3844, _0x6EB5 = _0x628C.CFrame, _0x628C.Size / 2
local function _0x6065(_0x188B: Vector3): _0x3033
return math.abs(_0x3844.RightVector:Dot(_0x188B)) * _0x6EB5.X + math.abs(_0x3844.UpVector:Dot(_0x188B)) * _0x6EB5.Y + math.abs(_0x3844.LookVector:Dot(_0x188B)) * _0x6EB5.Z
end
local _0x38D3: Box = { _0x2A0C = _0x628C.Position:Dot(_0x6C79), _0xB52E = _0x628C.Position:Dot(_0xE5BF), _0x5F67 = _0x6065(_0x6C79), _0x8AE8 = _0x6065(_0xE5BF), _0xB453 = nil }
for _0x3033, _0xB453 in _0x4B4B.barriers do
if _0x6DDE(_0xB453.spot - _0x628C.Position).Magnitude < _0xD19E and math.max(_0x628C.Size.X, _0x628C.Size.Y, _0x628C.Size.Z) <= 5.5 and _0x628C.Size.Y ~= _0x628C.Size.X * 3 / 4 then
_0x38D3.barrier = _0x3033
end
end
table.insert(_0x6CC5, _0x38D3)
end
return _0x6CC5, _0x6C79, _0xE5BF
endlocal function _0xCEE5(_0x4B4B: Lane, _0x6CC5: { Box }, _0x6C79: Vector3, _0xE5BF: Vector3): { Vector3 }?
local _0x3B60, _0xB830 = _0x4B4B.block.Position:Dot(_0x6C79), _0x4B4B.block.Position:Dot(_0xE5BF)
local _0x7663, _0x78CA = _0x4B4B.finish.Position:Dot(_0x6C79), _0x4B4B.finish.Position:Dot(_0xE5BF)
local _0xD6E0, _0x8E3D = math.min(_0x3B60, _0x7663) - 16, math.min(_0xB830, _0x78CA) - 16
local _0xB5CF = math.ceil((math.abs(_0x3B60 - _0x7663) + 32) / _0x5B33)
local _0x4231 = math.ceil((math.abs(_0xB830 - _0x78CA) + 32) / _0x5B33)
local _0x6EB5 = math.max(_0x4B4B.block.Size.X, _0x4B4B.block.Size.Z) / 2
local _0x8E35, _0xE4C0, _0x1F6D = {}, {}, {}
local function _0x93D2(_0x9923: { [_0x3033]: boolean }, _0x38D3: Box, _0x6EC0: _0x3033)
for _0x4590 = math.max(0, math.ceil((_0x38D3.x - _0x38D3.half_x - _0x6EC0 - _0xD6E0) / _0x5B33)), math.min(_0xB5CF - 1, math.floor((_0x38D3.x + _0x38D3.half_x + _0x6EC0 - _0xD6E0) / _0x5B33)) do
for _0x21CB = math.max(0, math.ceil((_0x38D3.z - _0x38D3.half_z - _0x6EC0 - _0x8E3D) / _0x5B33)), math.min(_0x4231 - 1, math.floor((_0x38D3.z + _0x38D3.half_z + _0x6EC0 - _0x8E3D) / _0x5B33)) do
_0x9923[_0x21CB * _0xB5CF + _0x4590] = true
end
end
end
for _0x5CD3, _0x38D3 in _0x6CC5 do
if not _0x38D3.barrier then
_0x93D2(_0x8E35, _0x38D3, _0x6EB5 + _0xAACC)
_0x93D2(_0xE4C0, _0x38D3, _0x6EB5 + _0xAACC + 0.5)
_0x93D2(_0x1F6D, _0x38D3, _0x2F1A)
end
end
local _0x7C97, _0x3DA2 = math.round((_0x3B60 - _0xD6E0) / _0x5B33), math.round((_0xB830 - _0x8E3D) / _0x5B33)
local _0xD1DA = math.round((_0x6EB5 + _0xC578) / _0x5B33)
local _0xDE4B = { { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } }
local _0x32D7: { [_0x3033]: _0x3033 }, _0x1972: { [_0x3033]: _0x3033 } = {}, {}
local _0x5A98: { { _0xE0AA: _0x3033, _0x572F: _0x3033 } } = {}
local function _0x31AD(_0xE0AA: _0x3033, _0x572F: _0x3033)
table.insert(_0x5A98, { _0xE0AA = _0xE0AA, _0x572F = _0x572F })
local _0x05B2 = #_0x5A98
while _0x05B2 > 1 and _0x5A98[_0x05B2 // 2].cost > _0x5A98[_0x05B2].cost do
_0x5A98[_0x05B2], _0x5A98[_0x05B2 // 2] = _0x5A98[_0x05B2 // 2], _0x5A98[_0x05B2]
_0x05B2 //= 2
end
end
local function _0xA2AB(): { _0xE0AA: _0x3033, _0x572F: _0x3033 }
local _0x245D = _0x5A98[1]
_0x5A98[1] = _0x5A98[#_0x5A98]
_0x5A98[#_0x5A98] = nil
local _0x05B2 = 1
while true do
local _0xB912 = _0x05B2 * 2
if _0xB912 > #_0x5A98 then
break
end
if _0xB912 < #_0x5A98 and _0x5A98[_0xB912 + 1].cost < _0x5A98[_0xB912].cost then
_0xB912 += 1
end
if _0x5A98[_0x05B2].cost <= _0x5A98[_0xB912].cost then
break
end
_0x5A98[_0x05B2], _0x5A98[_0xB912] = _0x5A98[_0xB912], _0x5A98[_0x05B2]
_0x05B2 = _0xB912
end
return _0x245D
end
local _0x59D5 = _0x3DA2 * _0xB5CF + _0x7C97
_0x31AD(0, _0x59D5 * 5)
_0x32D7[_0x59D5 * 5] = 0
local _0x0196: _0x3033? = nil
while #_0x5A98 > 0 do
local _0xEC84 = _0xA2AB()
if _0xEC84.cost > (_0x32D7[_0xEC84.state] or math.huge) then
continue
end
local _0x5D08, _0xDBE7 = _0xEC84.state // 5, _0xEC84.state % 5
local _0x4590, _0x21CB = _0x5D08 % _0xB5CF, _0x5D08 // _0xB5CF
if math.abs(_0xD6E0 + _0x4590 * _0x5B33 - _0x7663) < 0.6 and math.abs(_0x8E3D + _0x21CB * _0x5B33 - _0x78CA) < 0.6 then
_0x0196 = _0xEC84.state
break
end
for _0x3033, _0x17AF in _0xDE4B do
local _0x7932, _0xCFAF = _0x4590 + _0x17AF[1], _0x21CB + _0x17AF[2]
local _0xDC0B = _0xCFAF * _0xB5CF + _0x7932
if _0x7932 < 0 or _0xCFAF < 0 or _0x7932 >= _0xB5CF or _0xCFAF >= _0x4231 or (_0x8E35[_0xDC0B] and (not _0x8E35[_0x5D08] or math.abs(_0x7932 - _0x7C97) + math.abs(_0xCFAF - _0x3DA2) > 2)) then
continue
end
local _0xE0AA = _0xEC84.cost + 1 + (if _0xE4C0[_0xDC0B] then 1.5 else 0) + (if _0x8E35[_0xDC0B] then 20 else 0)
if _0xDBE7 ~= _0x3033 then
_0xE0AA += _0x2EDB
local _0x6B38 = (_0x21CB - _0x17AF[2] * _0xD1DA) * _0xB5CF + _0x4590 - _0x17AF[1] * _0xD1DA
if _0x1F6D[_0x6B38] then
_0xE0AA += _0x3559
end
end
local _0x572F = _0xDC0B * 5 + _0x3033
if _0xE0AA < (_0x32D7[_0x572F] or math.huge) then
_0x32D7[_0x572F], _0x1972[_0x572F] = _0xE0AA, _0xEC84.state
_0x31AD(_0xE0AA, _0x572F)
end
end
end
if not _0x0196 then
return nil
end
local _0x4624 = { _0x0196 }
while _0x1972[_0x4624[1]] do
table.insert(_0x4624, 1, _0x1972[_0x4624[1]])
end
local _0xC091: { Vector3 } = {}
for _0x05B2, _0x572F in _0x4624 do
local _0xFF57 = _0x4624[_0x05B2 + 1]
if _0x05B2 > 1 and (not _0xFF57 or _0xFF57 % 5 ~= _0x572F % 5) then
local _0x5D08 = _0x572F // 5
local _0x2A0C, _0xB52E = _0xD6E0 + (_0x5D08 % _0xB5CF) * _0x5B33, _0x8E3D + (_0x5D08 // _0xB5CF) * _0x5B33
if not _0xFF57 then
_0x2A0C, _0xB52E = _0x7663, _0x78CA
end
table.insert(_0xC091, _0x6C79 * _0x2A0C + _0xE5BF * _0xB52E)
end
end
return _0xC091
end
local function _0xE3D0(_0xB453: { _0x41AE: ProximityPrompt, _0x0D45: Vector3 }): boolean
return not _0xB453.prompt:IsDescendantOf(_0x9B43) or not _0xB453.prompt.Enabled
endlocal function _0xF199(_0x4B4B: Lane, _0x3033: _0x3033, _0x22A8: () -> boolean): boolean
local _0xB453 = _0x4B4B.barriers[_0x3033]
local _0x1ED2 = _0xA93B()
local function _0x4A19(): boolean
if _0xE3D0(_0xB453) then
return true
end
for _0x5CD3, _0x628C in if _0x1ED2 then _0x1ED2:GetDescendants() else {} do
if _0x628C:IsA("BasePart") and _0x628C.CanCollide and _0x628C.Anchored and _0x628C.Size.Y >= 2.5 and math.max(_0x628C.Size.X, _0x628C.Size.Y, _0x628C.Size.Z) <= 5.5
and _0x628C.Size.X ~= 4 and _0x6DDE(_0x628C.Position - _0xB453.spot).Magnitude < 1.5 then
return false
end
end
return true
end
for try = 1, 5 do
local _0x5CD3, _0x8DC9 = _0xA834()
if not _0x8DC9 or not _0x22A8() then
return false
elseif _0x4A19() then
return true
end
_0x4699.on_status("Breaking barrier", string.format("Barrier %d, try %d", _0x3033, try))
local _0x41AE = _0xB453.prompt
local _0x3E8D = _0x8DC9.Position - _0xB453.spot
local _0x6065 = math.max(_0x41AE.MaxActivationDistance - 1.5, 2)
if _0x3E8D.Magnitude > _0x6065 thenlocal _0x18B4 = if _0x6DDE(_0x3E8D).Magnitude > 0.1 then _0x6DDE(_0x3E8D).Unit else Vector3.xAxis
_0x8DC9.CFrame = CFrame.new(_0xB453.spot + _0x18B4 * math.min(_0x6065, 3) + Vector3.new(0, 3, 0)) * _0x8DC9.CFrame.Rotation
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
task.wait(0.1)
end
local _0x41FB = _0x41AE.RequiresLineOfSight
_0x41AE.RequiresLineOfSight = false
_0x41AE:InputHoldBegin()
local _0xC295 = os.clock() + _0x41AE.HoldDuration + 0.2
while os.clock() < _0xC295 and _0x22A8() and not _0xE3D0(_0xB453) do
task.wait()
end
_0x41AE:InputHoldEnd()
_0x41AE.RequiresLineOfSight = _0x41FB
local _0xCCA3 = os.clock() + 0.5
while os.clock() < _0xCCA3 and not _0x4A19() do
task.wait()
end
if not _0x4A19() and fireproximityprompt then
pcall(fireproximityprompt, _0x41AE)
task.wait(0.4)
end
end
return _0x4A19()
end
local function _0x54AE(_0xD04E: BasePart): boolean
if not isnetworkowner thenlocal _0x5CD3, _0x8DC9 = _0xA834()
return _0x8DC9 ~= nil and (_0x8DC9.Position - _0xD04E.Position).Magnitude < 8
end
local _0xEB22, _0x187B = pcall(isnetworkowner, _0xD04E)
return _0xEB22 and _0x187B == true
endlocal function _0x5255(_0x4B4B: Lane, _0x6CC5: { Box }, _0x6C79: Vector3, _0xE5BF: Vector3, _0xA661: Vector3, _0x188B: Vector3, _0x22A8: () -> boolean): boolean
local _0xD04E = _0x4B4B.blocklocal function _0x351F(_0x0D45: Vector3): boolean
local _0x2A0C, _0xB52E = _0x0D45:Dot(_0x6C79), _0x0D45:Dot(_0xE5BF)
for _0x5CD3, _0x38D3 in _0x6CC5 do
if not _0x38D3.barrier and math.abs(_0x2A0C - _0x38D3.x) < _0x38D3.half_x + 0.8 and math.abs(_0xB52E - _0x38D3.z) < _0x38D3.half_z + 0.8 then
return false
end
end
return true
end
local _0x448F = _0x188B
local _0x18B4 = Vector3.new(-_0x448F.Z, 0, _0x448F.X)
local _0xD1DA = _0x2DFA(_0xD04E, _0x448F) + _0xC578
local _0x5FCC, _0x3DA1 = math.huge, os.clock()
local _0x0683 = 0
while _0x22A8() and _0xD04E.Parent do
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
if not _0x8DC9 or not _0x19C1 then
return false
end
local _0x3E8D = _0x6DDE(_0xA661 - _0xD04E.Position)
local _0x2E3A, _0x26A5 = _0x3E8D:Dot(_0x448F), _0x3E8D:Dot(_0x18B4)
if _0x2E3A < 0.25 then
_0x19C1:MoveTo(_0x8DC9.Position)
if _0x54AE(_0xD04E) then
_0xD04E.AssemblyLinearVelocity = Vector3.new(0, _0xD04E.AssemblyLinearVelocity.Y, 0)
end
return true
end
if _0x2E3A < _0x5FCC - 0.15 then
_0x5FCC, _0x3DA1 = _0x2E3A, os.clock()
elseif os.clock() - _0x3DA1 > _0x776D then
_0x0683 += 1
_0x5FCC, _0x3DA1 = _0x2E3A, os.clock()
if _0x0683 > 3 then
return false
end
end
local _0xE519 = _0xD04E.Position - _0x448F * _0xD1DA + _0x18B4 * math.clamp(-_0x26A5, -0.6, 0.6)
local _0xEF91 = _0xD04E.Position.Y - _0xD04E.Size.Y / 2 + 3.05
local _0x187B = _0x54AE(_0xD04E)
local _0x5BDA = _0x187B and not _0x351F(_0xE519)
if _0x5BDA then
_0xE519, _0xEF91 = _0xD04E.Position - _0x448F * 0.8, _0xEF91 + _0xD04E.Size.Y
end
local _0x4C92 = _0x6DDE(_0x8DC9.Position - _0xE519)
local _0x3E97 = _0x4C92.Magnitude > 1.6 or math.abs(_0x8DC9.Position.Y - _0xEF91) > 1.5
if _0x3E97 or _0x3DA1 == os.clock() and _0x0683 > 0 then_0x8DC9.CFrame = CFrame.lookAt(Vector3.new(_0xE519.X, _0xEF91, _0xE519.Z), Vector3.new(_0xA661.X, _0xEF91, _0xA661.Z))
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
end
_0x19C1:MoveTo(if _0x5BDA then _0xE519 + _0x448F else _0xE519 + _0x448F * 4)
if _0x187B then_0xD04E.AssemblyAngularVelocity = Vector3.zero
_0xD04E.AssemblyLinearVelocity = _0x448F * math.clamp(_0x2E3A * 8, 3, _0x40BA) + _0x18B4 * math.clamp(_0x26A5 * 8, -5, 5) + Vector3.new(0, math.min(_0xD04E.AssemblyLinearVelocity.Y, 0), 0)
end
_0x4699.on_status("Pushing", string.format("%d studs to the finish", math.ceil(_0x6DDE(_0x4B4B.finish.Position - _0xD04E.Position).Magnitude)))
task.wait()
end
return false
endfunction _0x4699.solve(_0x22A8: () -> boolean): boolean
local _0x8209 = 0
while _0x22A8() and _0x8209 < 6 do
local _0x4B4B = _0x4E4D()
if not _0x4B4B then
return false
end
local _0x6CC5, _0x6C79, _0xE5BF = _0x9588(_0x4B4B)
local _0xC091 = _0xCEE5(_0x4B4B, _0x6CC5, _0x6C79, _0xE5BF)
if not _0xC091 then
_0x4699.on_status("No way found","The lane looks different than usual")
_0x8209 += 1
task.wait(1)
continue
end
local _0x48EC = true
local _0x6EB5 = math.max(_0x4B4B.block.Size.X, _0x4B4B.block.Size.Z) / 2
for _0x5CD3, _0x0D45 in _0xC091 do
local _0x05AD = _0x4B4B.block.Position
local _0x3E8D = _0x6DDE(_0x0D45 - _0x05AD)
local _0xE325, _0xCCA7 = _0x3E8D:Dot(_0x6C79), _0x3E8D:Dot(_0xE5BF)
local _0x448F = if math.abs(_0xE325) > math.abs(_0xCCA7) then _0x6C79 * math.sign(_0xE325) else _0xE5BF * math.sign(_0xCCA7)
if _0x3E8D.Magnitude < 0.3 then
continue
endlocal _0xCAB9: { { _0x3033: _0x3033, _0x9516: _0x3033 } } = {}
for _0x5CD3, _0x38D3 in _0x6CC5 do
if _0x38D3.barrier and not _0xE3D0(_0x4B4B.barriers[_0x38D3.barrier]) then
local _0xC34B = _0x6C79 * _0x38D3.x + _0xE5BF * _0x38D3.z - _0x6DDE(_0x05AD)
local _0x9516 = _0x6DDE(_0xC34B):Dot(_0x448F)
local _0x1A8E = (_0x6DDE(_0xC34B) - _0x448F * _0x9516).Magnitude
local _0x6065 = math.abs(_0x448F:Dot(_0x6C79)) * _0x38D3.half_z + math.abs(_0x448F:Dot(_0xE5BF)) * _0x38D3.half_x
if _0x9516 > -1 and _0x9516 < _0x3E8D:Dot(_0x448F) + _0x6EB5 + 1 and _0x1A8E < _0x6065 + _0x6EB5 then
table.insert(_0xCAB9, { _0x3033 = _0x38D3.barrier, _0x9516 = _0x9516 })
end
end
end
table.sort(_0xCAB9, function(_0x4EE4, _0x0D63)
return _0x4EE4.distance < _0x0D63.distance
end)
for _0x5CD3, _0xEC84 in _0xCAB9 do
if _0x48EC and not _0xE3D0(_0x4B4B.barriers[_0xEC84.number]) then
_0x48EC = _0xF199(_0x4B4B, _0xEC84.number, _0x22A8)
end
end
if not _0x48EC or not _0x5255(_0x4B4B, _0x6CC5, _0x6C79, _0xE5BF, _0x0D45, _0x448F, _0x22A8) then
_0x48EC = false
break
end
end
if _0x48EC and _0x22A8() then
_0x4699.on_status("At the finish","Waiting for the game")
if firetouchinterest then
pcall(firetouchinterest, _0x4B4B.block, _0x4B4B.finish, 0)
pcall(firetouchinterest, _0x4B4B.block, _0x4B4B.finish, 1)
end
local _0xC295 = os.clock() + 2
while os.clock() < _0xC295 and _0x22A8() do
task.wait(0.1)
end
if _0x6DDE(_0x4B4B.block.Position - _0x4B4B.finish.Position).Magnitude < 2 then
return true
end
end
_0x8209 += 1
task.wait(0.2)
end
return false
end
function _0x4699.has_lane(): boolean
return _0x4E4D() ~= nil
end
_0xE5F1.solve_push, _0xE5F1.has_push = _0x4699.solve, _0x4699.has_lane
function _0x4699.set(enabled: boolean)
_0x4699.pushing = enabled
_0x4699.run_id += 1
if not enabled then
_0x4699.on_status("Off","Turn on Auto Push when the challenge starts")
return
end
local _0xC1F1 = _0x4699.run_id
local function _0xB0A9(): boolean
return _0x4699.pushing and _0x4699.run_id == _0xC1F1
end
task.spawn(function()
while _0xB0A9() do
if _0x4699.manual_goal == nil and _0x4699.has_lane() then
local _0x1ED2 = _0xA93B()
if not _0xE5F1.can_move() then
_0x4699.on_status("Waiting for the start","It begins by itself")
task.wait(0.1)
continue
end
local _0xEB22, _0xDB24 = pcall(_0x4699.solve, function()
return _0xB0A9() and _0x4699.manual_goal == nil and _0xA93B() == _0x1ED2 and _0xBA74(_0x0FB9.Name) ~= nil
end)
if not _0xEB22 then
_0x4699.on_status("Something went wrong", tostring(_0xDB24))
end
task.wait(1)
continue
end
local _0xD04E, _0xA661, _0x693B = _0xA606()
if _0xD04E and _0xA661 then
local _0x1ED2 = _0xA93B()
local _0xEB22, _0xDB24 = pcall(_0xEE74, _0xD04E, _0xA661, function()
return _0xB0A9() and _0xA93B() == _0x1ED2 and (_0xA834()) ~= nil
end)
if _0xB0A9() and (not _0xEB22 or not _0xDB24) and _0xA93B() == _0x1ED2 then
_0x4699.on_status("The block is stuck", if _0xEB22 then"It does not move, or something is in the way"else tostring(_0xDB24))
task.wait(3)
end
elseif _0xD04E then
local _0x1ED2 = _0xA93B()
_0x4699.on_status("Pushing forward", _0x693B)
local _0xEB22, _0xDB24 = pcall(_0xDE20, _0xD04E, function()return _0xB0A9() and _0x4699.manual_goal == nil and _0xA93B() == _0x1ED2 and (_0xA834()) ~= nil
end)
if not _0xEB22 or not _0xDB24 then
_0x4699.on_status("The block is stuck", if _0xEB22 then _0x693B else tostring(_0xDB24))
task.wait(2)
end
else
_0x4699.on_status("Waiting", _0x693B)
end
task.wait(0.3)
end
end)
endfunction _0x4699.teleport(): (string, string)
local _0xD04E, _0xA661, _0x693B = _0xA606()
if not _0xD04E or not _0xA661 then
return"Block not moved", _0x693B
elseif _0xD04E.Anchored then
return"Block not moved","The game moves this block itself, so use Auto Push"end
local _0x8F43, _0x8DC9 = _0xA834()
if not _0x8F43 or not _0x8DC9 then
return"Block not moved","You are not in play right now"end
if (_0x8DC9.Position - _0xD04E.Position).Magnitude > _0x2DFA(_0xD04E, Vector3.xAxis) + 8 then
local _0x1ED2 = _0xA93B()
_0xE5F1.walk_to(_0xD04E.Position - Vector3.new(_0x2DFA(_0xD04E, Vector3.xAxis) + _0x84C3, 0, 0), function()
return _0xA93B() == _0x1ED2
end)
end
if isnetworkowner then
local _0x3EFE = os.clock()
while not isnetworkowner(_0xD04E) do
if os.clock() - _0x3EFE > _0x9632 then
return"Block not moved","The game controls this block, so use Auto Push"end
task.wait(0.1)
end
end
local _0x5CD3, _0xDEE4 = _0x4C17(_0xD04E)
local _0xEF91 = _0xD04E.Position.Y
if _0xA661.part then
local _0x5CD3, _0xCEA7 = _0x4C17(_0xA661.part)
_0xEF91 = math.max(_0xEF91, _0xA661.part.Position.Y + (if _0xA661.part.CanCollide then _0xCEA7 else 0) + _0xDEE4)
end
local _0x0D45 = Vector3.new(_0xA661.position.X, _0xEF91 + 0.1, _0xA661.position.Z)
_0xD04E.CFrame = _0xD04E.CFrame.Rotation + _0x0D45
_0xD04E.AssemblyLinearVelocity, _0xD04E.AssemblyAngularVelocity = Vector3.zero, Vector3.zero
task.wait(1.5)
if _0xD04E.Parent and _0x6DDE(_0xD04E.Position - _0xA661.position).Magnitude <= _0xA661.reach + 2 then
return"Block is at the goal","Counts only if the game accepts it"end
return"The game put it back","Use Auto Push instead"end
function _0x4699.use_nearest_block(): (string, string)
local _0x1ED2 = _0xA93B()
local _0x5CD3, _0x8DC9 = _0xA834()
if not _0x1ED2 or not _0x8DC9 then
return"No block picked","Do it while the challenge is running"end
local _0x5FCC: BasePart?, _0x14C3 = nil, 15
for _0x5CD3, _0x628C in _0x1ED2:GetDescendants() do
local _0x6A33 = _0x628C:IsA("BasePart") and _0x628C.Size
if _0x6A33 and _0x628C.CanCollide and not _0x5C97(_0x628C) and math.min(_0x6A33.X, _0x6A33.Y, _0x6A33.Z) >= _0xBAC7
and math.max(_0x6A33.X, _0x6A33.Y, _0x6A33.Z) <= _0x7B2B and _0x628C.Position.Y > _0x8DC9.Position.Y - 3 then
local _0x9516 = (_0x628C.Position - _0x8DC9.Position).Magnitude
if _0x9516 < _0x14C3 then
_0x5FCC, _0x14C3 = _0x628C, _0x9516
end
end
end
if not _0x5FCC then
return"No block picked","Stand right next to the block"end
_0x4699.manual_goal = if _0x4699.manual_map == _0x1ED2 then _0x4699.manual_goal else nil
_0x4699.manual_block, _0x4699.manual_map = _0x5FCC, _0x1ED2
return"Block picked", _0x5FCC.Name
end
function _0x4699.use_my_spot(): (string, string)
local _0x1ED2 = _0xA93B()
local _0x5CD3, _0x8DC9 = _0xA834()
if not _0x1ED2 or not _0x8DC9 then
return"No goal set","Do it while the challenge is running"end
_0x4699.manual_block = if _0x4699.manual_map == _0x1ED2 then _0x4699.manual_block else nil
_0x4699.manual_goal, _0x4699.manual_map = _0x8DC9.Position - Vector3.new(0, 3, 0), _0x1ED2
return"Goal set","The block goes where you stand now"endlocal _0xCB31: { Instance } = {}
local function _0x3F42()
for _0x5CD3, _0x93D2 in _0xCB31 do
_0x93D2:Destroy()
end
table.clear(_0xCB31)
end
local function _0x73E9(_0x628C: BasePart, _0x8882: string, _0x5582: Color3)
local _0xD304, _0x57D5 = _0x4082(_0x628C, _0x628C, _0x8882, _0x5582)
table.insert(_0xCB31, _0xD304)
table.insert(_0xCB31, _0x57D5)
end
function _0x4699.show(enabled: boolean)
_0x4699.showing = enabled
_0x4699.show_id += 1
if not enabled then
_0x3F42()
return
end
local _0x858C = _0x4699.show_id
task.spawn(function()
local _0x5C70: BasePart?, last_goal: any = nil, nil
while _0x4699.showing and _0x4699.show_id == _0x858C do
local _0xEB22, _0xD04E, _0xA661, _0x693B = pcall(_0xA606)
if not _0xEB22 then
_0xD04E, _0xA661, _0x693B = nil, nil,"Could not read the challenge"end
local _0x7748: any = _0xA661 and (_0xA661.part or _0xA661.position)
if _0xD04E ~= _0x5C70 or _0x7748 ~= last_goal then
_0x5C70, last_goal = _0xD04E, _0x7748
_0x3F42()
if _0xD04E then
_0x73E9(_0xD04E,"BLOCK", Color3.fromRGB(90, 200, 255))
end
if _0xA661 and _0xA661.part then
_0x73E9(_0xA661.part,"GOAL", Color3.fromRGB(90, 255, 120))
elseif _0xA661 thenlocal _0x0D45 = Instance.new("Part")
_0x0D45.Name, _0x0D45.Anchored, _0x0D45.CanCollide, _0x0D45.CanQuery, _0x0D45.CanTouch ="AliTRDGoal", true, false, false, false
_0x0D45.Size, _0x0D45.Position, _0x0D45.Transparency = Vector3.new(4, 0.2, 4), _0xA661.position, 0.5
_0x0D45.Parent = _0x9B43
table.insert(_0xCB31, _0x0D45)
_0x73E9(_0x0D45,"GOAL", Color3.fromRGB(90, 255, 120))
end
end
if not _0x4699.pushing then
_0x4699.on_status(
if _0xD04E and _0xA661 then"Block and goal marked"else"Waiting",
if _0xD04E and _0xA661 then _0xD04E.Name .." to ".. (if _0xA661.part then _0xA661.part.Name else"your spot") else _0x693B
)
end
task.wait(0.5)
end
end)
end
endlocal _0x5CEE = {
enabled = false, _0xC1F1 = 0,
on_status = function(_0x5CD3: string, _0x5CD3: string) end,
}
do
local _0x788B = {"pancake","pancakes","plate","food","eat","eating","bite","syrup","breakfast","meal","stack"}local _0x3A34 = {"PresetChat","Menu","CharacterSelect","Chat"}
local _0xE3E0 = 0.12
local _0xCAF6 = 6
local _0x7A78 = 0.5
local _0xC926: { [Instance]: boolean? } = {}
type Food = { _0x5184: string, _0xC62D: any, _0x87F1: Vector3? }
local function _0x5BCF(_0xD786: Instance, _0xA6BA: Instance?, _0x2D20: { string }): boolean
local _0x17F5: Instance? = _0xD786
for _0x5CD3 = 1, 4 do
if not _0x17F5 or _0x17F5 == _0xA6BA or _0x17F5 == _0x9B43 then
return false
elseif _0x01C7(_0x17F5.Name, _0x2D20) then
return true
end
_0x17F5 = _0x17F5.Parent
end
return false
end
local function _0xAE1D(_0x2D20: { string }): boolean
local _0x5CD3, _0x59CC, _0x05DF = _0xA93B()
return _0x01C7(_0x59CC, _0x2D20) or _0x01C7(_0x05DF, _0x2D20)
end
local function _0xE77A(_0xC62D: Instance): Vector3?
local _0x17F5 = _0xC62D.Parent
if _0x17F5 and _0x17F5:IsA("Attachment") then
return (_0x17F5 :: any).WorldPosition
elseif _0x17F5 and _0x17F5:IsA("BasePart") then
return _0x17F5.Position
elseif _0x17F5 and _0x17F5:IsA("Model") then
return (_0x17F5:GetPivot()).Position
end
return nil
end
function _0x5CEE.find_button(_0x2D20: { string }): any
local _0x92FA = _0x0FB9:FindFirstChild("PlayerGui")
for _0x5CD3, _0xD119 in if _0x92FA then _0x92FA:GetDescendants() else {} do
if not _0xD119:IsA("GuiButton") then
continue
end
local _0x8882 = if _0xD119:IsA("TextButton") then (_0xD119 :: any).Text else""if not _0x01C7(_0xD119.Name, _0x2D20) and not _0x01C7(_0x8882, _0x2D20) then
continue
end
local _0x1D3D = true
local _0x17F5: any = _0xD119
while _0x17F5 and _0x17F5 ~= _0x92FA do
if table.find(_0x3A34, _0x17F5.Name) or (_0x17F5:IsA("GuiObject") and not _0x17F5.Visible)
or (_0x17F5:IsA("ScreenGui") and not _0x17F5.Enabled) then
_0x1D3D = false
break
end
_0x17F5 = _0x17F5.Parent
end
if _0x1D3D then
return _0xD119
end
end
return nil
endfunction _0x5CEE.find_food(_0x0909: Vector3, _0x8F43: Model, _0x2D20: { string }): Food?
local _0xD119 = _0x5CEE.find_button(_0x2D20)
if _0xD119 then
return { _0x5184 ="button", _0xC62D = _0xD119, _0x87F1 = nil }
end
local _0x1ED2 = _0xA93B()
local _0x1A16 = _0xAE1D(_0x2D20)
local _0x5FCC: Food?, _0xD127 = nil, math.huge
for _0x5CD3, _0xC62D in if _0x1ED2 then _0x1ED2:GetDescendants() else {} do
local _0x5184 = if _0xC62D:IsA("ClickDetector") or _0xC62D:IsA("ProximityPrompt") then"click"elseif _0xC62D:IsA("TouchTransmitter") then"touch"else nil
if not _0x5184 or _0xA359(_0xC62D) or _0x5C97(_0xC62D) or _0x4699.get_side(_0xC62D, _0x1ED2) < 0 then
continue
end
local _0xCA24 = _0x5BCF(_0xC62D, _0x1ED2, _0x2D20)
or (_0xC62D:IsA("ProximityPrompt") and _0x01C7((_0xC62D :: any).ActionText .." ".. (_0xC62D :: any).ObjectText, _0x2D20))if not _0xCA24 and not (_0x1A16 and _0x5184 =="click") then
continue
elseif _0xC62D:IsA("ProximityPrompt") and not (_0xC62D :: any).Enabled then
continue
end
local _0x87F1 = _0xE77A(_0xC62D)
if _0x87F1 then
local _0x4A85 = (_0x87F1 - _0x0909).Magnitude + (if _0xCA24 then 0 else 1000) + (if _0x5184 =="touch"then 5000 else 0)
if _0x4A85 < _0xD127 then
_0x5FCC, _0xD127 = { _0x5184 = _0x5184, _0xC62D = _0xC62D, _0x87F1 = _0x87F1 }, _0x4A85
end
end
end
if _0x5FCC and _0xD127 < 5000 then
return _0x5FCC
end
for _0x5CD3, container in { _0x8F43 :: Instance, _0x0FB9:FindFirstChildOfClass("Backpack") } do
for _0x5CD3, _0x9271 in container:GetChildren() do
if _0x9271:IsA("Tool") and (_0x01C7(_0x9271.Name, _0x2D20) or _0x01C7(_0x9271.Name, {"fork","spoon"})) then
return { _0x5184 ="tool", _0xC62D = _0x9271, _0x87F1 = nil }
end
end
end
return _0x5FCC
end
function _0x5CEE.eat(_0xDA7F: Food, _0x22A8: () -> boolean): (boolean, string)
local _0x8F43, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
if not _0x8F43 or not _0x8DC9 or not _0x19C1 then
return false,"You are not in play right now"end
local _0xC62D = _0xDA7F.input
if _0xDA7F.kind =="button"then
if not firesignal and not getconnections then
return false,"Your executor cannot press game buttons"end
for _0x5CD3, event in {"MouseButton1Down","MouseButton1Click","Activated","MouseButton1Up"} do
if firesignal then
pcall(firesignal, _0xC62D[event])
else
pcall(function()
for _0x5CD3, connection in getconnections(_0xC62D[event]) do
connection:Fire()
end
end)
end
end
return true,"Pressing ".. _0xC62D.Name
elseif _0xDA7F.kind =="tool"then
if _0xC62D.Parent ~= _0x8F43 then
_0x19C1:EquipTool(_0xC62D)
end
_0xC62D:Activate()
return true,"Eating with ".. _0xC62D.Name
end
local _0x87F1 = _0xDA7F.position :: Vector3
local _0x6065 = if _0xDA7F.kind =="touch"then 2 else math.min(_0xC62D.MaxActivationDistance - 1, _0xCAF6)
if (_0x8DC9.Position - _0x87F1).Magnitude > math.max(_0x6065, 3) then
if _0x5CEE.enabled then
_0x5CEE.on_status("Walking to the pancakes","")
end
if not _0xE5F1.walk_to(_0x87F1 - Vector3.new(0, 3, 0), function()
return _0x22A8() and _0xC62D:IsDescendantOf(_0x9B43)
end) and (_0x8DC9.Position - _0x87F1).Magnitude > math.max(_0x6065, 3) + 6 then
return false,"No way to walk to the food"end
_0x19C1:MoveTo(_0x8DC9.Position)
end
if _0xDA7F.kind =="touch"then
if firetouchinterest and _0xC62D.Parent then
pcall(firetouchinterest, _0x8DC9, _0xC62D.Parent, 0)
pcall(firetouchinterest, _0x8DC9, _0xC62D.Parent, 1)
end
_0x19C1:MoveTo(_0x87F1)
elseif _0xC62D:IsA("ClickDetector") then
if not fireclickdetector then
return false,"Your executor cannot click for you"end
pcall(fireclickdetector, _0xC62D)
elseif fireproximityprompt and (_0xC62D.HoldDuration < 0.3 or not _0xC926[_0xC62D]) then_0xC926[_0xC62D] = true
pcall(fireproximityprompt, _0xC62D)
else
_0xC926[_0xC62D] = nil
_0xC62D:InputHoldBegin()
task.wait(_0xC62D.HoldDuration + 0.05)
_0xC62D:InputHoldEnd()
end
return true,"Eating"end
table.insert(_0xE5F1.helpers, { _0x03CA ="Shape match", _0x2D20 = _0xDF24.words, feature = _0xDF24 })
table.insert(_0xE5F1.helpers, { _0x03CA ="Pancake challenge", _0x2D20 = {"pancake","pancakes"}, feature = _0x5CEE })
table.insert(_0xE5F1.helpers, { _0x03CA ="Canoe jousting", _0x2D20 = {"canoe","joust","jousting"}, feature = _0x61DF })
table.insert(_0xE5F1.helpers, { _0x03CA ="Block push challenge", _0x2D20 = {"push","pushing"}, feature = _0x4699 })_0x78D5.on_arrival["Food Fright"] = function(_0x22A8: () -> boolean)
local _0xEF5A = _0x5CEE.enabled
if not _0xEF5A then
_0x5CEE.set(true)
end
_0x78D5.on_status("Eating","At the pancakes")
while _0x22A8() do
task.wait(0.5)
end
if not _0xEF5A then
_0x5CEE.set(false)
end
end
function _0x5CEE.set(enabled: boolean)
_0x5CEE.enabled = enabled
_0x5CEE.run_id += 1
if not enabled then
_0x5CEE.on_status("Off","Turn it on when the pancake challenge starts")
return
end
local _0xC1F1 = _0x5CEE.run_id
local function _0x22A8(): boolean
return _0x5CEE.enabled and _0x5CEE.run_id == _0xC1F1 and _0xBA74(_0x0FB9.Name) ~= nil
end
task.spawn(function()
local _0x4114 = 0
local _0xD37A = false
while _0x5CEE.enabled and _0x5CEE.run_id == _0xC1F1 do
local _0x8F43, _0x8DC9 = _0xA834()
if not _0x22A8() or not _0x8F43 or not _0x8DC9 then
_0xD37A = false
_0x5CEE.on_status("Waiting","Starts when you are in the challenge")
task.wait(_0x7A78)
continue
elseif not _0xD37A then
_0xD37A, _0x4114 = true, 0
end
local _0xC14E, _0xDA7F = pcall(_0x5CEE.find_food, _0x8DC9.Position, _0x8F43, _0x788B)
if not _0xC14E or not _0xDA7F then
_0x5CEE.on_status("No pancakes found", if _0xC14E then"Looks again every moment"else tostring(_0xDA7F))
task.wait(_0x7A78)
continue
end
local _0xEB22, _0x7F3E, _0x693B = pcall(_0x5CEE.eat, _0xDA7F, _0x22A8)
if _0xEB22 and _0x7F3E then
_0x4114 += 1
_0x5CEE.on_status("Eating", _0x693B ..", ".. _0x4114 .." bites")
task.wait(_0xE3E0)
else
_0x5CEE.on_status("Not eating", if _0xEB22 then _0x693B else tostring(_0x7F3E))
task.wait(1)
end
end
end)
end
endlocal _0xDFB3 = {
enabled = false, _0xC1F1 = 0,
on_status = function(_0x5CD3: string, _0x5CD3: string) end,
}
dolocal _0x9B73 = {"sundae","sundaes","icecream","cream","dessert"}
local _0xEE1F = {"cream","icecream","scoop","vanilla","strawberry","chocolate","cherry","cherries","nut","nuts","peanut","peanuts","syrup","sauce","fudge","caramel","sprinkle","sprinkles","banana","whipped","topping","toppings","ingredient","ingredients",
}
local _0x0BBD = {"bowl","sundae","serve","mixer","blender","table","counter","plate","intern","interns"}
local _0x4F4A = {"eat","eating","bite","sundae","spoon","food"}
local _0xE3E0 = 0.12
local _0xDC84 = 3
local _0x8A08 = 8
local _0x42AF = 12local _0xD703 = 4
local _0x01A2 = {"collect","grab","take","pick","pickup","get","scoop","refill"}
local _0xF6A5 = 5local function _0x09CF(_0x59CC: string, _0x2D20: { string }): boolean
for _0x5CD3, _0xC201 in _0x2D20 do
if _0x522B(_0x59CC, _0xC201) then
return true
end
end
return false
end
local _0xD346 = {"collect","grab","take","pick","pickup"}
_0xDFB3.is_called = _0x09CF
type Item = { _0x59BD: Instance, _0xCC99: string, _0x83B8: Instance, _0x87F1: Vector3 }local _0x40EE = {"push","canoe","joust","jousting","sword","paintball","dodgeball","dodgebrawl","pancake","pancakes","grandma","grandmas","footsteps","cards","memory","shape",
}
local function _0x3AB6(): boolean
local _0x5CD3, _0x59CC, _0x05DF = _0xA93B()
if _0xE5F1.plays_final and _0x81CC() then
return false
end
return _0x09CF(_0x59CC, _0x9B73) or (_0x59CC ~=""and _0x05DF ~="Obby"and not _0x01C7(_0x59CC, _0x40EE))
endlocal function _0x8067(_0x0909: Vector3, _0x2D20: { string }, anything: boolean): { Item }
local _0x1ED2: Instance? = _0xA93B()
local _0x6DFF: { [Instance]: Item } = {}local _0x9FA9 = _0x1ED2 and _0x1ED2.Parent
for _0x5CD3, _0xC62D in if _0x1ED2 then (_0x9FA9 or _0x1ED2):GetDescendants() else {} do
local _0x00AA = _0xC62D:IsA("ClickDetector") or _0xC62D:IsA("ProximityPrompt")
if not (_0x00AA or _0xC62D:IsA("TouchTransmitter")) or _0xA359(_0xC62D) or _0x5C97(_0xC62D)
or _0x4699.get_side(_0xC62D, _0x1ED2) < 0 then
continue
elseif _0xC62D:IsA("ProximityPrompt") and not (_0xC62D :: any).Enabled then
continue
end
local _0x622A: Instance? = nil
local _0x17F5 = _0xC62D.Parent
for _0x5CD3 = 1, 4 do
if not _0x17F5 or _0x17F5 == _0x1ED2 then
break
elseif _0x09CF(_0x17F5.Name, _0x2D20) then
_0x622A = _0x17F5
break
end
_0x17F5 = _0x17F5.Parent
end
local _0xCC99 = _0x622A and _0x622A.Name
if not _0xCC99 and _0xC62D:IsA("ProximityPrompt") then
local _0x8882 = (_0xC62D :: any).ActionText .." ".. (_0xC62D :: any).ObjectText
_0xCC99 = if _0x09CF(_0x8882, _0x2D20) or (_0x2D20 == _0xEE1F and _0x09CF(_0x8882, _0xD346)) then _0x8882 else nil
end
local _0xBA9C = if _0xC62D:IsA("ProximityPrompt") then (_0xC62D :: any).ActionText .." ".. (_0xC62D :: any).ObjectText else""if not _0xCC99 and anything and _0x00AA and _0xC62D.Parent and not _0x09CF(_0xBA9C .." ".. _0xC62D.Parent.Name, _0x4F4A) then
_0xCC99 = _0xC62D.Parent.Name
end
local _0x628C = _0xC62D:FindFirstAncestorWhichIsA("BasePart")
local _0x83B8 = _0x622A or _0xC62D.Parent
if not _0xCC99 or not _0x628C or not _0x83B8 then
continue
end
local _0x59BD = _0x83B8
local _0x7EE9 = _0x6DFF[_0x59BD]
if not _0x7EE9 or (_0x628C.Position - _0x0909).Magnitude < (_0x7EE9.position - _0x0909).Magnitude then
_0x6DFF[_0x59BD] = { _0x59BD = _0x59BD, _0xCC99 = _0xCC99, _0x83B8 = _0x83B8, _0x87F1 = _0x628C.Position }
end
end
local _0x4AB4: { Item } = {}
for _0x5CD3, _0x9B25 in _0x6DFF do
table.insert(_0x4AB4, _0x9B25)
end
table.sort(_0x4AB4, function(_0x4EE4, _0x0D63)
return (_0x4EE4.position - _0x0909).Magnitude < (_0x0D63.position - _0x0909).Magnitude
end)
return _0x4AB4
endlocal function _0x0884(_0x83B8: Instance)
local _0x9923 = _0x83B8:GetDescendants()
table.insert(_0x9923, _0x83B8)
for _0x5CD3, _0x41AE in _0x9923 do
if _0x41AE:IsA("ProximityPrompt") and _0x41AE.Enabled then
local _0x5128 = _0x41AE.RequiresLineOfSight
pcall(function()
_0x41AE.RequiresLineOfSight = false
_0x41AE:InputHoldBegin()
task.wait(_0x41AE.HoldDuration + 0.1)
_0x41AE:InputHoldEnd()
_0x41AE.RequiresLineOfSight = _0x5128
end)
end
end
endlocal function _0xCF7C(_0x9B25: Item, _0x22A8: () -> boolean): boolean
local _0x5CD3, _0x8DC9 = _0xA834()
if not _0x8DC9 then
return false
end
if (_0x8DC9.Position - _0x9B25.position).Magnitude > _0xF6A5 then
_0xE5F1.walk_to(_0x9B25.position - Vector3.new(0, 3, 0), function()
return _0x22A8() and _0x9B25.object:IsDescendantOf(_0x9B43)
end)
end
if not _0x22A8() or not _0x8DC9.Parent or (_0x8DC9.Position - _0x9B25.position).Magnitude > _0xF6A5 + 6 then
return false
end
for _0x5CD3 = 1, _0xDC84 do
if not _0x22A8() or not _0x9B25.object:IsDescendantOf(_0x9B43) then
break
end
_0x91F0(_0x9B25.object, _0x8DC9)
_0x0884(_0x9B25.object)
task.wait(0.25)
end
return true
endlocal _0xBBD3 = {"vanilla","chocolate","strawberry","sprinkles"}
local _0x01D3 = 0.4
local _0x848F = 3
local _0xAE0B = 2.5
local _0x367B = 12
local _0x451A = 90
local _0x8300 = 12
local _0x5127 = false
local function _0x30CF(_0x83B8: Instance?): any
return _0x83B8 and _0x83B8:FindFirstChildWhichIsA("ProximityPrompt", true)
end
local function _0xF917(_0x41AE: Instance): any
return _0x41AE:FindFirstAncestorWhichIsA("BasePart")
end
local function _0xE66B(): { { _0x59CC: string, _0x41AE: any } }?
local _0x1ED2 = _0xA93B()
local _0x4AB4 = _0x1ED2 and _0x1ED2:FindFirstChild("CollectItems", true)
local _0x9FA9 = _0x4AB4 and (_0x4AB4:FindFirstChild("ToCollect") or _0x4AB4)
local _0x613A = {}
for _0x5CD3, _0x83B8 in if _0x9FA9 then _0x9FA9:GetChildren() else {} do
local _0x41AE = _0x30CF(_0x83B8)
if _0x41AE and _0xF917(_0x41AE) then
table.insert(_0x613A, { _0x59CC = _0x83B8.Name, _0x41AE = _0x41AE })
end
end
table.sort(_0x613A, function(_0x4EE4, _0x0D63)
local _0x2B06, _0xB646 = table.find(_0xBBD3, _0x4EE4.name:lower()) or 9, table.find(_0xBBD3, _0x0D63.name:lower()) or 9
return if _0x2B06 == _0xB646 then _0x4EE4.name < _0x0D63.name else _0x2B06 < _0xB646
end)
return if #_0x613A > 0 then _0x613A else nil
endlocal function _0x2FD3(): any
local _0x1ED2 = _0xA93B()
local _0x88CF = _0xBA74(_0x0FB9.Name)
for _0x5CD3, _0x78F6 in { _0x0FB9.Name, _0x88CF or""} do
for _0x5CD3, _0xF159 in if _0x1ED2 and _0x78F6 ~=""then _0x1ED2:GetDescendants() else {} do
if _0xF159.Name == _0x78F6 then
local _0x41AE = _0x30CF(_0xF159:FindFirstChild("CollectProduct", true) or _0xF159)
if _0x41AE and _0xF917(_0x41AE) and not _0x41AE:FindFirstAncestor("CollectItems") then
return _0x41AE
end
end
end
end
return nil
end
local function _0x1D6B(_0x41AE: any): boolean
return _0x41AE ~= nil and _0x41AE:IsDescendantOf(_0x9B43) and _0x41AE.Enabled
endlocal function _0xA257(_0x41AE: any): Vector3
local _0x87F1 = _0xF917(_0x41AE).Position
local _0x6065 = math.max(_0x41AE.MaxActivationDistance - 1, 3)
local _0x8F43, _0x8DC9 = _0xA834()
local _0x4779 = RaycastParams.new()
_0x4779.FilterType = Enum.RaycastFilterType.Exclude
_0x4779.FilterDescendantsInstances = { _0x8F43 :: any }
local _0x5FCC: Vector3?, _0x14C3 = nil, math.huge
for _0x5CD3, _0x38AE in { 3.5, 4.5 } do
for _0x17AF = 0, 7 do
local _0xAE91 = _0x17AF * math.pi / 4
local _0x05AD = _0x87F1 + Vector3.new(math.cos(_0xAE91) * _0x38AE, 2, math.sin(_0xAE91) * _0x38AE)
local _0x9D87 = _0x9B43:Raycast(_0x05AD, Vector3.new(0, -8, 0), _0x4779)
local _0x0D45 = if _0x9D87 and _0x9D87.Normal.Y > 0.7 then _0x9D87.Position + Vector3.new(0, 3, 0) else nil
local _0x9516 = if _0x0D45 and _0x8DC9 then (_0x0D45 - _0x8DC9.Position).Magnitude else math.huge
if _0x0D45 and (_0x0D45 - _0x87F1).Magnitude < _0x6065 and _0x9516 < _0x14C3 then
_0x5FCC, _0x14C3 = _0x0D45, _0x9516
end
end
if _0x5FCC then
break
end
end
return _0x5FCC or _0x87F1 + Vector3.new(0, 1.5, math.min(_0x6065, 3.5))
endlocal function _0xB929(_0x0D45: Vector3, _0x1505: _0x3033, _0x22A8: () -> boolean, _0x70F0: (() -> boolean)?): boolean
local _0x3EFE = os.clock()
local _0xFACF = 0
local _0x1F21: Vector3? = nil
while _0x22A8() do
local _0x8F43, _0x8DC9 = _0xA834()
if not _0x8F43 or not _0x8DC9 then
return false
elseif _0x70F0 and _0x70F0() then
return true
elseif os.clock() - _0x3EFE > _0x1505 then
return false
end
if _0x1F21 and (_0x8DC9.Position - _0x1F21).Magnitude > _0x8300 then
_0xFACF += 1
if _0xFACF >= 3 and not _0x5127 then_0x5127 = true
return false
end
end
_0x8F43:PivotTo(CFrame.new(_0x0D45) * _0x8DC9.CFrame.Rotation)
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
_0x1F21 = _0x0D45
task.wait()
end
return false
end
local function _0x0D9E(_0x0D45: Vector3, _0x22A8: () -> boolean)
local _0x5CD3, _0x6605 = _0xA834()
if not _0x6605 or (_0x6605.Position - _0x0D45).Magnitude < 2 then
return
end
pcall(function()
_0x0FB9:RequestStreamAroundAsync(_0x0D45, 2)
end)
if not _0x5127 then
return
endlocal _0x245D = math.max(_0x6605.Position.Y, _0x0D45.Y) + 8
local _0x1567 = _0x6605.Position
for _0x5CD3, _0xA661 in { Vector3.new(_0x6605.Position.X, _0x245D, _0x6605.Position.Z), Vector3.new(_0x0D45.X, _0x245D, _0x0D45.Z), _0x0D45 } do
while _0x22A8() do
local _0x17AF = _0x451A * math.clamp(task.wait(), 0, 0.05)
local _0x8F43, _0x8DC9 = _0xA834()
if not _0x8F43 or not _0x8DC9 then
return
elseif (_0x8DC9.Position - _0x1567).Magnitude > _0x8300 then
_0x1567 = _0x8DC9.Position
end
local _0x3E8D = _0xA661 - _0x1567
local _0x954C = _0x3E8D.Magnitude <= _0x17AF
_0x1567 = if _0x954C then _0xA661 else _0x1567 + _0x3E8D.Unit * _0x17AF
_0x8F43:PivotTo(CFrame.new(_0x1567) * _0x8DC9.CFrame.Rotation)
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
if _0x954C then
break
end
end
end
endlocal function _0x875B(_0x41AE: any, _0x3E41: _0x3033, _0x22A8: () -> boolean, has_worked: () -> boolean): boolean
local _0x0D45 = _0xA257(_0x41AE)
for try = 1, _0x3E41 do
if has_worked() then
return true
elseif not _0x22A8() or not _0x1D6B(_0x41AE) then
return false
end
_0x0D9E(_0x0D45, _0x22A8)_0xB929(_0x0D45, 0.25, _0x22A8)
if not _0x1D6B(_0x41AE) then
return has_worked()
end
local _0x5128 = _0x41AE.RequiresLineOfSight
_0x41AE.RequiresLineOfSight = false
_0x41AE:InputHoldBegin()
local _0x7F3E = _0xB929(_0x0D45, _0x41AE.HoldDuration + 0.15, _0x22A8, has_worked)
_0x41AE:InputHoldEnd()
_0x41AE.RequiresLineOfSight = _0x5128
_0x7F3E = _0x7F3E or _0xB929(_0x0D45, _0x01D3, _0x22A8, has_worked)
if not _0x7F3E and fireproximityprompt and _0x1D6B(_0x41AE) and _0x22A8() then
pcall(fireproximityprompt, _0x41AE)
_0x7F3E = _0xB929(_0x0D45, _0x01D3, _0x22A8, has_worked)
end
if _0x7F3E then
return true
end
end
return has_worked()
endlocal function _0x6A45(): _0x3033
local _0x85C7 = 0
for _0x5CD3, container in { _0x0FB9.Character or false, _0x0FB9:FindFirstChildOfClass("Backpack") or false } do
for _0x5CD3, _0xB912 in if container then (container :: Instance):GetDescendants() else {} do
if _0xB912:IsA("Tool") or _0xB912:IsA("Model") or _0xB912:IsA("BasePart") then
_0x85C7 += 1
end
end
end
return _0x85C7
end
local function _0x18F9(_0x22A8: () -> boolean)
local _0x1ED2 = _0xA93B()
local _0x571F, _0x4114 = 0, 0
_0x5127 = false
while _0x22A8() and _0xA93B() == _0x1ED2 and _0x571F < _0x367B do
if not _0xE5F1.can_move() then
_0xDFB3.on_status("Waiting for the start","It wins by itself then")
task.wait(0.1)
continue
end
local _0x613A, _0xDC2E = _0xE66B(), _0x2FD3()
if not _0x613A then
return
end
_0x571F += 1local _0xF179 = _0x571F % 2 == 0
local _0x16B1 = if _0xDC2E then _0xA257(_0xDC2E) else nil
local function _0x1C26(): boolean
return _0x1D6B(_0xDC2E)
end
for _0x05B2, _0xE519 in _0x613A do
if _0x1C26() or not _0x22A8() then
break
elseif not _0x1D6B(_0xE519.prompt) then
continue
end
_0xDFB3.on_status("Getting ".. _0xE519.name, string.format("%d of %d", _0x05B2, #_0x613A))
local _0x1972 = _0x6A45()
_0x875B(_0xE519.prompt, if _0x571F == 1 then 1 else _0x848F, _0x22A8, function()
return _0x1C26() or not _0x1D6B(_0xE519.prompt) or _0x6A45() > _0x1972
end)
if _0xF179 and _0x16B1 and not _0x1C26() then
_0x0D9E(_0x16B1, _0x22A8)
_0xB929(_0x16B1, 0.6, _0x22A8, _0x1C26)
end
end
if not _0xDC2E then
_0xDFB3.on_status("Your stump is not there","Eat it yourself, or send Copy Challenge Info")
task.wait(1)
continue
end
_0xDFB3.on_status("Back to your stump","Waits until you can eat")
_0x0D9E(_0x16B1 :: Vector3, _0x22A8)
if _0xB929(_0x16B1 :: Vector3, _0xAE0B, _0x22A8, _0x1C26) then
_0xDFB3.on_status("Eating","Almost done")while _0x22A8() and _0x1D6B(_0xDC2E) do
if not _0x875B(_0xDC2E, 6, _0x22A8, function()
return not _0x1D6B(_0xDC2E)
end) then
break
end
_0xB929(_0x16B1 :: Vector3, 0.5, _0x22A8, _0x1C26)
end
if not _0x1D6B(_0xDC2E) then
_0x4114 += 1
_0x571F = 0
_0xDFB3.on_status("Sundae eaten","Waiting for the game")
local _0xC295 = os.clock() + 6
while _0x22A8() and _0xA93B() == _0x1ED2 and os.clock() < _0xC295 and not _0x1D6B(_0xDC2E) do
task.wait(0.1)
end
if _0x4114 >= 3 thenwhile _0x22A8() and _0xA93B() == _0x1ED2 and not _0x1D6B(_0xDC2E) do
task.wait(0.5)
end
end
end
end
end
if _0x571F >= _0x367B then
_0xDFB3.on_status("The game does not accept it","Send Copy Challenge Info while you hold an ice cream")
task.wait(5)
end
end
local function _0xA7B5(_0x22A8: () -> boolean)
if _0xE66B() then
_0x18F9(_0x22A8)
return
end
local _0xC243: { [Instance]: boolean } = {}
local _0x95CE: { [Instance]: _0x3033 } = {}
local _0xCB32, _0x4EDD = 0, 0
local _0x262A = false
local _0x2B3C: _0x3033? = nil
local _0x08A3, _0xF0EA = 0, false
local _0x1ED2 = _0xA93B()
local function _0x6990(_0x2D20: { string }, anything: boolean, _0x03CA: string): string?
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x9DA4 = false
for _0x5CD3, _0x9B25 in if _0x8DC9 then _0x8067(_0x8DC9.Position, _0x2D20, anything) else {} do
if _0xC243[_0x9B25.key] then
continue
elseif os.clock() < (_0x95CE[_0x9B25.key] or 0) then
_0x9DA4 = true
continue
end
_0xDFB3.on_status(_0x03CA, _0x9B25.label ..", ".. _0xCB32 .." done")
if _0xCF7C(_0x9B25, _0x22A8) then
_0xC243[_0x9B25.key] = true
_0xCB32 += 1
elseif _0x22A8() then
_0x95CE[_0x9B25.key] = os.clock() + _0x8A08
_0xDFB3.on_status("No way to walk there", _0x9B25.label ..". Trying the others first")
end
return"used"end
return if _0x9DA4 then"blocked"else nil
end
local function _0x52DA(): boolean
local _0x5CD3, _0x8DC9 = _0xA834()
for _0x5CD3, _0x9B25 in if _0x8DC9 then _0x8067(_0x8DC9.Position, _0xEE1F, false) else {} do
if not _0xC243[_0x9B25.key] and os.clock() >= (_0x95CE[_0x9B25.key] or 0) then
return false
end
end
return true
end
while _0x22A8() do
local _0x8F43, _0x8DC9 = _0xA834()
if not _0x8F43 or not _0x8DC9 then
task.wait(0.5)
continue
elseif _0xA93B() ~= _0x1ED2 then
return
end
local _0xD119 = _0x5CEE.find_button(_0x4F4A)if (_0xCB32 == 0 or _0xF0EA) and _0x52DA() and _0x08A3 < _0x42AF then
_0x08A3 += 1
if _0x6990(_0xEE1F, true,"Trying to collect") =="used"then
_0xF0EA = true
continue
end
end
local _0xAF53 = _0x5CEE.find_button(_0x01A2)
if _0xAF53 and _0xAF53 ~= _0xD119 and not _0x2B3C then
_0x5CEE.eat({ _0x5184 ="button", _0xC62D = _0xAF53, _0x87F1 = nil }, _0x22A8)
end
if _0xD119 and _0x52DA() then
_0x2B3C = _0x2B3C or os.clock()
if os.clock() - (_0x2B3C :: _0x3033) > _0xD703 and _0xCB32 > 0 then
_0xDFB3.on_status("Getting more", _0x4EDD .." bites")
table.clear(_0xC243)
table.clear(_0x95CE)
_0xCB32, _0x08A3, _0xF0EA, _0x2B3C = 0, 0, false, nil
continue
end
local _0xEB22, _0x693B = _0x5CEE.eat({ _0x5184 ="button", _0xC62D = _0xD119, _0x87F1 = nil }, _0x22A8)
_0x4EDD += if _0xEB22 then 1 else 0
_0xDFB3.on_status(if _0xEB22 then"Eating"else"Not eating", if _0xEB22 then _0x4EDD .." bites"else _0x693B)
task.wait(if _0xEB22 then _0xE3E0 else 1)
continue
end
local _0xDB24 = _0x6990(_0xEE1F, false,"Collecting")
if not _0xDB24 then
_0xDB24 = _0x6990(_0x0BBD, false,"Making the ice cream")
end
if _0xDB24 =="used"then
task.wait(0.1)
continue
end
local _0x1FA6 = _0xE5F1.get_finish()
if not _0xDB24 and _0x1FA6 and not _0x262A then
_0xDFB3.on_status("Going to the finish", _0xCB32 .." done")
_0x262A = _0xE5F1.walk_to(_0x1FA6.Position + Vector3.new(0, _0x1FA6.Size.Y / 2, 0), _0x22A8)
task.wait(0.5)
continue
end
local _0xDA7F = not _0xDB24 and _0x5CEE.find_food(_0x8DC9.Position, _0x8F43, _0x4F4A)
if _0xDA7F then
local _0xEB22, _0x693B = _0x5CEE.eat(_0xDA7F, _0x22A8)
_0x4EDD += if _0xEB22 then 1 else 0
_0xDFB3.on_status(if _0xEB22 then"Eating"else"Not eating", if _0xEB22 then _0x4EDD .." bites"else _0x693B)
task.wait(if _0xEB22 then _0xE3E0 else 1)
continue
end
if _0xCB32 == 0 and not _0xDB24 thenif _0x6990(_0xEE1F, true,"Trying") then
continue
end
_0xDFB3.on_status("No ingredients found","Looks again every moment")
elseif not _0xDB24 then_0xDFB3.on_status("Waiting for the eating part", _0xCB32 .." done")
task.wait(2)
table.clear(_0xC243)
_0xCB32, _0x262A = 0, false
end
task.wait(0.5)
end
end
_0xDFB3.find_items, _0xDFB3.use_item = _0x8067, _0xCF7Cfunction _0xDFB3.get_info(): string
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x1ED2, _0x59CC, _0x05DF = _0xA93B()
local _0x4231 = {"ALI ICE CREAM INFO | ".. _0x59CC .." | ".. _0x05DF .." | place ".. tostring(game.PlaceId) }
local _0x0909 = if _0x8DC9 then _0x8DC9.Position else Vector3.zero
local _0xC14E: { { _0x8882: string, _0x9516: _0x3033 } } = {}
local _0x92FD: { [string]: _0x3033 } = {}
for _0x5CD3, _0xC62D in _0x9B43:GetDescendants() do
if not (_0xC62D:IsA("ProximityPrompt") or _0xC62D:IsA("ClickDetector") or _0xC62D:IsA("TouchTransmitter") or _0xC62D:IsA("Tool")) or _0x5C97(_0xC62D) then
continue
end
local _0x628C = _0xC62D:FindFirstAncestorWhichIsA("BasePart") or _0xC62D:FindFirstChildWhichIsA("BasePart", true)
local _0x9516 = if _0x628C then ((_0x628C :: BasePart).Position - _0x0909).Magnitude else math.huge
if _0x9516 > 250 then
continue
end
local _0x69E0 = _0xC62D:GetFullName():gsub(_0x0FB9.Name,"ME")
_0x92FD[_0x69E0] = (_0x92FD[_0x69E0] or 0) + 1
if _0x92FD[_0x69E0] > 2 then
continue
end
local _0x8E09 = if _0xC62D:IsA("ProximityPrompt") then string.format(" | '%s' '%s' hold %.1f on %s", _0xC62D.ActionText, _0xC62D.ObjectText, _0xC62D.HoldDuration, tostring(_0xC62D.Enabled)) else""table.insert(_0xC14E, { _0x8882 = _0xC62D.ClassName .." ".. _0x69E0 .. _0x8E09 .. string.format(" | %.0f away", _0x9516), _0x9516 = _0x9516 })
end
table.sort(_0xC14E, function(_0x4EE4, _0x0D63)
return _0x4EE4.distance < _0x0D63.distance
end)
for _0x05B2 = 1, math.min(#_0xC14E, 120) do
table.insert(_0x4231, _0xC14E[_0x05B2].text)
end
for _0x5CD3, container in { _0x0FB9.Character :: any, _0x0FB9:FindFirstChildOfClass("Backpack") } do
for _0x5CD3, _0xB912 in container:GetChildren() do
if _0xB912:IsA("Tool") or _0xB912:IsA("Model") then
table.insert(_0x4231,"you have ".. _0xB912.ClassName .." ".. _0xB912.Name)
end
end
end
local _0x92FA = _0x0FB9:FindFirstChild("PlayerGui")
local _0x6B4B = 0
for _0x5CD3, _0xD119 in if _0x92FA then _0x92FA:GetDescendants() else {} do
if _0xD119:IsA("GuiButton") and _0xD119.Visible and _0xD119.AbsoluteSize.X > 0 and _0x6B4B < 40 then
_0x6B4B += 1
table.insert(_0x4231,"button ".. _0xD119:GetFullName():gsub("^.-PlayerGui%.","") .. (if _0xD119:IsA("TextButton") then" '".. (_0xD119 :: any).Text .."'"else""))
end
end
return table.concat(_0x4231,"\n")
end
table.insert(_0xE5F1.helpers, 1, { _0x03CA ="Ice cream challenge", _0x2D20 = _0x9B73, feature = _0xDFB3 })
function _0xDFB3.set(enabled: boolean)
_0xDFB3.enabled = enabled
_0xDFB3.run_id += 1
if not enabled then
_0xDFB3.on_status("Off","Turn it on any time, it waits for the ice cream challenge")
return
end
local _0xC1F1 = _0xDFB3.run_id
local function _0x22A8(): boolean
return _0xDFB3.enabled and _0xDFB3.run_id == _0xC1F1 and _0xBA74(_0x0FB9.Name) ~= nil and _0x3AB6()
end
task.spawn(function()
while _0xDFB3.enabled and _0xDFB3.run_id == _0xC1F1 do
if _0x22A8() then
local _0xEB22, _0x693B = pcall(_0xA7B5, _0x22A8)
if not _0xEB22 then
_0xDFB3.on_status("Something went wrong", tostring(_0x693B))
task.wait(2)
end
else
local _0x5CD3, _0x59CC = _0xA93B()
_0xDFB3.on_status("Waiting", if _0x59CC ~=""and _0xBA74(_0x0FB9.Name) then _0x59CC .." is not the ice cream challenge"else"Starts when you are in the challenge")
end
task.wait(0.5)
end
end)
end
endlocal _0x419E = {
enabled = false, _0xC1F1 = 0,
on_status = function(_0x5CD3: string, _0x5CD3: string) end,
}
do
local _0x753C = {"cheese","food","key","torch","wood","log","match","matches","lighter","paddle","oar","boat","canoe","raft","rope","flag","lever","button","marshmallow","bucket","map",
}local _0xB88C = {"sword","trophy","crown","finish","win","winner","million","money","suitcase","case","briefcase","idol"}
local _0x4F4A = {"eat","eating","bite","cheese","food"}
local _0xE3E0 = 0.12
local _0xD796 = 150
local _0x8A08 = 6
local _0x9456 = 5
local _0xB8A9 = 14
local function _0xDB63(_0xC95A: Vector3): Vector3
return Vector3.new(_0xC95A.X, 0, _0xC95A.Z)
end
local function _0x618F(_0x0909: Vector3, _0xCFBB: { [Instance]: _0x3033 }): any
local _0x1ED2 = _0xA93B()
local _0x9FA9 = _0x1ED2 and (_0x1ED2.Parent or _0x1ED2)
local _0x5FCC: any, _0x14C3 = nil, math.huge
for _0x5CD3, _0x379C in if _0x9FA9 then _0x9FA9:GetDescendants() else {} do
if (_0x379C:IsA("VehicleSeat") or _0x379C:IsA("Seat")) and not (_0x379C :: any).Occupant and not (_0x379C :: any).Disabled
and os.clock() >= (_0xCFBB[_0x379C] or 0) thenlocal _0x9516 = ((_0x379C :: any).Position - _0x0909).Magnitude + (if _0x379C:IsA("VehicleSeat") then 0 else 500)
if _0x9516 < _0x14C3 then
_0x5FCC, _0x14C3 = _0x379C, _0x9516
end
end
end
return _0x5FCC
endlocal function _0xC609(_0x379C: any, _0x22A8: () -> boolean): boolean
local _0x19C1 = _0xCA81()
local _0x1F21, _0xFEAF = _0x379C.Position, os.clock()
while _0x19C1 and _0x19C1.Parent and _0x22A8() and _0x19C1.SeatPart == _0x379C do
local _0x1FA6 = _0xE5F1.get_finish()
local _0x3E8D = if _0x1FA6 then _0xDB63(_0x1FA6.Position - _0x379C.Position) else _0xDB63(_0x379C.CFrame.LookVector) * 100
if _0x1FA6 and _0x3E8D.Magnitude < _0xB8A9 then
break
end
local _0x0DA4, _0xD836 = _0xDB63(_0x379C.CFrame.LookVector).Unit, _0xDB63(_0x379C.CFrame.RightVector).Unit
local _0xCAB9, _0x18B4 = _0x3E8D.Unit:Dot(_0x0DA4), _0x3E8D.Unit:Dot(_0xD836)
local _0xAA72 = if _0xCAB9 < 0 then (if _0x18B4 >= 0 then 1 else -1) else math.clamp(_0x18B4 * 2, -1, 1)
pcall(function()
_0x379C.ThrottleFloat, _0x379C.SteerFloat = 1, _0xAA72
end)_0x19C1:Move(_0x3E8D.Unit, false)
_0x419E.on_status("Driving to the finish", if _0x1FA6 then string.format("%d studs left", _0x3E8D.Magnitude) else"Straight ahead")
if (_0x379C.Position - _0x1F21).Magnitude > 2 then
_0x1F21, _0xFEAF = _0x379C.Position, os.clock()
elseif os.clock() - _0xFEAF > _0x9456 then
break
end
task.wait()
end
pcall(function()
_0x379C.ThrottleFloat, _0x379C.SteerFloat = 0, 0
end)
if _0x19C1 and _0x19C1.Parent then
_0x19C1.Sit = false
_0x1584(_0x19C1)
end
task.wait(0.3)
return os.clock() - _0xFEAF <= _0x9456
end
local function _0x5F82(_0x8F43: Model): any
for _0x5CD3, container in { _0x8F43 :: Instance, _0x0FB9:FindFirstChildOfClass("Backpack") } do
for _0x5CD3, _0x9271 in container:GetChildren() do
if _0x9271:IsA("Tool") and _0xDFB3.is_called(_0x9271.Name, _0x4F4A) then
return _0x9271
end
end
end
return nil
end
local function _0xA7B5(_0x22A8: () -> boolean)
local _0xC243: { [Instance]: boolean } = {}
local _0xCFBB: { [Instance]: _0x3033 } = {}
local _0x1ED2 = _0xA93B()
local _0x4EDD, _0x4A51, _0x3E41 = 0, 0, 0
local _0x08F0 = 0
local _0x7C95 = falselocal function _0x4E27(_0x2D20: { string }, anything: boolean, _0x954C: boolean): boolean
local _0x5CD3, _0x8DC9 = _0xA834()
for _0x5CD3, _0x9B25 in if _0x8DC9 then _0xDFB3.find_items(_0x8DC9.Position, _0x2D20, anything) else {} do
if _0xC243[_0x9B25.key] or os.clock() < (_0xCFBB[_0x9B25.key] or 0) or _0xDFB3.is_called(_0x9B25.label, _0xB88C) ~= _0x954C then
continue
end
_0x419E.on_status(if _0x954C then"Taking the win"else"Using ".. _0x9B25.label, _0x4A51 .." done")
if _0xDFB3.use_item(_0x9B25, _0x22A8) then
_0xC243[_0x9B25.key] = true
_0x4A51 += 1
else
_0xCFBB[_0x9B25.key] = os.clock() + _0x8A08
end
return true
end
return false
end
while _0x22A8() and _0xA93B() == _0x1ED2 do
local _0x8F43, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
if not _0x8F43 or not _0x8DC9 or not _0x19C1 then
task.wait(0.5)
continue
elseif not _0xE5F1.can_move() then
_0x419E.on_status("Waiting for the start","It begins by itself")
task.wait(0.1)
continue
end
local _0x379C = _0x19C1.SeatPart
if _0x379C and _0x379C:IsA("VehicleSeat") then
if not _0xC609(_0x379C, _0x22A8) then
_0xCFBB[_0x379C] = os.clock() + _0x8A08 * 3
end
continue
end
local _0xD119 = _0x5CEE.find_button(_0x4F4A)
local _0xDA7F = if _0xD119 then { _0x5184 ="button", _0xC62D = _0xD119, _0x87F1 = nil } else nil
local _0x9271 = not _0xDA7F and _0x5F82(_0x8F43)
_0xDA7F = _0xDA7F or (if _0x9271 then { _0x5184 ="tool", _0xC62D = _0x9271, _0x87F1 = nil } else nil) :: any
if _0xDA7F and _0x4EDD < _0xD796 then
local _0xEB22, _0x693B = _0x5CEE.eat(_0xDA7F, _0x22A8)
_0x4EDD += 1
_0x419E.on_status(if _0xEB22 then"Eating"else"Not eating", if _0xEB22 then _0x4EDD .." bites"else _0x693B)
task.wait(if _0xEB22 then _0xE3E0 else 0.5)
continue
end
if _0x4E27(_0x753C, true, false) then
_0x4EDD = 0
task.wait(0.1)
continue
end
local _0xFD46 = _0x618F(_0x8DC9.Position, _0xCFBB)
if _0xFD46 and _0xFD46:IsA("VehicleSeat") then
_0x419E.on_status("Going to the boat", _0xFD46.Name)
_0xE5F1.walk_to(_0xFD46.Position, _0x22A8)
if _0x22A8() and _0x8DC9.Parent then_0x8DC9.CFrame = _0xFD46.CFrame + Vector3.new(0, 2.5, 0)
task.wait(0.3)
if _0x19C1.SeatPart ~= _0xFD46 then
pcall(function()
_0xFD46:Sit(_0x19C1)
end)
task.wait(0.4)
end
end
if _0x19C1.SeatPart ~= _0xFD46 then
_0xCFBB[_0xFD46] = os.clock() + _0x8A08 * 2
end
continue
end
if _0x4E27(_0xB88C, false, true) then
task.wait(0.1)
continue
end
if os.clock() >= _0x08F0 then
local _0xEB22 = false
if not _0x7C95 then
_0x7C95 = true
_0x419E.on_status("Going to the finish","With a recorded run, if there is one")
_0xEB22 = _0xE5F1.replay(_0x22A8)
end
local _0x1FA6 = _0xE5F1.get_finish()
if not _0xEB22 and _0x22A8() and _0x1FA6 then
_0x419E.on_status("Going to the finish","Walking")
_0xEB22 = _0xE5F1.walk_to(_0x1FA6.Position + Vector3.new(0, _0x1FA6.Size.Y / 2, 0), _0x22A8)
end
if not _0xEB22 and _0x22A8() then
local _0x0196, _0x693B, _0x7C20 = _0x8D84({ _0xCC99 ="Obby Finish", obby = true })
_0x419E.on_status(if _0x0196 then"At the finish"else _0x693B, if _0x0196 then"Waiting for the game"else _0x7C20)
elseif _0xEB22 then
_0xE5F1.step_on_finish(_0x22A8)
_0x419E.on_status("At the finish","Waiting for the game")
end
_0x3E41 += 1
_0x08F0 = os.clock() + 3
if _0x3E41 % 2 == 0 thentable.clear(_0xC243)
end
end
task.wait(0.2)
end
end
function _0x419E.set(enabled: boolean)
_0x419E.enabled, _0xE5F1.plays_final = enabled, enabled
_0x419E.run_id += 1
if not enabled then
_0x419E.on_status("Off","Turn it on any time, it waits for the final")
return
end
local _0xC1F1 = _0x419E.run_id
local function _0x22A8(): boolean
return _0x419E.enabled and _0x419E.run_id == _0xC1F1 and _0x81CC()
end
task.spawn(function()
while _0x419E.enabled and _0x419E.run_id == _0xC1F1 do
if _0x22A8() then
local _0xEB22, _0x693B = pcall(_0xA7B5, _0x22A8)
if not _0xEB22 then
_0x419E.on_status("Something went wrong", tostring(_0x693B))
task.wait(2)
end
else
_0x419E.on_status("Waiting","Starts by itself when you are in the final")
end
task.wait(0.5)
end
end)
end
endlocal _0x7352 = {
enabled = false, _0xC1F1 = 0, careful = true, _0x2D20 = {"grandma","grandmas","footsteps","footstep"},
on_status = function(_0x5CD3: string, _0x5CD3: string) end,
}
do
local _0xB879 = 23
local _0x6105 = {"HumanoidRootPart","Torso","UpperTorso","Head"}local _0x5E5E = -0.6
local _0x5555 = 0.03
local _0x9F34 = 0.12local _0x7C3A = 1
local _0xAA5C = 0.6
local _0x296F = 0.5
local _0xB543 = 0.6
local function _0xDB63(_0xC95A: Vector3): Vector3
return Vector3.new(_0xC95A.X, 0, _0xC95A.Z)
end
local function _0x8FAB(_0x0909: Vector3): Instance?
local _0x1ED2, _0x59CC = _0xA93B()
if _0x1ED2 then
return if _0x01C7(_0x59CC, _0x7352.words) then _0x1ED2 else nil
endlocal _0x9FA9 = _0x9B43:FindFirstChild("Maps")
for _0x5CD3, _0xF159 in if _0x9FA9 then _0x9FA9:GetDescendants() else {} do
if (_0xF159:IsA("Folder") or _0xF159:IsA("Model")) and _0x01C7(_0xF159.Name, _0x7352.words) then
local _0x628C = _0xF159:FindFirstChildWhichIsA("BasePart", true)
if _0x628C and (_0x628C.Position - _0x0909).Magnitude < 400 then
return _0xF159
end
end
end
return nil
endlocal function _0xD083(_0x1ED2: Instance): Instance?
local _0xB657 = _0x1ED2:FindFirstChild("ChefsMomSpawn", true)
local _0x5FCC: Instance?, _0x14C3 = nil, math.huge
for _0x5CD3, _0x1F0E in _0x1ED2:GetDescendants() do
local _0x6B38 = _0x1F0E.Parent
if _0x1F0E.Name =="Head"and _0x1F0E:IsA("BasePart") and _0x6B38 and not _0x5C97(_0x1F0E)
and (_0x6B38:FindFirstChild("Torso") or _0x6B38:FindFirstChild("UpperTorso") or _0x6B38:FindFirstChild("HumanoidRootPart")) then
local _0x9516 = if _0xB657 and _0xB657:IsA("BasePart") then (_0x1F0E.Position - _0xB657.Position).Magnitude else 0
if _0x9516 < _0x14C3 then
_0x5FCC, _0x14C3 = _0x6B38, _0x9516
end
end
end
return _0x5FCC
endlocal function _0x9624(_0xC1A9: Instance, _0x87F1: Vector3): Vector3
local _0x1FA6 = _0xE5F1.get_finish()
if _0x1FA6 then
local _0x3E8D = _0x1FA6.CFrame:PointToObjectSpace(_0x87F1)
local _0x6A33 = _0x1FA6.Size
local _0x2A0C = math.clamp(_0x3E8D.X, -math.max(_0x6A33.X / 2 - 3, 0), math.max(_0x6A33.X / 2 - 3, 0))
local _0xB52E = math.clamp(_0x3E8D.Z, -math.max(_0x6A33.Z / 2 - 3, 0), math.max(_0x6A33.Z / 2 - 3, 0))
return _0x1FA6.Position + _0x1FA6.CFrame.RightVector * _0x2A0C - _0x1FA6.CFrame.LookVector * _0xB52E
end
local _0x1F0E = (_0xC1A9 :: any).Head
local _0x38AE = _0xDB63(_0x87F1 - _0x1F0E.Position)
return _0x1F0E.Position + (if _0x38AE.Magnitude > 0.1 then _0x38AE.Unit else Vector3.xAxis) * 4
end
local function _0xA7B5(_0x1ED2: Instance, _0xC1A9: Instance, _0x22A8: () -> boolean): boolean
local _0xF768: { [string]: { _0xE8A6: _0x3033, _0x3070: _0x3033 } } = {}
local _0x8F96: _0x3033? = nil
local _0xA2DA: _0x3033? = nil
local _0xE13B: _0x3033? = nil
local _0xA003, _0xED1D = false, false
local _0x5600: _0x3033? = nil
local _0x5BB7: Humanoid? = nil
local _0x5235, _0x6EEC = os.clock(), math.huge
local function _0x34FB()
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
if _0x8DC9 and _0x19C1 then
_0x19C1:MoveTo(_0x8DC9.Position)
_0x19C1:Move(Vector3.zero, false)
end
end
local function _0x5C87()
_0xFAC4.is_held = false
if _0x5BB7 and _0x5600 and _0x5BB7.Parent then
_0x5BB7.WalkSpeed = _0x5600
end
endlocal _0x3552: Vector3? = nil
local function _0x1B73(_0x87F1: Vector3): Vector3?
if _0x3552 then
return _0x3552
end
local _0x1FA6 = _0xE5F1.get_finish()
if _0x1FA6 then
local _0x3426 = _0xDB63(if _0x1FA6.Size.X < _0x1FA6.Size.Z then _0x1FA6.CFrame.RightVector else _0x1FA6.CFrame.LookVector)
local _0xF45C = _0xDB63(_0x87F1 - _0x1FA6.Position)
if _0x3426.Magnitude > 0.5 and _0xF45C.Magnitude > 0.5 then
_0x3552 = if _0x3426:Dot(_0xF45C) < 0 then -_0x3426.Unit else _0x3426.Unit
end
else
local _0xF45C = _0xDB63(_0x87F1 - (_0xC1A9 :: any).Head.Position)
_0x3552 = if _0xF45C.Magnitude > 0.5 then _0xF45C.Unit else nil
end
return _0x3552
endlocal function _0xC700(_0x87F1: Vector3): _0x3033
local _0xF45C = _0x1B73(_0x87F1)
if not _0xF45C then
return 1
end
local _0x5FCC, _0x8565 = 1, -1
for _0x5CD3, _0x59CC in _0x6105 do
local _0x628C = _0xC1A9:FindFirstChild(_0x59CC) :: BasePart?
if _0x628C and _0x628C:IsA("BasePart") then
local _0x0DA4 = _0xDB63(_0x628C.CFrame.LookVector)
if _0x0DA4.Magnitude > 0.05 then
local _0x0260 = _0x0DA4.Unit:Dot(_0xF45C)
local _0x7CEA = _0xF768[_0x59CC] or { _0xE8A6 = _0x0260, _0x3070 = _0x0260 }
_0x7CEA.low, _0x7CEA.high = math.min(_0x7CEA.low, _0x0260), math.max(_0x7CEA.high, _0x0260)
_0xF768[_0x59CC] = _0x7CEA
if _0x7CEA.high - _0x7CEA.low > _0x8565 + 0.05 then
_0x5FCC, _0x8565 = _0x0260, _0x7CEA.high - _0x7CEA.low
end
end
end
end
return _0x5FCC
end
while _0x22A8() and _0xC1A9:IsDescendantOf(_0x9B43) do
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
if not _0x8DC9 or not _0x19C1 then
task.wait(0.2)
continue
end
if _0x5BB7 ~= _0x19C1 then
_0x5BB7, _0x5600 = _0x19C1, _0x19C1.WalkSpeed
end
local _0xA661 = _0x9624(_0xC1A9, _0x8DC9.Position)
local _0x2E3A = _0xDB63(_0xA661 - _0x8DC9.Position).Magnitude
if _0x2E3A < 1.5 then
_0x34FB()
_0x5C87()
return true
end
local _0x0DA4 = _0xC700(_0x8DC9.Position)
local _0x1CC9 = _0x8F96 ~= nil and _0x0DA4 - _0x8F96 > _0x5555
_0x8F96 = _0x0DA4
local _0xF046 = _0x0DA4 < _0x5E5E and not _0x1CC9
local _0xC068 = os.clock()
if _0xF046 and not _0xA003 then
_0xA2DA = _0xC068
_0x5235, _0x6EEC = _0xC068, _0x2E3A
elseif _0xA003 and not _0xF046 and _0xA2DA thenif _0xC068 - _0xA2DA > 0.3 and _0xED1D then
_0xE13B = math.min(_0xE13B or math.huge, _0xC068 - _0xA2DA)
end
_0xED1D = true
end
_0xA003 = _0xF046
local _0xA96F = if _0xF046 and _0xA2DA then _0xC068 - _0xA2DA else 0
local _0x22FC = if not _0x7352.careful then math.huge
elseif _0xE13B then math.max(_0xE13B - _0xAA5C, _0x296F) else _0x7C3A
if _0xF046 and _0xA96F >= _0x9F34 and _0xA96F < _0x22FC then
_0xFAC4.is_held = true
_0x19C1.WalkSpeed = _0xB879
_0x19C1:MoveTo(_0xA661)
if _0x2E3A < _0x6EEC - 1 then
_0x5235, _0x6EEC = _0xC068, _0x2E3A
elseif _0xC068 - _0x5235 > _0xB543 then_0x5235 = _0xC068
_0x1584(_0x19C1)
end
_0x7352.on_status("Go", string.format("%d studs left", _0x2E3A))
else
_0x34FB()
_0x7352.on_status(if _0xF046 then"Stop, she may turn soon"else"Stop, she is looking", string.format("%d studs left", _0x2E3A))
end
task.wait()
end
_0x34FB()
_0x5C87()
return false
end
table.insert(_0xE5F1.helpers, 1, { _0x03CA ="Grandma's Footsteps", _0x2D20 = _0x7352.words, feature = _0x7352 })
function _0x7352.set(enabled: boolean)
_0x7352.enabled = enabled
_0x7352.run_id += 1
if not enabled then
_0xFAC4.is_held = false
_0x7352.on_status("Off","Turn it on any time, it waits for Grandma's Footsteps")
return
end
local _0xC1F1 = _0x7352.run_id
task.spawn(function()
local _0x0802: Instance? = nil
while _0x7352.enabled and _0x7352.run_id == _0xC1F1 do
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x1ED2 = _0x8DC9 and _0x8FAB(_0x8DC9.Position)
local _0xC1A9 = _0x1ED2 and _0xD083(_0x1ED2)
if not _0x1ED2 or (_0xA93B() and not _0xBA74(_0x0FB9.Name)) then
_0x0802 = nil
_0x7352.on_status("Waiting","Starts when you are in Grandma's Footsteps")
elseif not _0xC1A9 then
_0x7352.on_status("Cannot find her","Looks again every moment")
elseif _0x0802 ~= _0x1ED2 then
local _0xEB22, _0x70F0 = pcall(_0xA7B5, _0x1ED2, _0xC1A9, function()
return _0x7352.enabled and _0x7352.run_id == _0xC1F1 and _0x1ED2:IsDescendantOf(_0x9B43)
and (not _0xA93B() or _0xBA74(_0x0FB9.Name) ~= nil)
end)
if not _0xEB22 then
_0xFAC4.is_held = false
_0x7352.on_status("Something went wrong", tostring(_0x70F0))
task.wait(2)
elseif _0x70F0 then
_0x0802 = _0x1ED2
_0x7352.on_status("Finished","You are at the finish")
end
end
task.wait(0.3)
end
end)
end
endlocal _0x9305 = 1.5
local _0x0276 = 4local _0xF0F2 = {
{ _0x59CC ="fah", _0x53C4 ="77133704462652"},
{ _0x59CC ="vibe boom", _0x53C4 ="131869004949152"},
{ _0x59CC ="one little pigeon sitting in a tree", _0x53C4 ="136167312350215"},
{ _0x59CC ="67", _0x53C4 ="127798544476125"},
}
local _0xE609 = { _0x96ED = nil :: Sound?, next_play = 0, _0x9E8D = {} :: { [string]: Sound } }function _0xE609.get_sounds(): ({ string }, { [string]: Sound })
local _0x441C: { string } = {}
local _0x950C: { [string]: Sound } = {}
local _0x7EE9: { [string]: boolean } = {}
for _0x5CD3, _0x7ABE in _0x9B43:GetDescendants() do
if _0x7ABE:IsA("Sound") and _0x7ABE.SoundId ~=""and not _0x7EE9[_0x7ABE.SoundId] and not _0x5C97(_0x7ABE) then
_0x7EE9[_0x7ABE.SoundId] = true
local _0x8325 = if _0x7ABE.Name =="Sound"and _0x7ABE.Parent then _0x7ABE.Parent.Name .." Sound"else _0x7ABE.Name
local _0xCC99, _0xD550 = _0x8325, 1
while _0x950C[_0xCC99] do
_0xD550 += 1
_0xCC99 = _0x8325 .." ".. _0xD550
end
_0x950C[_0xCC99] = _0x7ABE
table.insert(_0x441C, _0xCC99)
end
end
table.sort(_0x441C)
for _0x05B2, _0xEC84 in _0xF0F2 do
local _0x7ABE = _0xE609.own[_0xEC84.name]
if not _0x7ABE then
_0x7ABE = Instance.new("Sound")
_0x7ABE.Name, _0x7ABE.SoundId = _0xEC84.name,"rbxassetid://".. _0xEC84.id
_0x7ABE.Parent = _0x075E
_0xE609.own[_0xEC84.name] = _0x7ABE
end
local _0xCC99 = if _0x950C[_0xEC84.name] then _0xEC84.name .." (AliZei)"else _0xEC84.name
_0x950C[_0xCC99] = _0x7ABE
table.insert(_0x441C, _0x05B2, _0xCC99)
end
return _0x441C, _0x950C
endfunction _0xE609.is_shared(): boolean?
local _0xEB22, _0x984E = pcall(function()
return (_0x075E :: any).RespectFilteringEnabled
end)
return if _0xEB22 then not _0x984E else nil
end
function _0xE609.stop()
if _0xE609.playing then
pcall(_0xE609.playing.Stop, _0xE609.playing)
_0xE609.playing = nil
end
end
function _0xE609.play(_0x7ABE: Sound?): (boolean, string)
local _0x856D = _0x7ABE ~= nil and _0x7ABE.Parent == _0x075E
if not _0x7ABE or not (_0x856D or _0x7ABE:IsDescendantOf(_0x9B43)) then
return false,"Pick a sound first, or tap Refresh Sounds"end
if os.clock() < _0xE609.next_play then
return false,"Wait a second between sounds"end
_0xE609.next_play = os.clock() + _0x9305
_0xE609.stop()
_0x7ABE:Play()
_0xE609.playing = _0x7ABE
if _0x856D then
local _0x3EFE = os.clock()
while not _0x7ABE.IsLoaded and os.clock() - _0x3EFE < _0x0276 do
task.wait(0.1)
end
if not _0x7ABE.IsLoaded then
return false,"It did not load. The game may not be allowed to use this sound"end
return true,"Only you hear this one"end
local _0x1ED9 = _0xE609.is_shared()
return true, if _0x1ED9 == true then"Everyone should hear it"elseif _0x1ED9 == false then"Only you hear it, the game blocks sharing"else"Ask a friend if they hear it"endlocal _0xE7CC = { _0xD566 ="AliObby.txt", _0x1505 = 2, max_parts = 4000 }
local function _0xAC7E(_0x0260: _0x3033): string
return (string.format("%.1f", _0x0260):gsub("%.0$",""):gsub("^%-0$","0"))
end
local function _0xE7AB(_0x2A0C: _0x3033, _0xDD81: _0x3033, _0xB52E: _0x3033): string
return _0xAC7E(_0x2A0C) ..",".. _0xAC7E(_0xDD81) ..",".. _0xAC7E(_0xB52E)
endfunction _0xE7CC.read(): (string?, string, _0x3033)
local _0x1ED2, _0x816E, _0x05DF = _0xA93B()
if not _0x1ED2 then
return nil,"No challenge is running", 0
end
local _0x4231 = {"ALI OBBY LAYOUT | ".. _0x816E .." | type ".. _0x05DF,"marks: C solid, T touch trigger, R reset brick, F finish, U loose, M moves",
}
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x19C1 = _0xCA81()
if _0x8DC9 and _0x19C1 then
table.insert(_0x4231, string.format("you at %s | speed %s | jump %s | gravity %s",
_0xE7AB(_0x8DC9.Position.X, _0x8DC9.Position.Y, _0x8DC9.Position.Z), _0xAC7E(_0x19C1.WalkSpeed),
if _0x19C1.UseJumpPower then"power ".. _0xAC7E(_0x19C1.JumpPower) else"height ".. _0xAC7E(_0x19C1.JumpHeight),
_0xAC7E(_0x9B43.Gravity)
))
end
local _0xBC6B: { BasePart } = {}
local _0x1972: { [BasePart]: CFrame } = {}
local _0x3485: { Instance } = { _0x1ED2 }
local _0xABAC = _0x1ED2.Parent and _0x1ED2.Parent:FindFirstChild("TeleportMats")
if _0xABAC then
table.insert(_0x3485, _0xABAC)
end
for _0x5CD3, container in _0x3485 do
for _0x5CD3, _0x628C in container:GetDescendants() do
if _0x628C:IsA("BasePart") and (_0x628C.CanCollide or _0x628C:FindFirstChildWhichIsA("TouchTransmitter") or _0xA359(_0x628C)) then
table.insert(_0xBC6B, _0x628C)
_0x1972[_0x628C] = _0x628C.CFrame
end
end
end
task.wait(_0xE7CC.seconds)
for _0x05B2, _0x628C in _0xBC6B do
if _0x05B2 > _0xE7CC.max_parts then
table.insert(_0x4231,"CUT: ".. #_0xBC6B .." parts in total")
break
end
local _0xEE22, _0x3FF6 = _0x1972[_0x628C], _0x628C.CFrame
local _0xE24E = (_0xEE22.Position - _0x3FF6.Position).Magnitude > 0.1 or _0xEE22.LookVector:Dot(_0x3FF6.LookVector) < 0.999
or _0xEE22.UpVector:Dot(_0x3FF6.UpVector) < 0.999
local _0xCB31 = (if _0x628C.CanCollide then"C"else"")
.. (if _0x628C:FindFirstChildWhichIsA("TouchTransmitter") then"T"else"")
.. (if _0xA359(_0x628C) then"R"else"")
.. (if _0xDE8E(_0x628C, _0x1ED2) >= _0xBF7F then"F"else"")
.. (if _0x628C.Anchored then""else"U")
.. (if _0xE24E then"M"else"")
local _0x202F = if _0x628C:IsA("Part") then tostring((_0x628C :: any).Shape):match("%w+$") else nil
local _0x5184 = _0x628C.ClassName .. (if _0x202F and _0x202F ~="Block"then"/".. _0x202F else"")
local _0x87F1, _0x6A33, _0x7A32 = _0xEE22.Position, _0x628C.Size, _0x628C.Orientation
table.insert(_0x4231, table.concat({
_0x5184, _0x628C.Name, _0xE7AB(_0x87F1.X, _0x87F1.Y, _0x87F1.Z), _0xE7AB(_0x6A33.X, _0x6A33.Y, _0x6A33.Z),
_0xE7AB(_0x7A32.X, _0x7A32.Y, _0x7A32.Z), _0xCB31,
},"|"))
end
return table.concat(_0x4231,"\n"), _0x816E, #_0xBC6B
endlocal _0x546E = {
_0x59CC ="Izzy", enabled = false, _0xC1F1 = 0,
read_stat = function(_0x0260: any): _0x3033 return _0x0260.Value end,
on_status = function(_0x5CD3: string, _0x5CD3: string) end,
on_notice = function(_0x5CD3: string, _0x5CD3: string) end,
}
do
local _0x09AA = {"Izzy","Priya","Alejandro"}
local _0x1981 = 0.3
local _0x350D = 0.6
local _0x2365 = 3local function _0xD374(container: Instance?, _0xCA20: string): Instance?
for _0x5CD3, _0x0260 in if container then container:GetDescendants() else {} do
if _0x0260:IsA("StringValue") and _0x0260.Name =="name"and _0x0260.Value:lower() == _0xCA20:lower()
and _0x0260.Parent and _0x0260.Parent:IsA("GuiButton") and _0x0260.Parent:FindFirstChild("Locked") then
return _0x0260.Parent
end
end
return nil
end
local function _0x1CCE(): (Instance?, Instance?)
local _0x7BD7 = _0x0FB9:FindFirstChild("PlayerGui")
local _0x92FA = _0x7BD7 and _0x7BD7:FindFirstChild("CharacterSelect", true)
local _0xF02A = _0x92FA and _0x92FA:FindFirstChild("Background")
local _0x9923 = _0xF02A and _0xF02A:FindFirstChild("List")
return _0xF02A, _0x9923
end
function _0x546E.get_folders(): { [string]: Instance }
local _0xFFB1: { [string]: Instance } = {}
for _0x5CD3, _0xF159 in _0x13E9:GetDescendants() do
if _0xF159.Name =="Characters"and _0xF159:IsA("Folder") then
for _0x5CD3, _0x8F43 in _0xF159:GetChildren() do
if _0x8F43:FindFirstChild("Stats") and not _0xFFB1[_0x8F43.Name] then
_0xFFB1[_0x8F43.Name] = _0x8F43
end
end
end
end
return _0xFFB1
end
function _0x546E.get_names(): { string }
local _0xBB51: { string } = {}
for _0x59CC in _0x546E.get_folders() do
table.insert(_0xBB51, _0x59CC)
end
table.sort(_0xBB51)local _0x05B2 = table.find(_0xBB51,"Izzy")
if _0x05B2 then
table.remove(_0xBB51, _0x05B2)
end
table.insert(_0xBB51, 1,"Izzy")
return _0xBB51
endfunction _0x546E.is_owned(_0xCA20: string): boolean?
local _0x5CD3, _0x9923 = _0x1CCE()
local _0xD119 = _0xD374(_0x9923, _0xCA20) or _0xD374(_0x0FB9:FindFirstChild("PlayerGui"), _0xCA20)
return if _0xD119 then not (_0xD119 :: any).Locked.Visible else nil
end
function _0x546E.report_locked(_0xCA20: string)
_0x546E.on_status("You don't own ".. _0xCA20,"Buy this character or pick another one")
_0x546E.on_notice("Error","You don't own ".. _0xCA20)
endlocal function _0x2FE9(_0xD119: any, has_worked: () -> boolean, timeout: _0x3033): (boolean, string?)
if not firesignal and not getconnections then
return false,"Your executor cannot press game buttons"end
for _0x5CD3, event in {"MouseButton1Click","Activated","MouseButton1Down","MouseButton1Up"} do
if firesignal then
pcall(firesignal, _0xD119[event])
else
pcall(function()
for _0x5CD3, connection in getconnections(_0xD119[event]) do
connection:Fire()
end
end)
end
local _0x3EFE = os.clock()
while os.clock() - _0x3EFE < timeout do
if has_worked() then
return true, nil
end
task.wait(0.05)
end
end
return false,"The game did not react"end
local function _0x4A19(): boolean
local _0xF02A, _0x9923 = _0x1CCE()
return _0xF02A ~= nil and _0x9923 ~= nil and (_0xF02A :: any).Visible
end
_0x546E.is_open = _0x4A19
_0x546E.press = _0x2FE9function _0x546E.get_best(): string?
local _0x5CD3, _0x9923 = _0x1CCE()
local _0x16A9: { { _0x59CC: string, _0x4A85: _0x3033 } } = {}
for _0x59CC, _0xF159 in _0x546E.get_folders() do
local _0x4A85 = table.find(_0x09AA, _0x59CC)
local _0x9409 = if _0x4A85 then 1000 - _0x4A85 else 0for stat, _0x9329 in { Speed = 2, Strength = 1, Health = 1, Hunger = 1 } do
local _0x0260 = (_0xF159 :: any).Stats:FindFirstChild(stat)
_0x9409 += if _0x0260 then _0x546E.read_stat(_0x0260) * _0x9329 else 0
end
table.insert(_0x16A9, { _0x59CC = _0x59CC, _0x4A85 = _0x9409 })
end
table.sort(_0x16A9, function(_0x4EE4, _0x0D63)
return if _0x4EE4.score == _0x0D63.score then _0x4EE4.name < _0x0D63.name else _0x4EE4.score > _0x0D63.score
end)
for _0x5CD3, _0xEC84 in _0x16A9 do
local _0xD119 = _0xD374(_0x9923, _0xEC84.name) :: any
local _0x7357 = _0xD119 and _0xD119:FindFirstChild("Taken")
if _0xD119 and not _0xD119.Locked.Visible and not (_0x7357 and _0x7357.Value) then
return _0xEC84.name
end
end
return nil
endfunction _0x546E.pick(_0xCA20: string): (boolean, string, string)
local _0xF02A, _0x9923 = _0x1CCE()
if not _0xF02A or not _0x9923 or not _0x4A19() then
return false,"Waiting for the character screen", _0xCA20 .." gets picked as soon as it opens"end
local _0xD119 = _0xD374(_0x9923, _0xCA20) :: any
if not _0xD119 then
return false,"Waiting for the character list", _0xCA20 .." is not on it yet"end
if _0xD119.Locked.Visible then
_0x546E.report_locked(_0xCA20)
return true,"You don't own ".. _0xCA20,"Buy this character or pick another one"end
local _0x7357 = _0xD119:FindFirstChild("Taken")
if _0x7357 and _0x7357.Value then
return false, _0xCA20 .." is taken","Trying again in case it gets free"end
local _0x05DE = _0xF02A:FindFirstChild("Confirm") :: any
local _0xDF62 = _0x05DE and _0x05DE:FindFirstChild("selected")
if not _0x05DE or not _0xDF62 then
return true,"Could not select ".. _0xCA20,"The character screen looks different"end
local _0xEB22, _0x910D = _0x2FE9(_0xD119, function()
return _0xDF62.Value:lower() == _0xCA20:lower()
end, _0x350D)
if not _0xEB22 then
return true,"Could not select ".. _0xCA20, _0x910D or""end
_0xEB22, _0x910D = _0x2FE9(_0x05DE, function()
return not _0x4A19() or not _0x05DE.Visible or (_0x7357 ~= nil and _0x7357.Value)
end, _0x2365)
if not _0xEB22 then
return true,"Could not confirm ".. _0xCA20, _0x910D or""end
_0x546E.on_notice("Character selected","You are ".. _0xCA20)
return true,"Selected ".. _0xCA20,"Have fun"end
function _0x546E.set(enabled: boolean)
_0x546E.enabled = enabled
_0x546E.run_id += 1
if not enabled then
_0x546E.on_status("Off","Auto Select is stopped")
return
end
local _0xC1F1 = _0x546E.run_id
task.spawn(function()
local _0x5E2E: string? = nil
while _0x546E.enabled and _0x546E.run_id == _0xC1F1 do
if not _0x4A19() then
_0x5E2E = nil
endif _0x5E2E ~= _0x546E.name then
local _0xCA20 = _0x546E.name
local _0xEB22, _0xC243, _0x03CA, _0xECEB = pcall(_0x546E.pick, _0xCA20)
if not _0xEB22 then
_0x546E.on_status("Auto Select failed", tostring(_0xC243))
_0x5E2E = _0xCA20
else
_0x546E.on_status(_0x03CA, _0xECEB)
if _0xC243 then
_0x5E2E = _0xCA20
end
end
end
task.wait(_0x1981)
end
end)
end
endlocal _0xD671 = {
_0xBB51 = {"Speed","Strength","Hunger","Health","Social","Villainy"},
_0xFDB8 = {} :: { [string]: _0x3033 }, enabled = false, _0xC1F1 = 0,
on_status = function(_0x5CD3: string, _0x5CD3: string) end,
}
do
local _0x4429 = 1
local _0x902C: { [Instance]: _0x3033 } = {}
for _0x5CD3, _0x59CC in _0xD671.names do
_0xD671.values[_0x59CC] = 10
end_0x546E.read_stat = function(_0x0260: any): _0x3033
return _0x902C[_0x0260] or _0x0260.Value
end
local function _0x6C95()
for _0x0260, _0x3033 in _0x902C do
(_0x0260 :: any).Value = _0x3033
end
table.clear(_0x902C)
end
function _0xD671.apply()
if not _0xD671.enabled then
return
end
local _0xCA20 = _0x7FAF()[_0x0FB9.Name]
local _0xF159 = _0xCA20 and _0x546E.get_folders()[_0xCA20] :: any
if not _0xF159 then
_0x6C95()
_0xD671.on_status("Waiting for your character","Starts when you have one")
return
end
for _0x0260 in _0x902C doif not _0x0260:IsDescendantOf(_0xF159) then
_0x6C95()
break
end
end
local _0x4C04 = {}
for _0x5CD3, _0x59CC in _0xD671.names do
local _0x0260 = _0xF159.Stats:FindFirstChild(_0x59CC)
if _0x0260 then
_0x902C[_0x0260] = _0x902C[_0x0260] or _0x0260.Value
_0x0260.Value = _0xD671.values[_0x59CC]
table.insert(_0x4C04, _0x59CC .." ".. _0x902C[_0x0260] .." > ".. _0x0260.Value)
end
end
_0xD671.on_status(_0xCA20, table.concat(_0x4C04,"\n"))
end
function _0xD671.set(enabled: boolean)
_0xD671.enabled = enabled
_0xD671.run_id += 1
if not enabled then
_0x6C95()
_0xD671.on_status("Off","Your real stats are back")
return
end
local _0xC1F1 = _0xD671.run_id
task.spawn(function()
while _0xD671.enabled and _0xD671.run_id == _0xC1F1 do
local _0xEB22, _0x693B = pcall(_0xD671.apply)
if not _0xEB22 then
_0xD671.on_status("Something went wrong", tostring(_0x693B))
end
task.wait(_0x4429)
end
end)
end
endlocal _0xC16B = {}
do
local _0xE22F = 2
local _0x25D5 = 0.75
local _0xDF6A = 8
type Pair = { _0x2B06: string, _0xB646: string, _0x9DB1: _0x3033, _0x9409: _0x3033, _0x9329: _0x3033 }local function _0x9DA5(): ({ [_0x3033]: { [string]: string } }, { [string]: string }, { [string]: string })
local _0x341B = _0x9B43:FindFirstChild("Chart")
local _0x7BD7 = _0x341B and _0x341B:FindFirstChild("ChartGui")
local _0xF6E3 = _0x7BD7 and _0x7BD7:FindFirstChild("Store")
local _0xF624 = _0xF6E3 and _0xF6E3:FindFirstChild("Players")
local _0xA0E6: { [string]: string } = {}
local _0x571F: { [_0x3033]: { [string]: string } } = {}
for _0x5CD3, _0xEC84 in if _0xF624 then _0xF624:GetChildren() else {} do
local _0xAE25 = _0xEC84:FindFirstChild("char")
local _0x59CC = _0xAE25 and _0xDCE9((_0xAE25 :: any).Value)
if _0x59CC then
_0xA0E6[_0xEC84.Name] = _0x59CC
end
end
for _0x59CC, _0x8F43 in _0x7FAF() do
_0xA0E6[_0x59CC] = _0xA0E6[_0x59CC] or _0x8F43
end
for _0x5CD3, _0xEC84 in if _0xF624 then _0xF624:GetChildren() else {} do
local _0x7E00 = _0xEC84:FindFirstChild("Votes")
for _0x05B2, vote in if _0x7E00 and _0xA0E6[_0xEC84.Name] then _0x7E00:GetChildren() else {} do
local _0x0260 = if vote:IsA("StringValue") then vote.Value else""local _0xE7A1 = _0xDCE9(_0x0260) or _0xA0E6[_0x0260]
if _0xE7A1 then
local _0x08CF = tonumber(vote.Name:match("%d+")) or _0x05B2
_0x571F[_0x08CF] = _0x571F[_0x08CF] or {}
_0x571F[_0x08CF][_0xEC84.Name] = _0xE7A1
end
end
end
return _0x571F, _0xA0E6, _0x3E59() :: any
end
local function _0xB744(_0x571F: { [_0x3033]: { [string]: string } }, _0xA0E6: { [string]: string }): { Pair }
local _0xBB51 = {}
for _0x59CC in _0xA0E6 do
table.insert(_0xBB51, _0x59CC)
end
table.sort(_0xBB51, function(_0x4EE4, _0x0D63)
return _0xA0E6[_0x4EE4] < _0xA0E6[_0x0D63]
end)
local _0xC14E: { Pair } = {}
for _0x05B2, _0x2B06 in _0xBB51 do
for _0xF2E5 = _0x05B2 + 1, #_0xBB51 do
local _0xB646 = _0xBB51[_0xF2E5]
local _0x9DB1, _0x9409, _0x9329, _0x1396 = 0, 0, 0, false
for _0x5CD3, _0x7E00 in _0x571F do
local _0x4EE4, _0x0D63 = _0x7E00[_0x2B06], _0x7E00[_0xB646]
if not _0x4EE4 or not _0x0D63 then
continue
end
_0x9409 += 1
_0x1396 = _0x1396 or _0x4EE4 == _0xA0E6[_0xB646] or _0x0D63 == _0xA0E6[_0x2B06]
if _0x4EE4 == _0x0D63 then
_0x9DB1 += 1local _0x85C7 = 0
for _0x5CD3, _0xE7A1 in _0x7E00 do
_0x85C7 += if _0xE7A1 == _0x4EE4 then 1 else 0
end
_0x9329 += 1 / math.max(_0x85C7 - 1, 1)
end
end
if _0x9DB1 >= _0xE22F and _0x9DB1 / _0x9409 >= _0x25D5 and not _0x1396 then
table.insert(_0xC14E, { _0x2B06 = _0x2B06, _0xB646 = _0xB646, _0x9DB1 = _0x9DB1, _0x9409 = _0x9409, _0x9329 = _0x9329 })
end
end
end
table.sort(_0xC14E, function(_0x4EE4, _0x0D63)
return if _0x4EE4.weight == _0x0D63.weight then _0x4EE4.first .. _0x4EE4.second < _0x0D63.first .. _0x0D63.second else _0x4EE4.weight > _0x0D63.weight
end)
return _0xC14E
end
local _0x27C8 = 20local _0x4EBD = 0.15
local _0x820F = 4
type FriendList = { [_0x3033]: boolean }local _0xBABB: { [_0x3033]: FriendList } = {}
local _0x8178 =""local function _0x9580(user_id: _0x3033): FriendList?
if _0xBABB[user_id] then
return _0xBABB[user_id]
end
local function _0xF149(): FriendList
local _0xC14E: FriendList = {}
local _0xEAFC = _0x1B9C:GetFriendsAsync(user_id)
for _0x5CD3 = 1, _0x27C8 do
for _0x5CD3, friend in _0xEAFC:GetCurrentPage() do
_0xC14E[friend.Id] = true
end
if _0xEAFC.IsFinished then
break
end
_0xEAFC:AdvanceToNextPageAsync()
end
return _0xC14E
end
local _0xEB22, _0xDB24 = pcall(_0xF149)
if not _0xEB22 and tostring(_0xDB24):find("429") then
task.wait(_0x820F)
_0xEB22, _0xDB24 = pcall(_0xF149)
end
task.wait(_0x4EBD)
if not _0xEB22 then
_0x8178 = tostring(_0xDB24)
return nil
elseif next(_0xDB24) == nil then
return nil
end
_0xBABB[user_id] = _0xDB24
return _0xDB24
end
function _0xC16B.check(on_progress: (string) -> ()): (string, string)
on_progress("Reading the votes")
local _0x571F, _0xA0E6, _0xFFA9 = _0x9DA5()
if next(_0xA0E6) == nil then
return"No characters yet","Try again when everybody has picked a character"end
local _0x85C7 = 0
for _0x5CD3 in _0x571F do
_0x85C7 += 1
end
local function _0xCC99(_0x59CC: string): string
local _0x8F43 = _0xA0E6[_0x59CC]
return _0x8F43 .. (if _0x59CC == _0x0FB9.Name then" (you)"elseif (_0xFFA9 :: any)[_0x8F43] then" (out)"else"")
end
local _0xFD03: { { _0x59CC: string, _0x53C4: _0x3033, _0x856D: boolean } } = {}
for _0x5CD3, _0xA163 in _0x1B9C:GetPlayers() do
if _0xA0E6[_0xA163.Name] then
table.insert(_0xFD03, { _0x59CC = _0xA163.Name, _0x53C4 = _0xA163.UserId, _0x856D = _0xA163 == _0x0FB9 })
end
end
table.sort(_0xFD03, function(_0x4EE4, _0x0D63)
return _0xA0E6[_0x4EE4.name] < _0xA0E6[_0x0D63.name]
end)
_0x8178 =""local _0xA412: { [string]: FriendList } = {}
local _0x132C: { string } = {}
for _0x05B2, person in _0xFD03 do
on_progress(string.format("Friend list %d of %d", _0x05B2, #_0xFD03))
local _0x9923 = _0x9580(person.id)
if _0x9923 then
_0xA412[person.name] = _0x9923
elseif not person.is_own then
table.insert(_0x132C, _0xA0E6[person.name])
end
end
local function _0xE41E(_0x2B06: string, _0xB646: string): (_0x3033, _0x3033)
local _0x9DB1, _0x9409 = 0, 0
for _0x5CD3, _0x7E00 in _0x571F do
if _0x7E00[_0x2B06] and _0x7E00[_0xB646] then
_0x9409 += 1
_0x9DB1 += if _0x7E00[_0x2B06] == _0x7E00[_0xB646] then 1 else 0
end
end
return _0x9DB1, _0x9409
endlocal _0x7BFE: { { _0x8882: string, _0xC9ED: _0x3033 } } = {}
local _0xE0DD: { [string]: boolean } = {}
for _0x05B2, _0x2B06 in _0xFD03 do
for _0xF2E5 = _0x05B2 + 1, #_0xFD03 do
local _0xB646 = _0xFD03[_0xF2E5]
local _0x204E, _0x68B0 = _0xA412[_0x2B06.name], _0xA412[_0xB646.name]
local _0x4F23 = (_0x204E ~= nil and _0x204E[_0xB646.id] == true) or (_0x68B0 ~= nil and _0x68B0[_0x2B06.id] == true)
if not _0x4F23 and (_0x2B06.is_own or _0xB646.is_own) then
local _0xEB22, _0x90CD = pcall(function()
return (_0x0FB9 :: any):IsFriendsWithAsync(if _0x2B06.is_own then _0xB646.id else _0x2B06.id)
end)
_0x4F23 = _0xEB22 and _0x90CD == true
end
if _0x4F23 then
local _0x9DB1, _0x9409 = _0xE41E(_0x2B06.name, _0xB646.name)
_0xE0DD[_0x2B06.name .." ".. _0xB646.name], _0xE0DD[_0xB646.name .." ".. _0x2B06.name] = true, true
table.insert(_0x7BFE, {
_0x8882 = _0xCC99(_0x2B06.name) .." + ".. _0xCC99(_0xB646.name) ..": friends".. (if _0x9409 > 0 then string.format(", same vote %d of %d times", _0x9DB1, _0x9409) else""),
_0xC9ED = if _0x9409 > 0 then _0x9DB1 / _0x9409 else 0,
})
end
end
end
table.sort(_0x7BFE, function(_0x4EE4, _0x0D63)
return if _0x4EE4.share == _0x0D63.share then _0x4EE4.text < _0x0D63.text else _0x4EE4.share > _0x0D63.share
end)
local _0x4231: { string } = {}
for _0x5CD3, _0x6BA3 in _0x7BFE do
table.insert(_0x4231, _0x6BA3.text)
end
local _0x1758 = 0
for _0x5CD3, _0x6BA3 in if _0x85C7 >= _0xE22F then _0xB744(_0x571F, _0xA0E6) else {} do
if _0x1758 < _0xDF6A and not _0xE0DD[_0x6BA3.first .." ".. _0x6BA3.second] then
_0x1758 += 1
table.insert(_0x4231, string.format("%s + %s: maybe, same vote %d of %d times", _0xCC99(_0x6BA3.first), _0xCC99(_0x6BA3.second), _0x6BA3.together, _0x6BA3.total))
end
end
if #_0x4231 == 0 then
table.insert(_0x4231, if #_0x132C == 0 then"Nobody here has added each other"else"Nobody whose friend list is open has added someone here")
end
if #_0x132C > 0 then
table.insert(_0x4231,"")
table.insert(_0x4231, string.format("Could not see the friends of %d of %d: %s", #_0x132C, #_0xFD03, table.concat(_0x132C,", ")))
if _0x8178 ~=""then
table.insert(_0x4231,"Roblox said: ".. _0x8178:gsub("%s+"," "):sub(1, 120))
end
end
local _0x03CA = if #_0x7BFE == 1 then"1 pair of friends"elseif #_0x7BFE > 1 then #_0x7BFE .." pairs of friends"elseif _0x1758 > 0 then"No friends found, but some vote together"elseif #_0x132C > 0 then"No friends found, some lists are hidden"else"No teamers found"return _0x03CA, table.concat(_0x4231,"\n")
end
endlocal _0x5DF5 = {
NORMAL ="Normal", _0xA237 = 0, _0xAD55 = 0, _0x59CC ="", use_name = false, rainbow = false,
on_status = function(_0x5CD3: string, _0x5CD3: string) end,
}
do
local _0xA7F0 = {"Head","Torso","Left Arm","Right Arm","Left Leg","Right Leg"}
local _0xD738 = { Shirt = true, Pants = true, ShirtGraphic = true, CharacterMesh = true, BodyColors = true }
local _0xF7E3 = {"statue","bag"}
local _0xC0C0 = 0.5
local _0xE6D1 = 1
local _0xD00C = 0.25function _0x5DF5.get_looks(_0xCA20: string): ({ string }, { [string]: Instance })
local _0xF159 = _0x546E.get_folders()[_0xCA20]
local _0xBB51, _0xBF68 = {}, {}
if not _0xF159 then
return _0xBB51, _0xBF68
end
local _0xA6D7 = _0xF159:FindFirstChild("Skins")
for _0x5CD3, _0x9E7C in if _0xA6D7 then _0xA6D7:GetChildren() else {} do
local _0x99CE = _0x9E7C:FindFirstChild("CharacterModel")
if _0x99CE then
local _0x59CC = _0x9E7C.Name:gsub("%s*[Ss]kin$","")
_0xBF68[_0x59CC] = _0x99CE
table.insert(_0xBB51, _0x59CC)
end
end
table.sort(_0xBB51)
local _0x9848 = _0xF159:FindFirstChild("CharacterModel")
if _0x9848 then
_0xBF68[_0x5DF5.NORMAL] = _0x9848
table.insert(_0xBB51, 1, _0x5DF5.NORMAL)
end
return _0xBB51, _0xBF68
end
local function _0x0DE1(_0xD786: Instance): boolean
return (_0xD738[_0xD786.ClassName] or _0xD786:IsA("Accoutrement")) and not _0x01C7(_0xD786.Name, _0xF7E3)
end
local _0xEF68: { _0x8F43: Model, _0x99CE: Instance, _0xA498: { [Instance]: boolean }, _0x132C: { [Instance]: Instance }, _0x1972: { [Instance]: { [string]: any } } }? = nillocal function _0xA033(_0xD786: Instance, _0xC9BF: string, _0x0260: any)
if not _0xEF68 then
return
end
local _0x7C16 = _0xD786 :: any
if _0x7C16[_0xC9BF] == _0x0260 then
return
end
local _0x1972 = _0xEF68.before[_0xD786] or {}
_0xEF68.before[_0xD786] = _0x1972
if _0x1972[_0xC9BF] == nil then
_0x1972[_0xC9BF] = _0x7C16[_0xC9BF]
end
_0x7C16[_0xC9BF] = _0x0260
end
local function _0xB814()
local _0x9E9D = _0xEF68
_0xEF68 = nil
if not _0x9E9D then
return
end
for _0xD786 in _0x9E9D.added do
_0xD786:Destroy()
end
for _0xD786, properties in _0x9E9D.before do
for _0xC9BF, _0x0260 in properties do
pcall(function()
(_0xD786 :: any)[_0xC9BF] = _0x0260
end)
end
end
for _0xD786, _0xECDA in _0x9E9D.hidden dopcall(function()
_0xD786.Parent = _0xECDA
end)
end
end
local function _0x90AD(_0x1F0E: Instance?): Instance?
for _0x5CD3, _0xB912 in if _0x1F0E then _0x1F0E:GetChildren() else {} do
if _0xB912:IsA("Decal") and _0xB912.Name:lower() =="face"then
return _0xB912
end
end
return nil
end
local function _0xB087(_0x1F0E: Instance?): Instance?
return _0x1F0E and _0x1F0E:FindFirstChildOfClass("SpecialMesh")
endlocal function _0xA335(_0x99CE: Instance)
local _0x9E9D = _0xEF68
if not _0x9E9D then
return
end
for _0x5CD3, _0xB912 in _0x9E9D.character:GetChildren() do
if _0x0DE1(_0xB912) and not _0x9E9D.added[_0xB912] then
_0x9E9D.hidden[_0xB912] = _0x9E9D.character
_0xB912.Parent = nil
end
end
for _0x5CD3, _0x59CC in _0xA7F0 do
local _0x33A0, _0x30A5 = _0x9E9D.character:FindFirstChild(_0x59CC), _0x99CE:FindFirstChild(_0x59CC)
if _0x33A0 and _0x30A5 and _0x33A0:IsA("BasePart") and _0x30A5:IsA("BasePart") then
_0xA033(_0x33A0,"Color", _0x30A5.Color)
_0xA033(_0x33A0,"Transparency", _0x30A5.Transparency)
end
end
local _0x1F0E, _0x90B1 = _0x9E9D.character:FindFirstChild("Head"), _0x99CE:FindFirstChild("Head")
local _0xEA55, _0x95D0 = _0x90AD(_0x1F0E), _0x90AD(_0x90B1)
if _0xEA55 and _0x95D0 then
_0xA033(_0xEA55,"Texture", (_0x95D0 :: any).Texture)
_0xA033(_0xEA55,"Transparency", (_0x95D0 :: any).Transparency)
end
local _0xA583, _0x2E55 = _0xB087(_0x1F0E) :: any, _0xB087(_0x90B1) :: any
if _0xA583 and _0x2E55 then
for _0x5CD3, _0xC9BF in {"MeshType","MeshId","TextureId","Scale","Offset"} do
_0xA033(_0xA583, _0xC9BF, _0x2E55[_0xC9BF])
end
end
end
local function _0xB2CC(_0x8F43: Model, _0x99CE: Instance)
_0xB814()
local _0x9E9D = { _0x8F43 = _0x8F43, _0x99CE = _0x99CE, _0xA498 = {}, _0x132C = {}, _0x1972 = {} }
_0xEF68 = _0x9E9D
_0xA335(_0x99CE)
local _0xD550 = _0x99CE:Clone()
local _0x10CA: { [Instance]: Instance } = {}
for _0x5CD3, _0x59CC in {"HumanoidRootPart", table.unpack(_0xA7F0) } do
local _0x30A5, _0x9E8D = _0xD550:FindFirstChild(_0x59CC), _0x8F43:FindFirstChild(_0x59CC)
if _0x30A5 and _0x9E8D then
_0x10CA[_0x30A5] = _0x9E8D
end
endfor _0x5CD3, joint in _0xD550:GetDescendants() do
if joint:IsA("JointInstance") or joint:IsA("WeldConstraint") then
local _0x0A0C = joint :: any
local _0x2B06, _0xB646 = _0x0A0C.Part0, _0x0A0C.Part1
local _0xA2CA, _0xFEC8 = _0x2B06 and _0x10CA[_0x2B06], _0xB646 and _0x10CA[_0xB646]
if _0x2B06 and _0xB646 and (_0xA2CA == nil) ~= (_0xFEC8 == nil) then
local _0x9B25 = if _0xA2CA then _0xB646 else _0x2B06
if not _0x10CA[_0x9B25] then
if _0xA2CA then
_0x0A0C.Part0 = _0xA2CA
else
_0x0A0C.Part1 = _0xFEC8
end
joint.Parent = _0x9B25
end
end
end
end
for _0x5CD3, _0x628C in _0xD550:GetDescendants() do
if _0x628C:IsA("BasePart") and not _0x10CA[_0x628C] then
_0x628C.Anchored, _0x628C.CanCollide, _0x628C.CanTouch, _0x628C.CanQuery, _0x628C.Massless = false, false, false, false, true
elseif _0x628C:IsA("LuaSourceContainer") then
_0x628C:Destroy()
end
end
for _0x5CD3, _0xB912 in _0xD550:GetChildren() do
local _0xB91F = _0xB912:IsA("Accoutrement") or _0xB912:IsA("Model")
or (_0xB912:IsA("BasePart") and not _0x10CA[_0xB912] and _0xB912.Name ~="HumanoidRootPart")if _0xB91F or (_0xD738[_0xB912.ClassName] and not _0xB912:IsA("BodyColors")) then
_0x9E9D.added[_0xB912] = true
_0xB912.Parent = _0x8F43
end
end
_0xD550:Destroy()
end
function _0x5DF5.wear(_0xCA20: string, _0x0DA4: string): boolean
local _0x5CD3, _0xBF68 = _0x5DF5.get_looks(_0xCA20)
local _0x99CE = _0xBF68[_0x0DA4]
if not _0x99CE then
return false
end
_0x5DF5.skin_id += 1
local _0xA237 = _0x5DF5.skin_id
task.spawn(function()
while _0x5DF5.skin_id == _0xA237 do
local _0x8F43 = _0x0FB9.Character
local _0x1C26 = _0x8F43 and _0x8F43:FindFirstChild("Head") and _0x8F43:FindFirstChild("Torso")
if _0x8F43 and _0x1C26 then
local _0xEB22, _0x693B = pcall(function()if not _0xEF68 or _0xEF68.character ~= _0x8F43 or _0xEF68.model ~= _0x99CE then
_0xB2CC(_0x8F43, _0x99CE)
else
_0xA335(_0x99CE)
end
end)
if not _0xEB22 then
_0xB814()
_0x5DF5.skin_id += 1
_0x5DF5.on_status("Skin failed", tostring(_0x693B))
return
end
end
task.wait(_0xC0C0)
end
end)
return true
end
function _0x5DF5.remove_skin()
_0x5DF5.skin_id += 1
_0xB814()
endtype LabelLook = { _0x8882: string, _0x6B4B: string?, _0x5582: Color3, gradients: { [Instance]: boolean } }
local _0x441C: { [any]: LabelLook } = {}
local function _0x6A62(_0xCC99: any)
local _0x0DA4 = _0x441C[_0xCC99]
_0x441C[_0xCC99] = nil
if _0x0DA4 then
pcall(function()
_0xCC99.Text, _0xCC99.TextColor3 = _0x0DA4.text, _0x0DA4.color
for gradient, enabled in _0x0DA4.gradients do
(gradient :: any).Enabled = enabled
end
end)
end
end
local function _0xE48A(): { [string]: boolean }
local _0xBB51 = { [_0x0FB9.Name] = true, [_0x0FB9.DisplayName] = true }
local _0xCA20 = _0x7FAF()[_0x0FB9.Name]
if _0xCA20 then
_0xBB51[_0xCA20] = true
end
return _0xBB51
endlocal function _0xC257(): { any }
local _0xC14E = {}
local _0x1F0E = _0x0FB9.Character and _0x0FB9.Character:FindFirstChild("Head")
for _0x5CD3, _0xCC99 in if _0x1F0E then _0x1F0E:GetDescendants() else {} do
if _0xCC99:IsA("TextLabel") and _0xCC99.Name:lower() =="name"then
table.insert(_0xC14E, _0xCC99)
end
end
local _0xBB51 = _0xE48A()
local _0x92FA = _0x0FB9:FindFirstChild("PlayerGui")
for _0x5CD3, _0x7BD7 in if _0x92FA then _0x92FA:GetChildren() else {} doif _0x7BD7.Name =="Menu"or _0x7BD7.Name =="CharacterSelect"then
continue
end
for _0x5CD3, _0xCC99 in _0x7BD7:GetDescendants() do
if _0xCC99:IsA("TextLabel") and (_0xBB51[(_0xCC99 :: any).Text] or _0x441C[_0xCC99]) then
table.insert(_0xC14E, _0xCC99)
end
end
end
return _0xC14E
end
local function _0x45EB(_0x0DA4: LabelLook): string
return if _0x5DF5.use_name and _0x5DF5.name ~=""then _0x5DF5.name else _0x0DA4.text
end
local function _0x3BDA()
local _0xBB51 = _0xE48A()
local _0x92FD: { [any]: boolean } = {}
for _0x5CD3, _0xCC99 in _0xC257() do
_0x92FD[_0xCC99] = true
local _0x0DA4 = _0x441C[_0xCC99]
if _0x0DA4 and _0xCC99.Text ~= _0x0DA4.shown and not _0xBB51[_0xCC99.Text] thenlocal _0x8452 = _0x0FB9.Character and _0xCC99:IsDescendantOf(_0x0FB9.Character)
if not _0x8452 then
_0x0DA4.text = _0xCC99.Text
_0x6A62(_0xCC99)
continue
end
_0x0DA4.text = _0xCC99.Text
end
if not _0x0DA4 then
_0x0DA4 = { _0x8882 = _0xCC99.Text, _0x5582 = _0xCC99.TextColor3, gradients = {} }
_0x441C[_0xCC99] = _0x0DA4
end
_0x0DA4.shown = _0x45EB(_0x0DA4)
_0xCC99.Text = _0x0DA4.shown
for _0x5CD3, gradient in _0xCC99:GetChildren() do
if gradient:IsA("UIGradient") then
if _0x0DA4.gradients[gradient] == nil then
_0x0DA4.gradients[gradient] = (gradient :: any).Enabled
end
(gradient :: any).Enabled = not _0x5DF5.rainbow and _0x0DA4.gradients[gradient]
end
end
if not _0x5DF5.rainbow then
_0xCC99.TextColor3 = _0x0DA4.color
end
end
for _0xCC99 in table.clone(_0x441C) do
if not _0x92FD[_0xCC99] then
_0x6A62(_0xCC99)
end
end
endfunction _0x5DF5.update_name()
_0x5DF5.name_id += 1
local _0xAD55 = _0x5DF5.name_id
if not _0x5DF5.rainbow and not (_0x5DF5.use_name and _0x5DF5.name ~="") then
for _0xCC99 in table.clone(_0x441C) do
_0x6A62(_0xCC99)
end
return
end
task.spawn(function()
local _0x283C = 0
while _0x5DF5.name_id == _0xAD55 do
if os.clock() >= _0x283C then
_0x283C = os.clock() + _0xE6D1
pcall(_0x3BDA)
end
if _0x5DF5.rainbow then
local _0x5582 = Color3.fromHSV(os.clock() * _0xD00C % 1, 0.85, 1)
for _0xCC99 in _0x441C do
_0xCC99.TextColor3 = _0x5582
end
end
task.wait(0.05)
end
end)
end
function _0x5DF5.clear()
_0x5DF5.remove_skin()
_0x5DF5.use_name, _0x5DF5.rainbow = false, false
_0x5DF5.update_name()
end
endlocal _0x24F2 = { enabled = false, _0x53C4 = 0, on_status = function(_0x5CD3: string, _0x5CD3: string) end, get_more = function(): { string } return {} end }
dolocal _0x43E6 = 8
local _0x8A08 = 30
local _0xFE7F = false
local _0xCFBB: { [Instance]: _0x3033 } = {}
table.insert(_0x344B, _0x9B43.DescendantAdded:Connect(function(_0xD786: Instance)
if not _0x24F2.enabled or _0xFE7F or not _0xE9D6(_0xD786) then
return
end
if _0x522B(_0xD786.Name,"bag") or _0x522B(_0xD786.Name,"statue") then
_0xFE7F = true
elseif _0xD786:IsA("MeshPart") thenlocal _0x372C = _0x9FF4(_0xD786)
for _0x5CD3, _0x202F in _0x422A do
_0xFE7F = _0xFE7F or (_0x372C ~= nil and _0x202F.tokens[_0x372C] == true)
end
end
end))
local _0x6F3B = 300
local _0x898B = 5local function _0x5D2B(_0x7C16: any): boolean
local _0x8F43, _0x8DC9 = _0xA834()
if not _0x8F43 or not _0x8DC9 or _0xC58C(_0x7C16.name) then
return false
end
local _0xD349: { [Instance]: boolean } = {}
local function _0x3B92(_0xD786: Instance): boolean
return _0xD349[_0xD786] == true or os.clock() < (_0xCFBB[_0xD786] or 0)
end
local _0xCE8F = false
_0xFE37(_0x7C16.name, true)
if not _0x24F2.enabled or not _0x8F43.Parent or not _0x8DC9.Parent then
return false
endfor _0x5CD3, needs_trigger in { true, false } do
table.clear(_0xD349)
for _0x5CD3 = 1, _0x898B do
local _0x6F23 = _0x2F37(_0x7C16.name, _0x8DC9.Position, _0x3B92, true)
local _0x83B8 = _0x6F23 and _0x6F23.instance
if not _0x6F23 or not _0x83B8 then
break
end
_0xD349[_0x83B8] = true
if needs_trigger and not _0x7218(_0x83B8) then
continue
end
_0xCE8F = true
local _0x58BB = _0x8F43:GetPivot()
_0xCCC2 = true
local _0xEB22, _0x9134, _0x03CA, _0xECEB = pcall(_0xC21D, _0x7C16, _0x6F23)
_0xCCC2 = false
if _0xEB22 and _0x9134 then
_0x24F2.on_status(_0x03CA, _0xECEB)
return true
end
_0xCFBB[_0x83B8] = os.clock() + (if needs_trigger then _0x8A08 else _0x6F3B)if _0x8F43.Parent and _0x8DC9.Parent and (_0x8DC9.Position - _0x58BB.Position).Magnitude > 5 then
_0x8F43:PivotTo(_0x58BB)
_0x8DC9.AssemblyLinearVelocity = Vector3.zero
end
if not _0xEB22 then
_0x24F2.on_status("Something went wrong", tostring(_0x9134))
else
_0x24F2.on_status(_0x7C16.label .." not taken","Tried ".. _0x6F23.path)
end
if _0x24F2.id == 0 or not _0x24F2.enabled or (_0xA834()) == nil then
return true
end
end
end
return _0xCE8F
endfunction _0x24F2.describe(): string
local _0x4231 = {"ALI ITEM INFO"}
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x0909 = if _0x8DC9 then _0x8DC9.Position else Vector3.zero
for _0x5CD3, _0x7C16 in _0x8C95 do
if not _0x7C16.grab then
continue
end
local _0x202F = _0x7188(_0x7C16.name)
table.insert(_0x4231, string.format("%s | menu copy: %s | you have it: %s", _0x7C16.label, if _0x202F then _0x202F.path .." ".. _0x202F.total .." pieces"else"none", tostring(_0xC58C(_0x7C16.name))))
local _0xD349: { [Instance]: boolean } = {}
for _0x5CD3 = 1, 12 do
local _0x6F23 = _0x2F37(_0x7C16.name, _0x0909, function(_0xD786: Instance): boolean
return _0xD349[_0xD786] == true
end)
local _0x83B8 = _0x6F23 and _0x6F23.instance
if not _0x6F23 or not _0x83B8 then
break
end
_0xD349[_0x83B8] = true
local _0x11F6 = {}
for _0x5CD3, _0xD786 in _0x83B8:GetDescendants() do
if _0xD786:IsA("ProximityPrompt") or _0xD786:IsA("ClickDetector") or _0xD786:IsA("TouchTransmitter") then
table.insert(_0x11F6, _0xD786.ClassName .." in ".. (if _0xD786.Parent then _0xD786.Parent.Name else"?"))
end
end
table.insert(_0x4231, string.format("  %s | %s | %s | %d away | %d parts | %s", _0x6F23.path, _0x6F23.reason, tostring(_0x6F23.cframe.Position), (_0x6F23.cframe.Position - _0x0909).Magnitude // 1, #_0xF799(_0x83B8), if #_0x11F6 > 0 then table.concat(_0x11F6,", ") else"nothing to touch"))
endlocal _0xBB8D = 0
for _0x5CD3, _0xD786 in if _0x202F then _0x9B43:GetDescendants() else {} do
local _0x372C = if _0xD786:IsA("MeshPart") then _0x9FF4(_0xD786) else nil
if _0x202F and _0x372C and _0x202F.tokens[_0x372C] and _0xBB8D < 6 then
_0xBB8D += 1
table.insert(_0x4231,"  piece: ".. _0xD786:GetFullName())
end
end
table.insert(_0x4231,"  ".. _0xB90D(_0x7C16.name))
end
for _0x5CD3, _0x21CB in _0x24F2.get_more() do
table.insert(_0x4231, _0x21CB)
end
return table.concat(_0x4231,"\n")
end
function _0x24F2.set(enabled: boolean)
_0x24F2.enabled = enabled
_0x24F2.id += 1
if not enabled then
_0x24F2.on_status("Auto grab is off","Turn it on to take them as soon as they spawn")
return
end
table.clear(_0xCFBB)
_0xFE7F = true
_0x24F2.on_status("Watching","Takes the bag and statue as soon as they spawn")
local _0x53C4 = _0x24F2.id
task.spawn(function()
local _0xA10D, _0xCA7D = 0, 0
while _0x24F2.id == _0x53C4 do
if _0xFE7F and _0xFAC4.is_held then
_0x24F2.on_status("Waiting","Something spawned. It takes it when the obby is done")
end
if (_0xFE7F or os.clock() >= _0xA10D) and not _0xCCC2 and not _0xFAC4.is_held then
local _0x58F6 = _0xFE7F
_0xFE7F, _0xA10D = false, os.clock() + _0x43E6
for _0x5CD3, _0x7C16 in _0x8C95 do
if _0x7C16.grab and _0x24F2.id == _0x53C4 then
local _0xEB22, _0x693B = pcall(_0x5D2B, _0x7C16)
if not _0xEB22 then
_0x24F2.on_status("Something went wrong", tostring(_0x693B))
end
end
end
if _0x58F6 then
_0xCA7D = os.clock() + 1.5
end
if os.clock() < _0xCA7D then_0xA10D = os.clock() + 0.2
end
end
task.wait(0.05)
end
end)
end
endlocal _0xC1EB = { _0x53C4 = 0, keep = false, _0xB608 = 1, _0xBB51 = {} :: { string } }
do
local _0xD092 = 4local _0xE5DE: { { _0x59CC: string, r6: string?, r15: string?, _0x3F0F: _0x3033? } } = {
{ _0x59CC ="Dance 1", r6 ="182435998", r15 ="507771019"},
{ _0x59CC ="Dance 2", r6 ="182436842", r15 ="507776043"},
{ _0x59CC ="Dance 3", r6 ="182436935", r15 ="507777268"},
{ _0x59CC ="Wave", r6 ="128777973", r15 ="507770239"},
{ _0x59CC ="Point", r6 ="128853357", r15 ="507770453"},
{ _0x59CC ="Laugh", r6 ="129423131", r15 ="507770818"},
{ _0x59CC ="Cheer", r6 ="129423030", r15 ="507770677"},
{ _0x59CC ="Dab", r6 ="183412246"},
{ _0x59CC ="Spin Dance", r6 ="429730430"},
{ _0x59CC ="Spin Dance 2", r6 ="186934910"},
{ _0x59CC ="Moving Dance", r6 ="429703734"},
{ _0x59CC ="Moon Dance", r6 ="45834924"},
{ _0x59CC ="Jumping Jacks", r6 ="429681631"},
{ _0x59CC ="Levitate", r6 ="313762630"},
{ _0x59CC ="Zombie Arms", r6 ="183294396"},
{ _0x59CC ="Barrel Roll", r6 ="136801964"},
{ _0x59CC ="Arm Turbine", r6 ="259438880"},
{ _0x59CC ="Full Punch", r6 ="204062532"},
{ _0x59CC ="Full Swing", r6 ="218504594"},
{ _0x59CC ="Crouch", r6 ="182724289"},
{ _0x59CC ="Floor Crawl", r6 ="282574440"},
{ _0x59CC ="Faint", r6 ="181526230"},
{ _0x59CC ="Salute", _0x3F0F = 3360689775 },
{ _0x59CC ="Tilt", _0x3F0F = 3360692915 },
{ _0x59CC ="Shrug", _0x3F0F = 3576968026 },
{ _0x59CC ="Stadium", _0x3F0F = 3360686498 },
{ _0x59CC ="Hello", _0x3F0F = 3576686446 },
{ _0x59CC ="Applaud", _0x3F0F = 5915779043 },
{ _0x59CC ="Floss", _0x3F0F = 5917570207 },
}
local _0x07BD: any = nil
function _0xC1EB.stop()
_0xC1EB.id += 1
if _0x07BD then
pcall(_0x07BD.Stop, _0x07BD)
_0x07BD = nil
end
end
local function _0x7DA8(_0x19C1: Humanoid): boolean
return _0x19C1.RigType == Enum.HumanoidRigType.R15
endfunction _0xC1EB.get_names(): { string }
local _0x19C1 = _0xCA81()
local _0xBB51 = {}
for _0x5CD3, emote in _0xE5DE do
if not _0x19C1 or (if _0x7DA8(_0x19C1) then emote.r15 or emote.shop else emote.r6) then
table.insert(_0xBB51, emote.name)
end
end
return _0xBB51
end
local function _0xDD30(_0x19C1: Humanoid, animation_id: string): (boolean, string)
local _0xCCA5 = Instance.new("Animation")
_0xCCA5.AnimationId ="rbxassetid://".. animation_id
local _0x1CF9 = _0x19C1:FindFirstChildOfClass("Animator") or _0x19C1
local _0xEB22, _0xDB24 = pcall(function()
return (_0x1CF9 :: any):LoadAnimation(_0xCCA5)
end)
if not _0xEB22 or not _0xDB24 then
return false,"It could not be loaded"end
_0xC1EB.stop()
_0x07BD = _0xDB24
_0xDB24.Priority, _0xDB24.Looped = Enum.AnimationPriority.Action, true
_0xDB24:Play()
_0xDB24:AdjustSpeed(_0xC1EB.speed)
local _0x53C4 = _0xC1EB.id
task.spawn(function()
local _0x3EFE = os.clock()
while _0xC1EB.id == _0x53C4 and _0x19C1.Parent and _0x19C1.Health > 0
and (_0xC1EB.keep or os.clock() - _0x3EFE < 0.5 or _0x19C1.MoveDirection.Magnitude < 0.1) do
task.wait(0.1)
end
pcall(_0xDB24.Stop, _0xDB24)
end)
local _0x3EFE = os.clock()
while _0xDB24.Length == 0 and os.clock() - _0x3EFE < _0xD092 and _0xC1EB.id == _0x53C4 do
task.wait(0.1)
end
if _0xC1EB.id == _0x53C4 and _0xDB24.Length == 0 then
_0xC1EB.stop()
return false,"The game does not allow this one"end
return true, if _0xC1EB.keep then"Tap Stop Emote to end it"else"Walk to stop"end
function _0xC1EB.play(_0x59CC: string): (boolean, string)
local _0x19C1 = _0xCA81()
if not _0x19C1 or _0x19C1.Health <= 0 then
return false,"Wait until you respawn"end
for _0x5CD3, emote in _0xE5DE do
if emote.name ~= _0x59CC then
continue
end
local _0x53C4 = if _0x7DA8(_0x19C1) then emote.r15 else emote.r6
if _0x53C4 then
return _0xDD30(_0x19C1, _0x53C4)
elseif emote.shop and _0x7DA8(_0x19C1) then
local _0xEB22, _0xB78B = pcall(function()
local _0xADC7 = _0x19C1:FindFirstChildOfClass("HumanoidDescription") or _0x19C1:GetAppliedDescription()
_0xADC7:AddEmote(emote.name, emote.shop)
return _0x19C1:PlayEmote(emote.name)
end)
return _0xEB22 and _0xB78B ~= false, if _0xEB22 and _0xB78B ~= false then"Walk to stop"else"The game does not allow this one"end
return false,"This one does not fit your body type"end
return false,"Pick an emote first"endfunction _0xC1EB.play_custom(_0x8882: string): (boolean, string)
local _0x53C4 = _0x8882:match("%d%d%d%d+")
local _0x19C1 = _0xCA81()
if not _0x53C4 then
return false,"Write the number of the animation"elseif not _0x19C1 or _0x19C1.Health <= 0 then
return false,"Wait until you respawn"end
return _0xDD30(_0x19C1, _0x53C4)
end
function _0xC1EB.set_speed(_0xB608: _0x3033)
_0xC1EB.speed = _0xB608
if _0x07BD then
pcall(_0x07BD.AdjustSpeed, _0x07BD, _0xB608)
end
end
endlocal _0xD645 = { _0x53C4 = 0, _0xBB51 = {"Off","Realistic","Bright Colors","Golden Hour","Cinematic","Night","Pink Sky","Full Bright"} }
do
local _0xA07A = game:GetService("Lighting") :: any
local _0x1F9E = 1
type Look = { light: { [string]: any }, effects: { [string]: { [string]: any } } }
local _0x97C3: { [string]: Look } = {
["Realistic"] = {
light = { Brightness = 2.6, ClockTime = 14.5, ExposureCompensation = 0.15, GlobalShadows = true, Ambient = Color3.fromRGB(70, 70, 80), OutdoorAmbient = Color3.fromRGB(110, 115, 125) },
effects = {
ColorCorrectionEffect = { Contrast = 0.12, Saturation = 0.1, Brightness = 0.01 },
BloomEffect = { Intensity = 0.5, Size = 24, Threshold = 1.3 },
SunRaysEffect = { Intensity = 0.12, Spread = 0.8 },
},
},
["Bright Colors"] = {
light = { Brightness = 3, ClockTime = 13, ExposureCompensation = 0.2 },
effects = {
ColorCorrectionEffect = { Contrast = 0.15, Saturation = 0.45, Brightness = 0.03 },
BloomEffect = { Intensity = 0.4, Size = 20, Threshold = 1.5 },
},
},
["Golden Hour"] = {
light = { Brightness = 2.4, ClockTime = 17.6, ExposureCompensation = 0.2, OutdoorAmbient = Color3.fromRGB(140, 105, 85) },
effects = {
ColorCorrectionEffect = { Contrast = 0.1, Saturation = 0.2, TintColor = Color3.fromRGB(255, 232, 205) },
BloomEffect = { Intensity = 0.7, Size = 30, Threshold = 1.2 },
SunRaysEffect = { Intensity = 0.25, Spread = 1 },
},
},
["Cinematic"] = {
light = { Brightness = 2.2, ClockTime = 15.5, ExposureCompensation = 0.05 },
effects = {
ColorCorrectionEffect = { Contrast = 0.25, Saturation = -0.08, TintColor = Color3.fromRGB(235, 242, 255) },
BloomEffect = { Intensity = 0.6, Size = 28, Threshold = 1.2 },
DepthOfFieldEffect = { FarIntensity = 0.25, FocusDistance = 40, InFocusRadius = 45, NearIntensity = 0 },
},
},
["Night"] = {
light = { Brightness = 1.2, ClockTime = 0, ExposureCompensation = 0.35, OutdoorAmbient = Color3.fromRGB(75, 85, 130) },
effects = {
ColorCorrectionEffect = { Contrast = 0.1, Saturation = 0.05, TintColor = Color3.fromRGB(205, 215, 255) },
BloomEffect = { Intensity = 0.9, Size = 34, Threshold = 1 },
},
},
["Pink Sky"] = {
light = { Brightness = 2.4, ClockTime = 18, ExposureCompensation = 0.25, OutdoorAmbient = Color3.fromRGB(160, 115, 150) },
effects = {
ColorCorrectionEffect = { Contrast = 0.08, Saturation = 0.25, TintColor = Color3.fromRGB(255, 220, 240) },
BloomEffect = { Intensity = 0.8, Size = 32, Threshold = 1.1 },
},
},
["Full Bright"] = {
light = { Brightness = 2, ClockTime = 14, GlobalShadows = false, FogEnd = 100000, Ambient = Color3.fromRGB(180, 180, 180), OutdoorAmbient = Color3.fromRGB(180, 180, 180) },
effects = {},
},
}
local _0x1972: { [string]: any } = {}
local _0xA498: { Instance } = {}
local function _0xB979()
for _0x5CD3, _0x2F60 in _0xA498 do
_0x2F60:Destroy()
end
table.clear(_0xA498)
for _0x59CC, _0x0260 in _0x1972 do
pcall(function()
_0xA07A[_0x59CC] = _0x0260
end)
end
table.clear(_0x1972)
end
function _0xD645.set(_0x59CC: string)
_0xD645.id += 1
_0xB979()
local _0x0DA4 = _0x97C3[_0x59CC]
if not _0x0DA4 then
return
end
for class, _0xFDB8 in _0x0DA4.effects do
local _0x2F60 = Instance.new(class :: any) :: any
_0x2F60.Name ="AliTRD".. class
for _0xC9BF, _0x0260 in _0xFDB8 do
_0x2F60[_0xC9BF] = _0x0260
end
_0x2F60.Parent = _0xA07A
table.insert(_0xA498, _0x2F60)
end
for _0xC9BF in _0x0DA4.light do
_0x1972[_0xC9BF] = _0xA07A[_0xC9BF]
end
local _0x53C4 = _0xD645.id
task.spawn(function()while _0xD645.id == _0x53C4 do
for _0xC9BF, _0x0260 in _0x0DA4.light do
if _0xA07A[_0xC9BF] ~= _0x0260 then
_0xA07A[_0xC9BF] = _0x0260
end
end
task.wait(_0x1F9E)
end
end)
end
endlocal _0x818F = { enabled = false, _0x53C4 = 0 }
do
local _0xA07A = game:GetService("Lighting") :: any
local _0x8476 = {
ParticleEmitter = true, Trail = true, Beam = true, Smoke = true, Fire = true, Sparkles = true,
BloomEffect = true, BlurEffect = true, DepthOfFieldEffect = true, SunRaysEffect = true,
}
local _0x6123: { [Instance]: boolean } = {}
local _0x7114: boolean? = nil
local function _0x48C7(_0xD786: any)
if _0x8476[_0xD786.ClassName] and _0xD786.Enabled and _0xD786.Name:sub(1, 6) ~="AliTRD"then
_0xD786.Enabled = false
_0x6123[_0xD786] = true
end
end
function _0x818F.set(enabled: boolean)
_0x818F.enabled = enabled
_0x818F.id += 1
local _0x53C4 = _0x818F.id
if not enabled then
for _0xD786 in _0x6123 do
pcall(function()
(_0xD786 :: any).Enabled = true
end)
end
table.clear(_0x6123)
if _0x7114 ~= nil then
_0xA07A.GlobalShadows, _0x7114 = _0x7114, nil
end
return
end
if _0x7114 == nil then
_0x7114 = _0xA07A.GlobalShadows
end
_0xA07A.GlobalShadows = false
task.spawn(function()
local _0xC72D = os.clock()
for _0x5CD3, _0x8DC9 in { _0xA07A, _0x9B43 } do
for _0x3033, _0xD786 in _0x8DC9:GetDescendants() do
if _0x3033 % 100 == 0 and os.clock() - _0xC72D > 0.003 then
task.wait()
_0xC72D = os.clock()
if _0x818F.id ~= _0x53C4 then
return
end
end
pcall(_0x48C7, _0xD786)
end
end
end)
end
table.insert(_0x344B, _0x9B43.DescendantAdded:Connect(function(_0xD786: Instance)
if _0x818F.enabled and _0x8476[_0xD786.ClassName] then
pcall(_0x48C7, _0xD786)
end
end))
endlocal _0x8C98 = { enabled = false, _0x53C4 = 0, _0x5BB7 = false, image ="", _0x59CC =""}
do
local _0x4429 = 0.5local _0x743B = 5
local _0xA10D = 0
local _0xFF37 = 12
local _0x651F = { Decal ="Texture", Texture ="Texture", ImageLabel ="Image", ImageButton ="Image", SpecialMesh ="TextureId", MeshPart ="TextureID"}
local _0x3983: { [string]: string } = {}
local _0x1972: { [Instance]: { _0xC9BF: string, _0x0260: string, _0x6B4B: string? } } = {}
local _0x6930: Model? = nil
local function _0x3E3C(_0x8882: string): string?
return _0x8882:match("%d%d%d%d+")
endfunction _0x8C98.get_names(): { string }
table.clear(_0x3983)
local _0x3F0F = _0x13E9:FindFirstChild("Shop")
local _0xBB51 = {}
for _0x5CD3, _0x0260 in if _0x3F0F then _0x3F0F:GetDescendants() else {} do
local _0x3033 = if _0x0260:IsA("StringValue") then _0x3E3C(_0x0260.Value) else nil
local _0x59CC = _0x0260.Name:match("^(.-)%s*Marshmallow$")
if _0x3033 and _0x59CC and _0x59CC ~=""and not _0x3983[_0x59CC] then
_0x3983[_0x59CC] = _0x3033
table.insert(_0xBB51, _0x59CC)
end
end
table.sort(_0xBB51)
return _0xBB51
end
function _0x8C98.pick(_0x59CC: string)
_0x8C98.image = _0x3983[_0x59CC] or _0x8C98.image
_0x8C98.name = if _0x3983[_0x59CC] then _0x59CC else _0x8C98.name
_0x8C98.update(true)
end
function _0x8C98.pick_picture(_0x8882: string): boolean
local _0x3033 = _0x3E3C(_0x8882)
if not _0x3033 then
return false
end
_0x8C98.image, _0x8C98.name = _0x3033,""_0x8C98.update(true)
return true
end
local function _0xEBD6()
if _0x6930 then
_0x6930:Destroy()
_0x6930 = nil
end
endlocal function _0xD3EE()
local _0x8F43 = _0xA834()
local _0x7DC0 = _0x8F43 and (_0x8F43:FindFirstChild("RightHand") or _0x8F43:FindFirstChild("Right Arm")) :: any
if not _0x8C98.held or not _0x8F43 or not _0x7DC0 or _0x8C98.image ==""then
_0xEBD6()
return
end
local _0xF0D6 ="rbxassetid://".. _0x8C98.image
if not _0x3983[_0x8C98.name or""] then
_0xF0D6 ="rbxthumb://type=Asset&id=".. _0x8C98.image .."&w=420&h=420"end
if not _0x6930 or _0x6930.Parent ~= _0x8F43 then
_0xEBD6()
local _0x99CE = Instance.new("Model")
_0x99CE.Name ="AliTRDTreat"local function _0x6259(_0x59CC: string, _0x6A33: Vector3, _0x5582: Color3, _0x3E8D: CFrame): any
local _0x628C = Instance.new("Part") :: any
_0x628C.Name, _0x628C.Size, _0x628C.Color = _0x59CC, _0x6A33, _0x5582
_0x628C.CanCollide, _0x628C.CanTouch, _0x628C.CanQuery, _0x628C.Massless = false, false, false, true
local _0x7E41 = Instance.new("Weld") :: any
_0x7E41.Part0, _0x7E41.Part1, _0x7E41.C0 = _0x7DC0, _0x628C, _0x3E8D
_0x7E41.Parent = _0x628C
_0x628C.Parent = _0x99CE
return _0x628C
end
local _0xE8A6 = -_0x7DC0.Size.Y / 2
_0x6259("Stick", Vector3.new(0.12, 0.12, 2.4), Color3.fromRGB(124, 84, 52), CFrame.new(0, _0xE8A6, -1.1))
local _0x0244 = _0x6259("Treat", Vector3.new(0.95, 0.95, 0.95), Color3.fromRGB(255, 252, 245), CFrame.new(0, _0xE8A6, -2.5))
for _0x5CD3, _0xEA55 in {"Front","Back","Left","Right","Top","Bottom"} do
local _0x0D4D = Instance.new("Decal") :: any
_0x0D4D.Name, _0x0D4D.Face = _0xEA55, (Enum.NormalId :: any)[_0xEA55]
_0x0D4D.Parent = _0x0244
end
_0x99CE.Parent = _0x8F43
_0x6930 = _0x99CE
end
for _0x5CD3, _0x0D4D in (_0x6930 :: Model):GetDescendants() do
if _0x0D4D:IsA("Decal") and (_0x0D4D :: any).Texture ~= _0xF0D6 then
(_0x0D4D :: any).Texture = _0xF0D6
end
end
end
local function _0x6C95()
for _0xD786, old in _0x1972 do
pcall(function()
(_0xD786 :: any)[old.property] = old.value
end)
end
table.clear(_0x1972)
end
local function _0x3280(_0x3033: string?): boolean
for _0x5CD3, design in _0x3983 do
if design == _0x3033 then
return true
end
end
return false
endlocal function _0xABFA(_0xC9BF: string): string
if _0x3280(_0x8C98.image) or _0xC9BF =="TextureId"or _0xC9BF =="TextureID"then
return"rbxassetid://".. _0x8C98.image
end
return"rbxthumb://type=Asset&id=".. _0x8C98.image .."&w=420&h=420"endlocal function _0x497A(_0xD786: Instance): boolean
local _0x17F5: Instance? = _0xD786.Parent
while _0x17F5 and not _0x17F5:IsA("ScreenGui") do
if _0x17F5:IsA("ScrollingFrame") or _0x17F5.Name:match("Marshmallow$") or _0x17F5.Name:match("^Marshmallows%d*$") then
return true
end
for _0x5CD3, _0xB912 in if _0x17F5:IsA("GuiButton") then _0x17F5:GetChildren() else {} do
if _0xB912:IsA("StringValue") and _0xB912.Value:match("Marshmallow$") then
return true
end
end
_0x17F5 = _0x17F5.Parent
end
return _0x17F5 ~= nil and (_0x522B(_0x17F5.Name,"shop") or _0x522B(_0x17F5.Name,"inventory"))
endlocal function _0x49E5(_0xD786: Instance): boolean
local _0x17F5: Instance? = _0xD786
while _0x17F5 and _0x17F5 ~= game do
for _0x5CD3, _0xA163 in _0x1B9C:GetPlayers() do
if _0xA163 ~= _0x0FB9 and (_0x17F5.Name == _0xA163.Name or _0x17F5.Name == _0xA163.DisplayName) then
return true
end
end
_0x17F5 = _0x17F5.Parent
end
return false
endlocal function _0xA147(): string?
for _0x5CD3, _0x9FA9 in _0x0FB9:GetChildren() do
if _0x9FA9:IsA("PlayerGui") then
continue
end
local _0xFDB8 = _0x9FA9:GetDescendants()
table.insert(_0xFDB8, _0x9FA9)
for _0x5CD3, _0x0260 in _0xFDB8 do
local _0x59CC = if _0x0260:IsA("StringValue") then _0x0260.Value:match("^(.-)%s*Marshmallow$") else nil
if _0x59CC and _0x3983[_0x59CC] then
return _0x3983[_0x59CC]
end
end
end
return nil
end
local function _0xDF75(use: (Instance, string) -> ())
local _0x7BD7 = _0x0FB9:FindFirstChild("PlayerGui")
for _0x5CD3, _0xD786 in if _0x7BD7 then _0x7BD7:GetDescendants() else {} do
local _0xC9BF = _0x651F[_0xD786.ClassName]
local _0x0260 = if _0xC9BF then tostring((_0xD786 :: any)[_0xC9BF]) else""if _0x0260 ~=""and _0x3280(_0x3E3C(_0x0260)) and not _0x497A(_0xD786) and not _0x49E5(_0xD786) then
use(_0xD786, _0xC9BF)
end
end
endfunction _0x8C98.describe(): { string }
local _0x4231 = {"Marshmallow | yours: ".. tostring(_0xA147()) .." | picked: ".. _0x8C98.image }
_0xDF75(function(_0xD786: Instance)
table.insert(_0x4231,"  on screen: ".. _0xD786:GetFullName())
end)
for _0x5CD3, _0xD786 in _0x9B43:GetDescendants() do
local _0xC9BF = _0x651F[_0xD786.ClassName]
if _0xC9BF and _0x3280(_0x3E3C(tostring((_0xD786 :: any)[_0xC9BF]))) and #_0x4231 < 40 then
table.insert(_0x4231,"  in the world: ".. _0xD786:GetFullName() .." | held by ".. tostring(_0x5C97(_0xD786)))
end
end
return _0x4231
end
_0x24F2.get_more = _0x8C98.describelocal function _0xD894(_0xD786: Instance, _0x8DC9: BasePart): boolean
local _0x8F43 = _0x0FB9.Character
if _0x8F43 and _0xD786:IsDescendantOf(_0x8F43) then
return true
end
local _0x628C = if _0xD786:IsA("BasePart") then _0xD786 else _0xD786:FindFirstAncestorWhichIsA("BasePart")
return _0x628C ~= nil and _0x5C97(_0xD786) == nil and ((_0x628C :: BasePart).Position - _0x8DC9.Position).Magnitude < _0xFF37
end
local function _0xEA6B()
local _0x5CD3, _0x8DC9 = _0xA834()
if not _0x8DC9 or _0x8C98.image ==""then
return
end
local _0x7EE9: { [string]: boolean } = {}
for _0x5CD3, _0x3033 in _0x3983 do
_0x7EE9[_0x3033] = true
endfor _0xD786, old in _0x1972 do
local _0x0260 = tostring((_0xD786 :: any)[old.property])
if _0x0260 ~=""and _0x0260 ~= _0xABFA(old.property) and _0x0260 ~= old.shown and not _0x0260:find("^rbxthumb") then
old.value = _0x0260
end
end
local _0x5716 = os.clock() >= _0xA10D
if _0x5716 then
_0xA10D = os.clock() + _0x743B
end
local _0xC72D = os.clock()
if _0x5716 then _0xDF75(function(_0xD786: Instance, _0xC9BF: string)
_0x1972[_0xD786] = _0x1972[_0xD786] or { _0xC9BF = _0xC9BF, _0x0260 = tostring((_0xD786 :: any)[_0xC9BF]) }
end) end
local _0x9E8D = if _0x5716 then _0xA147() else nil
for _0x3033, _0xD786 in if _0x5716 then _0x9B43:GetDescendants() else {} do
if _0x3033 % 100 == 0 and os.clock() - _0xC72D > 0.003 then
task.wait()
_0xC72D = os.clock()
if not _0x8C98.enabled then
return
end
end
local _0xC9BF = _0x651F[_0xD786.ClassName]
if not _0xC9BF or _0x1972[_0xD786] or (_0x6930 and _0xD786:IsDescendantOf(_0x6930)) then
continue
end
local _0x0260 = tostring((_0xD786 :: any)[_0xC9BF])
local _0x3033 = _0x3E3C(_0x0260)
local _0xCA24 = _0x522B(_0xD786.Name,"marshmallow") or (_0xD786.Parent ~= nil and _0x522B(_0xD786.Parent.Name,"marshmallow"))
if _0x3033 and _0x3033 == _0x9E8D and _0x5C97(_0xD786) == nil and not _0x49E5(_0xD786)
or ((_0x3033 and _0x7EE9[_0x3033]) or (_0xCA24 and _0x0260 ~="")) and _0xD894(_0xD786, _0x8DC9) then
_0x1972[_0xD786] = { _0xC9BF = _0xC9BF, _0x0260 = _0x0260 }
end
end
for _0xD786, old in _0x1972 do
if _0xD786:IsDescendantOf(game) then
local _0xF0D6 = _0xABFA(old.property)
if (_0xD786 :: any)[old.property] ~= _0xF0D6 then
(_0xD786 :: any)[old.property] = _0xF0D6
end
old.shown = _0xF0D6
else
_0x1972[_0xD786] = nil
end
end
end
function _0x8C98.update(_0xE06D: boolean?)
if _0xE06D then
_0xA10D = 0
end
pcall(_0xD3EE)
if _0x8C98.enabled then
pcall(_0xEA6B)
end
endlocal function _0xEF85(_0xD786: Instance)
local _0xC9BF = _0x651F[_0xD786.ClassName]
if not _0x8C98.enabled or not _0xC9BF then
return
end
task.defer(function()
local _0xEB22, _0x0260 = pcall(function()
return tostring((_0xD786 :: any)[_0xC9BF])
end)
if _0xEB22 and _0x3280(_0x3E3C(_0x0260)) then
_0xA10D = math.min(_0xA10D, os.clock() + 0.1)
end
end)
end
table.insert(_0x344B, _0x9B43.DescendantAdded:Connect(_0xEF85))
task.spawn(function()
local _0x7BD7 = _0x0FB9:WaitForChild("PlayerGui", 10)
if _0x7BD7 then
table.insert(_0x344B, _0x7BD7.DescendantAdded:Connect(_0xEF85))
end
end)
local function _0x0548()
_0x8C98.id += 1
local _0x53C4 = _0x8C98.id
task.spawn(function()
while _0x8C98.id == _0x53C4 and (_0x8C98.enabled or _0x8C98.held) do
_0x8C98.update()
task.wait(_0x4429)
end
end)
end
function _0x8C98.set(enabled: boolean)
_0x8C98.enabled = enabled
_0xA10D = 0
if not enabled then
_0x6C95()
end
_0x0548()
end
function _0x8C98.set_held(enabled: boolean)
_0x8C98.held = enabled
if not enabled then
_0xEBD6()
end
_0x0548()
end
endlocal _0xE7EC = { enabled = false, _0x53C4 = 0 }
do
local _0xBA78, _0x8D64, _0x28BB = Color3.fromRGB(90, 255, 120), Color3.fromRGB(255, 90, 90), Color3.fromRGB(255, 255, 255)
local _0x846F = 0.2local _0x2C6A = 20
type Mark = { _0x8F43: Model, _0xD304: Highlight, _0x57D5: BillboardGui, _0xCC99: TextLabel, _0x9516: _0x3033 }
local _0xCB31: { [Player]: Mark } = {}
local function _0x53C7(_0xA163: Player)
local _0x93D2 = _0xCB31[_0xA163]
_0xCB31[_0xA163] = nil
if _0x93D2 then
_0x93D2.highlight:Destroy()
_0x93D2.billboard:Destroy()
end
end
local function _0xA782()
local _0x8F43 = _0x0FB9.Character
local _0xF9D9 = _0x8F43 and _0x8F43:FindFirstChild("HumanoidRootPart") :: any
local _0x88CF = _0xBA74(_0x0FB9.Name)
local _0x6B4B: { [Player]: boolean } = {}
local _0x5140: { Mark } = {}
for _0x5CD3, _0xA163 in _0x1B9C:GetPlayers() do
local _0x6B38 = _0xA163.Character
local _0x1F0E = _0x6B38 and (_0x6B38:FindFirstChild("Head") or _0x6B38:FindFirstChild("HumanoidRootPart")) :: any
if _0xA163 == _0x0FB9 or not _0x6B38 or not _0x1F0E or not _0x6B38:IsDescendantOf(_0x9B43) then
continue
end
_0x6B4B[_0xA163] = true
local _0x93D2 = _0xCB31[_0xA163]
if not _0x93D2 or _0x93D2.character ~= _0x6B38 then
_0x53C7(_0xA163)
local _0xD304, _0x57D5, _0xCC99 = _0x4082(_0x6B38, _0x1F0E,"", _0x28BB)
_0xD304.FillTransparency = 0.8
_0x57D5.StudsOffset = Vector3.new(0, 2.5, 0)
_0x57D5.Size = UDim2.fromOffset(180, 30)
_0xCC99.TextSize = 14
_0x93D2 = { _0x8F43 = _0x6B38, _0xD304 = _0xD304, _0x57D5 = _0x57D5, _0xCC99 = _0xCC99, _0x9516 = 0 }
_0xCB31[_0xA163] = _0x93D2
end
local _0x031A = _0xBA74(_0xA163.Name)
local _0x5582 = if _0x88CF and _0x031A then (if _0x031A == _0x88CF then _0xBA78 else _0x8D64) else _0x28BB
_0x93D2.distance = if _0xF9D9 then (_0x1F0E.Position - _0xF9D9.Position).Magnitude else 0
_0x93D2.label.Text = string.format("%s  %d", _0xA163.DisplayName, _0x93D2.distance)
_0x93D2.label.TextColor3, _0x93D2.highlight.FillColor, _0x93D2.highlight.OutlineColor = _0x5582, _0x5582, _0x5582
table.insert(_0x5140, _0x93D2)
end
for _0xA163 in table.clone(_0xCB31) do
if not _0x6B4B[_0xA163] then
_0x53C7(_0xA163)
end
end
table.sort(_0x5140, function(_0x4EE4, _0x0D63)
return _0x4EE4.distance < _0x0D63.distance
end)
for _0x05B2, _0x93D2 in _0x5140 do
_0x93D2.highlight.Enabled = _0x05B2 <= _0x2C6A
end
end
function _0xE7EC.set(enabled: boolean)
_0xE7EC.enabled = enabled
_0xE7EC.id += 1
local _0x53C4 = _0xE7EC.id
if not enabled then
for _0xA163 in table.clone(_0xCB31) do
_0x53C7(_0xA163)
end
return
end
task.spawn(function()
while _0xE7EC.id == _0x53C4 do
pcall(_0xA782)
task.wait(_0x846F)
end
end)
end
endlocal _0x9140 = { _0x35D4 = {} :: { [string]: _0x3033 } }
do
local _0x1809: { [string]: Color3 } = { Statue = Color3.fromRGB(255, 205, 70), Bag = Color3.fromRGB(90, 200, 255) }
local _0x43E6 = 4
local _0x846F = 0.2
function _0x9140.set(_0x7C16: any, enabled: boolean)
local _0xB8F0 = (_0x9140.ids[_0x7C16.name] or 0) + 1
_0x9140.ids[_0x7C16.name] = _0xB8F0
if not enabled then
return
end
task.spawn(function()
local _0x83B8: Instance?, _0x628C: BasePart? = nil, nil
local _0x93D2: { Instance } = {}
local _0xCC99: TextLabel? = nil
local _0xA10D = 0
local function _0xB979()
for _0x5CD3, _0xD786 in _0x93D2 do
_0xD786:Destroy()
end
_0x93D2, _0xCC99, _0x83B8, _0x628C = {}, nil, nil, nil
end
while _0x9140.ids[_0x7C16.name] == _0xB8F0 doif _0x83B8 and (not _0x83B8:IsDescendantOf(_0x9B43) or not _0x628C or not _0x628C:IsDescendantOf(_0x9B43) or _0x5C97(_0x83B8)) then
_0xB979()
end
local _0x8F43 = _0x0FB9.Character
local _0x8DC9 = _0x8F43 and _0x8F43:FindFirstChild("HumanoidRootPart")
if _0x8DC9 and not _0x83B8 and os.clock() >= _0xA10D then_0xA10D = os.clock() + _0x43E6
_0xFE37(_0x7C16.name, true)
if _0x9140.ids[_0x7C16.name] ~= _0xB8F0 then
break
end
local _0xEB22, _0x6F23 = pcall(_0x2F37, _0x7C16.name, _0x8DC9.Position, nil, true)
_0x83B8 = if _0xEB22 and _0x6F23 then _0x6F23.instance else nil
_0x628C = _0x83B8 and _0x4AE9(_0x83B8)
if _0x83B8 and _0x628C then
local _0xD304, _0x57D5, _0x8882 = _0x4082(_0x83B8, _0x628C, _0x7C16.label, _0x1809[_0x7C16.name])
_0x93D2, _0xCC99 = { _0xD304, _0x57D5 }, _0x8882
else
_0x83B8 = nil
end
end
if _0x8DC9 and _0xCC99 and _0x628C then
_0xCC99.Text = string.format("%s  %d", _0x7C16.label, (_0x628C.Position - _0x8DC9.Position).Magnitude)
end
task.wait(_0x846F)
end
_0xB979()
end)
end
function _0x9140.clear()
for _0x59CC, _0xB8F0 in _0x9140.ids do
_0x9140.ids[_0x59CC] = _0xB8F0 + 1
end
end
endlocal _0xF37C = {
_0x6823 = nil :: string?, _0xC1F1 = 0, give_up_after = 120,
_0x5D1C = { _0x2A67 = 0, _0xA079 = 0, _0xFF60 = 0 } :: { [string]: _0x3033 },
on_status = function(_0x5CD3: string, _0x5CD3: string) end,
on_notice = function(_0x5CD3: string, _0x5CD3: string) end,
}
do
local _0x7169 = game:GetService("TeleportService")
local _0x2148 = game:GetService("HttpService")local _0xD1F6 ="AliZei.txt"local _0x1EB5 = 4889315193
local _0xE6AF = { _0x1EB5, 14884976124 }
local _0x231D = 80882769284578
local _0x6FEF = 300
local _0xEC1F = 40
local _0x0D55 = 12
local _0xA0AC = 240
local _0xCFB0 = 30
local _0xF23D = 3
local _0x5E59 = 25
local _0x109F = 25
local _0x79D7 = {"camp","expedition","movies","movie"}
local _0xE83D = {"play","join","start","ready","confirm","continue"}
local _0x38E8 = {"practice","practise"}local _0x2DEF = {"buy","purchase","robux","shop","gift","pass","friend","leave","return","last","leaderboard","wins","vc",
}
local _0x3A34 = {"Settings","PresetChat","OfficialViewer","Notifications","AliZei","TouchGui"}
local _0x92FD: { string } = {}
local _0x9350 = -math.huge
local _0x15BD: string? = nillocal function _0xF95D(): any
return queue_on_teleport or queueonteleport
or (type(syn) =="table"and syn.queue_on_teleport)
or (type(fluxus) =="table"and fluxus.queue_on_teleport)
or nil
endlocal function _0x2BED()
local _0xFF5B = _0xF95D()
if not _0xFF5B or not _0xF37C.mode or os.clock() - _0x9350 < _0x5E59 then
return
end
local _0xFF60 = {}
for _0x5CD3, _0x53C4 in _0x92FD do
table.insert(_0xFF60, string.format("%q", _0x53C4))
end
local _0x5D1C = _0xF37C.totals
local _0x3718 = string.format("_G.AliTRDFarm={mode=%q,at=%d,wait=%d,bag=%d,statue=%d,servers=%d,seen={%s}} ".."if not game:IsLoaded() then game.Loaded:Wait() end loadstring(readfile(%q))()",
_0xF37C.mode, os.time(), _0xF37C.give_up_after, _0x5D1C.bag, _0x5D1C.statue, _0x5D1C.servers,
table.concat(_0xFF60,","), _0xD1F6
)
if pcall(_0xFF5B, _0x3718) then
_0x9350 = os.clock()
end
endtable.insert(_0x344B, _0x0FB9.OnTeleport:Connect(function(_0x572F: any)
if _0x572F == Enum.TeleportState.Started then
_0x2BED()
end
end))
table.insert(_0x344B, _0x7169.TeleportInitFailed:Connect(function(_0xA163: Player, _0x5CD3: any, _0x693B: string?)
if _0xA163 == _0x0FB9 then
_0x15BD = _0x693B or"Teleport failed"end
end))local function _0xDCC6(_0x22A8: () -> boolean, _0x6605: () -> ()): string
_0x15BD = nil
_0x2BED()
local _0xEB22, _0x693B = pcall(_0x6605)
if not _0xEB22 then
return tostring(_0x693B)
end
local _0x3EFE = os.clock()
while _0x22A8() and os.clock() - _0x3EFE < _0x5E59 do
if _0x15BD then
return _0x15BD
end
task.wait(0.25)
end
return"The teleport did not start"end
local function _0x2530(): ({ string }, string)
local _0xEB22, _0x9923 = pcall(function()
return _0x2148:JSONDecode((game :: any):HttpGet("https://games.roblox.com/v1/games/".. _0x231D .."/servers/Public?sortOrder=Asc&excludeFullGames=true&limit=100"))
end)
if not _0xEB22 or type(_0x9923) ~="table"or type(_0x9923.data) ~="table"then
return {},"Roblox did not give the server list"end
local _0x35D4 = {}
for _0x5CD3, server in _0x9923.data do
local _0x96ED, _0x8536 = tonumber(server.playing) or 0, tonumber(server.maxPlayers) or 0
if type(server.id) =="string"and _0x96ED > 0 and _0x96ED < _0x8536 - 1
and server.id ~= game.JobId and not table.find(_0x92FD, server.id) then
table.insert(_0x35D4, server.id)
end
end
return _0x35D4,"No other open server right now"end
local function _0xD20B(_0x22A8: () -> boolean)
_0xF37C.on_status("Looking for a server","Reading the server list")
local _0x35D4, _0x910D = _0x2530()
if #_0x35D4 == 0 then
_0xF37C.on_status("No server to join", _0x910D ..". Trying again")
table.clear(_0x92FD)
task.wait(10)
return
end
local _0x53C4 = _0x35D4[math.random(#_0x35D4)]
table.insert(_0x92FD, _0x53C4)
if #_0x92FD > _0xEC1F then
table.remove(_0x92FD, 1)
end
_0xF37C.on_status("Joining a server", #_0x35D4 .." to pick from")
local _0x693B = _0xDCC6(_0x22A8, function()
_0x7169:TeleportToPlaceInstance(_0x231D, _0x53C4, _0x0FB9)
end)
if _0x22A8() then
_0xF37C.on_status("Could not join that server", _0x693B)
task.wait(5)
end
end
local function _0xAF9C(_0x22A8: () -> boolean)
_0xF37C.on_status("Going to the lobby","To get into the next round")
local _0x693B = _0xDCC6(_0x22A8, function()
_0x7169:Teleport(_0x1EB5, _0x0FB9)
end)local _0x92FA = _0x0FB9:FindFirstChild("PlayerGui")
local _0xFF60 = _0x92FA and _0x92FA:FindFirstChild("Servers")
local _0xD119 = _0xFF60 and _0xFF60:FindFirstChild("LobbyTeleport", true)
if _0x22A8() and _0xD119 then
_0x693B = _0xDCC6(_0x22A8, function()
_0x546E.press(_0xD119, function()
return _0x15BD ~= nil
end, 0.5)
end)
end
if _0x22A8() then
_0xF37C.on_status("Could not go to the lobby", _0x693B)
task.wait(5)
end
if _0x22A8() and _0xF37C.mode =="xp"then
_0xD20B(_0x22A8)
end
endlocal function _0x09CF(_0x8882: string, _0x2D20: { string }): boolean
for _0x5CD3, _0xC201 in _0x2D20 do
if _0x522B(_0x8882, _0xC201) then
return true
end
end
return false
endlocal function _0x853B(_0xC62D: Instance): string
local _0x4C04 = { _0xC62D.Name }
local function _0x40F2(_0x8DC9: Instance)
for _0x5CD3, _0xB912 in _0x8DC9:GetDescendants() do
if _0xB912:IsA("TextLabel") or _0xB912:IsA("TextButton") then
table.insert(_0x4C04, (_0xB912 :: any).Text)
end
end
end
if _0xC62D:IsA("GuiButton") then
if _0xC62D:IsA("TextButton") then
table.insert(_0x4C04, (_0xC62D :: any).Text)
end
_0x40F2(_0xC62D)
return table.concat(_0x4C04," ")
elseif _0xC62D:IsA("ProximityPrompt") then
table.insert(_0x4C04, (_0xC62D :: any).ActionText)
table.insert(_0x4C04, (_0xC62D :: any).ObjectText)
end
local _0x17F5 = _0xC62D.Parent
for _0x5CD3 = 1, 2 do
if not _0x17F5 or _0x17F5 == _0x9B43 then
break
end
table.insert(_0x4C04, _0x17F5.Name)if _0x17F5:IsA("BasePart") or #_0x17F5:GetDescendants() < 60 then
_0x40F2(_0x17F5)
end
_0x17F5 = _0x17F5.Parent
end
return table.concat(_0x4C04," ")
end
local function _0x1D3D(_0xD119: Instance): boolean
local _0x17F5: any = _0xD119
while _0x17F5 and (_0x17F5:IsA("GuiObject") or _0x17F5:IsA("LayerCollector")) do
if (_0x17F5:IsA("GuiObject") and not _0x17F5.Visible) or (_0x17F5:IsA("LayerCollector") and not _0x17F5.Enabled) then
return false
end
_0x17F5 = _0x17F5.Parent
end
return true
end
local function _0xC7A7(_0x2D20: { string }, only_shown: boolean): { Instance }
local _0xC14E = {}
for _0x5CD3, container in { _0x0FB9:FindFirstChild("PlayerGui") or _0x9B43, _0x9B43 } do
for _0x5CD3, _0xC62D in container:GetDescendants() do
local _0x9331 = _0xC62D:IsA("GuiButton")
if not _0x9331 and not _0xC62D:IsA("ProximityPrompt") and not _0xC62D:IsA("ClickDetector") and not _0xC62D:IsA("TouchTransmitter") then
continue
elseif _0x9331 and only_shown and not _0x1D3D(_0xC62D) then
continue
end
local _0x8882 = _0x853B(_0xC62D)
if not _0x09CF(_0x8882, _0x2D20) or _0x09CF(_0x8882, _0x2DEF) or _0x5C97(_0xC62D) then
continue
end
local _0x92FA = _0xC62D:FindFirstAncestorWhichIsA("ScreenGui")
if (not _0x92FA or not table.find(_0x3A34, _0x92FA.Name)) and not table.find(_0xC14E, _0xC62D) then
table.insert(_0xC14E, _0xC62D)
end
end
end
return _0xC14E
end
local function _0x0EEA(_0xC62D: any)
if _0xC62D:IsA("GuiButton") then
_0x546E.press(_0xC62D, function()
return false
end, 0.15)
return
end
local _0x8F43, _0x8DC9 = _0xA834()
local _0x628C = _0xC62D:FindFirstAncestorWhichIsA("BasePart")
if _0x8F43 and _0x8DC9 and _0x628C and _0xC62D.Parent then
_0x8F43:PivotTo(CFrame.new(_0x628C.Position + Vector3.new(0, _0x628C.Size.Y / 2 + 3, 0)))
task.wait(0.3)
_0x91F0(_0xC62D.Parent, _0x8DC9)
end
endlocal function _0xA977(_0x22A8: () -> boolean)
local _0x9C13 = _0xF37C.mode =="practice"local _0x2D20 = if _0x9C13 then _0x38E8 else _0x79D7
local _0x4A51: { [Instance]: _0x3033 } = {}
local _0x3EFE = os.clock()
while _0x22A8() and os.clock() - _0x3EFE < _0xCFB0 do
local _0xF59D = _0xC7A7(_0x2D20, true)
if _0x9C13 and #_0xF59D == 0 then_0xF59D = _0xC7A7(_0x2D20, false)
endfor _0x5CD3, _0xC62D in if next(_0x4A51) then _0xC7A7(_0xE83D, true) else {} do
table.insert(_0xF59D, _0xC62D)
end
local _0x5FCC: Instance? = nil
for _0x5CD3, _0xC62D in _0xF59D do
if not _0x5FCC or (_0x4A51[_0xC62D] or 0) < (_0x4A51[_0x5FCC] or 0) then
_0x5FCC = _0xC62D
end
end
if _0x5FCC then
_0x4A51[_0x5FCC] = (_0x4A51[_0x5FCC] or 0) + 1
_0xF37C.on_status("In the lobby","Pressing ".. _0x5FCC.Name)
_0x2BED()
_0x0EEA(_0x5FCC)
else
_0xF37C.on_status("In the lobby", if _0x9C13 then"Looking for the practice button"else"Looking for a way into a round")
end
task.wait(_0xF23D)
end
if not _0x22A8() then
return
elseif _0x9C13 then
_0xF37C.on_status("Join practice yourself","I could not get in. The farm goes on once you are there")
_0x2BED()
task.wait(15)
else
_0xD20B(_0x22A8)
end
endtype Round = { _0xCA64: boolean, _0xFFA9: boolean, _0x50B9: boolean, practice: boolean, _0x90B4: _0x3033 }
local function _0xF1F2(): Round
local _0x341B = _0x9B43:FindFirstChild("Chart")
local _0x7BD7 = _0x341B and _0x341B:FindFirstChild("ChartGui")
local _0xF6E3 = _0x7BD7 and _0x7BD7:FindFirstChild("Store")
local _0xB67E = _0xF6E3 and _0xF6E3:FindFirstChild("Players")
local _0x571F = _0xF6E3 and _0xF6E3:FindFirstChild("Rounds")
local _0xB60A = _0x9B43:FindFirstChild("NPCs")
local _0x9E8D = _0xB67E and _0xB67E:FindFirstChild(_0x0FB9.Name) :: any
local _0xAE25, _0x90B4 = _0x9E8D and _0x9E8D:FindFirstChild("char"), _0x9E8D and _0x9E8D:FindFirstChild("xp")
local _0xDFE7 = _0xAE25 ~= nil and _0xAE25.Value ~=""local _0x6824 = _0xDFE7 and _0x9E8D.Value > 0
return {
_0xCA64 = not _0x6824 and (_0xDFE7 or _0xBA74(_0x0FB9.Name) ~= nil),
_0xFFA9 = _0x6824,
_0x50B9 = _0x571F ~= nil and #_0x571F:GetChildren() > 0,
practice = _0xB60A ~= nil and #_0xB60A:GetChildren() > 0,
_0x90B4 = if _0x90B4 then _0x90B4.Value else 0,
}
end
local _0x5483 =""local function _0x1153()if _0x546E.enabled then
return
end
local _0x59CC = _0x546E.get_best()
if not _0x59CC then
_0xF37C.on_status("Waiting for the character list","Picks the best one you own")
elseif _0x59CC ~= _0x5483 then
local _0xC243, _0x03CA, _0xECEB = _0x546E.pick(_0x59CC)
if _0xC243 then
_0x5483 = _0x59CC
end
_0xF37C.on_status(_0x03CA, _0xECEB)
end
endlocal function _0x9BA5(_0x22A8: () -> boolean): string
local _0xA079, _0x2A67 = _0x8C95[1], _0x8C95[2]
local _0x9134: { [string]: boolean } = {}
local _0x3EFE = os.clock()
local _0xAF57 = _0xF1F2().xp
while _0x22A8() and os.clock() - _0x3EFE < _0xF37C.give_up_after and not _0x9134[_0xA079.name] do
if _0xF1F2().out then
return"You are out of this round"end
_0x9134[_0x2A67.name] = _0x9134[_0x2A67.name] or _0xC58C(_0x2A67.name)
local _0x7C16 = if _0x9134[_0x2A67.name] then _0xA079 else _0x2A67
local _0x5CD3, _0x8DC9 = _0xA834()
local _0x6F23 = _0x8DC9 and _0x2F37(_0x7C16.name, _0x8DC9.Position)
if _0x8DC9 and not _0x6F23 and _0x7C16 == _0x2A67 and os.clock() - _0x3EFE > _0x109F then
_0x7C16 = _0xA079
_0x6F23 = _0x2F37(_0x7C16.name, _0x8DC9.Position)
end
if _0x6F23 and not _0xCCC2 then
_0xCCC2 = true
local _0xEB22, _0xB490, _0x03CA = pcall(_0xC21D, _0x7C16)
_0xCCC2 = false
if _0xEB22 and _0xB490 then
_0x9134[_0x7C16.name] = true
_0xF37C.totals[_0x7C16.name:lower()] += 1
_0xF37C.on_notice(_0x03CA,"XP Farm")
elseif not _0xEB22 then
_0xF37C.on_status("Could not take the ".. _0x7C16.label:lower(), tostring(_0xB490))
end
else
_0xF37C.on_status("Looking for the ".. _0x7C16.label:lower(),
math.ceil(_0xF37C.give_up_after - (os.clock() - _0x3EFE)) .." seconds left")
end
task.wait(1)
endtask.wait(3)
local _0xB005 = _0xF1F2().xp - _0xAF57
return (if _0x9134[_0xA079.name] then"Got the statue"elseif _0x9134[_0x2A67.name] then"Only the bag was here"else"Nothing here")
.. (if _0xB005 > 0 then", ".. _0xB005 .." XP"else"")
end
local function _0x0548(_0x22A8: () -> boolean)
local _0xE5DF = os.clock()
while _0x22A8() do
if table.find(_0xE6AF, game.PlaceId) then
_0xA977(_0x22A8)
continue
end
local _0x08CF = _0xF1F2()
local _0xEDA4 = os.clock() - _0xE5DF
local _0x9C13 = _0xF37C.mode =="practice"if _0x546E.is_open() then
_0xE5DF = os.clock()
_0x1153()
elseif _0x08CF.out then
_0xE5F1.set(false)
_0xF37C.on_status("Round is over","Going to the next one")
task.wait(4)
if _0x22A8() then
_0xAF9C(_0x22A8)
end
elseif _0x9C13 and (_0x08CF.alive or _0x08CF.practice) then
if not _0xE5F1.enabled then
_0xE5F1.set(true)
end
_0xF37C.on_status(if _0x08CF.practice then"Playing practice"else"Playing this round","Joins practice again when it is over")
elseif _0x08CF.alive then
_0xF37C.totals.servers += 1
local _0xDB24 = _0x9BA5(_0x22A8)
if _0x22A8() then
_0xF37C.on_status(_0xDB24,"Going to the next server")
task.wait(2)
end
while _0x22A8() do
_0xAF9C(_0x22A8)
end
elseif (_0x08CF.running and _0xEDA4 > _0x0D55) or _0xEDA4 > _0xA0AC then
_0xF37C.on_status(if _0x08CF.running then"This round already started"else"No round starts here","Going to the next one")
task.wait(2)
if _0x22A8() then
_0xAF9C(_0x22A8)
end
else
_0xF37C.on_status("Waiting for the round","Picks a character as soon as it can")
end
task.wait(1)
end
end
function _0xF37C.set(_0x6823: string?)
if _0xF37C.mode =="practice"then
_0xE5F1.set(false)
end
_0xF37C.mode = _0x6823
_0xF37C.run_id += 1
_0x5483 =""if not _0x6823 then
local _0xB979 = clear_teleport_queue or clearteleportqueue
if _0xB979 and _0x9350 > -math.huge then
pcall(_0xB979)
end
_0x9350 = -math.huge
_0xF37C.on_status("Off","Pick one of the farms")
return
end
if not _0xF95D() then
_0xF37C.on_notice("Run the script again after each server","Your executor cannot start it by itself")
end
local _0xC1F1 = _0xF37C.run_id
local function _0x22A8(): boolean
return _0xF37C.run_id == _0xC1F1
end
task.spawn(function()
local _0xEB22, _0x693B = pcall(_0x0548, _0x22A8)
if not _0xEB22 and _0x22A8() then
_0xF37C.on_status("The farm stopped", tostring(_0x693B))
end
end)
endfunction _0xF37C.get_resume(): string?
local _0x695A = _G.AliTRDFarm
_G.AliTRDFarm = nil
if type(_0x695A) ~="table"or os.time() - (tonumber(_0x695A.at) or 0) > _0x6FEF then
return nil
end
_0x92FD = _0x695A.seen or _0x92FD
_0xF37C.give_up_after = _0x695A.wait or _0xF37C.give_up_after
for _0x59CC in _0xF37C.totals do
_0xF37C.totals[_0x59CC] = _0x695A[_0x59CC] or 0
end
return if _0x695A.mode =="practice"or _0x695A.mode =="xp"then _0x695A.mode else nil
end
endlocal _0x5485 = (function(): any
local _0xBF49 = game:GetService("TweenService")
local _0xB294 = game:GetService("TextService")
local _0x45BA = Color3.fromRGB
local _0xBF33 = {
_0x1245 = _0x45BA(9, 9, 11), _0x87B9 = _0x45BA(6, 6, 8), _0x988A = _0x45BA(26, 26, 30), _0x21CB = _0x45BA(54, 54, 60),
_0x8882 = _0x45BA(238, 238, 241), dim = _0x45BA(152, 152, 161), _0xEEA9 = _0x45BA(238, 236, 228), warm = _0x45BA(186, 186, 196),
ink = _0x45BA(12, 12, 14), off = _0x45BA(64, 64, 71),
}
local _0x8817 = {
_0x1245 = _0x45BA(70, 17, 29), _0x87B9 = _0x45BA(18, 35, 31), _0x988A = _0x45BA(27, 50, 43), _0x21CB = _0x45BA(42, 71, 60),
_0x8882 = _0x45BA(246, 241, 230), dim = _0x45BA(168, 189, 178), _0xEEA9 = _0x45BA(241, 209, 132), warm = _0x45BA(255, 132, 118),
ink = _0x45BA(66, 14, 24), off = _0x45BA(68, 98, 84),
}
local _0x0034, _0xE7EF, _0x6412, _0xE0CC = 580, 336, 52, 124
local _0x8FE2 = _0x0034 - _0xE0CC - 8
local _0xA47F = _0x8FE2 - 26
local _0x6FDC, _0x0830 = 33, 54
local _0xA808 = 250
local _0xF58D, _0x2902 = 32, 5
local function _0x4151(...: string): any
for _0x5CD3, _0x59CC in { ... } do
local _0xEB22, _0xC86B = pcall(function()
return (Enum.Font :: any)[_0x59CC]
end)
if _0xEB22 and _0xC86B then
return _0xC86B
end
end
return Enum.Font.SourceSans
end
local _0xDB70 = _0x4151("FredokaOne","GothamBlack")
local _0x386F = _0x4151("BuilderSansBold","GothamBold")
local _0xDDDF = _0x4151("BuilderSansMedium","GothamMedium")
local _0x7E85: any = _0xBF33
local _0x2EBD: { any } = {}
local _0x0D93: { RBXScriptConnection } = {}
local _0x300D = 1
local _0x0BD2: any = {}
local function _0x3C4B(signal: any, _0xBA9C: (...any) -> ())
table.insert(_0x0D93, signal:Connect(_0xBA9C))
end
local function _0xBCB9(_0x9B25: any, _0x1505: _0x3033, _0xA661: any, style: any?, _0x448F: any?): any
local _0xB28C = TweenInfo.new(
if _0x818F.enabled then math.min(_0x1505, 0.12) else _0x1505,
style or Enum.EasingStyle.Quint, _0x448F or Enum.EasingDirection.Out
)
local _0x5828 = _0xBF49:Create(_0x9B25, _0xB28C, _0xA661)
_0x5828:Play()
return _0x5828
endlocal function _0x6380(_0x9B25: any, _0xC9BF: string, _0x5582: string, _0x1505: _0x3033?)
local _0xEC84 = nil
for _0x5CD3, _0xF2E5 in _0x2EBD do
if _0xF2E5.item == _0x9B25 and _0xF2E5.property == _0xC9BF then
_0xEC84 = _0xF2E5
break
end
end
if not _0xEC84 then
_0xEC84 = { _0x9B25 = _0x9B25, _0xC9BF = _0xC9BF, _0x5582 = _0x5582 }
table.insert(_0x2EBD, _0xEC84)
end
_0xEC84.color = _0x5582
if _0x1505 then
_0xBCB9(_0x9B25, _0x1505, { [_0xC9BF] = _0x7E85[_0x5582] })
else
_0x9B25[_0xC9BF] = _0x7E85[_0x5582]
end
end
local function _0x6259(class: string, _0xECDA: any, properties: any, _0x5582: string?): any
local _0x9B25: any = Instance.new(class)
if class ~="UICorner"and class ~="UIScale"and class ~="UIStroke"then
_0x9B25.BorderSizePixel = 0
_0x9B25.BackgroundTransparency = if _0x5582 then 0 else 1
end
if class =="TextButton"then
_0x9B25.AutoButtonColor = false
_0x9B25.Text =""end
for _0xC9BF, _0x0260 in properties do
_0x9B25[_0xC9BF] = _0x0260
end
if _0x5582 then
local _0xEC84 = { _0x9B25 = _0x9B25, _0xC9BF ="BackgroundColor3", _0x5582 = _0x5582 }
table.insert(_0x2EBD, _0xEC84)
_0x9B25.BackgroundColor3 = _0x7E85[_0x5582]
end
_0x9B25.Parent = _0xECDA
return _0x9B25
end
local function _0x08CF(_0xECDA: any, radius: _0x3033): any
return _0x6259("UICorner", _0xECDA, { CornerRadius = UDim.new(0, radius) })
end
local function _0x5A16(_0xECDA: any, _0x8882: string, _0x6A33: _0x3033, _0xC86B: any, _0x5582: string, properties: any): any
local _0xCC99 = _0x6259("TextLabel", _0xECDA, {
Text = _0x8882, TextSize = _0x6A33, Font = _0xC86B,
TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center,
})
for _0xC9BF, _0x0260 in properties do
_0xCC99[_0xC9BF] = _0x0260
end
table.insert(_0x2EBD, { _0x9B25 = _0xCC99, _0xC9BF ="TextColor3", _0x5582 = _0x5582 })
_0xCC99.TextColor3 = _0x7E85[_0x5582]
return _0xCC99
end
local function _0x7077(_0x8882: string, _0x6A33: _0x3033, _0xC86B: any, _0x4019: _0x3033): _0x3033
local _0xEB22, _0x30BE = pcall(function()
return _0xB294:GetTextSize(_0x8882, _0x6A33, _0xC86B, Vector2.new(_0x4019 - 8, 10000))
end)
if _0xEB22 and _0x30BE then
return math.ceil(_0x30BE.Y) + 2
end
local _0x4231 = 0
for _0x21CB in (_0x8882 .."\n"):gmatch("(.-)\n") do
_0x4231 += math.max(1, math.ceil(#_0x21CB * _0x6A33 * 0.5 / _0x4019))
end
return _0x4231 * math.ceil(_0x6A33 * 1.2) + 2
endlocal function _0xFCAA(_0x59CC: string, callback: any, ...: any)
if not callback then
return
end
local _0xEB22, _0x693B = pcall(callback, ...)
if not _0xEB22 then
warn("[AliZei] ".. _0x59CC ..": ".. tostring(_0x693B))
end
end
local function _0xD6BB(_0xC62D: any): boolean
return _0xC62D.UserInputType == Enum.UserInputType.Touch or _0xC62D.UserInputType == Enum.UserInputType.MouseButton1
end
local function _0x0BDC(_0xC62D: any): boolean
return _0xC62D.UserInputType == Enum.UserInputType.Touch or _0xC62D.UserInputType == Enum.UserInputType.MouseMovement
endlocal _0x7BD7: any = Instance.new("ScreenGui")
_0x7BD7.Name ="AliZei"_0x7BD7.ResetOnSpawn = false
_0x7BD7.IgnoreGuiInset = true
_0x7BD7.DisplayOrder = 120
_0x7BD7.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local _0x362C = pcall(function()
_0x7BD7.Parent = (gethui :: any)()
end)
if not _0x362C or not _0x7BD7.Parent then
_0x362C = pcall(function()
_0x7BD7.Parent = game:GetService("CoreGui")
end)
end
if not _0x362C or not _0x7BD7.Parent then
_0x7BD7.Parent = _0x0FB9:WaitForChild("PlayerGui")
end
local _0x4A19, _0xC6C7 = false, false
local _0x6472 = Vector2.new(0, 0)
local _0xD544 = Vector2.new(0, 0)local _0x835A = _0x6259("TextButton", _0x7BD7, {
Name ="Bubble", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(_0x0830, _0x0830), Visible = false, ZIndex = 5,
},"rail")
_0x08CF(_0x835A, _0x0830 / 2)
local _0x0D3A = _0x6259("UIStroke", _0x835A, { Thickness = 2.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
_0x6380(_0x0D3A,"Color","off")
local _0xD259 = _0x6259("UIScale", _0x835A, { Scale = 1 })
local _0x9EC1 = _0x6259("Frame", _0x7BD7, {
Name ="Main", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(_0x0830, _0x0830),
ClipsDescendants = true, Visible = false, Active = true, ZIndex = 4,
},"rail")
local _0xF566 = _0x08CF(_0x9EC1, _0x0830 / 2)
local _0xB7E1 = _0x6259("UIScale", _0x9EC1, { Scale = 1 })
local _0xE6BF = _0x6259("UIStroke", _0x9EC1, { Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
_0x6380(_0xE6BF,"Color","line")
local function _0xE348(_0xECDA: any, _0x6A33: _0x3033): any
local _0x86BF = _0x6259("ImageLabel", _0xECDA, {
Name ="Photo", Size = UDim2.fromOffset(_0x6A33, _0x6A33), ScaleType = Enum.ScaleType.Crop, ZIndex = 6,
},"main")
local _0x42A6 = _0x08CF(_0x86BF, _0x6A33 / 2)
local _0x14D8 = _0x5A16(_0x86BF,"Z", 24, _0xDB70,"ink", {
Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 7,
})
return { image = _0x86BF, _0x42A6 = _0x42A6, _0x14D8 = _0x14D8 }
end
local _0x2F3F = _0xE348(_0x835A, _0x0830 - 8)
_0x2F3F.image.Position = UDim2.fromOffset(4, 4)
local _0x86BF = _0xE348(_0x9EC1, _0x0830 - 8)
local _0x6B38 = _0x6259("Frame", _0x9EC1, { Name ="Body", Size = UDim2.fromOffset(_0x0034, _0xE7EF), Visible = false })
_0x0BD2.body = _0x6B38
local _0x978A = _0x6259("ImageLabel", _0x6B38, { Name ="Sky", Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Crop, ZIndex = 0 })
_0x08CF(_0x978A, 16)
_0x5A16(_0x6B38,"AliZei", 23, _0xDB70,"text", { Position = UDim2.fromOffset(56, 6), Size = UDim2.fromOffset(120, 24) })
_0x5A16(_0x6B38,"ali00kid x zei", 12, _0xDDDF,"dim", { Position = UDim2.fromOffset(57, 28), Size = UDim2.fromOffset(120, 14) })
local _0x3D22 = _0x5A16(_0x6B38,"", 14, _0xDDDF,"dim", {
Position = UDim2.fromOffset(_0xE0CC + 60, 0), Size = UDim2.fromOffset(_0x0034 - _0xE0CC - 60 - 58, _0x6412 - 4),
TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd,
})local _0x7AA8 = _0x6259("TextButton", _0x6B38, { Name ="Handle", Size = UDim2.fromOffset(_0x0034 - 50, _0x6412) })
local _0xF886 = _0x6259("TextButton", _0x6B38, { Name ="Hide", Position = UDim2.fromOffset(_0x0034 - 50, 0), Size = UDim2.fromOffset(50, _0x6412) })
local _0xE34F = _0x6259("Frame", _0xF886, {
AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 2, 0.5, -2), Size = UDim2.fromOffset(16, 3),
},"dim")
_0x08CF(_0xE34F, 2)
local _0x1245 = _0x6259("Frame", _0x6B38, { Name ="Rail", Position = UDim2.fromOffset(0, _0x6412), Size = UDim2.fromOffset(_0xE0CC, _0xE7EF - _0x6412) })
local _0x1EFD = _0x6259("Frame", _0x1245, {
Name ="Marker", Position = UDim2.fromOffset(8, 0), Size = UDim2.fromOffset(_0xE0CC - 16, _0x6FDC - 3),
},"main")
_0x08CF(_0x1EFD, 9)
local _0x12DD = _0x6259("Frame", _0x6B38, {
Name ="Page", Position = UDim2.fromOffset(_0xE0CC, _0x6412), Size = UDim2.fromOffset(_0x8FE2, _0xE7EF - _0x6412 - 8),
ClipsDescendants = true,
},"page")
_0x08CF(_0x12DD, 12)_0x12DD.BackgroundTransparency = 0.45local _0x449D = _0x6259("Frame", _0x12DD, { Name ="Veil", Size = UDim2.fromScale(1, 1), Visible = false, ZIndex = 40 },"page")
_0x08CF(_0x449D, 12)
local _0x5CA1 = _0x6259("Frame", _0x9EC1, { Name ="Cover", Size = UDim2.fromScale(1, 1), Visible = false, ZIndex = 5 },"rail")
local _0xEFA6 = _0x08CF(_0x5CA1, 16)
local function _0x1CCE(): Vector2
local _0x6A33 = _0x7BD7.AbsoluteSize
if _0x6A33 and _0x6A33.X > 1 then
return _0x6A33
end
local _0x70AE = _0x9B43.CurrentCamera
return if _0x70AE then _0x70AE.ViewportSize else Vector2.new(844, 390)
end
local function _0x10A8(_0x4CB4: Vector2, _0x6A33: Vector2): Vector2
local _0x92FA = _0x1CCE()
local _0x5F67, _0xDEE4 = math.min(_0x6A33.X * _0x300D / 2, _0x92FA.X / 2), math.min(_0x6A33.Y * _0x300D / 2, _0x92FA.Y / 2)
return Vector2.new(math.clamp(_0x4CB4.X, _0x5F67, _0x92FA.X - _0x5F67), math.clamp(_0x4CB4.Y, _0xDEE4, _0x92FA.Y - _0xDEE4))
end
local function _0xBD41(_0x4CB4: Vector2): UDim2
return UDim2.fromOffset(_0x4CB4.X, _0x4CB4.Y)
end
local _0x9A22, _0xE350 = Vector2.new(_0x0034, _0xE7EF), Vector2.new(_0x0830, _0x0830)
local function _0xC880()
local _0x92FA = _0x1CCE()
_0x300D = math.clamp(math.min(_0x92FA.X * 0.94 / _0x0034, _0x92FA.Y * 0.88 / _0xE7EF), 0.55, 1.3)
_0xB7E1.Scale = _0x300D
_0xD259.Scale = math.max(_0x300D, 0.8)
_0x6472 = _0x10A8(_0x6472, _0x9A22)
_0xD544 = _0x10A8(_0xD544, _0xE350)
_0x835A.Position = _0xBD41(_0xD544)
if _0x4A19 then
_0x9EC1.Position = _0xBD41(_0x6472)
end
endlocal _0x9D7F: { any } = {}
local _0x9E9D: any = nillocal function _0x464F(_0xD4B3: any)
_0x449D.Visible = true
_0x449D.BackgroundTransparency = 0.3
_0xBCB9(_0x449D, 0.32, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad).Completed:Once(function()
_0x449D.Visible = _0x449D.BackgroundTransparency < 0.99
end)
if _0x818F.enabled then
return
end
local _0x245D = _0xD4B3.page.CanvasPosition.Y
local _0x92FD = 0
for _0x5CD3, _0xBA0D in _0xD4B3.rows do
local _0xDD81 = _0xBA0D.top or 0
if _0xDD81 + _0xBA0D.height > _0x245D and _0xDD81 < _0x245D + _0xE7EF and _0x92FD < 12 then
_0xBA0D.slide.Position = UDim2.fromOffset(26 + _0x92FD * 7, 0)
_0xBCB9(_0xBA0D.slide, 0.34 + _0x92FD * 0.035, { Position = UDim2.fromOffset(0, 0) })
_0x92FD += 1
end
end
end
local function _0x68C1(_0xD4B3: any)
if _0x9E9D == _0xD4B3 then
return
end
local _0x1972 = _0x9E9D
_0x9E9D = _0xD4B3
for _0x5CD3, _0xF2E5 in _0x9D7F do
_0xF2E5.page.Visible = _0xF2E5 == _0xD4B3
_0x6380(_0xF2E5.label,"TextColor3", if _0xF2E5 == _0xD4B3 then"ink"else"dim", 0.2)
_0xBCB9(_0xF2E5.label, 0.3, { Position = UDim2.fromOffset(if _0xF2E5 == _0xD4B3 then 14 else 10, 0) })
endlocal _0xA661 = UDim2.fromOffset(8, _0xD4B3.at)
if _0x1972 and _0x4A19 and not _0x818F.enabled then
local _0x245D, _0xD860 = math.min(_0x1972.at, _0xD4B3.at), math.max(_0x1972.at, _0xD4B3.at) + _0x6FDC - 3
_0xBCB9(_0x1EFD, 0.13, { Position = UDim2.fromOffset(8, _0x245D), Size = UDim2.fromOffset(_0xE0CC - 16, _0xD860 - _0x245D) }, Enum.EasingStyle.Quad)
.Completed:Once(function()
if _0x9E9D == _0xD4B3 then
_0xBCB9(_0x1EFD, 0.32, { Position = _0xA661, Size = UDim2.fromOffset(_0xE0CC - 16, _0x6FDC - 3) })
end
end)
else
_0x1EFD.Position = _0xA661
_0x1EFD.Size = UDim2.fromOffset(_0xE0CC - 16, _0x6FDC - 3)
end
if _0x4A19 then
_0x464F(_0xD4B3)
end
endlocal function _0xE788(_0xD4B3: any, _0x1505: _0x3033?)
local _0xDD81 = 10
for _0x5CD3, _0x988A in _0xD4B3.groups do
if _0x988A.heading then
_0x988A.heading.Position = UDim2.fromOffset(14, _0xDD81)
_0xDD81 += 24
end
local _0xEF91 = 0
for _0x5CD3, _0xBA0D in _0x988A.rows do
local _0x87F1, _0x6A33 = UDim2.fromOffset(0, _0xEF91), UDim2.fromOffset(_0xA47F, _0xBA0D.height)
_0xBA0D.top = _0xDD81 + _0xEF91
if _0x1505 and _0xBA0D.placed then
_0xBCB9(_0xBA0D.holder, _0x1505, { Position = _0x87F1, Size = _0x6A33 })
else
_0xBA0D.holder.Position, _0xBA0D.holder.Size = _0x87F1, _0x6A33
end
_0xBA0D.placed = true
_0xEF91 += _0xBA0D.height
end
local _0x87F1, _0x6A33 = UDim2.fromOffset(12, _0xDD81), UDim2.fromOffset(_0xA47F, _0xEF91)
if _0x1505 then
_0xBCB9(_0x988A.frame, _0x1505, { Position = _0x87F1, Size = _0x6A33 })
if _0x988A.heading then
_0x988A.heading.Position = UDim2.fromOffset(14, _0xDD81 - 24)
end
else
_0x988A.frame.Position, _0x988A.frame.Size = _0x87F1, _0x6A33
end
_0xDD81 += _0xEF91 + 12
end
_0xD4B3.page.CanvasSize = UDim2.fromOffset(0, _0xDD81)
endlocal function _0x7899()
if _0x4A19 or _0xC6C7 then
return
end
_0x4A19, _0xC6C7 = true, true
_0x835A.Visible = false
_0x9EC1.Visible = true
_0x9EC1.Position = _0x835A.Position
_0x9EC1.Size = UDim2.fromOffset(_0x0830, _0x0830)
_0xF566.CornerRadius = UDim.new(0, _0x0830 / 2)
_0x86BF.image.Position, _0x86BF.image.Size = UDim2.fromOffset(4, 4), UDim2.fromOffset(_0x0830 - 8, _0x0830 - 8)
_0x86BF.corner.CornerRadius = UDim.new(0, (_0x0830 - 8) / 2)
_0x6472 = _0x10A8(_0x6472, _0x9A22)
_0xBCB9(_0x9EC1, 0.46, { Position = _0xBD41(_0x6472), Size = UDim2.fromOffset(_0x0034, _0xE7EF) }, Enum.EasingStyle.Quint)
_0xBCB9(_0xF566, 0.46, { CornerRadius = UDim.new(0, 16) })
_0xBCB9(_0x86BF.image, 0.46, { Position = UDim2.fromOffset(12, 7), Size = UDim2.fromOffset(36, 36) })
_0xBCB9(_0x86BF.corner, 0.46, { CornerRadius = UDim.new(0, 11) })
task.delay(if _0x818F.enabled then 0.1 else 0.18, function()
_0x5CA1.Visible, _0x5CA1.BackgroundTransparency = true, 0
_0xEFA6.CornerRadius = UDim.new(0, 16)
_0x6B38.Visible = true
_0xBCB9(_0x5CA1, 0.26, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad).Completed:Once(function()
_0x5CA1.Visible = false
end)
if _0x9E9D then
_0x464F(_0x9E9D)
end
_0xC6C7 = false
end)
end
local function _0x6BA7()
if not _0x4A19 or _0xC6C7 then
return
end
_0x4A19, _0xC6C7 = false, true
_0x5CA1.Visible, _0x5CA1.BackgroundTransparency = true, 1
_0xBCB9(_0x5CA1, 0.1, { BackgroundTransparency = 0 }, Enum.EasingStyle.Quad)
task.delay(0.1, function()
_0x6B38.Visible = false
_0x5CA1.Visible = false
local _0xA661 = UDim2.fromOffset(_0x0830, _0x0830)
_0xBCB9(_0xF566, 0.34, { CornerRadius = UDim.new(0, _0x0830 / 2) })
_0xBCB9(_0x86BF.image, 0.34, { Position = UDim2.fromOffset(4, 4), Size = UDim2.fromOffset(_0x0830 - 8, _0x0830 - 8) })
_0xBCB9(_0x86BF.corner, 0.34, { CornerRadius = UDim.new(0, (_0x0830 - 8) / 2) })
_0xBCB9(_0x9EC1, 0.34, { Position = _0xBD41(_0xD544), Size = _0xA661 })
task.delay(if _0x818F.enabled then 0.12 else 0.3, function()
_0x9EC1.Visible = false
_0x835A.Visible = true
local _0x6A33 = math.max(_0x300D, 0.8)
_0xD259.Scale = _0x6A33 * 0.86
_0xBCB9(_0xD259, 0.4, { Scale = _0x6A33 }, Enum.EasingStyle.Back)
_0xC6C7 = false
end)
end)
endlocal function _0xA5BC(_0xD119: any, get: () -> Vector2, move: (Vector2) -> (), on_tap: (() -> ())?)
local _0x5BB7: any, _0x05AD, _0x6605 = nil, nil :: any, nil :: any
local _0xE24E = false
_0x3C4B(_0xD119.InputBegan, function(_0xC62D: any)
if _0xD6BB(_0xC62D) and not _0x5BB7 then
_0x5BB7, _0x05AD, _0x6605, _0xE24E = _0xC62D, Vector2.new(_0xC62D.Position.X, _0xC62D.Position.Y), get(), false
end
end)
_0x3C4B(_0x160B.InputChanged, function(_0xC62D: any)
if _0x5BB7 and _0x0BDC(_0xC62D) and (_0x5BB7.UserInputType ~= Enum.UserInputType.Touch or _0xC62D == _0x5BB7) then
local _0xDBE7 = Vector2.new(_0xC62D.Position.X, _0xC62D.Position.Y) - _0x05AD
if _0xE24E or _0xDBE7.Magnitude > 7 then
_0xE24E = true
move(_0x6605 + _0xDBE7)
end
end
end)
_0x3C4B(_0x160B.InputEnded, function(_0xC62D: any)
if _0x5BB7 and (_0xC62D == _0x5BB7 or (_0xD6BB(_0xC62D) and _0x5BB7.UserInputType ~= Enum.UserInputType.Touch)) then
_0x5BB7 = nil
if not _0xE24E and on_tap then
on_tap()
end
end
end)
end
_0xA5BC(_0x7AA8, function()
return _0x6472
end, function(_0x4CB4: Vector2)
if _0xC6C7 then
return
end
_0x6472 = _0x10A8(_0x4CB4, _0x9A22)
_0xBCB9(_0x9EC1, 0.12, { Position = _0xBD41(_0x6472) }, Enum.EasingStyle.Quad)
end)
_0xA5BC(_0x835A, function()
return _0xD544
end, function(_0x4CB4: Vector2)
_0xD544 = _0x10A8(_0x4CB4, _0xE350)
_0xBCB9(_0x835A, 0.12, { Position = _0xBD41(_0xD544) }, Enum.EasingStyle.Quad)
end, _0x7899)
_0x3C4B(_0xF886.Activated, _0x6BA7)
_0x3C4B(_0xF886.MouseEnter, function()
_0xBCB9(_0xE34F, 0.2, { Size = UDim2.fromOffset(22, 3) })
end)
_0x3C4B(_0xF886.MouseLeave, function()
_0xBCB9(_0xE34F, 0.2, { Size = UDim2.fromOffset(16, 3) })
end)
_0x3C4B(_0x7BD7:GetPropertyChangedSignal("AbsoluteSize"), _0xC880)local function _0x96B7(_0xBA0D: any, _0xC62D: any?)
if _0x818F.enabled then
return
end
local _0x2A0C, _0xDD81 = _0xA47F / 2, _0xBA0D.height / 2
pcall(function()
if _0xC62D and _0xC62D.Position then
_0x2A0C = (_0xC62D.Position.X - _0xBA0D.holder.AbsolutePosition.X) / _0x300D
_0xDD81 = (_0xC62D.Position.Y - _0xBA0D.holder.AbsolutePosition.Y) / _0x300D
end
end)
local _0xEBD6 = _0x6259("Frame", _0xBA0D.holder, {
AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(_0x2A0C, _0xDD81), Size = UDim2.fromOffset(10, 10),
BackgroundTransparency = 0.72, BackgroundColor3 = _0x7E85.main, ZIndex = 1,
})
_0x6259("UICorner", _0xEBD6, { CornerRadius = UDim.new(1, 0) })
local _0x6A33 = _0xA47F * 1.5
_0xBCB9(_0xEBD6, 0.55, { Size = UDim2.fromOffset(_0x6A33, _0x6A33), BackgroundTransparency = 1 }, Enum.EasingStyle.Quad).Completed:Once(function()
_0xEBD6:Destroy()
end)
end
local function _0x5AEF(_0xD4B3: any, _0x03CA: string?): any
local _0x988A: any = { rows = {} }
if _0x03CA then
_0x988A.heading = _0x5A16(_0xD4B3.page, _0x03CA, 14, _0x386F,"warm", { Size = UDim2.fromOffset(_0xA47F, 20) })
end
_0x988A.frame = _0x6259("Frame", _0xD4B3.page, { Size = UDim2.fromOffset(_0xA47F, 0), ClipsDescendants = true },"group")
_0x988A.frame.BackgroundTransparency = 0.4
_0x08CF(_0x988A.frame, 10)
table.insert(_0xD4B3.groups, _0x988A)
return _0x988A
end
local function _0xB0EE(_0xD4B3: any, _0xEF91: _0x3033): any
local _0x988A = _0xD4B3.groups[#_0xD4B3.groups] or _0x5AEF(_0xD4B3)
local _0x9FA9 = _0x6259("Frame", _0x988A.frame, { ClipsDescendants = true })
local _0xBA0D: any = { _0x9FA9 = _0x9FA9, _0xEF91 = _0xEF91, _0x988A = _0x988A }
if #_0x988A.rows > 0 then
_0x6259("Frame", _0x9FA9, { Position = UDim2.fromOffset(14, 0), Size = UDim2.fromOffset(_0xA47F - 28, 1), ZIndex = 2 },"line")
end
_0xBA0D.slide = _0x6259("Frame", _0x9FA9, { Name ="Slide", Size = UDim2.fromScale(1, 1), ZIndex = 3 })
table.insert(_0x988A.rows, _0xBA0D)
table.insert(_0xD4B3.rows, _0xBA0D)
if _0xD4B3.is_ready then
_0xE788(_0xD4B3)
end
return _0xBA0D
end
local function _0x8160(_0xBA0D: any, _0x8882: string, _0x4019: _0x3033, _0xEF91: _0x3033): any
return _0x5A16(_0xBA0D.slide, _0x8882, 16, _0xDDDF,"text", {
Position = UDim2.fromOffset(14, 0), Size = UDim2.fromOffset(_0x4019, _0xEF91), TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3,
})
end
local function _0xDBBE(_0xBA0D: any, _0xEF91: _0x3033, on_tap: (any) -> ()): any
local _0xD119 = _0x6259("TextButton", _0xBA0D.slide, { Size = UDim2.new(1, 0, 0, _0xEF91), ZIndex = 8 })
_0x3C4B(_0xD119.Activated, on_tap)
return _0xD119
endlocal function _0xADBD(_0xECDA: any, _0x2A0C: _0x3033, _0xDD81: _0x3033): any
local _0x95C9 = _0x6259("Frame", _0xECDA, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(_0x2A0C, _0xDD81), Size = UDim2.fromOffset(14, 14), ZIndex = 4 })
for _0x5CD3, _0x18B4 in { -1, 1 } do
local _0x21CB = _0x6259("Frame", _0x95C9, {
AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, _0x18B4 * 2.6), Size = UDim2.fromOffset(9, 2.4),
Rotation = _0x18B4 * -45, ZIndex = 4,
},"main")
_0x08CF(_0x21CB, 2)
end
return _0x95C9
end
local _0xFC96: any = {}
_0xFC96.__index = _0xFC96
function _0xFC96:CreateSection(_0x03CA: string)
_0x5AEF(self, _0x03CA)
end
function _0xFC96:CreateButton(settings: any): any
local _0xBA0D = _0xB0EE(self, 42)
_0x8160(_0xBA0D, settings.Name, _0xA47F - 54, 42)
local _0x95C9 = _0xADBD(_0xBA0D.slide, _0xA47F - 22, 21)
_0xDBBE(_0xBA0D, 42, function(_0xC62D: any)
_0x96B7(_0xBA0D, _0xC62D)
_0xBCB9(_0x95C9, 0.1, { Position = UDim2.fromOffset(_0xA47F - 14, 21) }, Enum.EasingStyle.Quad).Completed:Once(function()
_0xBCB9(_0x95C9, 0.4, { Position = UDim2.fromOffset(_0xA47F - 22, 21) }, Enum.EasingStyle.Back)
end)
_0xFCAA(settings.Name, settings.Callback)
end)
return settings
end
function _0xFC96:CreateToggle(settings: any): any
local _0xBA0D = _0xB0EE(self, 42)
_0x8160(_0xBA0D, settings.Name, _0xA47F - 84, 42)
local _0x07BD = _0x6259("Frame", _0xBA0D.slide, { Position = UDim2.fromOffset(_0xA47F - 58, 9), Size = UDim2.fromOffset(44, 24), ZIndex = 3 },"off")
_0x08CF(_0x07BD, 12)
local _0x3A72 = _0x6259("Frame", _0x07BD, {
AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(12, 12), Size = UDim2.fromOffset(18, 18), ZIndex = 4,
},"text")
_0x08CF(_0x3A72, 9)
local _0x6B4B = false
local _0x7A32 = 0
local function _0xAF82(_0x0260: boolean, is_animated: boolean)
if _0x0260 == _0x6B4B then
return
end
_0x6B4B = _0x0260
_0x7A32 += 1
local _0x2F47 = _0x7A32
local _0xA661 = UDim2.fromOffset(if _0x0260 then 32 else 12, 12)
_0x6380(_0x07BD,"BackgroundColor3", if _0x0260 then"main"else"off", if is_animated then 0.25 else nil)
_0x6380(_0x3A72,"BackgroundColor3", if _0x0260 then"ink"else"text", if is_animated then 0.25 else nil)
if not is_animated then
_0x3A72.Position, _0x3A72.Size = _0xA661, UDim2.fromOffset(18, 18)
return
end_0xBCB9(_0x3A72, 0.1, { Position = UDim2.fromOffset(22, 12), Size = UDim2.fromOffset(30, 14) }, Enum.EasingStyle.Quad).Completed:Once(function()
if _0x2F47 == _0x7A32 then
_0xBCB9(_0x3A72, 0.32, { Position = _0xA661, Size = UDim2.fromOffset(18, 18) }, Enum.EasingStyle.Back)
end
end)
end
_0xAF82(settings.CurrentValue == true, false)
function settings:Set(_0x0260: boolean)
settings.CurrentValue = _0x0260 == true
_0xAF82(settings.CurrentValue, _0x4A19 and _0x9E9D == self.tab)
_0xFCAA(settings.Name, settings.Callback, settings.CurrentValue)
end
settings.tab = self
_0xDBBE(_0xBA0D, 42, function()
settings:Set(not settings.CurrentValue)
end)
return settings
end
function _0xFC96:CreateSlider(settings: any): any
local _0xBA0D = _0xB0EE(self, 56)
_0x8160(_0xBA0D, settings.Name, _0xA47F - 130, 34)
local _0xC558 = _0x5A16(_0xBA0D.slide,"", 15, _0x386F,"main", {
Position = UDim2.fromOffset(_0xA47F - 114, 0), Size = UDim2.fromOffset(100, 34), TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 3,
})
local _0xA781 = _0xA47F - 28
local _0xD7BC = _0x6259("Frame", _0xBA0D.slide, { Position = UDim2.fromOffset(14, 38), Size = UDim2.fromOffset(_0xA781, 6), ZIndex = 3 },"off")
_0x08CF(_0xD7BC, 3)
local _0xDF14 = _0x6259("Frame", _0xD7BC, { Size = UDim2.fromOffset(0, 6), ZIndex = 4 },"main")
_0x08CF(_0xDF14, 3)
local _0x3A72 = _0x6259("Frame", _0xD7BC, { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(14, 14), ZIndex = 5 },"text")
_0x6259("UICorner", _0x3A72, { CornerRadius = UDim.new(1, 0) })
local _0xE8A6, _0x3070, _0x17AF = settings.Range[1], settings.Range[2], settings.Increment or 1
local function _0xAF82(_0x0260: _0x3033, _0x1505: _0x3033?)
local _0x2A0C = math.clamp((_0x0260 - _0xE8A6) / math.max(_0x3070 - _0xE8A6, 1e-6), 0, 1) * _0xA781
_0xC558.Text = string.format("%g", math.round(_0x0260 * 1000) / 1000) .. (if settings.Suffix then" ".. settings.Suffix else"")
if _0x1505 then
_0xBCB9(_0xDF14, _0x1505, { Size = UDim2.fromOffset(_0x2A0C, 6) }, Enum.EasingStyle.Quad)
_0xBCB9(_0x3A72, _0x1505, { Position = UDim2.fromOffset(_0x2A0C, 3) }, Enum.EasingStyle.Quad)
else
_0xDF14.Size, _0x3A72.Position = UDim2.fromOffset(_0x2A0C, 6), UDim2.fromOffset(_0x2A0C, 3)
end
end
_0xAF82(settings.CurrentValue)
function settings:Set(_0x0260: _0x3033)
settings.CurrentValue = _0x0260
_0xAF82(_0x0260, 0.25)
_0xFCAA(settings.Name, settings.Callback, _0x0260)
end
local _0x0B80 = _0x6259("TextButton", _0xBA0D.slide, { Position = UDim2.fromOffset(0, 26), Size = UDim2.fromOffset(_0xA47F, 30), ZIndex = 8 })
local _0x5BB7: any = nil
local _0x87B9 = self.page
local function _0x116F(_0xC62D: any)
local _0xC9ED = math.clamp((_0xC62D.Position.X - _0xD7BC.AbsolutePosition.X) / math.max(_0xD7BC.AbsoluteSize.X, 1), 0, 1)
local _0x0260 = math.clamp(_0xE8A6 + math.round(_0xC9ED * (_0x3070 - _0xE8A6) / _0x17AF) * _0x17AF, _0xE8A6, _0x3070)
if _0x0260 ~= settings.CurrentValue then
settings.CurrentValue = _0x0260
_0xAF82(_0x0260, 0.08)
_0xFCAA(settings.Name, settings.Callback, _0x0260)
end
end
_0x3C4B(_0x0B80.InputBegan, function(_0xC62D: any)
if _0xD6BB(_0xC62D) and not _0x5BB7 then
_0x5BB7 = _0xC62D
_0x87B9.ScrollingEnabled = false
_0xBCB9(_0x3A72, 0.2, { Size = UDim2.fromOffset(20, 20) }, Enum.EasingStyle.Back)
_0x116F(_0xC62D)
end
end)
_0x3C4B(_0x160B.InputChanged, function(_0xC62D: any)
if _0x5BB7 and _0x0BDC(_0xC62D) and (_0x5BB7.UserInputType ~= Enum.UserInputType.Touch or _0xC62D == _0x5BB7) then
_0x116F(_0xC62D)
end
end)
_0x3C4B(_0x160B.InputEnded, function(_0xC62D: any)
if _0x5BB7 and (_0xC62D == _0x5BB7 or (_0xD6BB(_0xC62D) and _0x5BB7.UserInputType ~= Enum.UserInputType.Touch)) then
_0x5BB7 = nil
_0x87B9.ScrollingEnabled = true
_0xBCB9(_0x3A72, 0.25, { Size = UDim2.fromOffset(14, 14) }, Enum.EasingStyle.Back)
end
end)
return settings
end
function _0xFC96:CreateDropdown(settings: any): any
local _0xD4B3 = self
local _0xBA0D = _0xB0EE(_0xD4B3, 42)
_0x8160(_0xBA0D, settings.Name, 170, 42)
local _0x5E19 = _0x5A16(_0xBA0D.slide,"", 15, _0xDDDF,"dim", {
Position = UDim2.fromOffset(188, 0), Size = UDim2.fromOffset(_0xA47F - 188 - 40, 42),
TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3,
})
local _0x95C9 = _0xADBD(_0xBA0D.slide, _0xA47F - 22, 21)
local _0x9923: any = nil
local _0x2A0D: { any } = {}
local _0x1C8E, _0x27BD = false, true
local function _0x9BCD(): any
local _0xD7EB = settings.CurrentOption
return if type(_0xD7EB) =="table"then _0xD7EB[1] else _0xD7EB
end
local function _0xAF82()
_0x5E19.Text = tostring(_0x9BCD() or"Nothing")
for _0x5CD3, _0xD119 in _0x2A0D do
local _0x4EA0 = _0xD119.option == _0x9BCD()
_0xD119.label.TextColor3 = if _0x4EA0 then _0x7E85.main else _0x7E85.text
_0xD119.label.Font = if _0x4EA0 then _0x386F else _0xDDDF
end
end
local _0x579C: (boolean) -> ()local function _0xC30E()
if not _0x9923 then
_0x9923 = _0x6259("ScrollingFrame", _0xBA0D.slide, {
Position = UDim2.fromOffset(8, 42), ScrollBarThickness = 3, ScrollBarImageColor3 = _0x7E85.dim, ZIndex = 6,
ScrollingDirection = Enum.ScrollingDirection.Y,
},"page")
_0x08CF(_0x9923, 8)
end
if not _0x27BD then
return
end
_0x27BD = false
for _0x5CD3, _0xD119 in _0x2A0D do
_0xD119.item:Destroy()
end
table.clear(_0x2A0D)
for _0x05B2, _0xD7EB in settings.Options do
local _0x9B25 = _0x6259("TextButton", _0x9923, {
Position = UDim2.fromOffset(0, (_0x05B2 - 1) * _0xF58D), Size = UDim2.fromOffset(_0xA47F - 16, _0xF58D), ZIndex = 9,
})
local _0xCC99 = _0x6259("TextLabel", _0x9B25, {
Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -24, 1, 0), Text = tostring(_0xD7EB), TextSize = 15, Font = _0xDDDF,
TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 9,
})
table.insert(_0x2A0D, { _0x9B25 = _0x9B25, _0xCC99 = _0xCC99, _0xD7EB = _0xD7EB })
_0x9B25.Activated:Connect(function()
settings.CurrentOption = { _0xD7EB }
_0xAF82()
_0x579C(false)
_0xFCAA(settings.Name, settings.Callback, settings.CurrentOption)
end)
end
_0x9923.CanvasSize = UDim2.fromOffset(0, #settings.Options * _0xF58D)
_0x9923.Size = UDim2.fromOffset(_0xA47F - 16, math.clamp(#settings.Options, 1, _0x2902) * _0xF58D)
end
function _0x579C(down: boolean)
if down then
_0xC30E()
_0xAF82()
local _0x0EB9 = table.find(settings.Options, _0x9BCD()) or 1
_0x9923.CanvasPosition = Vector2.new(0, math.max(0, (_0x0EB9 - 2) * _0xF58D))
_0x9923.Visible = true
end
_0x1C8E = down
_0xBA0D.height = 42 + (if down then math.clamp(#settings.Options, 1, _0x2902) * _0xF58D + 8 else 0)
_0xBCB9(_0x95C9, 0.3, { Rotation = if down then 90 else 0 }, Enum.EasingStyle.Back)
_0xE788(_0xD4B3, 0.32)
if down thenlocal _0xD860 = _0xBA0D.top + _0xBA0D.height + 14
local _0x2175 = _0xE7EF - _0x6412 - 8
if _0xD860 > _0xD4B3.page.CanvasPosition.Y + _0x2175 then
_0xBCB9(_0xD4B3.page, 0.35, { CanvasPosition = Vector2.new(0, _0xD860 - _0x2175) })
end
else
task.delay(0.32, function()
if not _0x1C8E and _0x9923 then
_0x9923.Visible = false
end
end)
end
end
_0xDBBE(_0xBA0D, 42, function()
_0x579C(not _0x1C8E)
end)
function settings:Refresh(_0xF59D: { any })
settings.Options = _0xF59D
_0x27BD = true
if _0x1C8E then
_0x579C(true)
end
end
function settings:Set(_0xD7EB: any)
settings.CurrentOption = if type(_0xD7EB) =="table"then _0xD7EB else { _0xD7EB }
_0xAF82()
_0xFCAA(settings.Name, settings.Callback, settings.CurrentOption)
end
_0xAF82()
return settings
end
function _0xFC96:CreateInput(settings: any): any
local _0xBA0D = _0xB0EE(self, 46)
_0x8160(_0xBA0D, settings.Name, 160, 46)
local _0x4019 = _0xA47F - 180 - 14
local _0x38D3 = _0x6259("TextBox", _0xBA0D.slide, {
Position = UDim2.fromOffset(180, 5), Size = UDim2.fromOffset(_0x4019, 32), Text = settings.CurrentValue or"",
PlaceholderText = settings.PlaceholderText or"", TextSize = 15, Font = _0xDDDF, ClearTextOnFocus = false,
TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 8,
})
_0x6380(_0x38D3,"TextColor3","text")
_0x6380(_0x38D3,"PlaceholderColor3","dim")
_0x6259("Frame", _0xBA0D.slide, { Position = UDim2.fromOffset(180, 37), Size = UDim2.fromOffset(_0x4019, 2), ZIndex = 3 },"off")
local _0x21CB = _0x6259("Frame", _0xBA0D.slide, {
AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromOffset(180 + _0x4019, 37), Size = UDim2.fromOffset(0, 2), ZIndex = 4,
},"main")
_0x3C4B(_0x38D3.Focused, function()
_0xBCB9(_0x21CB, 0.35, { Size = UDim2.fromOffset(_0x4019, 2) })
end)
_0x3C4B(_0x38D3.FocusLost, function()
_0xBCB9(_0x21CB, 0.3, { Size = UDim2.fromOffset(0, 2) })
settings.CurrentValue = _0x38D3.Text
_0xFCAA(settings.Name, settings.Callback, _0x38D3.Text)
if settings.RemoveTextAfterFocusLost then
_0x38D3.Text =""end
end)
function settings:Set(_0x8882: string)
settings.CurrentValue, _0x38D3.Text = _0x8882, _0x8882
_0xFCAA(settings.Name, settings.Callback, _0x8882)
end
return settings
end
function _0xFC96:CreateParagraph(settings: any): any
local _0xD4B3 = self
local _0x4019 = _0xA47F - 28
local _0xBA0D = _0xB0EE(_0xD4B3, 60)
local _0x03CA = _0x5A16(_0xBA0D.slide,"", 15, _0x386F,"text", {
Position = UDim2.fromOffset(14, 9), Size = UDim2.fromOffset(_0x4019, 18), TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3,
})
local _0xECEB = _0x5A16(_0xBA0D.slide,"", 14, _0xDDDF,"dim", {
Position = UDim2.fromOffset(14, 28), Size = UDim2.fromOffset(_0x4019, 18), TextWrapped = true,
TextYAlignment = Enum.TextYAlignment.Top, ZIndex = 3,
})
local _0xDE6B = {}
function _0xDE6B:Set(new: any)
local _0x3389, _0x47B2 = tostring(new.Title or _0x03CA.Text), tostring(new.Content or _0xECEB.Text)
if _0x3389 == _0x03CA.Text and _0x47B2 == _0xECEB.Text then
return
end
_0x03CA.Text, _0xECEB.Text = _0x3389, _0x47B2
local _0xEF91 = _0x7077(_0x47B2, 14, _0xDDDF, _0x4019)
_0xECEB.Size = UDim2.fromOffset(_0x4019, _0xEF91)
if _0xBA0D.height ~= _0xEF91 + 39 then
_0xBA0D.height = _0xEF91 + 39
if _0xD4B3.is_ready then
_0xE788(_0xD4B3, if _0x4A19 and _0x9E9D == _0xD4B3 then 0.25 else nil)
end
end
end
_0xDE6B:Set(settings)
return _0xDE6B
endfunction _0x0BD2:CreateWindow(): any
local _0x28F0: any = {}
function _0x28F0:CreateTab(_0x59CC: string): any
local _0x05B2 = #_0x9D7F
local _0xD4B3: any = setmetatable({ _0x59CC = _0x59CC, _0xBD41 = 4 + _0x05B2 * _0x6FDC, groups = {}, rows = {}, _0x1C26 = false }, _0xFC96)
local _0xD119 = _0x6259("TextButton", _0x1245, {
Position = UDim2.fromOffset(8, _0xD4B3.at), Size = UDim2.fromOffset(_0xE0CC - 16, _0x6FDC - 3), ZIndex = 3,
})
_0xD4B3.label = _0x5A16(_0xD119, _0x59CC, 16, _0x386F,"dim", { Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -12, 1, 0), ZIndex = 3 })
_0xD4B3.page = _0x6259("ScrollingFrame", _0x12DD, {
Name = _0x59CC, Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.fromOffset(0, 0), ScrollBarThickness = 3,
ScrollingDirection = Enum.ScrollingDirection.Y, Visible = false,
})
_0x6380(_0xD4B3.page,"ScrollBarImageColor3","off")
_0x3C4B(_0xD119.Activated, function()
_0x68C1(_0xD4B3)
end)
table.insert(_0x9D7F, _0xD4B3)task.defer(function()
_0xD4B3.is_ready = true
_0xE788(_0xD4B3)
end)
return _0xD4B3
end
function _0x28F0:ModifyTheme(_0x59CC: string)
_0x7E85 = if _0x59CC =="Winter"then _0x8817 else _0xBF33
_0x978A.Visible = _0x59CC ~="Winter"for _0x5CD3, _0xEC84 in _0x2EBD do
_0xBCB9(_0xEC84.item, 0.5, { [_0xEC84.property] = _0x7E85[_0xEC84.color] }, Enum.EasingStyle.Quad)
end
end
function _0x28F0:SetPhoto(image: string, sky_image: string)
_0x978A.Image = sky_image
for _0x5CD3, _0x0EB9 in { _0x86BF, _0x2F3F } do
_0x0EB9.image.Image = image
_0x0EB9.letter.Visible = false
_0x0EB9.image.BackgroundTransparency = 1
end
end
function _0x28F0:SetStatus(_0x8882: string)
if _0x3D22.Text ~= _0x8882 then
_0x3D22.Text = _0x8882
_0x6380(_0x0D3A,"Color", if _0x8882 ==""or _0x8882 =="Off"then"off"else"main", 0.3)
_0x6380(_0x3D22,"TextColor3", if _0x8882 =="Off"then"dim"else"main", 0.3)
end
end
local _0x92FA = _0x1CCE()
_0x6472 = _0x92FA / 2
_0xD544 = Vector2.new(44, _0x92FA.Y * 0.42)
_0xC880()
_0x3C4B(_0x160B.InputBegan, function(_0xC62D: any, _0xF887: boolean)
if not _0xF887 and _0xC62D.KeyCode == Enum.KeyCode.K then
if _0x4A19 then
_0x6BA7()
else
_0x7899()
end
end
end)task.delay(0.1, function()
if _0x9D7F[1] then
_0x68C1(_0x9D7F[1])
end
local _0x6A33 = _0xD259.Scale
_0xD259.Scale = 0.05
_0x835A.Visible = true
_0xBCB9(_0xD259, 0.45, { Scale = _0x6A33 }, Enum.EasingStyle.Back)
task.wait(0.5)
_0x7899()
end)
return _0x28F0
endlocal _0xF366: { any } = {}
local function _0xEE49()
local _0xDD81 = 64
for _0x5CD3, _0x8F35 in _0xF366 do
if _0x8F35.y ~= _0xDD81 then
_0xBCB9(_0x8F35.frame, 0.35, { Position = UDim2.new(1, -12, 0, _0xDD81) })
_0x8F35.y = _0xDD81
end
_0xDD81 += (_0x8F35.height + 8) * _0x8F35.size
end
end
function _0x0BD2:Notify(settings: any)
local _0x8882 = tostring(settings.Content or"")
local _0x1505 = settings.Duration or 5
local _0x4019 = _0xA808 - 28
local _0x71FD = _0x7077(_0x8882, 14, _0xDDDF, _0x4019)
local _0x6A33 = math.max(_0x300D, 0.75)
local _0x8F35: any = { _0xEF91 = 40 + _0x71FD, _0x6A33 = _0x6A33 }
local _0xDD81 = 64
for _0x5CD3, _0xF2E5 in _0xF366 do
_0xDD81 += (_0xF2E5.height + 8) * _0xF2E5.size
end
_0x8F35.y = _0xDD81
_0x8F35.frame = _0x6259("Frame", _0x7BD7, {
AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, _0xA808 + 30, 0, _0xDD81), Size = UDim2.fromOffset(_0xA808, _0x8F35.height),
BackgroundColor3 = _0x7E85.line, BackgroundTransparency = 0, ClipsDescendants = true, ZIndex = 20,
})
_0x08CF(_0x8F35.frame, 11)
_0x6259("UIScale", _0x8F35.frame, { Scale = _0x6A33 })
local function _0x21CB(_0x0260: string, text_size: _0x3033, _0xC86B: any, _0x5582: any, _0x245D: _0x3033, _0xEF91: _0x3033)
_0x6259("TextLabel", _0x8F35.frame, {
Text = _0x0260, TextSize = text_size, Font = _0xC86B, TextColor3 = _0x5582, TextWrapped = true, ZIndex = 21,
TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
Position = UDim2.fromOffset(14, _0x245D), Size = UDim2.fromOffset(_0x4019, _0xEF91),
})
end
_0x21CB(tostring(settings.Title or"AliZei"), 15, _0x386F, _0x7E85.main, 8, 18)
_0x21CB(_0x8882, 14, _0xDDDF, _0x7E85.text, 27, _0x71FD)
local _0x2DF9 = _0x6259("Frame", _0x8F35.frame, {
Position = UDim2.new(0, 14, 1, -6), Size = UDim2.fromOffset(_0x4019, 2), BackgroundColor3 = _0x7E85.warm, BackgroundTransparency = 0, ZIndex = 21,
})
table.insert(_0xF366, _0x8F35)
if #_0xF366 > 4 then
table.remove(_0xF366, 1).frame:Destroy()
_0xEE49()
end
_0xBCB9(_0x8F35.frame, 0.45, { Position = UDim2.new(1, -12, 0, _0x8F35.y) })_0xBF49:Create(_0x2DF9, TweenInfo.new(_0x1505, Enum.EasingStyle.Linear), { Size = UDim2.fromOffset(0, 2) }):Play()
task.delay(_0x1505, function()
local _0x0EB9 = table.find(_0xF366, _0x8F35)
if not _0x0EB9 then
return
end
table.remove(_0xF366, _0x0EB9)
_0xBCB9(_0x8F35.frame, 0.3, { Position = UDim2.new(1, _0xA808 + 30, 0, _0x8F35.y) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
_0xEE49()
task.delay(0.35, function()
_0x8F35.frame:Destroy()
end)
end)
end
function _0x0BD2:Destroy()
for _0x5CD3, connection in _0x0D93 do
connection:Disconnect()
end
table.clear(_0x0D93)
table.clear(_0x2EBD)
_0x7BD7:Destroy()
end
return _0x0BD2
end)()
_G.AliTRDCleanup = function()
_G.AliTRDCleanup = nil
for _0x5CD3, connection in _0x344B do
connection:Disconnect()
end
_0x2D8D(false)
_0xB1D2(false)
_0xFAC4.set_fly(false)
_0xE5F1.set_say_place(false)
_0xE5F1.set_say_death(false)
_0x419E.set(false)
_0xC1EB.stop()
_0xD645.set("Off")
_0xE7EC.set(false)
_0x8C98.set(false)
_0x8C98.set_held(false)
_0x24F2.set(false)
_0xFAC4.set_sliders(false)
_0xD671.set(false)
_0xA65A(false)
_0xDF24.set(false)
_0xE5F1.set(false)
_0x78D5.recorder.stop(false)
_0x78D5.set(false)
_0xF37C.set(nil)
_0x5CEE.set(false)
_0xDFB3.set(false)
_0x7352.set(false)
_0x5DF5.clear()
_0x9140.clear()
_0x546E.enabled = false
_0xA0B2.set(false)
_0xA0B2.set_hitbox(false)
_0x61DF.set_water(false)
_0x61DF.set(false)
_0x4699.set(false)
_0x4699.show(false)
_0xE609.stop()
for _0x5CD3, _0x7ABE in _0xE609.own do
_0x7ABE:Destroy()
end
table.clear(_0xE609.own)
_0xE5EC("notify", false)
_0xE5EC("chat", false)
_0xE5EC("board", false)
if _0x027F.mode then
_0x0EF9(_0x027F.mode, false)
end
_0x027F.spin = false
_0x027F.dance_id += 1
_0x4BFC("dodgebrawl", false)
_0x4BFC("paintball", false)
_0x818F.set(false)
if _G.AliTRDChristmasStop then
_G.AliTRDChristmasStop()
end
_0x5485:Destroy()
if _G.AliZeiSongStop then
_G.AliZeiSongStop()
_G.AliZeiSongStop = nil
end
endlocal _0x053B = { connection = nil :: RBXScriptConnection?, _0x2D0C = nil :: Instance?, _0x8D67 = false }
do
local _0xB8B3 ="AliZeiChristmas.txt"local _0xE0D4, _0xCDC1 = 14, 13
local _0xF351 = 53local _0x96C4, _0x83BC = 1 / 15, 0.35
local _0x45BA = Color3.fromRGB
local _0xDBB3 = _0x45BA(240, 247, 255)
local _0x8068 = { _0x45BA(255, 84, 84), _0x45BA(255, 206, 92), _0x45BA(96, 220, 140), _0x45BA(120, 190, 255) }
pcall(function()
_0x053B.is_on = (isfile and readfile and isfile(_0xB8B3) and readfile(_0xB8B3) =="on") == true
end)
local function _0x8A25(_0xECDA: Instance, _0x6A33: UDim2, _0x5582: Color3, transparency: _0x3033): any
local _0xB5D7 = Instance.new("Frame")
_0xB5D7.AnchorPoint = Vector2.new(0.5, 0.5)
_0xB5D7.Size = _0x6A33
_0xB5D7.BackgroundColor3 = _0x5582
_0xB5D7.BackgroundTransparency = transparency
_0xB5D7.BorderSizePixel = 0
_0xB5D7.Active = false
_0xB5D7.ZIndex = 60
local _0x42A6 = Instance.new("UICorner")
_0x42A6.CornerRadius = UDim.new(1, 0)
_0x42A6.Parent = _0xB5D7
_0xB5D7.Parent = _0xECDA
return _0xB5D7
end
function _0x053B.stop()
if _0x053B.connection then
_0x053B.connection:Disconnect()
_0x053B.connection = nil
end
if _0x053B.frame then
_0x053B.frame:Destroy()
_0x053B.frame = nil
end
end
function _0x053B.start()
_0x053B.stop()
local _0xEEA9 = _0x5485.body
if not _0xEEA9 then
return
endlocal _0x2D0C = Instance.new("Frame")
_0x2D0C.Name ="AliChristmas"_0x2D0C.Size = UDim2.fromScale(1, 1)
_0x2D0C.BackgroundTransparency = 1
_0x2D0C.ClipsDescendants = true
_0x2D0C.Active = false
_0x2D0C.ZIndex = 60
_0x2D0C.Parent = _0xEEA9
_0x053B.frame = _0x2D0C
local _0xE67F = Random.new()
local _0x78A1 = {}
local _0x3C4B = _0x8A25(_0x2D0C, UDim2.new(1, 0, 0, 1), _0x45BA(40, 66, 54), 0.2)
_0x3C4B.Position = UDim2.new(0.5, 0, 0, 45)
for _0x05B2 = 1, _0xCDC1 do
local _0x5582 = _0x8068[(_0x05B2 - 1) % #_0x8068 + 1]
local _0x2A0C = (_0x05B2 - 0.5) / _0xCDC1
local _0xDD81 = 47 + (_0x05B2 % 2) * 2
local _0x4EE5 = _0x8A25(_0x2D0C, UDim2.fromOffset(13, 13), _0x5582, 0.8)
local _0x4BA5 = _0x8A25(_0x2D0C, UDim2.fromOffset(6, 7), _0x5582, 0)
_0x4EE5.Position, _0x4BA5.Position = UDim2.new(_0x2A0C, 0, 0, _0xDD81), UDim2.new(_0x2A0C, 0, 0, _0xDD81)
table.insert(_0x78A1, { _0x4BA5 = _0x4BA5, _0x4EE5 = _0x4EE5, _0x3E8D = _0x05B2 * 1.7 })
endlocal _0x978A = Instance.new("Frame")
_0x978A.Name ="Sky"_0x978A.Position = UDim2.fromOffset(0, _0xF351)
_0x978A.Size = UDim2.new(1, 0, 1, -_0xF351)
_0x978A.BackgroundTransparency = 1
_0x978A.ClipsDescendants = true
_0x978A.Active = false
_0x978A.ZIndex = 60
_0x978A.Parent = _0x2D0C
local _0x0827 = {}
for _0x5CD3 = 1, _0xE0D4 do
local _0x6A33 = _0xE67F:NextInteger(2, 5)
table.insert(_0x0827, {
_0xB5D7 = _0x8A25(_0x978A, UDim2.fromOffset(_0x6A33, _0x6A33), _0xDBB3, 0.75 - _0x6A33 * 0.07),
_0x2A0C = _0xE67F:NextNumber(), _0xDD81 = _0xE67F:NextNumber(),
_0xB608 = 0.03 + _0x6A33 * 0.012, sway = _0xE67F:NextNumber(0.004, 0.014), _0x3E8D = _0xE67F:NextNumber(0, 6),
})
end
local _0xD349, _0x45B1 = 0, 0
_0x053B.connection = _0xEBE5.Heartbeat:Connect(function(delta: _0x3033)
_0xD349 += delta
if _0xD349 < _0x96C4 then
return
end
local _0x17AF = math.min(_0xD349, 0.1)
_0xD349 = 0
if not _0x2D0C.Parent then
_0x053B.stop()
return
elseif not _0xEEA9.Visible or _0xEEA9.AbsoluteSize.Y < 60 or _0x818F.enabled or _0x78D5.is_playing then
return
end
local _0xC068 = os.clock()
for _0x5CD3, light in if _0xC068 >= _0x45B1 then _0x78A1 else {} do
_0x45B1 = _0xC068 + _0x83BC
local _0x85F8 = (math.sin(_0xC068 * 2.2 + light.offset) + 1) / 2
light.bulb.BackgroundTransparency = 0.45 - _0x85F8 * 0.45
light.glow.BackgroundTransparency = 0.95 - _0x85F8 * 0.25
end
for _0x5CD3, flake in _0x0827 do
flake.y += flake.speed * _0x17AF
if flake.y > 1.02 then
flake.x, flake.y = _0xE67F:NextNumber(), -0.02
end
flake.dot.Position = UDim2.fromScale(flake.x + math.sin(_0xC068 + flake.offset) * flake.sway, flake.y)
end
end)
end
function _0x053B.set(enabled: boolean)
_0x053B.is_on = enabled
if writefile then
pcall(writefile, _0xB8B3, if enabled then"on"else"off")
end
pcall(function()
_0x053B.window:ModifyTheme(if enabled then"Winter"else"Night")
end)
if enabled then
if not pcall(_0x053B.start) then
_0x053B.stop()
end
else
_0x053B.stop()
end
end
end
local _0x2C5F = _0x5485:CreateWindow()local function _0xE3CD(_0xD566: string, data: string): string?
local _0xF3B0 = getcustomasset or getsynasset
if not _0xF3B0 or not writefile then
return nil
end
local _0x6A33 = #data // 4 * 3 - (if data:sub(-2) =="=="then 2 elseif data:sub(-1) =="="then 1 else 0)
local _0xEB22, _0x400C = pcall(function()
if not (isfile and readfile and isfile(_0xD566) and #readfile(_0xD566) == _0x6A33) then
local _0xB485 ="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"local _0xFDB8 = {}
for _0x05B2 = 1, #_0xB485 do
_0xFDB8[_0xB485:byte(_0x05B2)] = _0x05B2 - 1
end
local _0xBC6B = table.create(#data // 4)
for _0x05B2 = 1, #data, 4 do
local _0x4EE4, _0x0D63, _0x5BF5, _0x0D1D = data:byte(_0x05B2, _0x05B2 + 3)
local _0x3033 = _0xFDB8[_0x4EE4] * 262144 + _0xFDB8[_0x0D63] * 4096 + (_0xFDB8[_0x5BF5] or 0) * 64 + (_0xFDB8[_0x0D1D] or 0)
local _0x628C = string.char(_0x3033 // 65536, _0x3033 // 256 % 256, _0x3033 % 256)
table.insert(_0xBC6B, if _0xFDB8[_0x0D1D] then _0x628C else _0x628C:sub(1, if _0xFDB8[_0x5BF5] then 2 else 1))
end
writefile(_0xD566, table.concat(_0xBC6B))
end
return _0xF3B0(_0xD566)
end)
return if _0xEB22 then _0x400C else nil
end
do
local _0x4D67 ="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"local _0x11F0 ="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"local _0x1E0A, _0x978A = _0xE3CD("AliZeiLogo.png", _0x4D67), _0xE3CD("AliZeiSky.png", _0x11F0)
if _0x1E0A and _0x978A then
_0x2C5F:SetPhoto(_0x1E0A, _0x978A)
end
end
local _0xB546 = { _0x8D67 = true, _0x7ABE = nil :: Sound? }
do
local _0xB8B3 ="AliZeiIntro.txt"local _0x7A9F = 0.6
local _0x95F6 ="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"pcall(function()
_0xB546.is_on = not (isfile and readfile and isfile(_0xB8B3) and readfile(_0xB8B3) =="off")
end)
function _0xB546.stop()
local _0x7ABE = _0xB546.sound
_0xB546.sound = nil
if _0x7ABE then
game:GetService("TweenService"):Create(_0x7ABE, TweenInfo.new(0.5), { Volume = 0 }):Play()
task.delay(0.6, function()
_0x7ABE:Destroy()
end)
end
end
function _0xB546.play()
_0xB546.stop()
local _0x400C = _0xE3CD("AliZeiStart.mp3", _0x95F6)
if not _0x400C then
return
end
local _0x7ABE = Instance.new("Sound")
_0x7ABE.Name ="AliZeiSong"_0x7ABE.SoundId = _0x400C
_0x7ABE.Volume = _0x7A9F
_0x7ABE.Parent = _0x075E
_0xB546.sound = _0x7ABE
_0x7ABE.Ended:Once(function()
if _0xB546.sound == _0x7ABE then
_0xB546.sound = nil
_0x7ABE:Destroy()
end
end)
_0x7ABE:Play()
end
function _0xB546.set(enabled: boolean)
_0xB546.is_on = enabled
if writefile then
pcall(writefile, _0xB8B3, if enabled then"on"else"off")
end
if enabled then
_0xB546.play()
else
_0xB546.stop()
end
endif _0xB546.is_on and _G.AliTRDFarm == nil then
task.delay(0.1, _0xB546.play)
end
end
_0x053B.window = _0x2C5F
_G.AliTRDChristmasStop = _0x053B.stop
_G.AliZeiSongStop = _0xB546.stop
if _0x053B.is_on then
_0x2C5F:ModifyTheme("Winter")if not pcall(_0x053B.start) then
_0x053B.stop()
end
end
local function _0x5576(_0x03CA: string, _0xECEB: string)
_0x5485:Notify({ Title = _0x03CA, Content = _0xECEB, Duration = 5 })
endlocal function _0xAEDF(_0x03CA: string, _0xBA9C: () -> ())
if _0xCCC2 then
return
end
_0xCCC2 = true
local _0xEB22, _0x693B = pcall(_0xBA9C)
_0xCCC2 = false
if not _0xEB22 then
_0x5576(_0x03CA .." failed", tostring(_0x693B))
end
endlocal _0x9D7F: { [string]: any } = {}
for _0x5CD3, _0x59CC in {"Autoplay","Challenges","Items","Votes","Player","Looks","Fun","Auto Farm"} do
_0x9D7F[_0x59CC] = _0x2C5F:CreateTab(_0x59CC)
end
do
local _0x603A = _0x9D7F.Autoplay
_0x603A:CreateSection("Pro Autoplay")
_0x603A:CreateToggle({
Name ="Pro Autoplay",
CurrentValue = _0x78D5.was_on(),
Callback = function(enabled: boolean)
_0x78D5.remember(enabled)
_0x78D5.set(enabled)
end,
})
_0x603A:CreateToggle({
Name ="Catch Me When I Fall",
CurrentValue = true,
Callback = function(enabled: boolean)
_0x78D5.catch = enabled
end,
})
_0x603A:CreateSlider({
Name ="Autoplay Speed",
Range = { 16, 20 },
Increment = 1,
CurrentValue = _0x78D5.get_speed(),
Callback = _0x78D5.set_speed,
})
_0x603A:CreateButton({
Name ="Play This Obby Now",
Callback = function()
_0x78D5.play_once()
end,
})
local _0xDE6B = _0x603A:CreateParagraph({ Title ="Off", Content ="Turn it on and it plays the obbies for you"})
local _0x1F21 =""_0x78D5.on_status = function(_0x03CA: string, _0xECEB: string)
_0x78D5.last_status = _0x03CA ..", ".. _0xECEB
if _0x03CA .. _0xECEB ~= _0x1F21 then
_0x1F21 = _0x03CA .. _0xECEB
_0xDE6B:Set({ Title = _0x03CA, Content = _0xECEB })
_0x2C5F:SetStatus(_0x03CA)
end
end
if _0x78D5.was_on() then_0x78D5.enabled = true
task.delay(2, function()
if _0x78D5.enabled and _0x78D5.run_id == 0 then
_0x78D5.set(true)
end
end)
end
_0x603A:CreateButton({
Name ="Copy Autoplay Report",
Callback = function()
local _0xAFA4 = setclipboard ~= nil and pcall(setclipboard, _0x78D5.get_report())
_0x5576(if _0xAFA4 then"Report copied"else"Could not copy","It shows where Autoplay went wrong")
end,
})
_0x603A:CreateParagraph({ Title ="Version ".. _0xCD81, Content ="Compare it with the newest update. An old one means GitHub or your executor still has the old file"})
_0x603A:CreateToggle({
Name ="My Recordings First",
CurrentValue = false,
Callback = function(enabled: boolean)
_0x78D5.own_first = enabled
_0x78D5.forget_fits()
end,
})
_0x603A:CreateToggle({
Name ="Say My Placement In Chat",
CurrentValue = false,
Callback = _0xE5F1.set_say_place,
})
_0x603A:CreateToggle({
Name ="Say When I Die In Chat",
CurrentValue = false,
Callback = _0xE5F1.set_say_death,
})
_0x603A:CreateParagraph({ Title ="Obbies it knows", Content = _0x78D5.get_titles() })
local _0x2AD0 = _0x78D5.recorder
local _0xB6C6 ="No runs yet"_0x603A:CreateSection("My own runs")
_0x603A:CreateInput({
Name ="Name",
CurrentValue ="",
PlaceholderText ="Empty = name of the obby",
RemoveTextAfterFocusLost = false,
Callback = function(_0x8882: string)
_0x2AD0.title = _0x8882
end,
})
local _0xDB3C
_0xDB3C = _0x603A:CreateToggle({
Name ="Record My Run",
CurrentValue = false,
Callback = function(enabled: boolean)
if not enabled then
_0x2AD0.stop(true)
elseif not _0x2AD0.is_recording and not _0x2AD0.start() then
_0xDB3C:Set(false)
end
end,
})
local _0x605C = _0x603A:CreateParagraph({ Title ="Not recording", Content ="Turn it on at the start, play the obby, then turn it off to save"})
local _0xB6B0 =""_0x2AD0.on_status = function(_0x03CA: string, _0xECEB: string)
if _0x03CA .. _0xECEB ~= _0xB6B0 then
_0xB6B0 = _0x03CA .. _0xECEB
_0x605C:Set({ Title = _0x03CA, Content = _0xECEB })
end
end
_0x2AD0.on_stop = function()if _0xDB3C.CurrentValue then
_0xDB3C:Set(false)
end
end
local function _0xF1B2(): { string }
local _0x14A6 = _0x2AD0.get_titles()
return if #_0x14A6 > 0 then _0x14A6 else { _0xB6C6 }
end
local _0xDF62 = _0xF1B2()[1]
local _0xF482 = _0x603A:CreateDropdown({
Name ="Saved runs",
Options = _0xF1B2(),
CurrentOption = { _0xDF62 },
MultipleOptions = false,
Callback = function(_0xD7EB: any)
_0xDF62 = if type(_0xD7EB) =="table"then _0xD7EB[1] else _0xD7EB
end,
})
_0x2AD0.on_change = function()
local _0xF59D = _0xF1B2()
_0xDF62 = _0xF59D[1]
_0xF482:Refresh(_0xF59D)
_0xF482:Set({ _0xDF62 })
end
_0x603A:CreateButton({
Name ="Copy Run",
Callback = function()
local _0x8882 = _0x2AD0.get_text(_0xDF62)
if _0x8882 and setclipboard and pcall(setclipboard, _0x8882) then
_0x5576("Run copied","Send it to a friend, they can paste it below")
else
_0x5576("Not copied", if _0x8882 then"Your executor cannot copy"else"Record a run first")
end
end,
})
_0x603A:CreateButton({
Name ="Delete Run",
Callback = function()
local _0x03CA = _0xDF62
_0x5576(if _0x2AD0.delete(_0x03CA) then"Deleted"else"Nothing to delete", _0x03CA)
end,
})
_0x603A:CreateInput({
Name ="Add a run",
CurrentValue ="",
PlaceholderText ="Paste a copied run",
RemoveTextAfterFocusLost = true,
Callback = function(_0x8882: string)
if _0x8882 ~=""then
local _0x03CA = _0x2AD0.add(_0x8882)
_0x5576(if _0x03CA then"Run added"else"That is not a run", _0x03CA or"Copy it again with Copy Run")
end
end,
})
end
do
local _0xD4B3 = _0x9D7F.Challenges
_0xD4B3:CreateSection("Coins and finish")
local _0xDE6Blocal _0x1EB8: string? = nil
local _0x5BAB, _0x1F21 = 0,""local function _0x68C1(_0x59CC: string, _0x03CA: string, _0xECEB: string, is_busy: boolean)
if _0x1EB8 ~= _0x59CC and _0x1EB8 and not is_busy and os.clock() - _0x5BAB < 5 then
return
end
if is_busy or _0x1EB8 ~= _0x59CC then
_0x1EB8, _0x5BAB = _0x59CC, os.clock()
end
if _0x03CA .. _0xECEB ~= _0x1F21 then
_0x1F21 = _0x03CA .. _0xECEB
_0xDE6B:Set({ Title = _0x03CA, Content = _0xECEB })
end
end
local _0x5610 = { Off = true, Waiting = true, ["No sword found"] = true, ["Nobody to fight"] = true, ["No ingredients found"] = true }
local function _0x6259(_0x59CC: string, feature: any, _0x7A32: (boolean) -> ())
feature.on_status = function(_0x03CA: string, _0xECEB: string)
_0x68C1(_0x59CC, _0x03CA, _0xECEB, not _0x5610[_0x03CA] and _0x03CA:find("^Waiting") == nil)
end
_0xD4B3:CreateToggle({
Name = _0x59CC,
CurrentValue = false,
Callback = function(enabled: boolean)
_0x1EB8 = nil
_0x7A32(enabled)
end,
})
end
_0x6259("Bring All Coins And Gems", _0x4F3C, _0xA65A)
_0xD4B3:CreateButton({
Name ="Teleport To Finish",
Callback = function()
_0xAEDF("Teleport", function()
local _0x5CD3, _0x693B, _0x7C20 = _0x8D84({ _0xCC99 ="Obby Finish", obby = true })
_0x1EB8, _0x5BAB ="finish", os.clock()
_0x1F21 =""_0x68C1("finish", _0x693B, _0x7C20, true)
_0x5576(_0x693B, _0x7C20)
end)
end,
})
_0xD4B3:CreateSection("Turn on what you play")
_0x6259("Final Challenge", _0x419E, _0x419E.set)
_0x6259("Canoe Jousting", _0x61DF, _0x61DF.set)
_0x6259("Sword Fight", _0xA0B2, _0xA0B2.set)
_0x6259("Block Push", _0x4699, _0x4699.set)
_0x6259("Ice Cream Auto Win", _0xDFB3, _0xDFB3.set)
_0x6259("Pancakes", _0x5CEE, _0x5CEE.set)
_0x6259("Grandma's Footsteps", _0x7352, _0x7352.set)
_0x6259("Shape Match", _0xDF24, _0xDF24.set)
_0x6259("Dodgebrawl Aimbot", _0x3BEC, function(enabled: boolean)
_0x4BFC("dodgebrawl", enabled)
end)
_0x6259("Paintball Aimbot", _0x3BEC, function(enabled: boolean)
_0x4BFC("paintball", enabled)
end)
_0xDE6B = _0xD4B3:CreateParagraph({ Title ="Off", Content ="Turn one on, it starts with the challenge"})
_0xD4B3:CreateSection("If something does not work")
local _0x6F6A = false
_0xD4B3:CreateButton({
Name ="Copy Challenge Info",
Callback = function()
if _0x6F6A then
return
end
_0x6F6A = true
_0xDE6B:Set({ Title ="Reading the challenge", Content ="Takes a few seconds"})
local _0x5CD3, _0x8DC9 = _0xA834()
local _0xEB22, _0xDB24, _0xD566, _0x7C20
if _0x8DC9 and _0xDF24.find_board(_0x8DC9.Position) then
_0xD566, _0x7C20 = _0xDF24.info_file,"the board"_0xEB22, _0xDB24 = pcall(_0xDF24.read_info, function(_0x3D22: string)
_0xDE6B:Set({ Title ="Reading the board", Content = _0x3D22 })
end)
else
_0xD566, _0x7C20 = _0xE7CC.file,"the challenge"local _0x37AE, _0x36FF = pcall(_0xDFB3.get_info)
local _0x8882, _0x59CC, _0x85C7
_0xEB22, _0x8882, _0x59CC, _0x85C7 = pcall(_0xE7CC.read)
if _0xEB22 and _0x8882 then
_0x7C20 = _0x59CC ..", ".. _0x85C7 .." parts"end
_0xDB24 = (if _0x37AE then _0x36FF .."\n"else"") .. (if _0xEB22 and _0x8882 then _0x8882 else"No layout: ".. tostring(if _0xEB22 then _0x59CC else _0x8882))
_0xEB22 = _0x37AE or (_0xEB22 and _0x8882 ~= nil)
end
_0x6F6A = false
_0x1F21 =""if not _0xEB22 then
_0xDE6B:Set({ Title ="Reading failed", Content = tostring(_0xDB24) })
return
end
local _0xAFA4 = setclipboard ~= nil and pcall(setclipboard, _0xDB24)
local _0x695A = writefile ~= nil and pcall(writefile, _0xD566, _0xDB24)
_0xDE6B:Set({
Title = if _0xAFA4 then"Copied"elseif _0x695A then"Send the saved file"else"Not copied",
Content = _0x7C20 .. (if _0x695A then". Also saved as ".. _0xD566 else""),
})
end,
})
_0xD4B3:CreateSection("Canoe and sword extras")
_0xD4B3:CreateToggle({
Name ="Walk On Water",
CurrentValue = false,
Callback = function(enabled: boolean)
_0x61DF.set_water(enabled)
end,
})
_0xD4B3:CreateToggle({
Name ="Bigger Hitbox",
CurrentValue = false,
Callback = function(enabled: boolean)
_0xA0B2.set_hitbox(enabled)
end,
})
_0xD4B3:CreateSlider({
Name ="Hitbox Range",
Range = { 4, 40 },
Increment = 1,
Suffix ="studs",
CurrentValue = _0xA0B2.range,
Callback = function(_0x0260: _0x3033)
_0xA0B2.range = _0x0260
end,
})
_0xD4B3:CreateSection("Grandma extra")
_0xD4B3:CreateToggle({
Name ="Careful, slower but safer",
CurrentValue = true,
Callback = function(enabled: boolean)
_0x7352.careful = enabled
end,
})
_0xD4B3:CreateSection("Block Push extras")
_0xD4B3:CreateToggle({
Name ="Show Block And Goal",
CurrentValue = false,
Callback = function(enabled: boolean)
_0x4699.show(enabled)
end,
})
_0xD4B3:CreateButton({
Name ="Use Nearest Block",
Callback = function()
_0x5576(_0x4699.use_nearest_block())
end,
})
_0xD4B3:CreateButton({
Name ="Use My Spot As Goal",
Callback = function()
_0x5576(_0x4699.use_my_spot())
end,
})
_0xD4B3:CreateButton({
Name ="Teleport Block",
Callback = function()
_0xAEDF("Teleport Block", function()
local _0x03CA, _0xECEB = _0x4699.teleport()
_0x5576(_0x03CA, _0xECEB)
_0x4699.on_status(_0x03CA, _0xECEB)
end)
end,
})
end
do
_0x9D7F.Items:CreateSection("Statue and bag")
local _0xDE6B
_0x9D7F.Items:CreateToggle({
Name ="Auto Grab Bag And Statue",
CurrentValue = false,
Callback = _0x24F2.set,
})
_0x24F2.on_status = function(_0x03CA: string, _0xECEB: string)
_0xDE6B:Set({ Title = _0x03CA, Content = _0xECEB })
end
for _0x5CD3, _0x7C16 in _0x8C95 do
if not _0x7C16.grab then
continue
end
local _0xD4B3 = _0x9D7F.Items
_0xD4B3:CreateButton({
Name ="Bring ".. _0x7C16.label,
Callback = function()
_0xAEDF("Teleport", function()
local _0x5CD3, _0x693B, _0x7C20 = _0xC21D(_0x7C16)
_0xDE6B:Set({ Title = _0x693B, Content = _0x7C20 })
_0x5576(_0x693B, _0x7C20)
end)
end,
})
_0xD4B3:CreateToggle({
Name ="Show ".. _0x7C16.label,
CurrentValue = false,
Callback = function(enabled: boolean)
_0x9140.set(_0x7C16, enabled)
end,
})
end
_0xDE6B = _0x9D7F.Items:CreateParagraph({ Title ="Last result", Content ="Nothing searched yet"})
_0x9D7F.Items:CreateButton({
Name ="Copy Item Info",
Callback = function()
local _0xEB22, _0x8882 = pcall(_0x24F2.describe)
local _0xAFA4 = setclipboard ~= nil and pcall(setclipboard, _0x8882)
_0x5576(if _0xEB22 and _0xAFA4 then"Item info copied"else"Not copied", if _0xEB22 then"Send it if the statue is not taken"else tostring(_0x8882))
end,
})
end
_0x9D7F.Votes:CreateSection("Votes")
local _0x3760
_0x9D7F.Votes:CreateButton({
Name ="Reveal Votes",
Callback = function()
_0xAEDF("Reveal Votes", function()
_0x3760:Set({ Title ="Votes", Content ="Checking..."})
local _0x711B, _0xFE4A = _0x11C0()
local _0x4231 = _0x9ABB(_0x711B, _0xFE4A)
if #_0x4231 == 0 then
local _0xECEB = if #_0x711B > 0 then"No new votes"else"No votes found"_0x3760:Set({ Title ="Votes", Content = _0xECEB })
else
_0x3760:Set({ Title ="Votes", Content = table.concat(_0x4231,"\n") })
end
end)
end,
})
_0x3760 = _0x9D7F.Votes:CreateParagraph({ Title ="Votes", Content ="Tap Reveal Votes during or right after voting"})
_0xE219.on_notice = _0x5576
local _0xC6C5 = _0x9D7F.Votes:CreateToggle({
Name ="Vote Board",
CurrentValue = false,
Callback = function(enabled: boolean)
_0xE5EC("board", enabled)
end,
})
_0xB7C7.on_close = function()
_0xC6C5:Set(false)
end
_0x9D7F.Votes:CreateToggle({
Name ="Notify Votes",
CurrentValue = false,
Callback = function(enabled: boolean)
_0xE5EC("notify", enabled)
end,
})
_0x9D7F.Votes:CreateToggle({
Name ="Say Votes in Chat",
CurrentValue = false,
Callback = function(enabled: boolean)
_0xE5EC("chat", enabled)
end,
})
do
local _0xC59D = _0x9D7F.Votes
_0xC59D:CreateSection("Teamers")
local _0xCA95
local _0x4527 = false
_0xC59D:CreateButton({
Name ="Check Teamers",
Callback = function()
if _0x4527 then
return
end
_0x4527 = true
local _0xEB22, _0x03CA, _0xECEB = pcall(_0xC16B.check, function(progress: string)
_0xCA95:Set({ Title ="Checking...", Content = progress })
end)
_0x4527 = false
_0xCA95:Set({
Title = if _0xEB22 then _0x03CA else"Something went wrong",
Content = if _0xEB22 then _0xECEB else tostring(_0x03CA),
})
end,
})
_0xCA95 = _0xC59D:CreateParagraph({ Title ="Not checked yet", Content ="Looks through the friend lists of everybody here and shows who has added each other"})
end
_0x9D7F.Player:CreateSection("Movement")
_0x9D7F.Player:CreateToggle({
Name ="Noclip",
CurrentValue = false,
Callback = _0x2D8D,
})
_0x9D7F.Player:CreateToggle({
Name ="WalkSpeed 23",
CurrentValue = false,
Callback = _0xB1D2,
})
_0x9D7F.Player:CreateToggle({
Name ="Infinite Jump",
CurrentValue = false,
Callback = function(enabled: boolean)
_0xFAC4.infinite_jump = enabled
end,
})
_0x9D7F.Player:CreateToggle({
Name ="Fly",
CurrentValue = false,
Callback = _0xFAC4.set_fly,
})
_0x9D7F.Player:CreateSlider({
Name ="Fly Speed",
Range = { 10, 150 },
Increment = 5,
CurrentValue = _0xFAC4.fly_speed,
Callback = function(_0x0260: _0x3033)
_0xFAC4.fly_speed = _0x0260
end,
})
do
local _0xC303 = _0x9D7F.Player
_0xC303:CreateToggle({
Name ="Use My Speed And Jump",
CurrentValue = false,
Callback = function(enabled: boolean)
_0xFAC4.set_sliders(enabled)
end,
})
_0xC303:CreateSlider({
Name ="Walk Speed",
Range = { 10, 100 },
Increment = 1,
CurrentValue = _0xFAC4.walk_speed,
Callback = function(_0x0260: _0x3033)
_0xFAC4.walk_speed = _0x0260
end,
})
_0xC303:CreateSlider({
Name ="Jump Power",
Range = { 30, 200 },
Increment = 5,
CurrentValue = _0xFAC4.jump_power,
Callback = function(_0x0260: _0x3033)
_0xFAC4.jump_power = _0x0260
end,
})
end
_0x9D7F.Player:CreateSection("Other players")
_0x9D7F.Player:CreateToggle({
Name ="See Players",
CurrentValue = false,
Callback = _0xE7EC.set,
})
do
local _0x38F4 = _0x9D7F.Player
_0x38F4:CreateSection("Auto pick a character")
local _0xEBC7
local _0x31D9 =""_0x546E.on_notice = _0x5576
_0x546E.on_status = function(_0x03CA: string, _0xECEB: string)
if _0x03CA .. _0xECEB ~= _0x31D9 then
_0x31D9 = _0x03CA .. _0xECEB
_0xEBC7:Set({ Title = _0x03CA, Content = _0xECEB })
end
end
local function _0xD331()
if _0x546E.is_owned(_0x546E.name) == false then
_0x546E.report_locked(_0x546E.name)
end
end
_0x38F4:CreateDropdown({
Name ="Character",
Options = _0x546E.get_names(),
CurrentOption = { _0x546E.name },
MultipleOptions = false,
Callback = function(_0xD7EB: any)
local _0x59CC = if type(_0xD7EB) =="table"then _0xD7EB[1] else _0xD7EB
if _0x59CC then
_0x546E.name = _0x59CC
_0xD331()
end
end,
})
_0x38F4:CreateToggle({
Name ="Auto Pick",
CurrentValue = false,
Callback = function(enabled: boolean)
if enabled then
_0xD331()
end
_0x546E.set(enabled)
end,
})
_0xEBC7 = _0x38F4:CreateParagraph({ Title ="Off", Content ="Pick a character, then turn on Auto Pick"})
end
_0x9D7F.Looks:CreateSection("Menu")
_0x9D7F.Looks:CreateToggle({
Name ="Christmas Menu",
CurrentValue = _0x053B.is_on,
Callback = _0x053B.set,
})
_0x9D7F.Looks:CreateToggle({
Name ="Less Lag",
CurrentValue = false,
Callback = _0x818F.set,
})
_0x9D7F.Looks:CreateToggle({
Name ="Intro Song",
CurrentValue = _0xB546.is_on,
Callback = _0xB546.set,
})
_0x9D7F.Looks:CreateSection("Shaders, only you see them")
_0x9D7F.Looks:CreateDropdown({
Name ="Shader",
Options = _0xD645.names,
CurrentOption = {"Off"},
MultipleOptions = false,
Callback = function(_0xD7EB: any)
_0xD645.set(if type(_0xD7EB) =="table"then _0xD7EB[1] or"Off"else _0xD7EB)
end,
})
do
local _0x5178 = _0x9D7F.Looks
local _0xF5E4 ="No skins"local _0xA0E6 = _0x546E.get_names()
local _0xCA20 = _0xA0E6[1]
local _0xE5DA
local function _0x14B1(_0xD7EB: any): string?
return if type(_0xD7EB) =="table"then _0xD7EB[1] else _0xD7EB
end
local function _0x96B6(): { string }
local _0xA6D7 = _0x5DF5.get_looks(_0xCA20)
local _0x05B2 = table.find(_0xA6D7, _0x5DF5.NORMAL)
if _0x05B2 then
table.remove(_0xA6D7, _0x05B2)
end
return if #_0xA6D7 > 0 then _0xA6D7 else { _0xF5E4 }
end
local _0xA6D7 = _0x96B6()
local _0x9E7C: string? = _0xA6D7[1]
local function _0x7F07(_0x0DA4: string?, _0x03CA: string)
if _0x0DA4 and _0x5DF5.wear(_0xCA20, _0x0DA4) then
_0x5576(_0x03CA,"Only you see it")
else
_0x5576("Not changed","The game has no look for that one")
end
end
_0x5DF5.on_status = _0x5576
_0x5178:CreateSection("Character, only you see it")
_0x5178:CreateDropdown({
Name ="Character",
Options = _0xA0E6,
CurrentOption = { _0xCA20 },
MultipleOptions = false,
Callback = function(_0xD7EB: any)
_0xCA20 = _0x14B1(_0xD7EB) or _0xCA20
_0xA6D7 = _0x96B6()
_0x9E7C = _0xA6D7[1]
_0xE5DA:Refresh(_0xA6D7)
_0xE5DA:Set({ _0x9E7C })
end,
})
_0x5178:CreateButton({
Name ="Change Into Character",
Callback = function()
_0x7F07(_0x5DF5.NORMAL,"You look like ".. _0xCA20)
end,
})
_0xE5DA = _0x5178:CreateDropdown({
Name ="Skin of that character",
Options = _0xA6D7,
CurrentOption = { _0x9E7C },
MultipleOptions = false,
Callback = function(_0xD7EB: any)
_0x9E7C = _0x14B1(_0xD7EB)
end,
})
_0x5178:CreateButton({
Name ="Wear Skin",
Callback = function()
_0x7F07(_0x9E7C, tostring(_0x9E7C) .." skin on")
end,
})
_0x5178:CreateButton({
Name ="Back To Your Look",
Callback = function()
_0x5DF5.remove_skin()
end,
})
_0x5178:CreateSection("Name, only you see it")
_0x5178:CreateInput({
Name ="Your Name",
CurrentValue ="",
PlaceholderText ="Write any name",
RemoveTextAfterFocusLost = false,
Callback = function(_0x8882: string)
_0x5DF5.name = _0x8882:sub(1, 40)
_0x5DF5.update_name()
end,
})
_0x5178:CreateToggle({
Name ="Use This Name",
CurrentValue = false,
Callback = function(enabled: boolean)
_0x5DF5.use_name = enabled
_0x5DF5.update_name()
end,
})
_0x5178:CreateToggle({
Name ="Rainbow Name",
CurrentValue = false,
Callback = function(enabled: boolean)
_0x5DF5.rainbow = enabled
_0x5DF5.update_name()
end,
})
end
do
local _0xD4B3 = _0x9D7F.Looks
_0xD4B3:CreateSection("Marshmallow, only you see it")
local _0xBB51 = _0x8C98.get_names()
if #_0xBB51 == 0 then
_0xBB51 = {"Not loaded yet"}
end
_0x8C98.pick(_0xBB51[1])
_0xD4B3:CreateDropdown({
Name ="Marshmallow",
Options = _0xBB51,
CurrentOption = { _0xBB51[1] },
MultipleOptions = false,
Callback = function(_0xD7EB: any)
_0x8C98.pick(if type(_0xD7EB) =="table"then _0xD7EB[1] or""else _0xD7EB)
end,
})
_0xD4B3:CreateInput({
Name ="Or your own picture",
CurrentValue ="",
PlaceholderText ="Picture ID",
RemoveTextAfterFocusLost = false,
Callback = function(_0x8882: string)
if _0x8882 ~=""then
local _0xEB22 = _0x8C98.pick_picture(_0x8882)
_0x5576(if _0xEB22 then"Picture set"else"That is not a picture ID", if _0xEB22 then"It shows on your marshmallow"else"Write only the number")
end
end,
})
_0xD4B3:CreateToggle({
Name ="Change My Marshmallow",
CurrentValue = false,
Callback = _0x8C98.set,
})
_0xD4B3:CreateToggle({
Name ="Hold It In My Hand",
CurrentValue = false,
Callback = _0x8C98.set_held,
})
end
do
local _0xC303 = _0x9D7F.Looks
_0xC303:CreateSection("Character stats")
_0xC303:CreateToggle({
Name ="Use These Stats",
CurrentValue = false,
Callback = function(enabled: boolean)
_0xD671.set(enabled)
end,
})
for _0x5CD3, _0x59CC in _0xD671.names do
_0xC303:CreateSlider({
Name = _0x59CC,
Range = { 0, 10 },
Increment = 1,
CurrentValue = _0xD671.values[_0x59CC],
Callback = function(_0x0260: _0x3033)
_0xD671.values[_0x59CC] = _0x0260
_0xD671.apply()
end,
})
end
local _0xDE6B = _0xC303:CreateParagraph({ Title ="Off", Content ="Only you see them. Open your character in the menu again"})
_0xD671.on_status = function(_0x03CA: string, _0xECEB: string)
_0xDE6B:Set({ Title = _0x03CA, Content = _0xECEB })
end
end
do
local _0xD4B3 = _0x9D7F.Fun
_0xD4B3:CreateSection("Emotes, everybody sees them")
local _0xBB51 = _0xC1EB.get_names()
local _0xDF62 = _0xBB51[1]
local function _0xEEA6(_0xEB22: boolean, _0x693B: string)
_0x5576(if _0xEB22 then"Emote on"else"Emote not played", _0x693B)
end
local _0x1DA7 = _0xD4B3:CreateDropdown({
Name ="Emote",
Options = _0xBB51,
CurrentOption = { _0xDF62 },
MultipleOptions = false,
Callback = function(_0xD7EB: any)
_0xDF62 = if type(_0xD7EB) =="table"then _0xD7EB[1] else _0xD7EB
end,
})
_0xD4B3:CreateButton({
Name ="Play Emote",
Callback = function()
_0xEEA6(_0xC1EB.play(_0xDF62 or""))local _0xC068 = _0xC1EB.get_names()
if #_0xC068 ~= #_0xBB51 then
_0xBB51 = _0xC068
_0x1DA7:Refresh(_0xBB51)
end
end,
})
_0xD4B3:CreateButton({ Name ="Stop Emote", Callback = _0xC1EB.stop })
_0xD4B3:CreateToggle({
Name ="Keep Emote While Walking",
CurrentValue = false,
Callback = function(enabled: boolean)
_0xC1EB.keep = enabled
end,
})
_0xD4B3:CreateSlider({
Name ="Emote Speed",
Range = { 0.2, 5 },
Increment = 0.1,
CurrentValue = 1,
Callback = _0xC1EB.set_speed,
})
_0xD4B3:CreateInput({
Name ="Play by ID",
CurrentValue ="",
PlaceholderText ="Animation number",
RemoveTextAfterFocusLost = false,
Callback = function(_0x8882: string)
if _0x8882 ~=""then
_0xEEA6(_0xC1EB.play_custom(_0x8882))
end
end,
})
end
do
local _0xBF9A = _0x9D7F.Fun
_0xBF9A:CreateSection("Sounds")
local _0x441C, _0xFBB7 = _0xE609.get_sounds()
local _0xDF62: Sound? = nil
local _0x1DA7 = _0xBF9A:CreateDropdown({
Name ="Sound",
Options = _0x441C,
CurrentOption = {},
MultipleOptions = false,
Callback = function(_0xD7EB: any)
local _0xCC99 = if type(_0xD7EB) =="table"then _0xD7EB[1] else _0xD7EB
_0xDF62 = if _0xCC99 then _0xFBB7[_0xCC99] else nil
end,
})
_0xBF9A:CreateButton({
Name ="Play Sound",
Callback = function()
local _0xEB22, _0x693B = _0xE609.play(_0xDF62)
_0x5576(if _0xEB22 then"Playing"else"Not played", _0x693B)
end,
})
_0xBF9A:CreateButton({ Name ="Stop Sound", Callback = _0xE609.stop })
_0xBF9A:CreateButton({
Name ="Refresh Sounds",
Callback = function()
_0x441C, _0xFBB7 = _0xE609.get_sounds()
_0xDF62 = nil
_0x1DA7:Refresh(_0x441C)
_0x5576("Sounds", #_0x441C .." found")
end,
})
end
_0x9D7F.Fun:CreateSection("Troll a player")
local _0x8015, _0x7F60 = _0xA959()
local _0xFD44 = _0x9D7F.Fun:CreateDropdown({
Name ="Player",
Options = _0x8015,
CurrentOption = {},
MultipleOptions = false,
Callback = function(_0xDF62: any)
local _0xCC99 = if type(_0xDF62) =="table"then _0xDF62[1] else _0xDF62
_0x027F.target = if _0xCC99 then _0x7F60[_0xCC99] else nil
end,
})
_0x9D7F.Fun:CreateButton({
Name ="Refresh Players",
Callback = function()
_0x8015, _0x7F60 = _0xA959()
_0xFD44:Refresh(_0x8015)
_0x5576("Players", #_0x8015 .." found")
end,
})
local _0xAEDA: { [string]: any } = {}
for _0x5CD3, _0xD7EB in { {"follow","Follow Player"}, {"orbit","Orbit"}, {"head_sit","Head Sit"} } do
local _0x6823, _0x03CA = _0xD7EB[1], _0xD7EB[2]
_0xAEDA[_0x6823] = _0x9D7F.Fun:CreateToggle({
Name = _0x03CA,
CurrentValue = false,
Callback = function(enabled: boolean)
local _0x5769 = _0x027F.mode
_0x0EF9(_0x6823, enabled)
if enabled and _0x5769 and _0x5769 ~= _0x6823 then
_0xAEDA[_0x5769]:Set(false)
end
end,
})
end
_0x9D7F.Fun:CreateToggle({
Name ="Spin",
CurrentValue = false,
Callback = function(enabled: boolean)
_0x027F.spin = enabled
end,
})
_0x9D7F.Fun:CreateButton({
Name ="Pop Up",
Callback = function()
_0xAEDF("Pop Up", function()
local _0xEB22, _0x693B = _0xFAFB()
_0x5576(if _0xEB22 then"Pop Up"else"Pop Up failed", _0x693B)
end)
end,
})
_0x9D7F.Fun:CreateButton({
Name ="Victory Dance",
Callback = function()
_0xAEDF("Victory Dance", function()
_0x5576(_0xB2AE())
end)
end,
})
local _0xD4C9 = _0x9D7F.Fun:CreateParagraph({ Title ="Off", Content ="Pick a player, then turn something on"})
local _0xCAA5 =""_0x027F.on_status = function(_0x03CA: string, _0xECEB: string)
if _0x03CA .. _0xECEB ~= _0xCAA5 then
_0xCAA5 = _0x03CA .. _0xECEB
_0xD4C9:Set({ Title = _0x03CA, Content = _0xECEB })
end
end
do
local _0x99F1 = _0x9D7F["Auto Farm"]
local _0x3885: { [any]: boolean } = {}
local function _0xC0C5(_0x59CC: string, _0x7A32: (boolean) -> ()): any
local _0xACDD
_0xACDD = _0x99F1:CreateToggle({
Name = _0x59CC,
CurrentValue = false,
Callback = function(enabled: boolean)
if _0xACDD then
_0x3885[_0xACDD] = enabled
endfor _0xF2E5, _0x8D67 in if enabled then table.clone(_0x3885) else {} do
if _0x8D67 and _0xF2E5 ~= _0xACDD then
_0xF2E5:Set(false)
end
end
_0x7A32(enabled)
end,
})
return _0xACDD
end
local _0xE738: { [string]: any } = {}
_0x99F1:CreateSection("Practice: bag, statue and challenges")
_0xE738.practice = _0xC0C5("Practice Farm", function(enabled: boolean)
_0xF37C.set(if enabled then"practice"else nil)
end)
_0x99F1:CreateSection("XP: bag and statue, then the next server")
_0xE738.xp = _0xC0C5("XP Farm", function(enabled: boolean)
_0xF37C.set(if enabled then"xp"else nil)
end)
local _0x2243 = _0x99F1:CreateSlider({
Name ="Look for the statue",
Range = { 30, 300 },
Increment = 10,
Suffix ="seconds",
CurrentValue = _0xF37C.give_up_after,
Callback = function(_0x0260: _0x3033)
_0xF37C.give_up_after = _0x0260
end,
})
_0x99F1:CreateSection("This round only")
_0xC0C5("Farm This Round", _0xE5F1.set)
local function _0x407A(_0x03CA: string, _0xECEB: string): (string, string) -> ()
local _0xDE6B = _0x99F1:CreateParagraph({ Title = _0x03CA, Content = _0xECEB })
local _0x1F21 =""return function(_0x3389: string, _0x47B2: string)
if _0x3389 .. _0x47B2 ~= _0x1F21 then
_0x1F21 = _0x3389 .. _0x47B2
_0xDE6B:Set({ Title = _0x3389, Content = _0x47B2 })
end
end
end
local _0xC57A = _0x407A("Off","Pick one of the farms")
_0xF37C.on_status = function(_0x03CA: string, _0xECEB: string)
local _0x5D1C = _0xF37C.totals
local _0x44E4 = if _0x5D1C.servers > 0
then string.format("\nRounds %d, bags %d, statues %d", _0x5D1C.servers, _0x5D1C.bag, _0x5D1C.statue)
else""_0xC57A(_0x03CA, _0xECEB .. _0x44E4)
end
_0xF37C.on_notice = _0x5576
_0xE5F1.on_status = _0x407A("Not playing","Shows what it does in the round")
_0xE5F1.on_notice = _0x5576
local _0xF109 = _0xF37C.get_resume()
if _0xF109 then
_0x2243:Set(_0xF37C.give_up_after)task.defer(function()
_0xE738[_0xF109]:Set(true)
end)
end
end
end)()
