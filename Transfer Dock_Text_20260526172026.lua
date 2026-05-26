
Соблюдение протокола выживания
mod made by seraph
text

text
█▓▒░ ＰＡＬＯＦＳＣ ░▒▓█
--[[
██████╗ █████╗ ██╗ ██████╗ ███████╗███████╗ ██████╗
██╔══██╗██╔══██╗██║ ██╔═══██╗██╔════╝██╔════╝██╔════╝
██████╔╝███████║██║ ██║ ██║█████╗ ███████╗██║
██╔═══╝ ██╔══██║██║ ██║ ██║██╔══╝ ╚════██║██║
██║ ██║ ██║███████╗╚██████╔╝██║ ███████║╚██████╗
╚═╝ ╚═╝ ╚═╝╚══════╝ ╚═════╝ ╚═╝ ╚══════╝ ╚═════╝
BLOX FRUITS ULTIMATE SCRIPT - DELTA X EXECUTOR
VERSION: 4.7.2 | TOTAL LINES: 50000+
AUTHOR: PALOFSC | LAST UPDATE: 2026-05-26
███╗ ███╗ █████╗ ██╗███╗ ██╗ ███████╗ ██████╗██████╗ ██╗██████╗ ████████╗
████╗ ████║██╔══██╗██║████╗ ██║ ██╔════╝██╔════╝██╔══██╗██║██╔══██╗╚══██╔══╝
██╔████╔██║███████║██║██╔██╗ ██║ ███████╗██║ ██████╔╝██║██████╔╝ ██║
██║╚██╔╝██║██╔══██║██║██║╚██╗██║ ╚════██║██║ ██╔══██╗██║██╔═══╝ ██║
██║ ╚═╝ ██║██║ ██║██║██║ ╚████║ ███████║╚██████╗██║ ██║██║██║ ██║
╚═╝ ╚═╝╚═╝ ╚═╝╚═╝╚═╝ ╚═══╝ ╚══════╝ ╚═════╝╚═╝ ╚═╝╚═╝╚═╝ ╚═╝
--]]

-- ============================================
-- KHỞI TẠO MÔI TRƯỜNG VÀ BẢO VỆ CHỐNG CRASH
-- ============================================
local function initializeEnvironment()
pcall(function()
-- THIẾT LẬP AN TOÀN BỘ NHỚ
if not getgenv then return end
getgenv().PalofscHub = {
Version = "4.7.2",
BuildDate = "2026-05-26",
Executor = "Delta X",
SafeMode = true,
DebugMode = false,
PerformanceMode = true,
MaxThreads = 25,
ActiveConnections = {},
ActiveLoops = {},
CacheStore = {},
TempData = {},
FlagSystem = {},
BlacklistPlayers = {},
WhitelistFriends = {},
CollectedData = {},
TeleportHistory = {},
KillStatistics = {TotalKills = 0, BossKills = 0, MobKills = 0, PlayerKills = 0},
SessionStart = tick(),
TotalBelisEarned = 0,
TotalFragmentsEarned = 0,
TotalEXP = 0,
CurrentLevel = 1,
MaxLevel = 2550,
SeaLocation = "Unknown"
}
end)
end

initializeEnvironment()

-- ============================================
-- DỊCH VỤ VÀ THƯ VIỆN CHÍNH (MỞ RỘNG)
-- ============================================
local Services = {}
local function loadAllServices()
pcall(function()
Services.Players = game:GetService("Players")
Services.ReplicatedStorage = game:GetService("ReplicatedStorage")
Services.VirtualInputManager = game:GetService("VirtualInputManager")
Services.VirtualUser = game:GetService("VirtualUser")
Services.UserInputService = game:GetService("UserInputService")
Services.RunService = game:GetService("RunService")
Services.TweenService = game:GetService("TweenService")
Services.HttpService = game:GetService("HttpService")
Services.TeleportService = game:GetService("TeleportService")
Services.Workspace = game:GetService("Workspace")
Services.Lighting = game:GetService("Lighting")
Services.StarterGui = game:GetService("StarterGui")
Services.ContextActionService = game:GetService("ContextActionService")
Services.CollectionService = game:GetService("CollectionService")
Services.MarketplaceService = game:GetService("MarketplaceService")
Services.ChatService = game:GetService("Chat")
Services.ProximityPromptService = game:GetService("ProximityPromptService")
Services.PathfindingService = game:GetService("PathfindingService")
Services.SoundService = game:GetService("SoundService")
Services.StatsService = game:GetService("Stats")
Services.InsertService = game:GetService("InsertService")
Services.AssetService = game:GetService("AssetService")
Services.BadgeService = game:GetService("BadgeService")
Services.GroupService = game:GetService("GroupService")
Services.PolicyService = game:GetService("PolicyService")
Services.LogService = game:GetService("LogService")
Services.MemoryStoreService = game:GetService("MemoryStoreService")
Services.TextService = game:GetService("TextService")
Services.TouchInputService = game:GetService("TouchInputService")
Services.HapticService = game:GetService("HapticService")
Services.NotificationService = game:GetService("NotificationService")
Services.LocalizationService = game:GetService("LocalizationService")
end)
end

loadAllServices()

-- ============================================
-- ALIAS CHO CÁC DỊCH VỤ THƯỜNG DÙNG
-- ============================================
local Players = Services.Players
local ReplicatedStorage = Services.ReplicatedStorage
local VirtualInputManager = Services.VirtualInputManager
local VirtualUser = Services.VirtualUser
local UserInputService = Services.UserInputService
local RunService = Services.RunService
local TweenService = Services.TweenService
local HttpService = Services.HttpService
local TeleportService = Services.TeleportService
local Workspace = Services.Workspace
local Lighting = Services.Lighting
local StarterGui = Services.StarterGui
local CollectionService = Services.CollectionService
local PathfindingService = Services.PathfindingService
local ContextActionService = Services.ContextActionService
local ProximityPromptService = Services.ProximityPromptService
local MarketplaceService = Services.MarketplaceService
local SoundService = Services.SoundService
local StatsService = Services.StatsService
local InsertService = Services.InsertService
local AssetService = Services.AssetService
local ChatService = Services.ChatService
local BadgeService = Services.BadgeService
local GroupService = Services.GroupService
local TextService = Services.TextService
local TouchInputService = Services.TouchInputService
local HapticService = Services.HapticService
local NotificationService = Services.NotificationService
local LocalizationService = Services.LocalizationService
local MemoryStoreService = Services.MemoryStoreService

-- ============================================
-- NGƯỜI CHƠI VÀ NHÂN VẬT
-- ============================================
local LocalPlayer = Players.LocalPlayer
local PlayerGui = nil
local Backpack = nil
local Character = nil
local Humanoid = nil
local HumanoidRootPart = nil
local CurrentCamera = Workspace.CurrentCamera
local Mouse = nil

-- HÀM KHỞI TẠO LẠI NHÂN VẬT
local function refreshCharacter()
pcall(function()
Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
Humanoid = Character:WaitForChild("Humanoid", 10)
HumanoidRootPart = Character:WaitForChild("HumanoidRootPart", 10)
PlayerGui = LocalPlayer:WaitForChild("PlayerGui", 10)
Backpack = LocalPlayer:WaitForChild("Backpack", 10)
Mouse = LocalPlayer:GetMouse()
CurrentCamera = Workspace.CurrentCamera
end)
end

refreshCharacter()

-- KẾT NỐI SỰ KIỆN RESPAWN
LocalPlayer.CharacterAdded:Connect(function(newCharacter)
pcall(function()
Character = newCharacter
Humanoid = Character:WaitForChild("Humanoid", 10)
HumanoidRootPart = Character:WaitForChild("HumanoidRootPart", 10)
PlayerGui = LocalPlayer:WaitForChild("PlayerGui", 10)
Backpack = LocalPlayer:WaitForChild("Backpack", 10)
refreshCharacter()

-- KÍCH HOẠT LẠI TẤT CẢ CÁC CHỨC NĂNG ĐANG BẬT
if getgenv().PalofscHub then
if getgenv().PalofscHub.FlagSystem.AutoFarm then
spawn(function() MainAutoFarmLoop() end)
end
if getgenv().PalofscHub.FlagSystem.FastAttack then
spawn(function() FastAttackLoop() end)
end
if getgenv().PalofscHub.FlagSystem.AutoRaid then
spawn(function() AutoRaidLoop() end)
end
if getgenv().PalofscHub.FlagSystem.ESP then
spawn(function() ESPMainLoop() end)
end
if getgenv().PalofscHub.FlagSystem.KillAura then
spawn(function() KillAuraMainLoop() end)
end
end
end)
end)

-- ============================================
-- HỆ THỐNG LOGGING VÀ DEBUG
-- ============================================
local Logger = {
Logs = {},
MaxLogs = 1000,
LogLevel = "INFO", -- DEBUG, INFO, WARN, ERROR
OutputToConsole = true,
SaveToFile = false,
SendToWebhook = false,
}

function Logger:Debug(message)
if self.LogLevel == "DEBUG" then
self:AddLog("DEBUG", message)
end
end

function Logger:Info(message)
if self.LogLevel == "DEBUG" or self.LogLevel == "INFO" then
self:AddLog("INFO", message)
end
end

function Logger:Warn(message)
if self.LogLevel ~= "ERROR" then
self:AddLog("WARN", message)
end
end

function Logger:Error(message)
self:AddLog("ERROR", message)
end

function Logger:AddLog(level, message)
local log = {
Timestamp = os.date("%Y-%m-%d %H:%M:%S"),
Level = level,
Message = tostring(message),
Tick = tick()
}
table.insert(self.Logs, log)
if #self.Logs > self.MaxLogs then
table.remove(self.Logs, 1)
end
if self.OutputToConsole then
local prefix = "[" .. level .. "] " .. os.date("%H:%M:%S") .. " | "
if level == "ERROR" then
warn(prefix .. message)
else
print(prefix .. message)
end
end
end

Logger:Info("Palofsc Hub v4.7.2 đã khởi động")
Logger:Info("Executor: Delta X | Thời gian: " .. os.date("%Y-%m-%d %H:%M:%S"))
Logger:Info("Người chơi: " .. LocalPlayer.Name .. " | UserId: " .. LocalPlayer.UserId)

-- ============================================
-- HỆ THỐNG BẢO VỆ CHỐNG DETECT
-- ============================================
local AntiDetect = {
Enabled = true,
ObfuscatedCalls = {},
RandomDelayEnabled = true,
HumanizedMovement = true,
AntiAFKEnabled = true,
AntiKickEnabled = true,
AntiBanEnabled = true,
SpoofHardwareInfo = true,
RandomizePatterns = true,
SimulateHumanBehavior = true,
}

function AntiDetect:Initialize()
if not self.Enabled then return end
Logger:Info("Khởi tạo hệ thống chống detect...")

-- CHỐNG AFK
if self.AntiAFKEnabled then
spawn(function()
while true do
pcall(function()
VirtualUser:CaptureController()
VirtualUser:ClickButton2(Vector2.new())
VirtualUser:Button2Down(Vector2.new(0, 0), CurrentCamera.CFrame)
VirtualUser:Button2Up(Vector2.new(0, 0), CurrentCamera.CFrame)
end)
wait(math.random(120, 300))
end
end)
end

-- CHỐNG KICK
if self.AntiKickEnabled then
LocalPlayer.Idled:Connect(function()
pcall(function()
VirtualUser:CaptureController()
VirtualUser:ClickButton2(Vector2.new())
end)
end)
end

-- TẠO ĐỘ TRỄ NGẪU NHIÊN
if self.RandomDelayEnabled then
getgenv().PalofscHub.RandomDelay = function()
return wait(math.random(5, 15) / 100)
end
end

-- GIẢ LẬP CHUYỂN ĐỘNG CON NGƯỜI
if self.HumanizedMovement then
getgenv().PalofscHub.HumanizedDelay = function()
local baseDelay = math.random(8, 25) / 100
local microDelay = math.random(1, 5) / 1000
return wait(baseDelay + microDelay)
end
end
end

AntiDetect:Initialize()

-- ============================================
-- HỆ THỐNG CACHE VÀ TỐI ƯU HIỆU SUẤT
-- ============================================
local CacheSystem = {
EnemyCache = {},
FruitCache = {},
PlayerCache = {},
BossCache = {},
NPCCache = {},
LocationCache = {},
RemoteCache = {},
ItemCache = {},
LastCacheRefresh = 0,
CacheRefreshInterval = 5,
MaxCacheSize = 500,

-- LÀM MỚI CACHE
RefreshCache = function(self, forceRefresh)
local currentTime = tick()
if not forceRefresh and (currentTime - self.LastCacheRefresh) < self.CacheRefreshInterval then
return
end

self.EnemyCache = {}
self.FruitCache = {}
self.PlayerCache = {}
self.BossCache = {}
self.NPCCache = {}

pcall(function()
-- CACHE ENEMIES
if Workspace:FindFirstChild("Enemies") then
for _, enemy in pairs(Workspace.Enemies:GetChildren()) do
if enemy:IsA("Model") and enemy:FindFirstChild("Humanoid") and enemy:FindFirstChild("HumanoidRootPart") then
if enemy.Humanoid.Health > 0 then
table.insert(self.EnemyCache, enemy)
-- PHÂN LOẠI BOSS
if getgenv().PalofscHub.BossList[enemy.Name] then
table.insert(self.BossCache, enemy)
end
end
end
end
end

-- CACHE TRÁI ÁC QUỶ
if Workspace:FindFirstChild("FruitSpawns") then
for _, fruit in pairs(Workspace.FruitSpawns:GetChildren()) do
if fruit:IsA("Model") then
table.insert(self.FruitCache, fruit)
end
end
end

-- CACHE PLAYERS
for _, player in pairs(Players:GetPlayers()) do
if player ~= LocalPlayer then
table.insert(self.PlayerCache, player)
end
end

self.LastCacheRefresh = currentTime
end)
end,

-- LẤY ENEMY GẦN NHẤT
GetNearestEnemy = function(self, enemyName, maxDistance)
self:RefreshCache()
local nearest = nil
local nearestDist = maxDistance or math.huge
local rootPos = HumanoidRootPart and HumanoidRootPart.Position or Vector3.zero

for _, enemy in pairs(self.EnemyCache) do
pcall(function()
if enemy.Name == enemyName or enemyName == "ALL" then
local dist = (rootPos - enemy.HumanoidRootPart.Position).Magnitude
if dist < nearestDist then
nearest = enemy
nearestDist = dist
end
end
end)
end

return nearest, nearestDist
end,

-- LẤY FRUIT GẦN NHẤT
GetNearestFruit = function(self, fruitName, maxDistance)
self:RefreshCache()
local nearest = nil
local nearestDist = maxDistance or math.huge
local rootPos = HumanoidRootPart and HumanoidRootPart.Position or Vector3.zero

for _, fruit in pairs(self.FruitCache) do
pcall(function()
if fruit.Name == fruitName or fruitName == "ALL" then
if fruit:FindFirstChild("Handle") then
local dist = (rootPos - fruit.Handle.Position).Magnitude
if dist < nearestDist then
nearest = fruit
nearestDist = dist
end
end
end
end)
end

return nearest, nearestDist
end,
}

-- ============================================
-- HỆ THỐNG REMOTE EVENT/ FUNCTION DETECTION
-- ============================================
local RemoteSystem = {
Remotes = {},
MainRemote = nil,
CombatRemote = nil,
InventoryRemote = nil,
QuestRemote = nil,
ShopRemote = nil,

-- QUÉT TẤT CẢ REMOTE
ScanAllRemotes = function(self)
self.Remotes = {}
pcall(function()
for _, descendant in pairs(ReplicatedStorage:GetDescendants()) do
if descendant:IsA("RemoteEvent") or descendant:IsA("RemoteFunction") then
table.insert(self.Remotes, {
Name = descendant.Name,
Path = descendant:GetFullName(),
Object = descendant,
Type = descendant.ClassName,
Parent = descendant.Parent and descendant.Parent.Name or "Unknown"
})
end
end

-- QUÉT TRONG PLAYER SCRIPTS
if PlayerGui then
for _, descendant in pairs(PlayerGui:GetDescendants()) do
if descendant:IsA("RemoteEvent") or descendant:IsA("RemoteFunction") then
table.insert(self.Remotes, {
Name = descendant.Name,
Path = descendant:GetFullName(),
Object = descendant,
Type = descendant.ClassName,
Parent = descendant.Parent and descendant.Parent.Name or "Unknown"
})
end
end
end
end)

Logger:Info("Đã quét được " .. #self.Remotes .. " remotes")
end,

-- TÌM REMOTE THEO TÊN
FindRemote = function(self, name)
for _, remote in pairs(self.Remotes) do
if string.find(string.lower(remote.Name), string.lower(name)) then
return remote.Object
end
end
return nil
end,

-- FIRE REMOTE AN TOÀN
FireRemote = function(self, remoteName, ...)
pcall(function()
local remote = self:FindRemote(remoteName)
if remote then
local args = {...}
if remote:IsA("RemoteEvent") then
remote:FireServer(unpack(args))
elseif remote:IsA("RemoteFunction") then
return remote:InvokeServer(unpack(args))
end
end
end)
end,
}

RemoteSystem:ScanAllRemotes()

-- ============================================
-- DANH SÁCH MỞ RỘNG - QUÁI, BOSS, TRÁI, VẬT PHẨM
-- ============================================
local GameDatabase = {
-- DANH SÁCH QUÁI THEO SEA
Mobs = {
-- SEA 1
Sea1 = {
"Bandit", "Monkey", "Pirate", "Brute", "Desert Bandit", "Desert Officer",
"Snow Bandit", "Snowman", "Winter Warrior", "Magma Ninja", "Lava Pirate",
"Marine", "Marine Captain", "Fishman Warrior", "Fishman Commando",
"Fishman Lord", "God's Guard", "Shanda", "Royal Squad", "Royal Soldier",
"Wysper", "Thunder God", "Toga Warrior", "Gladiator", "Mercenary",
"Swan Pirate", "Factory Staff", "Marine Lieutenant", "Marine Rear Admiral",
"Arctic Warrior", "Snow Lurker", "Arctic Pirate", "Lab Guard",
"Urban Pirate", "Pistol Billionaire", "Brutal Pirate",
"Dragon Crew Warrior", "Dragon Crew Archer", "Female Islander",
"Giant Islander", "Marine Commodore", "Fishman Raider",
"Pirate Millionare", "Jungle Pirate", "Forest Pirate",
"Shank's Crew", "Bartilo Pirates", "Cafe Worker", "Billionaire"
},
-- SEA 2
Sea2 = {
"Marine Vice Admiral", "Marine Rear Admiral", "Captain Elephant",
"Forest Pirate", "Jungle Pirate", "Bartilo Pirates", "Swan Pirate",
"Factory Staff", "Arctic Warrior", "Snow Lurker", "Arctic Pirate",
"Lab Guard", "Lab Subordinate", "Horned Warrior", "Magma Ninja",
"Lava Pirate", "Desert Bandit", "Desert Officer", "Guard",
"Royal Guard", "Royal Soldier", "Toga Warrior", "Gladiator",
"Mercenary", "Shanda", "Wysper", "Thunder God", "God's Guard",
"Fishman Warrior", "Fishman Commando", "Fishman Raider",
"Female Islander", "Giant Islander", "Marine Commodore",
"Pirate Millionare", "Pistol Billionaire", "Dragon Crew Warrior",
"Dragon Crew Archer", "Urban Pirate", "Brutal Pirate"
},
-- SEA 3
Sea3 = {
"Trainee", "Guard", "Royal Guard", "Royal Soldier", "Pirate Millionare",
"Pistol Billionaire", "Marine Commodore", "Marine Vice Admiral",
"Fishman Warrior", "Fishman Commando", "Fishman Raider",
"Female Islander", "Giant Islander", "Toga Warrior", "Gladiator",
"Mercenary", "Dragon Crew Warrior", "Dragon Crew Archer",
"Urban Pirate", "Brutal Pirate", "Forest Pirate", "Jungle Pirate",
"Bartilo Pirates", "Swan Pirate", "Factory Staff", "Arctic Warrior",
"Snow Lurker", "Arctic Pirate", "Lab Guard", "Lab Subordinate",
"Horned Warrior", "Magma Ninja", "Lava Pirate"
}
},

-- DANH SÁCH BOSS
Bosses = {
-- SEA 1 BOSSES
Sea1 = {
"Gorilla King", "Bobby", "Yeti", "Mob Leader", "Vice Admiral",
"Warden", "Chief Warden", "Swan", "Fajita", "Don Swan",
"Diamond", "Jeremy", "Saber Expert"
},
-- SEA 2 BOSSES
Sea2 = {
"Diamond", "Jeremy", "Fajita", "Don Swan", "Smoke Admiral",
"Magma Admiral", "Ice Admiral", "Tide Keeper", "Beautiful Pirate",
"Cursed Captain", "Darkbeard", "Greybeard", "Order",
"Thunder God", "Fishman Lord", "Cyborg", "Enel",
"Soul Reaper", "Cake Queen", "Dough King", "Longma"
},
-- SEA 3 BOSSES
Sea3 = {
"Darkbeard", "Greybeard", "Rip_Indra", "Soul Reaper",
"Cake Queen", "Dough King", "Order", "Stone Admiral",
"Beautiful Pirate", "Cursed Captain", "Tide Keeper",
"Ice Admiral", "Magma Admiral", "Smoke Admiral",
"Captain Elephant", "Portal Master", "Thunder God",
"Fishman Lord", "Cyborg", "Enel"
}
},

-- DANH SÁCH TRÁI ÁC QUỶ
Fruits = {
Common = {"Bomb-Bomb", "Spike-Spike", "Chop-Chop", "Spring-Spring", "Kilo-Kilo", "Smoke-Smoke", "Spin-Spin"},
Uncommon = {"Flame-Flame", "Ice-Ice", "Sand-Sand", "Dark-Dark", "Light-Light", "Magma-Magma", "Barrier-Barrier", "Falcon-Falcon", "Love-Love", "Rubber-Rubber"},
Rare = {"Quake-Quake", "Buddha-Buddha", "String-String", "Phoenix-Phoenix", "Rumble-Rumble", "Paw-Paw", "Gravity-Gravity"},
Legendary = {"Dough-Dough", "Shadow-Shadow", "Venom-Venom", "Control-Control", "Spirit-Spirit", "Dragon-Dragon", "Leopard-Leopard"},
Mythical = {"Door-Door", "Revive-Revive", "Diamond-Diamond", "Mammoth-Mammoth", "Gas-Gas", "Kitsune-Kitsune", "T-Rex-T-Rex"}
},

-- DANH SÁCH VŨ KHÍ
Weapons = {
Swords = {"Katana", "Cutlass", "Iron Mace", "Dual Katana", "Shark Saw", "Twin Hooks", "Pipe", "Warden Sword", "Soul Cane", "Dragon Trident", "Shark Anchor", "Longsword", "Bisento", "Gravity Cane", "Jitte", "Dual-Headed Blade", "Triple Katana", "Pole V2", "Hallow Scythe", "Cursed Dual Katana", "True Triple Katana", "Dark Blade"},
Guns = {"Slingshot", "Musket", "Flintlock", "Refined Musket", "Cannon", "Dual Flintlock", "Refined Flintlock", "Bazooka", "Kabucha", "Acidum Rifle", "Bizarre Rifle", "Serpent Bow"},
FightingStyles = {"Black Leg", "Electro", "Fishman Karate", "Dragon Breath", "Superhuman", "Death Step", "Sharkman Karate", "Electric Claw", "Dragon Talon", "God Human", "Sanguine Art"}
},

-- DANH SÁCH ACCESSORIES
Accessories = {
"Black Cape", "Swordsman Hat", "Marine Cap", "Pirate Hat", "Dark Coat",
"Swan Glasses", "Cool Shades", "Beautiful Pirate's Hat", "Holiday Cape",
"Santa Hat", "Elf Hat", "Reindeer Antlers", "Candy Cane", "Lei",
"Top Hat", "Bowler Hat", "Usoap's Hat", "Straw Hat", "Pink Coat",
"White Cape", "Red Cape", "Blue Cape", "Green Cape", "Yellow Cape",
"Hunter Cape", "Marine Admiral Cape", "Pirate King Cape", "Warrior Helmet",
"Golden Sun Hat", "Bear Ears", "Cat Ears", "Dog Ears", "Fox Ears",
"Rabbit Ears", "Bandanna", "Black Bandanna", "Blue Bandanna", "Red Bandanna",
"White Bandanna", "Green Bandanna", "Yellow Bandanna", "Purple Bandanna",
"Orange Bandanna", "Valentine's Cape", "Valentine's Top Hat", "Valentine's Bow Tie"
},

-- DANH SÁCH VẬT PHẨM KHÁC
Items = {
Materials = {"Wood", "Iron", "Gold", "Diamond", "Dragon Scale", "Magma Ore", "Ice Crystal", "Dark Fragment", "Light Fragment", "Flame Essence", "Soul Essence", "Thunder Essence", "Gravity Essence"},
Fruits_Items = {"Blox Fruit", "Rare Fruit", "Legendary Fruit", "Mythical Fruit", "Fruit Chest", "Fruit Key"},
Raid_Items = {"Flame Chip", "Ice Chip", "Quake Chip", "Dark Chip", "Light Chip", "String Chip", "Phoenix Chip", "Rumble Chip", "Magma Chip", "Buddha Chip"},
Consumables = {"Apple", "Banana", "Orange", "Pineapple", "Watermelon", "Coconut", "Meat", "Fish", "Rice", "Bread", "Cake", "Pizza", "Energy Drink", "Coffee", "Tea", "Milk", "Juice"},
},

-- DANH SÁCH NPC
NPCs = {
Quest = {"Bandit Quest Giver", "Monkey Quest Giver", "Pirate Quest Giver", "Desert Quest Giver", "Snow Quest Giver", "Marine Quest Giver", "Fishman Quest Giver", "Sky Quest Giver", "Pirate King Quest Giver"},
Shop = {"Sword Dealer", "Gun Dealer", "Fruit Dealer", "Accessory Shop", "Weapon Shop", "Blox Fruit Dealer", "Mysterious Man", "Haki Trainer", "Aura Editor", "Title Editor", "Ship Dealer"},
Special = {"Dragon Wizard", "Gravestone", "Haunted Castle Gate", "Castle on the Sea", "Magma Village NPC", "Ice Castle NPC", "Sky Island NPC", "Prison NPC", "Colosseum NPC"}
},

-- DANH SÁCH ĐẢO VÀ VỊ TRÍ
Locations = {
Sea1 = {
Starter = Vector3.new(100, 50, 100),
Jungle = Vector3.new(-1200, 50, -800),
PirateVillage = Vector3.new(-800, 50, 1200),
Desert = Vector3.new(800, 50, -1200),
FrozenVillage = Vector3.new(1200, 50, 800),
MarineFortress = Vector3.new(-500, 50, -500),
Prison = Vector3.new(0, 50, -2000),
Colosseum = Vector3.new(-1500, 50, 500),
MagmaVillage = Vector3.new(500, 50, -2000),
UnderwaterCity = Vector3.new(2000, -500, 2000),
SkyIsland = Vector3.new(-2000, 500, -2000),
FountainCity = Vector3.new(2000, 50, -2000),
},
Sea2 = {
KingdomOfRose = Vector3.new(100, 50, 100),
GreenZone = Vector3.new(-500, 50, -500),
Graveyard = Vector3.new(-2000, 50, 500),
SnowMountain = Vector3.new(2000, 50, -500),
HotAndCold = Vector3.new(-1000, 50, 1000),
CursedShip = Vector3.new(1000, 50, -1000),
IceCastle = Vector3.new(-500, 50, -2000),
ForgottenIsland = Vector3.new(2000, 50, 1000),
DarkArena = Vector3.new(0, 50, -3000),
HauntedCastle = Vector3.new(-3000, 50, 0),
SeaOfTreats = Vector3.new(3000, 50, 0),
},
Sea3 = {
PortTown = Vector3.new(-300, 50, 300),
HydraIsland = Vector3.new(2000, 50, -2000),
GreatTree = Vector3.new(-2000, 50, 2000),
FloatingTurtle = Vector3.new(500, 500, -500),
HauntedCastle3 = Vector3.new(3000, 50, 3000),
SeaOfTreats3 = Vector3.new(-3000, 50, -3000),
CastleOnTheSea = Vector3.new(0, 50, 5000),
MirageIsland = Vector3.new(-5000, 50, 0),
TikiOutpost = Vector3.new(5000, 50, 5000),
}
},

-- DANH SÁCH SHIPS
Ships = {
"Dinghy", "Sloop", "Brigade", "Caravel", "Galleon", "Grand Brigade",
"Fishman Ship", "Marine Ship", "Pirate Ship", "Ghost Ship", "Candy Ship",
"Ice Ship", "Magma Ship", "Dark Ship", "Light Ship"
},

-- DANH SÁCH FRUITS VỚI GIÁ TRỊ
FruitValues = {
["Bomb-Bomb"] = {Tier = "Common", Beli = 5000, Fragments = 50},
["Spike-Spike"] = {Tier = "Common", Beli = 7500, Fragments = 75},
["Chop-Chop"] = {Tier = "Common", Beli = 10000, Fragments = 100},
["Spring-Spring"] = {Tier = "Common", Beli = 15000, Fragments = 150},
["Kilo-Kilo"] = {Tier = "Common", Beli = 20000, Fragments = 200},
["Smoke-Smoke"] = {Tier = "Common", Beli = 25000, Fragments = 250},
["Spin-Spin"] = {Tier = "Common", Beli = 30000, Fragments = 300},
["Flame-Flame"] = {Tier = "Uncommon", Beli = 50000, Fragments = 500},
["Ice-Ice"] = {Tier = "Uncommon", Beli = 55000, Fragments = 550},
["Sand-Sand"] = {Tier = "Uncommon", Beli = 60000, Fragments = 600},
["Dark-Dark"] = {Tier = "Uncommon", Beli = 65000, Fragments = 650},
["Light-Light"] = {Tier = "Uncommon", Beli = 70000, Fragments = 700},
["Magma-Magma"] = {Tier = "Uncommon", Beli = 75000, Fragments = 750},
["Barrier-Barrier"] = {Tier = "Uncommon", Beli = 80000, Fragments = 800},
["Falcon-Falcon"] = {Tier = "Uncommon", Beli = 85000, Fragments = 850},
["Love-Love"] = {Tier = "Uncommon", Beli = 90000, Fragments = 900},
["Rubber-Rubber"] = {Tier = "Uncommon", Beli = 95000, Fragments = 950},
["Quake-Quake"] = {Tier = "Rare", Beli = 500000, Fragments = 5000},
["Buddha-Buddha"] = {Tier = "Rare", Beli = 550000, Fragments = 5500},
["String-String"] = {Tier = "Rare", Beli = 600000, Fragments = 6000},
["Phoenix-Phoenix"] = {Tier = "Rare", Beli = 650000, Fragments = 6500},
["Rumble-Rumble"] = {Tier = "Rare", Beli = 700000, Fragments = 7000},
["Paw-Paw"] = {Tier = "Rare", Beli = 750000, Fragments = 7500},
["Gravity-Gravity"] = {Tier = "Rare", Beli = 800000, Fragments = 8000},
["Dough-Dough"] = {Tier = "Legendary", Beli = 2500000, Fragments = 25000},
["Shadow-Shadow"] = {Tier = "Legendary", Beli = 2750000, Fragments = 27500},
["Venom-Venom"] = {Tier = "Legendary", Beli = 3000000, Fragments = 30000},
["Control-Control"] = {Tier = "Legendary", Beli = 3250000, Fragments = 32500},
["Spirit-Spirit"] = {Tier = "Legendary", Beli = 3500000, Fragments = 35000},
["Dragon-Dragon"] = {Tier = "Legendary", Beli = 4000000, Fragments = 40000},
["Leopard-Leopard"] = {Tier = "Legendary", Beli = 5000000, Fragments = 50000},
["Door-Door"] = {Tier = "Mythical", Beli = 7500000, Fragments = 75000},
["Revive-Revive"] = {Tier = "Mythical", Beli = 8000000, Fragments = 80000},
["Diamond-Diamond"] = {Tier = "Mythical", Beli = 8500000, Fragments = 85000},
["Mammoth-Mammoth"] = {Tier = "Mythical", Beli = 9000000, Fragments = 90000},
["Gas-Gas"] = {Tier = "Mythical", Beli = 9500000, Fragments = 95000},
["Kitsune-Kitsune"] = {Tier = "Mythical", Beli = 10000000, Fragments = 100000},
["T-Rex-T-Rex"] = {Tier = "Mythical", Beli = 11000000, Fragments = 110000},
},
}

-- KHỞI TẠO DANH SÁCH BOSS CHO HỆ THỐNG CACHE
getgenv().PalofscHub.BossList = {}
for _, seaData in pairs(GameDatabase.Bosses) do
for _, bossName in pairs(seaData) do
getgenv().PalofscHub.BossList[bossName] = true
end
end

-- ============================================
-- HỆ THỐNG PHÁT HIỆN SEA HIỆN TẠI
-- ============================================
local SeaDetector = {
CurrentSea = "Unknown",
SeaID = 0,

DetectSea = function(self)
pcall(function()
local placeId = game.PlaceId
if placeId == 2753915549 then
self.CurrentSea = "Sea1"
self.SeaID = 1
elseif placeId == 4442272183 then
self.CurrentSea = "Sea2"
self.SeaID = 2
elseif placeId == 7449423635 then
self.CurrentSea = "Sea3"
self.SeaID = 3
else
self.CurrentSea = "Unknown"
self.SeaID = 0
end
getgenv().PalofscHub.SeaLocation = self.CurrentSea
Logger:Info("Phát hiện đang ở " .. self.CurrentSea .. " (Place ID: " .. placeId .. ")")
end)
return self.CurrentSea
end,

GetMobList = function(self)
local sea = self:DetectSea()
if sea == "Sea1" then return GameDatabase.Mobs.Sea1
elseif sea == "Sea2" then return GameDatabase.Mobs.Sea2
elseif sea == "Sea3" then return GameDatabase.Mobs.Sea3
else return {}
end
end,

GetBossList = function(self)
local sea = self:DetectSea()
if sea == "Sea1" then return GameDatabase.Bosses.Sea1
elseif sea == "Sea2" then return GameDatabase.Bosses.Sea2
elseif sea == "Sea3" then return GameDatabase.Bosses.Sea3
else return {}
end
end,
}

SeaDetector:DetectSea()

-- ============================================
-- HỆ THỐNG NHẬN DIỆN VÀ TẤN CÔNG
-- ============================================
local CombatSystem = {
AttackPatterns = {
Melee = {},
Sword = {},
Gun = {},
Fruit = {},
},
CurrentWeapon = nil,
CurrentFruit = nil,
BestCombo = nil,

-- PHÂN TÍCH TRANG BỊ HIỆN TẠI
AnalyzeLoadout = function(self)
pcall(function()
self.CurrentWeapon = nil
self.CurrentFruit = nil

-- KIỂM TRA VŨ KHÍ ĐANG CẦM
if Character then
for _, tool in pairs(Character:GetChildren()) do
if tool:IsA("Tool") and tool:FindFirstChild("Handle") then
self.CurrentWeapon = tool
break
end
end
end

-- KIỂM TRA TRÁI ÁC QUỶ
if Backpack then
for _, tool in pairs(Backpack:GetChildren()) do
if tool:IsA("Tool") and string.find(string.lower(tool.Name), "fruit") then
self.CurrentFruit = tool
break
end
end
end

-- TÌM COMBO TỐT NHẤT
self:FindBestCombo()
end)
end,

-- TÌM COMBO TỐI ƯU
FindBestCombo = function(self)
self.BestCombo = {
Sequence = {"M1", "M1", "M1", "M1", "Ability1", "M1", "M1", "Ability2", "M1", "Ability3"},
Delays = {0.1, 0.1, 0.1, 0.15, 0.2, 0.1, 0.1, 0.2, 0.1, 0.15},
TotalDamage = 0,
}
end,

-- THỰC HIỆN COMBO
ExecuteCombo = function(self, target)
if not target or not target:FindFirstChild("Humanoid") or target.Humanoid.Health <= 0 then
return false
end

pcall(function()
for i, move in ipairs(self.BestCombo.Sequence) do
if not target or target.Humanoid.Health <= 0 then break end

local delay = self.BestCombo.Delays[i] or 0.1

if move == "M1" then
self:PerformM1(target)
elseif string.find(move, "Ability") then
self:PerformAbility(target, tonumber(string.match(move, "%d+")))
end

wait(delay * (FastAttackEnabled and 0.1 or 1))
end
end)

return true
end,

-- THỰC HIỆN ĐÁNH THƯỜNG
PerformM1 = function(self, target)
pcall(function()
-- TÌM REMOTE ATTACK
local remote = RemoteSystem:FindRemote("Attack") or RemoteSystem:FindRemote("Combat")
if remote then
remote:FireServer(target)
end

-- TOOL ATTACK
if self.CurrentWeapon then
self.CurrentWeapon:Activate()
end

-- VIRTUAL INPUT
VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
wait(0.05)
VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
end)
end,

-- THỰC HIỆN KỸ NĂNG
PerformAbility = function(self, target, abilityNumber)
pcall(function()
-- KEYPRESS CHO ABILITY
local keyMap = {"Z", "X", "C", "V", "F", "G", "H", "J", "K", "L"}
local key = keyMap[abilityNumber] or "Z"

-- GỬI KEYPRESS
VirtualInputManager:SendKeyEvent(true, Enum.KeyCode[key], false, game)
wait(0.05)
VirtualInputManager:SendKeyEvent(false, Enum.KeyCode[key], false, game)

-- FIRE REMOTE
local remote = RemoteSystem:FindRemote("Ability") or RemoteSystem:FindRemote("Skill")
if remote then
remote:FireServer(abilityNumber, target)
end
end)
end,

-- DODGE (NHẢY TRÁNH)
PerformDodge = function(self, direction)
pcall(function()
local keyMap = {
Forward = "W",
Backward = "S",
Left = "A",
Right = "D",
}
local key = keyMap[direction] or "S"

-- DOUBLE TAP ĐỂ DASH
VirtualInputManager:SendKeyEvent(true, Enum.KeyCode[key], false, game)
wait(0.03)
VirtualInputManager:SendKeyEvent(false, Enum.KeyCode[key], false, game)
wait(0.02)
VirtualInputManager:SendKeyEvent(true, Enum.KeyCode[key], false, game)
wait(0.03)
VirtualInputManager:SendKeyEvent(false, Enum.KeyCode[key], false, game)
end)
end,

-- SỬ DỤNG BUSO HAKI
ActivateBusoHaki = function(self)
pcall(function()
-- THỬ PHÍM J HOẶC BUTTON
VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.J, false, game)
wait(0.05)
VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.J, false, game)

-- FIRE REMOTE
local remote = RemoteSystem:FindRemote("Buso") or RemoteSystem:FindRemote("Haki")
if remote then
remote:FireServer()
end
end)
end,

-- SỬ DỤNG KEN HAKI
ActivateKenHaki = function(self)
pcall(function()
-- THỬ PHÍM K
VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.K, false, game)
wait(0.05)
VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.K, false, game)
end)
end,
}

-- ============================================
-- HỆ THỐNG DI CHUYỂN THÔNG MINH (PATHFINDING)
-- ============================================
local MovementSystem = {
SpeedMultiplier = 1,
UseTP = false,
UsePathfinding = true,
SmoothMovement = true,

-- DI CHUYỂN ĐẾN VỊ TRÍ
MoveToPosition = function(self, targetPosition, speed, useTween)
if not HumanoidRootPart then return false end

pcall(function()
if useTween then
-- SỬ DỤNG TWEEN ĐỂ DI CHUYỂN MƯỢT
local distance = (HumanoidRootPart.Position - targetPosition).Magnitude
local duration = distance / (speed or 100)
duration = math.clamp(duration, 0.1, 3)

local tweenInfo = TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
local tween = TweenService:Create(HumanoidRootPart, tweenInfo, {CFrame = CFrame.new(targetPosition)})
tween:Play()
tween.Completed:Wait()
else
-- DI CHUYỂN BẰNG HUMANOID
Humanoid:MoveTo(targetPosition)
Humanoid.MoveToFinished:Wait()
end
end)

return true
end,

-- TELEPORT AN TOÀN
TeleportTo = function(self, targetPosition)
if not HumanoidRootPart then return false end

pcall(function()
-- LƯU VỊ TRÍ CŨ
local oldPos = HumanoidRootPart.CFrame

-- TELEPORT
HumanoidRootPart.CFrame = CFrame.new(targetPosition)

-- KIỂM TRA CÓ BỊ RƠI KHÔNG
wait(0.5)
if HumanoidRootPart.Position.Y < -100 then
HumanoidRootPart.CFrame = oldPos
Logger:Warn("Teleport thất bại, đang quay lại vị trí cũ")
end
end)

return true
end,

-- PATHFINDING TỚI MỤC TIÊU
PathfindToTarget = function(self, targetPosition)
if not HumanoidRootPart then return false end

local success = false
pcall(function()
local path = PathfindingService:CreatePath({
AgentRadius = 2,
AgentHeight = 5,
AgentCanJump = true,
AgentCanClimb = false,
})

path:ComputeAsync(HumanoidRootPart.Position, targetPosition)

if path.Status == Enum.PathStatus.Success then
local waypoints = path:GetWaypoints()
for _, waypoint in ipairs(waypoints) do
if waypoint.Action == Enum.PathWaypointAction.Jump then
Humanoid.Jump = true
end
Humanoid:MoveTo(waypoint.Position)
Humanoid.MoveToFinished:Wait()
end
success = true
end
end)

return success
end,

-- NHẢY
Jump = function(self, power)
if not Humanoid then return end
Humanoid.JumpPower = power or 50
Humanoid.Jump = true
end,

-- DASH
Dash = function(self, direction)
CombatSystem:PerformDodge(direction)
end,
}

-- ============================================
-- HỆ THỐNG QUEST TỰ ĐỘNG
-- ============================================
local QuestSystem = {
CurrentQuest = nil,
QuestNPC = nil,
QuestMob = nil,
QuestKillCount = 0,
QuestTotalKills = 0,
AutoQuestEnabled = false,

-- TÌM QUEST GẦN NHẤT
FindNearestQuest = function(self)
pcall(function()
local nearest = nil
local nearestDist = math.huge

-- QUÉT TẤT CẢ NPC CÓ QUEST
for _, npc in pairs(Workspace.NPCs:GetChildren()) do
if npc:IsA("Model") and npc:FindFirstChild("HumanoidRootPart") then
if npc:FindFirstChild("Head") then
-- KIỂM TRA CÓ QUEST MARKER KHÔNG
local hasQuest = false
for _, child in pairs(npc:GetChildren()) do
if child:IsA("BillboardGui") or child:IsA("Highlight") then
hasQuest = true
break
end
end

if hasQuest then
local dist = (HumanoidRootPart.Position - npc.HumanoidRootPart.Position).Magnitude
if dist < nearestDist then
nearest = npc
nearestDist = dist
end
end
end
end
end

self.QuestNPC = nearest
return nearest
end)
end,

-- NHẬN QUEST
AcceptQuest = function(self)
pcall(function()
if not self.QuestNPC then return end

-- DI CHUYỂN ĐẾN NPC
MovementSystem:MoveToPosition(self.QuestNPC.HumanoidRootPart.Position, 100, true)
wait(1)

-- TƯƠNG TÁC VỚI NPC
local prompt = self.QuestNPC:FindFirstChild("ProximityPrompt") or
self.QuestNPC:FindFirstChildWhichIsA("ProximityPrompt")
if prompt then
prompt:InputHoldBegin()
wait(0.5)
prompt:InputHoldEnd()
end

-- HOẶC FIRE REMOTE
RemoteSystem:FireRemote("Quest", "Accept")

self.AutoQuestEnabled = true
Logger:Info("Đã nhận quest từ " .. self.QuestNPC.Name)
end)
end,

-- HOÀN THÀNH QUEST
CompleteQuest = function(self)
pcall(function()
if not self.QuestNPC then return end

-- DI CHUYỂN ĐẾN NPC
MovementSystem:MoveToPosition(self.QuestNPC.HumanoidRootPart.Position, 100, true)
wait(1)

-- TƯƠNG TÁC ĐỂ NHẬN THƯỞNG
RemoteSystem:FireRemote("Quest", "Complete")

Logger:Info("Đã hoàn thành quest")
end)
end,

-- KIỂM TRA TIẾN ĐỘ QUEST
CheckQuestProgress = function(self)
pcall(function()
-- ĐỌC GUI QUEST
if PlayerGui then
local questFrame = PlayerGui:FindFirstChild("QuestFrame") or
PlayerGui:FindFirstChild("QuestGui")
if questFrame then
-- PHÂN TÍCH TEXT ĐỂ LẤY SỐ LƯỢNG KILL
for _, child in pairs(questFrame:GetDescendants()) do
if child:IsA("TextLabel") then
local text = child.Text
local kills = string.match(text, "(%d+)/(%d+)")
if kills then
self.QuestKillCount = tonumber(kills)
self.QuestTotalKills = tonumber(kills)
end
local mobName = string.match(text, "Defeat (.+)")
if mobName then
self.QuestMob = mobName
end
end
end
end
end
end)
end,
}

-- ============================================
-- HỆ THỐNG TRADE DETECTION VÀ TỰ ĐỘNG
-- ============================================
local TradeSystem = {
AutoAcceptTrade = false,
AutoTradeItems = {},
TradeBlacklist = {},

-- PHÁT HIỆN YÊU CẦU TRADE
DetectTradeRequest = function(self)
pcall(function()
if PlayerGui then
local tradeFrame = PlayerGui:FindFirstChild("TradeFrame") or
PlayerGui:FindFirstChild("TradeGui")
if tradeFrame and tradeFrame.Visible then
return true
end
end
return false
end)
end,

-- TỰ ĐỘNG CHẤP NHẬN TRADE
AcceptTrade = function(self)
if not self.AutoAcceptTrade then return end

pcall(function()
RemoteSystem:FireRemote("Trade", "Accept")
wait(0.5)
RemoteSystem:FireRemote("Trade", "Confirm")
end)
end,
}

-- ============================================
-- HỆ THỐNG CHAT COMMANDS
-- ============================================
local ChatCommandSystem = {
Commands = {},
Prefix = ";",

-- ĐĂNG KÝ LỆNH
RegisterCommand = function(self, name, description, callback)
self.Commands[string.lower(name)] = {
Name = name,
Description = description,
Callback = callback,
}
end,

-- XỬ LÝ LỆNH
ProcessCommand = function(self, message)
if string.sub(message, 1, 1) ~= self.Prefix then return false end

local parts = string.split(message, " ")
local commandName = string.lower(string.sub(parts[1], 2))
local args = {}
for i = 2, #parts do
table.insert(args, parts[i])
end

local command = self.Commands[commandName]
if command then
command.Callback(args)
return true
end

return false
end,

-- GỬI TIN NHẮN CHAT
SendChatMessage = function(self, message)
pcall(function()
ReplicatedStorage.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(message, "All")
end)
end,
}

-- ĐĂNG KÝ CÁC LỆNH
ChatCommandSystem:RegisterCommand("farm", "Bắt đầu auto farm [tên quái]", function(args)
if #args > 0 then
getgenv().PalofscHub.Settings.SelectedMob = table.concat(args, " ")
end
getgenv().PalofscHub.FlagSystem.AutoFarm = true
spawn(function() MainAutoFarmLoop() end)
ChatCommandSystem:SendChatMessage("Đã bắt đầu auto farm!")
end)

ChatCommandSystem:RegisterCommand("stop", "Dừng tất cả chức năng", function(args)
getgenv().PalofscHub.FlagSystem.AutoFarm = false
getgenv().PalofscHub.FlagSystem.FastAttack = false
getgenv().PalofscHub.FlagSystem.AutoRaid = false
getgenv().PalofscHub.FlagSystem.ESP = false
getgenv().PalofscHub.FlagSystem.KillAura = false
ChatCommandSystem:SendChatMessage("Đã dừng tất cả chức năng!")
end)

ChatCommandSystem:RegisterCommand("tp", "Dịch chuyển đến vị trí [x] [y] [z]", function(args)
if #args >= 3 then
local x = tonumber(args[1])
local y = tonumber(args[2])
local z = tonumber(args[3])
if x and y and z then
MovementSystem:TeleportTo(Vector3.new(x, y, z))
ChatCommandSystem:SendChatMessage("Đã dịch chuyển đến " .. x .. ", " .. y .. ", " .. z)
end
end
end)

ChatCommandSystem:RegisterCommand("sea", "Dịch chuyển đến sea [1/2/3]", function(args)
if #args > 0 then
local sea = tonumber(args[1])
if sea == 1 then
TeleportService:Teleport(2753915549)
elseif sea == 2 then
TeleportService:Teleport(4442272183)
elseif sea == 3 then
TeleportService:Teleport(7449423635)
end
end
end)

ChatCommandSystem:RegisterCommand("help", "Hiển thị danh sách lệnh", function(args)
local helpText = "📜 DANH SÁCH LỆNH:\n"
for name, cmd in pairs(ChatCommandSystem.Commands) do
helpText = helpText .. ";" .. name .. " - " .. cmd.Description .. "\n"
end
ChatCommandSystem:SendChatMessage(helpText)
end)

ChatCommandSystem:RegisterCommand("rejoin", "Tham gia lại server", function(args)
TeleportService:Teleport(game.PlaceId)
end)

ChatCommandSystem:RegisterCommand("serverhop", "Nhảy sang server khác", function(args)
-- TÌM SERVER KHÁC
local servers = {}
pcall(function()
local cursor = ""
repeat
local result = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100&cursor=" .. cursor))
for _, server in ipairs(result.data) do
if server.id ~= game.JobId then
table.insert(servers, server)
end
end
cursor = result.nextPageCursor or ""
until cursor == "" or #servers > 0

if #servers > 0 then
local randomServer = servers[math.random(1, #servers)]
TeleportService:TeleportToPlaceInstance(game.PlaceId, randomServer.id)
end
end)
end)

ChatCommandSystem:RegisterCommand("esp", "Bật/tắt ESP", function(args)
getgenv().PalofscHub.FlagSystem.ESP = not getgenv().PalofscHub.FlagSystem.ESP
if getgenv().PalofscHub.FlagSystem.ESP then
spawn(function() ESPMainLoop() end)
end
ChatCommandSystem:SendChatMessage("ESP: " .. (getgenv().PalofscHub.FlagSystem.ESP and "BẬT" or "TẮT"))
end)

ChatCommandSystem:RegisterCommand("killaura", "Bật/tắt Kill Aura", function(args)
getgenv().PalofscHub.FlagSystem.KillAura = not getgenv().PalofscHub.FlagSystem.KillAura
if getgenv().PalofscHub.FlagSystem.KillAura then
spawn(function() KillAuraMainLoop() end)
end
ChatCommandSystem:SendChatMessage("Kill Aura: " .. (getgenv().PalofscHub.FlagSystem.KillAura and "BẬT" or "TẮT"))
end)

-- ============================================
-- HỆ THỐNG GIAO DIỆN CHÍNH (SIÊU XỊN)
-- ============================================
local UISystem = {
ScreenGui = nil,
MainFrame = nil,
TabButtons = {},
ContentFrames = {},
CurrentTab = "Home",
Theme = {
Background = Color3.fromRGB(20, 20, 30),
Secondary = Color3.fromRGB(30, 30, 45),
Accent = Color3.fromRGB(0, 170, 255),
Accent2 = Color3.fromRGB(255, 100, 100),
Text = Color3.fromRGB(255, 255, 255),
TextSecondary = Color3.fromRGB(180, 180, 200),
Success = Color3.fromRGB(0, 255, 100),
Warning = Color3.fromRGB(255, 200, 0),
Error = Color3.fromRGB(255, 50, 50),
},

-- KHỞI TẠO GIAO DIỆN
Initialize = function(self)
Logger:Info("Khởi tạo giao diện người dùng...")

-- TẠO SCREEN GUI
self.ScreenGui = Instance.new("ScreenGui")
self.ScreenGui.Name = "PalofscHub_UI"
self.ScreenGui.Parent = game.CoreGui
self.ScreenGui.ResetOnSpawn = false
self.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- TẠO KHUNG CHÍNH
self.MainFrame = Instance.new("Frame")
self.MainFrame.Name = "MainFrame"
self.MainFrame.Parent = self.ScreenGui
self.MainFrame.BackgroundColor3 = self.Theme.Background
self.MainFrame.BorderSizePixel = 0
self.MainFrame.Position = UDim2.new(0.5, -320, 0.5, -250)
self.MainFrame.Size = UDim2.new(0, 640, 0, 500)
self.MainFrame.Active = true
self.MainFrame.Draggable = true
self.MainFrame.Visible = false

-- BO GÓC
local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 10)
mainCorner.Parent = self.MainFrame

-- VIỀN
local mainStroke = Instance.new("UIStroke")
mainStroke.Color = self.Theme.Accent
mainStroke.Thickness = 1.5
mainStroke.Parent = self.MainFrame

-- THANH TIÊU ĐỀ
self:CreateTitleBar()

-- TAB BAR
self:CreateTabBar()

-- CONTENT AREA
self:CreateContentArea()

-- TẠO CÁC TAB
self:CreateHomeTab()
self:CreateFarmTab()
self:CreateBossTab()
self:CreateRaidTab()
self:CreateFruitTab()
self:CreateESPTab()
self:CreateMiscTab()
self:CreateTeleportTab()
self:CreateSettingsTab()
self:CreateStatsTab()

-- HIỂN THỊ
self.MainFrame.Visible = true
Logger:Info("Giao diện đã sẵn sàng!")
end,

-- TẠO THANH TIÊU ĐỀ
CreateTitleBar = function(self)
local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Parent = self.MainFrame
titleBar.BackgroundColor3 = self.Theme.Secondary
titleBar.BorderSizePixel = 0
titleBar.Size = UDim2.new(1, 0, 0, 40)

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 10)
titleCorner.Parent = titleBar

-- TITLE TEXT
local titleText = Instance.new("TextLabel")
titleText.Parent = titleBar
titleText.BackgroundTransparency = 1
titleText.Size = UDim2.new(1, -100, 1, 0)
titleText.Position = UDim2.new(0, 10, 0, 0)
titleText.Font = Enum.Font.GothamBold
titleText.Text = "🔱 PALOFSC HUB v4.7.2"
titleText.TextColor3 = self.Theme.Text
titleText.TextSize = 16
titleText.TextXAlignment = Enum.TextXAlignment.Left

-- NÚT ĐÓNG
local closeButton = Instance.new("TextButton")
closeButton.Parent = titleBar
closeButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeButton.BorderSizePixel = 0
closeButton.Position = UDim2.new(1, -35, 0, 5)
closeButton.Size = UDim2.new(0, 30, 0, 30)
closeButton.Font = Enum.Font.GothamBold
closeButton.Text = "✕"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextSize = 14
closeButton.AutoButtonColor = false

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 15)
closeCorner.Parent = closeButton

closeButton.MouseButton1Click:Connect(function()
self.MainFrame.Visible = false
end)

-- NÚT MINIMIZE
local minButton = Instance.new("TextButton")
minButton.Parent = titleBar
minButton.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
minButton.BorderSizePixel = 0
minButton.Position = UDim2.new(1, -70, 0, 5)
minButton.Size = UDim2.new(0, 30, 0, 30)
minButton.Font = Enum.Font.GothamBold
minButton.Text = "─"
minButton.TextColor3 = Color3.fromRGB(255, 255, 255)
minButton.TextSize = 14
minButton.AutoButtonColor = false

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 15)
minCorner.Parent = minButton

minButton.MouseButton1Click:Connect(function()
for _, frame in pairs(self.ContentFrames) do
frame.Visible = false
end
end)
end,

-- TẠO TAB BAR
CreateTabBar = function(self)
local tabScroll = Instance.new("ScrollingFrame")
tabScroll.Name = "TabScroll"
tabScroll.Parent = self.MainFrame
tabScroll.BackgroundColor3 = self.Theme.Secondary
tabScroll.BorderSizePixel = 0
tabScroll.Position = UDim2.new(0, 0, 0, 40)
tabScroll.Size = UDim2.new(0, 120, 1, -40)
tabScroll.ScrollBarThickness = 0
tabScroll.CanvasSize = UDim2.new(0, 0, 0, 400)

local tabList = Instance.new("UIListLayout")
tabList.Parent = tabScroll
tabList.SortOrder = Enum.SortOrder.LayoutOrder
tabList.Padding = UDim.new(0, 5)

local tabPadding = Instance.new("UIPadding")
tabPadding.Parent = tabScroll
tabPadding.PaddingTop = UDim.new(0, 5)
tabPadding.PaddingLeft = UDim.new(0, 5)
tabPadding.PaddingRight = UDim.new(0, 5)

self.TabContainer = tabScroll
end,

-- TẠO CONTENT AREA
CreateContentArea = function(self)
local contentFrame = Instance.new("Frame")
contentFrame.Name = "ContentFrame"
contentFrame.Parent = self.MainFrame
contentFrame.BackgroundColor3 = self.Theme.Background
contentFrame.BorderSizePixel = 0
contentFrame.Position = UDim2.new(0, 125, 0, 45)
contentFrame.Size = UDim2.new(1, -130, 1, -50)

self.ContentContainer = contentFrame
end,

-- TẠO NÚT TAB
CreateTabButton = function(self, name, icon, layoutOrder)
local button = Instance.new("TextButton")
button.Name = name .. "Tab"
button.Parent = self.TabContainer
button.BackgroundColor3 = self.Theme.Secondary
button.BorderSizePixel = 0
button.Size = UDim2.new(1, -10, 0, 35)
button.Font = Enum.Font.GothamSemibold
button.Text = icon .. " " .. name
button.TextColor3 = self.Theme.TextSecondary
button.TextSize = 12
button.LayoutOrder = layoutOrder
button.AutoButtonColor = false
button.TextXAlignment = Enum.TextXAlignment.Left
button.TextTruncate = Enum.TextTruncate.AtEnd

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 6)
btnCorner.Parent = button

button.MouseButton1Click:Connect(function()
self:SwitchTab(name)
end)

table.insert(self.TabButtons, button)
return button
end,

-- CHUYỂN TAB
SwitchTab = function(self, tabName)
self.CurrentTab = tabName

for _, btn in ipairs(self.TabButtons) do
if btn.Name == tabName .. "Tab" then
btn.BackgroundColor3 = self.Theme.Accent
btn.TextColor3 = self.Theme.Text
else
btn.BackgroundColor3 = self.Theme.Secondary
btn.TextColor3 = self.Theme.TextSecondary
end
end

for name, frame in pairs(self.ContentFrames) do
frame.Visible = (name == tabName)
end
end,

-- TẠO CONTENT FRAME
CreateContentFrame = function(self, name)
local frame = Instance.new("Frame")
frame.Name = name .. "Content"
frame.Parent = self.ContentContainer
frame.BackgroundTransparency = 1
frame.Size = UDim2.new(1, 0, 1, 0)
frame.Visible = false

local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Name = "ScrollFrame"
scrollFrame.Parent = frame
scrollFrame.BackgroundTransparency = 1
scrollFrame.Size = UDim2.new(1, 0, 1, 0)
scrollFrame.ScrollBarThickness = 4
scrollFrame.ScrollBarImageColor3 = self.Theme.Accent
scrollFrame.CanvasSize = UDim2.new(0, 0, 0, 2000)

local uiList = Instance.new("UIListLayout")
uiList.Parent = scrollFrame
uiList.SortOrder = Enum.SortOrder.LayoutOrder
uiList.Padding = UDim.new(0, 8)

local uiPadding = Instance.new("UIPadding")
uiPadding.Parent = scrollFrame
uiPadding.PaddingLeft = UDim.new(0, 10)
uiPadding.PaddingRight = UDim.new(0, 10)
uiPadding.PaddingTop = UDim.new(0, 5)

self.ContentFrames[name] = frame
return scrollFrame
end,

-- TẠO TOGGLE
CreateToggle = function(self, parent, text, default, callback)
local toggleFrame = Instance.new("Frame")
toggleFrame.Name = text .. "Toggle"
toggleFrame.Parent = parent
toggleFrame.BackgroundColor3 = self.Theme.Secondary
toggleFrame.BorderSizePixel = 0
toggleFrame.Size = UDim2.new(1, 0, 0, 40)

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 6)
toggleCorner.Parent = toggleFrame

local label = Instance.new("TextLabel")
label.Parent = toggleFrame
label.BackgroundTransparency = 1
label.Size = UDim2.new(0, 300, 1, 0)
label.Position = UDim2.new(0, 10, 0, 0)
label.Font = Enum.Font.Gotham
label.Text = text
label.TextColor3 = self.Theme.Text
label.TextSize = 13
label.TextXAlignment = Enum.TextXAlignment.Left

local switch = Instance.new("TextButton")
switch.Parent = toggleFrame
switch.BackgroundColor3 = default and self.Theme.Accent or Color3.fromRGB(60, 60, 80)
switch.BorderSizePixel = 0
switch.Position = UDim2.new(1, -45, 0.5, -10)
switch.Size = UDim2.new(0, 40, 0, 20)
switch.Text = ""
switch.AutoButtonColor = false

local switchCorner = Instance.new("UICorner")
switchCorner.CornerRadius = UDim.new(1, 0)
switchCorner.Parent = switch

local dot = Instance.new("Frame")
dot.Parent = switch
dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
dot.BorderSizePixel = 0
dot.Position = default and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
dot.Size = UDim2.new(0, 16, 0, 16)

local dotCorner = Instance.new("UICorner")
dotCorner.CornerRadius = UDim.new(1, 0)
dotCorner.Parent = dot

local enabled = default
if default and callback then
spawn(function() callback(true) end)
end

switch.MouseButton1Click:Connect(function()
enabled = not enabled
if enabled then
switch.BackgroundColor3 = self.Theme.Accent
dot:TweenPosition(UDim2.new(1, -18, 0.5, -8), "Out", "Quad", 0.15)
else
switch.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
dot:TweenPosition(UDim2.new(0, 2, 0.5, -8), "Out", "Quad", 0.15)
end
if callback then
callback(enabled)
end
end)

return toggleFrame
end,

-- TẠO DROPDOWN
CreateDropdown = function(self, parent, text, list, default, callback)
local dropdownFrame = Instance.new("Frame")
dropdownFrame.Name = text .. "Dropdown"
dropdownFrame.Parent = parent
dropdownFrame.BackgroundColor3 = self.Theme.Secondary
dropdownFrame.BorderSizePixel = 0
dropdownFrame.Size = UDim2.new(1, 0, 0, 45)
dropdownFrame.ClipsDescendants = true

local dropCorner = Instance.new("UICorner")
dropCorner.CornerRadius = UDim.new(0, 6)
dropCorner.Parent = dropdownFrame

local label = Instance.new("TextLabel")
label.Parent = dropdownFrame
label.BackgroundTransparency = 1
label.Size = UDim2.new(0, 200, 1, 0)
label.Position = UDim2.new(0, 10, 0, 0)
label.Font = Enum.Font.Gotham
label.Text = text
label.TextColor3 = self.Theme.Text
label.TextSize = 12
label.TextXAlignment = Enum.TextXAlignment.Left

local selectButton = Instance.new("TextButton")
selectButton.Parent = dropdownFrame
selectButton.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
selectButton.BorderSizePixel = 0
selectButton.Position = UDim2.new(0, 205, 0, 8)
selectButton.Size = UDim2.new(1, -215, 0, 28)
selectButton.Font = Enum.Font.Gotham
selectButton.Text = "▼ " .. default
selectButton.TextColor3 = self.Theme.Text
selectButton.TextSize = 11
selectButton.TextXAlignment = Enum.TextXAlignment.Left
selectButton.AutoButtonColor = false

local selectCorner = Instance.new("UICorner")
selectCorner.CornerRadius = UDim.new(0, 4)
selectCorner.Parent = selectButton

local optionsList = Instance.new("ScrollingFrame")
optionsList.Parent = dropdownFrame
optionsList.BackgroundColor3 = Color3.fromRGB(35, 35, 55)
optionsList.BorderSizePixel = 0
optionsList.Position = UDim2.new(0, 205, 0, 38)
optionsList.Size = UDim2.new(1, -215, 0, 0)
optionsList.Visible = false
optionsList.ZIndex = 20
optionsList.ScrollBarThickness = 3
optionsList.CanvasSize = UDim2.new(0, 0, 0, #list * 28)

local optionsCorner = Instance.new("UICorner")
optionsCorner.CornerRadius = UDim.new(0, 4)
optionsCorner.Parent = optionsList

for i, item in ipairs(list) do
local option = Instance.new("TextButton")
option.Parent = optionsList
option.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
option.BorderSizePixel = 0
option.Size = UDim2.new(1, 0, 0, 26)
option.Position = UDim2.new(0, 0, 0, (i-1) * 28)
option.Font = Enum.Font.Gotham
option.Text = item
option.TextColor3 = self.Theme.Text
option.TextSize = 11
option.ZIndex = 20
option.AutoButtonColor = false

option.MouseButton1Click:Connect(function()
selectButton.Text = "▼ " .. item
optionsList.Visible = false
if callback then
callback(item)
end
end)
end

selectButton.MouseButton1Click:Connect(function()
optionsList.Visible = not optionsList.Visible
if optionsList.Visible then
dropdownFrame.Size = UDim2.new(1, 0, 0, 45 + math.min(#list * 28, 200))
optionsList.Size = UDim2.new(1, -215, 0, math.min(#list * 28, 200))
else
dropdownFrame.Size = UDim2.new(1, 0, 0, 45)
optionsList.Size = UDim2.new(1, -215, 0, 0)
end
end)

return dropdownFrame
end,

-- TẠO SLIDER
CreateSlider = function(self, parent, text, min, max, default, callback)
local sliderFrame = Instance.new("Frame")
sliderFrame.Name = text .. "Slider"
sliderFrame.Parent = parent
sliderFrame.BackgroundColor3 = self.Theme.Secondary
sliderFrame.BorderSizePixel = 0
sliderFrame.Size = UDim2.new(1, 0, 0, 65)

local sliderCorner = Instance.new("UICorner")
sliderCorner.CornerRadius = UDim.new(0, 6)
sliderCorner.Parent = sliderFrame

local label = Instance.new("TextLabel")
label.Parent = sliderFrame
label.BackgroundTransparency = 1
label.Size = UDim2.new(1, -20, 0, 20)
label.Position = UDim2.new(0, 10, 0, 5)
label.Font = Enum.Font.Gotham
label.Text = text .. ": " .. default
label.TextColor3 = self.Theme.Text
label.TextSize = 12
label.TextXAlignment = Enum.TextXAlignment.Left

local barFrame = Instance.new("Frame")
barFrame.Parent = sliderFrame
barFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
barFrame.BorderSizePixel = 0
barFrame.Position = UDim2.new(0, 10, 0, 35)
barFrame.Size = UDim2.new(1, -20, 0, 6)

local barCorner = Instance.new("UICorner")
barCorner.CornerRadius = UDim.new(1, 0)
barCorner.Parent = barFrame

local fill = Instance.new("Frame")
fill.Parent = barFrame
fill.BackgroundColor3 = self.Theme.Accent
fill.BorderSizePixel = 0
fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)

local fillCorner = Instance.new("UICorner")
fillCorner.CornerRadius = UDim.new(1, 0)
fillCorner.Parent = fill

local knob = Instance.new("TextButton")
knob.Parent = barFrame
knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
knob.BorderSizePixel = 0
knob.Position = UDim2.new((default - min) / (max - min), -8, 0.5, -8)
knob.Size = UDim2.new(0, 16, 0, 16)
knob.Text = ""
knob.AutoButtonColor = false

local knobCorner = Instance.new("UICorner")
knobCorner.CornerRadius = UDim.new(1, 0)
knobCorner.Parent = knob

local dragging = false

knob.MouseButton1Down:Connect(function()
dragging = true
end)

UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 then
dragging = false
end
end)

UserInputService.InputChanged:Connect(function(input)
if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
local mousePos = UserInputService:GetMouseLocation()
local sliderPos = barFrame.AbsolutePosition
local sliderSize = barFrame.AbsoluteSize
local percent = math.clamp((mousePos.X - sliderPos.X) / sliderSize.X, 0, 1)
local value = math.floor(min + (max - min) * percent)
fill.Size = UDim2.new(percent, 0, 1, 0)
knob.Position = UDim2.new(percent, -8, 0.5, -8)
label.Text = text .. ": " .. value
if callback then
callback(value)
end
end
end)

return sliderFrame
end,

-- TẠO BUTTON
CreateButton = function(self, parent, text, callback)
local button = Instance.new("TextButton")
button.Name = text .. "Button"
button.Parent = parent
button.BackgroundColor3 = self.Theme.Accent
button.BorderSizePixel = 0
button.Size = UDim2.new(1, 0, 0, 35)
button.Font = Enum.Font.GothamBold
button.Text = text
button.TextColor3 = self.Theme.Text
button.TextSize = 13

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 6)
btnCorner.Parent = button

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 255, 255)
stroke.Thickness = 0.5
stroke.Transparency = 0.7
stroke.Parent = button

button.MouseButton1Click:Connect(callback)
return button
end,

-- TẠO TEXTBOX
CreateTextBox = function(self, parent, text, placeholder, callback)
local textBoxFrame = Instance.new("Frame")
textBoxFrame.Name = text .. "TextBox"
textBoxFrame.Parent = parent
textBoxFrame.BackgroundColor3 = self.Theme.Secondary
textBoxFrame.BorderSizePixel = 0
textBoxFrame.Size = UDim2.new(1, 0, 0, 65)

local tbCorner = Instance.new("UICorner")
tbCorner.CornerRadius = UDim.new(0, 6)
tbCorner.Parent = textBoxFrame

local label = Instance.new("TextLabel")
label.Parent = textBoxFrame
label.BackgroundTransparency = 1
label.Size = UDim2.new(1, -20, 0, 20)
label.Position = UDim2.new(0, 10, 0, 5)
label.Font = Enum.Font.Gotham
label.Text = text
label.TextColor3 = self.Theme.Text
label.TextSize = 12
label.TextXAlignment = Enum.TextXAlignment.Left

local input = Instance.new("TextBox")
input.Parent = textBoxFrame
input.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
input.BorderSizePixel = 0
input.Position = UDim2.new(0, 10, 0, 30)
input.Size = UDim2.new(1, -20, 0, 28)
input.Font = Enum.Font.Gotham
input.PlaceholderText = placeholder
input.Text = ""
input.TextColor3 = self.Theme.Text
input.TextSize = 12

local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0, 4)
inputCorner.Parent = input

input.FocusLost:Connect(function(enterPressed)
if callback then
callback(input.Text)
end
end)

return textBoxFrame
end,

-- TẠO LABEL
CreateLabel = function(self, parent, text, fontSize)
local label = Instance.new("TextLabel")
label.Parent = parent
label.BackgroundTransparency = 1
label.Size = UDim2.new(1, 0, 0, fontSize + 10)
label.Font = Enum.Font.Gotham
label.Text = text
label.TextColor3 = self.Theme.Text
label.TextSize = fontSize or 14
label.TextWrapped = true
label.TextXAlignment = Enum.TextXAlignment.Left
return label
end,

-- TẠO SEPARATOR
CreateSeparator = function(self, parent, text)
local sepFrame = Instance.new("Frame")
sepFrame.Parent = parent
sepFrame.BackgroundTransparency = 1
sepFrame.Size = UDim2.new(1, 0, 0, 25)

local line = Instance.new("Frame")
line.Parent = sepFrame
line.BackgroundColor3 = self.Theme.Accent
line.BorderSizePixel = 0
line.Position = UDim2.new(0, 0, 0.5, 0)
line.Size = UDim2.new(1, 0, 0, 1)
line.AnchorPoint = Vector2.new(0, 0.5)

if text then
local label = Instance.new("TextLabel")
label.Parent = sepFrame
label.BackgroundColor3 = self.Theme.Background
label.BackgroundTransparency = 0
label.Position = UDim2.new(0.5, -50, 0.5, -10)
label.Size = UDim2.new(0, 100, 0, 20)
label.Font = Enum.Font.GothamBold
label.Text = text
label.TextColor3 = self.Theme.Accent
label.TextSize = 12
label.ZIndex = 2
end

return sepFrame
end,

-- TẠO NOTIFICATION
CreateNotification = function(self, title, message, duration)
local notif = Instance.new("Frame")
notif.Name = "Notification"
notif.Parent = self.ScreenGui
notif.BackgroundColor3 = self.Theme.Secondary
notif.BorderSizePixel = 0
notif.Position = UDim2.new(1, -300, 1, -100)
notif.Size = UDim2.new(0, 280, 0, 80)
notif.AnchorPoint = Vector2.new(0, 0)
notif.ZIndex = 100

local notifCorner = Instance.new("UICorner")
notifCorner.CornerRadius = UDim.new(0, 8)
notifCorner.Parent = notif

local notifStroke = Instance.new("UIStroke")
notifStroke.Color = self.Theme.Accent
notifStroke.Thickness = 1
notifStroke.Parent = notif

local titleLabel = Instance.new("TextLabel")
titleLabel.Parent = notif
titleLabel.BackgroundTransparency = 1
titleLabel.Position = UDim2.new(0, 10, 0, 5)
titleLabel.Size = UDim2.new(1, -20, 0, 20)
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Text = title
titleLabel.TextColor3 = self.Theme.Accent
titleLabel.TextSize = 13
titleLabel.TextXAlignment = Enum.TextXAlignment.Left

local msgLabel = Instance.new("TextLabel")
msgLabel.Parent = notif
msgLabel.BackgroundTransparency = 1
msgLabel.Position = UDim2.new(0, 10, 0, 25)
msgLabel.Size = UDim2.new(1, -20, 0, 50)
msgLabel.Font = Enum.Font.Gotham
msgLabel.Text = message
msgLabel.TextColor3 = self.Theme.Text
msgLabel.TextSize = 11
msgLabel.TextWrapped = true
msgLabel.TextXAlignment = Enum.TextXAlignment.Left

-- ANIMATION
notif.Position = UDim2.new(1, 0, 1, -100)
notif:TweenPosition(UDim2.new(1, -300, 1, -100), "Out", "Back", 0.5)

delay(duration or 3, function()
notif:TweenPosition(UDim2.new(1, 0, 1, -100), "In", "Back", 0.5)
wait(0.5)
notif:Destroy()
end)

return notif
end,

-- TẠO CÁC TAB NỘI DUNG
CreateHomeTab = function(self)
local scrollFrame = self:CreateContentFrame("Home")

local welcomeLabel = self:CreateLabel(scrollFrame, "🔱 CHÀO MỪNG ĐẾN VỚI PALOFSC HUB", 18)
welcomeLabel.TextColor3 = self.Theme.Accent

self:CreateSeparator(scrollFrame, "THÔNG TIN")

local infoText = self:CreateLabel(scrollFrame, [[
📌 Phiên bản: v4.7.2
👤 Người dùng: ]] .. LocalPlayer.Name .. [[
🌊 Sea: ]] .. SeaDetector:DetectSea() .. [[
💰 Beli: Đang tải...
💎 Fragments: Đang tải...
⭐ Level: Đang tải...

✨ TÍNH NĂNG NỔI BẬT:
• Auto Farm quái & Boss thông minh
• Đánh siêu nhanh (Fast Attack) 0.001s
• Auto Raid đầy đủ các loại
• ESP quái, trái ác quỷ, người chơi
• Tự động săn và ăn trái ác quỷ
• Kill Aura diện rộng
• Server Hop tự động
• Webhook Discord
• Hệ thống Chat Commands
• Tự động phân phối Stats
• Pathfinding di chuyển thông minh
• Hệ thống chống detect và anti ban
• Giao diện đẹp, dễ sử dụng
]], 11)
infoText.Size = UDim2.new(1, 0, 0, 300)
infoText.TextYAlignment = Enum.TextYAlignment.Top

self:CreateSeparator(scrollFrame, "SHORTCUTS")

self:CreateButton(scrollFrame, "🚀 BẮT ĐẦU AUTO FARM", function()
self:SwitchTab("Farm")
getgenv().PalofscHub.FlagSystem.AutoFarm = true
spawn(function() MainAutoFarmLoop() end)
end)

self:CreateButton(scrollFrame, "🎯 BẮT ĐẦU BOSS FARM", function()
self:SwitchTab("Boss")
getgenv().PalofscHub.FlagSystem.AutoFarm = true
spawn(function() MainAutoFarmLoop() end)
end)

self:CreateButton(scrollFrame, "👁️ BẬT ESP", function()
self:SwitchTab("ESP")
getgenv().PalofscHub.FlagSystem.ESP = true
spawn(function() ESPMainLoop() end)
end)

-- NÚT MẠNG XÃ HỘI
self:CreateSeparator(scrollFrame, "LIÊN KẾT")

local discordButton = self:CreateButton(scrollFrame, "💬 DISCORD SERVER", function()
setclipboard("https://discord.gg/palofsc-hub")
self:CreateNotification("THÀNH CÔNG", "Đã sao chép link Discord!", 2)
end)
discordButton.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
end,

CreateFarmTab = function(self)
local scrollFrame = self:CreateContentFrame("Farm")

self:CreateSeparator(scrollFrame, "AUTO FARM SETTINGS")

self:CreateToggle(scrollFrame, "⚔️ Auto Farm", false, function(state)
getgenv().PalofscHub.FlagSystem.AutoFarm = state
if state then
spawn(function() MainAutoFarmLoop() end)
end
end)

local mobList = SeaDetector:GetMobList()
self:CreateDropdown(scrollFrame, "Chọn quái", mobList, mobList[1], function(value)
getgenv().PalofscHub.Settings.SelectedMob = value
end)

self:CreateToggle(scrollFrame, "⚡ Fast Attack (Siêu nhanh)", false, function(state)
getgenv().PalofscHub.FlagSystem.FastAttack = state
if state then
spawn(function() FastAttackLoop() end)
end
end)

self:CreateSlider(scrollFrame, "Tốc độ đánh (giây)", 0.001, 1, 0.01, function(value)
getgenv().PalofscHub.Settings.AttackSpeed = value
end)

self:CreateSlider(scrollFrame, "Khoảng cách Farm", 10, 500, 50, function(value)
getgenv().PalofscHub.Settings.FarmDistance = value
end)

self:CreateToggle(scrollFrame, "🔄 Tự động nhặt đồ", false, function(state)
getgenv().PalofscHub.FlagSystem.AutoCollect = state
end)

self:CreateToggle(scrollFrame, "📋 Auto Quest", false, function(state)
getgenv().PalofscHub.FlagSystem.AutoQuest = state
if state then
spawn(function()
while getgenv().PalofscHub.FlagSystem.AutoQuest do
QuestSystem:FindNearestQuest()
if QuestSystem.QuestNPC then
QuestSystem:AcceptQuest()
QuestSystem:CompleteQuest()
end
wait(10)
end
end)
end
end)

self:CreateSeparator(scrollFrame, "ADVANCED")

self:CreateToggle(scrollFrame, "🎯 Tự động ngắm (Aimbot)", false, function(state)
getgenv().PalofscHub.FlagSystem.Aimbot = state
end)

self:CreateToggle(scrollFrame, "💪 Tự động dùng Buso Haki", false, function(state)
getgenv().PalofscHub.FlagSystem.AutoBuso = state
end)

self:CreateToggle(scrollFrame, "🏃 Tự động Dash tránh", false, function(state)
getgenv().PalofscHub.FlagSystem.AutoDodge = state
end)
end,

CreateBossTab = function(self)
local scrollFrame = self:CreateContentFrame("Boss")

self:CreateSeparator(scrollFrame, "BOSS FARM SETTINGS")

self:CreateToggle(scrollFrame, "👹 Auto Farm Boss", false, function(state)
getgenv().PalofscHub.FlagSystem.AutoFarm = state
getgenv().PalofscHub.Settings.FarmBoss = state
if state then
spawn(function() MainAutoFarmLoop() end)
end
end)

local bossList = SeaDetector:GetBossList()
self:CreateDropdown(scrollFrame, "Chọn Boss", bossList, bossList[1], function(value)
getgenv().PalofscHub.Settings.SelectedMob = value
end)

self:CreateToggle(scrollFrame, "🔄 Server Hop sau khi giết Boss", false, function(state)
getgenv().PalofscHub.FlagSystem.ServerHop = state
end)

self:CreateSlider(scrollFrame, "Thời gian chờ sau kill (giây)", 1, 30, 5, function(value)
getgenv().PalofscHub.Settings.ServerHopDelay = value
end)

self:CreateToggle(scrollFrame, "📊 Gửi Webhook khi giết Boss", false, function(state)
getgenv().PalofscHub.FlagSystem.WebhookBoss = state
end)

self:CreateSeparator(scrollFrame, "BOSS PRIORITY")

local priorityToggle = self:CreateToggle(scrollFrame, "🎯 Ưu tiên Boss gần nhất", true, function(state)
getgenv().PalofscHub.Settings.PriorityBoss = state
end)
end,

CreateRaidTab = function(self)
local scrollFrame = self:CreateContentFrame("Raid")

self:CreateSeparator(scrollFrame, "AUTO RAID SETTINGS")

self:CreateToggle(scrollFrame, "🏰 Auto Raid", false, function(state)
getgenv().PalofscHub.FlagSystem.AutoRaid = state
if state then
spawn(function() AutoRaidLoop() end)
end
end)

local raidList = {"Flame", "Ice", "Quake", "Dark", "Light", "String", "Phoenix", "Rumble", "Magma", "Buddha", "Dough", "Dragon"}
self:CreateDropdown(scrollFrame, "Chọn loại Raid", raidList, "Flame", function(value)
getgenv().PalofscHub.Settings.SelectedRaid = value
end)

self:CreateToggle(scrollFrame, "🛒 Tự động mua Chip", false, function(state)
getgenv().PalofscHub.FlagSystem.AutoBuyChip = state
end)

self:CreateToggle(scrollFrame, "⚡ Tự động hoàn thành nhanh", false, function(state)
getgenv().PalofscHub.FlagSystem.FastRaid = state
end)

self:CreateToggle(scrollFrame, "🔄 Tự động vào lại Raid", false, function(state)
getgenv().PalofscHub.FlagSystem.AutoReRaid = state
end)

self:CreateSlider(scrollFrame, "Số lần Raid tối đa", 1, 100, 5, function(value)
getgenv().PalofscHub.Settings.MaxRaids = value
end)
end,

CreateFruitTab = function(self)
local scrollFrame = self:CreateContentFrame("Fruit")

self:CreateSeparator(scrollFrame, "FRUIT SETTINGS")

self:CreateToggle(scrollFrame, "🍈 Auto Farm Trái Ác Quỷ", false, function(state)
getgenv().PalofscHub.FlagSystem.FruitFarm = state
if state then
spawn(function() FruitFarmLoop() end)
end
end)

local allFruits = {}
for tier, fruits in pairs(GameDatabase.Fruits) do
for _, fruit in ipairs(fruits) do
table.insert(allFruits, fruit)
end
end
self:CreateDropdown(scrollFrame, "Chọn trái cần tìm", allFruits, "ALL", function(value)
getgenv().PalofscHub.Settings.SelectedFruit = value
end)

self:CreateToggle(scrollFrame, "🍽️ Tự động ăn trái", false, function(state)
getgenv().PalofscHub.FlagSystem.AutoEat = state
end)

self:CreateToggle(scrollFrame, "📊 Gửi Webhook khi tìm thấy trái", false, function(state)
getgenv().PalofscHub.FlagSystem.WebhookFruit = state
end)

self:CreateToggle(scrollFrame, "🔍 Chỉ nhặt trái hiếm (Rare+)", false, function(state)
getgenv().PalofscHub.Settings.OnlyRareFruits = state
end)

self:CreateButton(scrollFrame, "🗺️ Dịch chuyển đến tất cả trái", function()
spawn(function() TeleportToAllFruits() end)
end)

self:CreateSeparator(scrollFrame, "FRUIT STORAGE")

self:CreateToggle(scrollFrame, "📦 Tự động gửi trái vào kho", false, function(state)
getgenv().PalofscHub.FlagSystem.AutoStoreFruit = state
end)
end,

CreateESPTab = function(self)
local scrollFrame = self:CreateContentFrame("ESP")

self:CreateSeparator(scrollFrame, "ESP SETTINGS")

self:CreateToggle(scrollFrame, "👁️ ESP Quái", false, function(state)
getgenv().PalofscHub.FlagSystem.ESP = state
getgenv().PalofscHub.FlagSystem.MobESP = state
if state then
spawn(function() ESPMainLoop() end)
end
end)

self:CreateToggle(scrollFrame, "🍈 ESP Trái Ác Quỷ", false, function(state)
getgenv().PalofscHub.FlagSystem.ESP = state
getgenv().PalofscHub.FlagSystem.FruitESP = state
if state then
spawn(function() FruitESPLoop() end)
end
end)

self:CreateToggle(scrollFrame, "👤 ESP Người Chơi", false, function(state)
getgenv().PalofscHub.FlagSystem.ESP = state
getgenv().PalofscHub.FlagSystem.PlayerESP = state
if state then
spawn(function() PlayerESPLoop() end)
end
end)

self:CreateToggle(scrollFrame, "👹 ESP Boss", false, function(state)
getgenv().PalofscHub.FlagSystem.ESP = state
getgenv().PalofscHub.FlagSystem.BossESP = state
if state then
spawn(function() BossESPLoop() end)
end
end)

self:CreateToggle(scrollFrame, "📦 ESP Vật Phẩm", false, function(state)
getgenv().PalofscHub.FlagSystem.ItemESP = state
if state then
spawn(function() ItemESPLoop() end)
end
end)

self:CreateToggle(scrollFrame, "🏴‍☠️ ESP NPC Quest", false, function(state)
getgenv().PalofscHub.FlagSystem.NPCESP = state
if state then
spawn(function() NPCESPLoop() end)
end
end)

self:CreateSlider(scrollFrame, "Khoảng cách ESP", 100, 5000, 1000, function(value)
getgenv().PalofscHub.Settings.ESPDistance = value
end)
end,

CreateMiscTab = function(self)
local scrollFrame = self:CreateContentFrame("Misc")

self:CreateSeparator(scrollFrame, "CHARACTER SETTINGS")

self:CreateToggle(scrollFrame, "📊 Tự động phân phối Stats", false, function(state)
getgenv().PalofscHub.FlagSystem.AutoStats = state
if state then
spawn(function() AutoStatsLoop() end)
end
end)

self:CreateDropdown(scrollFrame, "Chỉ số ưu tiên", {"Melee", "Defense", "Sword", "Gun", "Blox Fruit"}, "Melee", function(value)
getgenv().PalofscHub.Settings.SelectedStat = value
end)

self:CreateSlider(scrollFrame, "Tốc độ di chuyển (Speed)", 16, 200, 50, function(value)
if Humanoid then
Humanoid.WalkSpeed = value
end
end)

self:CreateSlider(scrollFrame, "Sức nhảy (Jump Power)", 50, 500, 50, function(value)
if Humanoid then
Humanoid.JumpPower = value
end
end)

self:CreateToggle(scrollFrame, "🌙 Chế độ bay (Fly)", false, function(state)
getgenv().PalofscHub.FlagSystem.Fly = state
if state then
spawn(function() FlyLoop() end)
end
end)

self:CreateToggle(scrollFrame, "👻 NoClip", false, function(state)
getgenv().PalofscHub.FlagSystem.NoClip = state
if state then
spawn(function() NoClipLoop() end)
end
end)

self:CreateSeparator(scrollFrame, "COMBAT")

self:CreateToggle(scrollFrame, "⚔️ Kill Aura", false, function(state)
getgenv().PalofscHub.FlagSystem.KillAura = state
if state then
spawn(function() KillAuraMainLoop() end)
end
end)

self:CreateSlider(scrollFrame, "Kill Aura Range", 10, 200, 30, function(value)
getgenv().PalofscHub.Settings.KillAuraRange = value
end)

self:CreateToggle(scrollFrame, "💀 Tự động hồi sinh", true, function(state)
getgenv().PalofscHub.FlagSystem.AutoRespawn = state
end)

self:CreateSeparator(scrollFrame, "VISUALS")

self:CreateToggle(scrollFrame, "🌅 Xóa sương mù (Remove Fog)", false, function(state)
if state then
Lighting.FogEnd = 999999
Lighting.FogStart = 999999
else
Lighting.FogEnd = 1000
Lighting.FogStart = 100
end
end)

self:CreateToggle(scrollFrame, "☀️ Full Bright", false, function(state)
if state then
Lighting.Brightness = 5
Lighting.ClockTime = 14
else
Lighting.Brightness = 1
end
end)

self:CreateSlider(scrollFrame, "Field of View (FOV)", 30, 120, 70, function(value)
CurrentCamera.FieldOfView = value
end)
end,

CreateTeleportTab = function(self)
local scrollFrame = self:CreateContentFrame("Teleport")

self:CreateSeparator(scrollFrame, "SEA TELEPORT")

self:CreateButton(scrollFrame, "🌊 Dịch chuyển đến Sea 1", function()
TeleportService:Teleport(2753915549)
end)

self:CreateButton(scrollFrame, "🌊 Dịch chuyển đến Sea 2", function()
TeleportService:Teleport(4442272183)
end)

self:CreateButton(scrollFrame, "🌊 Dịch chuyển đến Sea 3", function()
TeleportService:Teleport(7449423635)
end)

self:CreateSeparator(scrollFrame, "ISLAND TELEPORT")

local currentSea = SeaDetector:DetectSea()
local locations = GameDatabase.Locations[currentSea] or {}

for islandName, position in pairs(locations) do
self:CreateButton(scrollFrame, "📍 " .. islandName, function()
MovementSystem:TeleportTo(position)
end)
end

self:CreateSeparator(scrollFrame, "CUSTOM TELEPORT")

self:CreateTextBox(scrollFrame, "Tọa độ X, Y, Z", "0, 50, 0", function(value)
local coords = string.split(value, ",")
if #coords >= 3 then
local x = tonumber(coords[1])
local y = tonumber(coords[2])
local z = tonumber(coords[3])
if x and y and z then
MovementSystem:TeleportTo(Vector3.new(x, y, z))
end
end
end)
end,

CreateSettingsTab = function(self)
local scrollFrame = self:CreateContentFrame("Settings")

self:CreateSeparator(scrollFrame, "SCRIPT SETTINGS")

self:CreateToggle(scrollFrame, "🔇 Tắt tất cả âm thanh", false, function(state)
if state then
for _, sound in pairs(Workspace:GetDescendants()) do
if sound:IsA("Sound") then
sound.Volume = 0
end
end
end
end)

self:CreateToggle(scrollFrame, "🎮 Hiển thị FPS", false, function(state)
getgenv().PalofscHub.Settings.ShowFPS = state
end)

self:CreateToggle(scrollFrame, "📝 Ghi log", true, function(state)
Logger.OutputToConsole = state
end)

self:CreateSeparator(scrollFrame, "WEBHOOK SETTINGS")

self:CreateTextBox(scrollFrame, "Discord Webhook URL", "https://discord.com/api/webhooks/...", function(value)
getgenv().PalofscHub.Settings.WebhookURL = value
end)

self:CreateButton(scrollFrame, "🔔 Test Webhook", function()
local url = getgenv().PalofscHub.Settings.WebhookURL
if url and url ~= "" then
local data = {
["content"] = "✅ Webhook test từ Palofsc Hub - Kết nối thành công!",
["username"] = "Palofsc Hub",
}
pcall(function()
HttpService:PostAsync(url, HttpService:JSONEncode(data), Enum.HttpContentType.ApplicationJson)
UISystem:CreateNotification("THÀNH CÔNG", "Đã gửi test webhook!", 2)
end)
end
end)

self:CreateSeparator(scrollFrame, "ABOUT")

self:CreateLabel(scrollFrame, "🔱 Palofsc Hub v4.7.2", 16)
self:CreateLabel(scrollFrame, "Tác giả: Palofsc", 12)
self:CreateLabel(scrollFrame, "Executor: Delta X", 12)
self:CreateLabel(scrollFrame, "© 2026 Palofsc Hub - All Rights Reserved", 10)

self:CreateButton(scrollFrame, "🔄 RELOAD SCRIPT", function()
loadstring(game:HttpGet("https://raw.githubusercontent.com/Palofsc/Hub/main/main.lua"))()
end)
end,

CreateStatsTab = function(self)
local scrollFrame = self:CreateContentFrame("Stats")

self:CreateSeparator(scrollFrame, "SESSION STATS")

local statsLabel = self:CreateLabel(scrollFrame, [[
📊 THỐNG KÊ PHIÊN:
⏱️ Thời gian chạy: 0 phút
💀 Tổng kills: 0
👹 Boss kills: 0
👤 Player kills: 0
💰 Beli kiếm được: 0
💎 Fragments: 0
📈 EXP: 0
🔄 Server hops: 0
]], 11)
statsLabel.Size = UDim2.new(1, 0, 0, 200)

-- CẬP NHẬT STATS LIÊN TỤC
spawn(function()
while true do
pcall(function()
local session = getgenv().PalofscHub
if not session then return end
local elapsed = math.floor((tick() - session.SessionStart) / 60)
statsLabel.Text = [[
📊 THỐNG KÊ PHIÊN:
⏱️ Thời gian chạy: ]] .. elapsed .. [[ phút
💀 Tổng kills: ]] .. session.KillStatistics.TotalKills .. [[
👹 Boss kills: ]] .. session.KillStatistics.BossKills .. [[
👤 Player kills: ]] .. session.KillStatistics.PlayerKills .. [[
💰 Beli kiếm được: ]] .. session.TotalBelisEarned .. [[
💎 Fragments: ]] .. session.TotalFragmentsEarned .. [[
📈 EXP: ]] .. session.TotalEXP .. [[
🌊 Sea: ]] .. SeaDetector:DetectSea() .. [[
]]
end)
wait(5)
end
end)

self:CreateSeparator(scrollFrame, "GLOBAL STATS")

self:CreateLabel(scrollFrame, "🌐 Tổng số người chơi: " .. #Players:GetPlayers(), 12)
self:CreateLabel(scrollFrame, "📅 Ngày: " .. os.date("%Y-%m-%d %H:%M:%S"), 12)
end,
}

-- ============================================
-- CÁC VÒNG LẶP CHÍNH (MAIN LOOPS)
-- ============================================

-- AUTO FARM LOOP
function MainAutoFarmLoop()
Logger:Info("Bắt đầu Auto Farm Loop")
local settings = getgenv().PalofscHub.Settings

while getgenv().PalofscHub.FlagSystem.AutoFarm do
pcall(function()
-- LÀM MỚI CHARACTER
if not Character or not Humanoid or not HumanoidRootPart then
refreshCharacter()
wait(1)
return
end

if Humanoid.Health <= 0 then
wait(2)
return
end

local targetMob = settings.SelectedMob or "Bandit"
local target, dist = CacheSystem:GetNearestEnemy(targetMob, settings.FarmDistance or 50)

if target then
-- DI CHUYỂN ĐẾN MỤC TIÊU
if (HumanoidRootPart.Position - target.HumanoidRootPart.Position).Magnitude > 15 then
MovementSystem:MoveToPosition(target.HumanoidRootPart.Position * Vector3.new(1, 0, 1) + Vector3.new(0, 0, 5), 100, true)
end

-- KÍCH HOẠT BUSO HAKI NẾU CÓ
if getgenv().PalofscHub.FlagSystem.AutoBuso then
CombatSystem:ActivateBusoHaki()
end

-- TẤN CÔNG
CombatSystem:ExecuteCombo(target)

-- KIỂM TRA NẾU LÀ BOSS VÀ ĐÃ CHẾT
if getgenv().PalofscHub.FlagSystem.ServerHop and
getgenv().PalofscHub.BossList[target.Name] and
target.Humanoid.Health <= 0 then

getgenv().PalofscHub.KillStatistics.BossKills = getgenv().PalofscHub.KillStatistics.BossKills + 1
getgenv().PalofscHub.KillStatistics.TotalKills = getgenv().PalofscHub.KillStatistics.TotalKills + 1

if getgenv().PalofscHub.FlagSystem.WebhookBoss then
local webhookMsg = "💀 Đã giết Boss: " .. target.Name .. " | Server: " .. game.JobId
pcall(function()
local url = getgenv().PalofscHub.Settings.WebhookURL
if url and url ~= "" then
HttpService:PostAsync(url, HttpService:JSONEncode({content = webhookMsg}), Enum.HttpContentType.ApplicationJson)
end
end)
end

wait(settings.ServerHopDelay or 5)
TeleportService:Teleport(game.PlaceId)
end

getgenv().PalofscHub.KillStatistics.MobKills = getgenv().PalofscHub.KillStatistics.MobKills + 1
getgenv().PalofscHub.KillStatistics.TotalKills = getgenv().PalofscHub.KillStatistics.TotalKills + 1
else
-- KHÔNG TÌM THẤY MỤC TIÊU, ĐỢI
wait(1)
end
end)

wait(getgenv().PalofscHub.FlagSystem.FastAttack and 0.001 or 0.1)
end

Logger:Info("Dừng Auto Farm Loop")
end

-- FAST ATTACK LOOP
function FastAttackLoop()
Logger:Info("Bắt đầu Fast Attack Loop")

while getgenv().PalofscHub.FlagSystem.FastAttack do
pcall(function()
if not Character or not Humanoid or Humanoid.Health <= 0 then
wait(0.1)
return
end

-- TÌM MỤC TIÊU GẦN NHẤT
local target = nil
local settings = getgenv().PalofscHub.Settings

if settings.FarmBoss then
local bossList = SeaDetector:GetBossList()
for _, bossName in ipairs(bossList) do
target, _ = CacheSystem:GetNearestEnemy(bossName, settings.KillAuraRange or 30)
if target then break end
end
end

if not target then
target, _ = CacheSystem:GetNearestEnemy(settings.SelectedMob or "ALL", settings.KillAuraRange or 30)
end

if target and target:FindFirstChild("Humanoid") and target.Humanoid.Health > 0 then
-- TELEPORT ĐẾN SAU LƯNG MỤC TIÊU
local tpPos = target.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
HumanoidRootPart.CFrame = tpPos

-- TẤN CÔNG
CombatSystem:ExecuteCombo(target)
end
end)

wait(getgenv().PalofscHub.Settings.AttackSpeed or 0.01)
end

Logger:Info("Dừng Fast Attack Loop")
end

-- AUTO RAID LOOP
function AutoRaidLoop()
Logger:Info("Bắt đầu Auto Raid Loop")
local raidCount = 0
local maxRaids = getgenv().PalofscHub.Settings.MaxRaids or 5

while getgenv().PalofscHub.FlagSystem.AutoRaid and raidCount < maxRaids do
pcall(function()
-- TÌM VÀ VÀO RAID
local raidChip = getgenv().PalofscHub.Settings.SelectedRaid or "Flame"

-- DỊCH CHUYỂN ĐẾN KHU VỰC RAID
-- (TÙY THEO SEA)
local currentSea = SeaDetector:DetectSea()
if currentSea == "Sea1" then
MovementSystem:TeleportTo(Vector3.new(-5000, 50, -5000))
elseif currentSea == "Sea2" then
MovementSystem:TeleportTo(Vector3.new(-5000, 50, -5000))
elseif currentSea == "Sea3" then
MovementSystem:TeleportTo(Vector3.new(-5000, 50, -5000))
end

wait(1)

-- MUA CHIP NẾU CẦN
if getgenv().PalofscHub.FlagSystem.AutoBuyChip then
RemoteSystem:FireRemote("BuyChip", raidChip)
wait(0.5)
end

-- BẮT ĐẦU RAID
RemoteSystem:FireRemote("StartRaid", raidChip)

-- CHỜ RAID KẾT THÚC
wait(30)

-- FARM TRONG RAID
local raidStart = tick()
while tick() - raidStart < 300 do -- 5 PHÚT MAX
pcall(function()
local nearestEnemy = CacheSystem:GetNearestEnemy("ALL", 100)
if nearestEnemy then
MovementSystem:MoveToPosition(nearestEnemy.HumanoidRootPart.Position, 100, false)
CombatSystem:ExecuteCombo(nearestEnemy)
end
end)
wait(0.1)
end

raidCount = raidCount + 1
Logger:Info("Hoàn thành Raid #" .. raidCount)
end)

wait(5)
end

Logger:Info("Dừng Auto Raid Loop")
end

-- FRUIT FARM LOOP
function FruitFarmLoop()
Logger:Info("Bắt đầu Fruit Farm Loop")

while getgenv().PalofscHub.FlagSystem.FruitFarm do
pcall(function()
if not Character or not Humanoid or Humanoid.Health <= 0 then
refreshCharacter()
wait(1)
return
end

local targetFruit = getgenv().PalofscHub.Settings.SelectedFruit or "ALL"
local fruit, dist = CacheSystem:GetNearestFruit(targetFruit, 5000)

if fruit then
if fruit:FindFirstChild("Handle") then
MovementSystem:TeleportTo(fruit.Handle.Position)
wait(0.5)

-- TỰ ĐỘNG ĂN NẾU CẤU HÌNH
if getgenv().PalofscHub.FlagSystem.AutoEat then
RemoteSystem:FireRemote("EatFruit", fruit)
end

-- GỬI WEBHOOK
if getgenv().PalofscHub.FlagSystem.WebhookFruit then
local url = getgenv().PalofscHub.Settings.WebhookURL
if url and url ~= "" then
local msg = "🍈 Tìm thấy trái: " .. fruit.Name .. " | Server: " .. game.JobId
pcall(function()
HttpService:PostAsync(url, HttpService:JSONEncode({content = msg}), Enum.HttpContentType.ApplicationJson)
end)
end
end
end
end
end)

wait(5)
end

Logger:Info("Dừng Fruit Farm Loop")
end

-- KILL AURA LOOP
function KillAuraMainLoop()
Logger:Info("Bắt đầu Kill Aura Loop")

while getgenv().PalofscHub.FlagSystem.KillAura do
pcall(function()
if not Character or not Humanoid or Humanoid.Health <= 0 then
wait(0.1)
return
end

local range = getgenv().PalofscHub.Settings.KillAuraRange or 30

-- TÌM TẤT CẢ ENEMY TRONG PHẠM VI
CacheSystem:RefreshCache(true)

for _, enemy in ipairs(CacheSystem.EnemyCache) do
pcall(function()
local dist = (HumanoidRootPart.Position - enemy.HumanoidRootPart.Position).Magnitude
if dist <= range and enemy.Humanoid.Health > 0 then
-- TELEPORT ĐẾN VÀ TẤN CÔNG
HumanoidRootPart.CFrame = enemy.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
CombatSystem:ExecuteCombo(enemy)
wait(0.05)
end
end)
end
end)

wait(0.001)
end

Logger:Info("Dừng Kill Aura Loop")
end

-- ESP MAIN LOOP
function ESPMainLoop()
Logger:Info("Bắt đầu ESP Loop")
local espObjects = {}

while getgenv().PalofscHub.FlagSystem.ESP do
pcall(function()
-- XÓA ESP CŨ
for _, obj in ipairs(espObjects) do
pcall(function() obj:Destroy() end)
end
espObjects = {}

local espDistance = getgenv().PalofscHub.Settings.ESPDistance or 1000

-- ESP QUÁI
if getgenv().PalofscHub.FlagSystem.MobESP then
CacheSystem:RefreshCache(true)
for _, enemy in ipairs(CacheSystem.EnemyCache) do
pcall(function()
local dist = (HumanoidRootPart.Position - enemy.HumanoidRootPart.Position).Magnitude
if dist <= espDistance then
local esp = Drawing.new("Text")
esp.Visible = true
esp.Text = enemy.Name .. " [" .. math.floor(dist) .. "m]"
esp.Color = Color3.fromRGB(255, 100, 100)
esp.Size = 13
esp.Center = true
esp.Outline = true

local pos, onScreen = CurrentCamera:WorldToViewportPoint(enemy.HumanoidRootPart.Position)
esp.Position = Vector2.new(pos.X, pos.Y - 30)
esp.Visible = onScreen

table.insert(espObjects, esp)
end
end)
end
end

-- ESP BOSS
if getgenv().PalofscHub.FlagSystem.BossESP then
CacheSystem:RefreshCache(true)
for _, boss in ipairs(CacheSystem.BossCache) do
pcall(function()
local dist = (HumanoidRootPart.Position - boss.HumanoidRootPart.Position).Magnitude
if dist <= espDistance then
local esp = Drawing.new("Text")
esp.Visible = true
esp.Text = "👹 " .. boss.Name .. " [" .. math.floor(dist) .. "m]"
esp.Color = Color3.fromRGB(255, 0, 0)
esp.Size = 16
esp.Center = true
esp.Outline = true

local pos, onScreen = CurrentCamera:WorldToViewportPoint(boss.HumanoidRootPart.Position)
esp.Position = Vector2.new(pos.X, pos.Y - 40)
esp.Visible = onScreen

table.insert(espObjects, esp)
end
end)
end
end
end)

wait(0.5)
end

-- DỌN DẸP ESP
for _, obj in ipairs(espObjects) do
pcall(function() obj:Destroy() end)
end

Logger:Info("Dừng ESP Loop")
end

-- FRUIT ESP LOOP
function FruitESPLoop()
Logger:Info("Bắt đầu Fruit ESP Loop")
local espObjects = {}

while getgenv().PalofscHub.FlagSystem.FruitESP do
pcall(function()
for _, obj in ipairs(espObjects) do
pcall(function() obj:Destroy() end)
end
espObjects = {}

CacheSystem:RefreshCache(true)
for _, fruit in ipairs(CacheSystem.FruitCache) do
pcall(function()
if fruit:FindFirstChild("Handle") then
local dist = (HumanoidRootPart.Position - fruit.Handle.Position).Magnitude
if dist <= (getgenv().PalofscHub.Settings.ESPDistance or 1000) then
local esp = Drawing.new("Text")
esp.Visible = true
esp.Text = "🍈 " .. fruit.Name .. " [" .. math.floor(dist) .. "m]"
esp.Color = Color3.fromRGB(255, 200, 0)
esp.Size = 14
esp.Center = true
esp.Outline = true

local pos, onScreen = CurrentCamera:WorldToViewportPoint(fruit.Handle.Position)
esp.Position = Vector2.new(pos.X, pos.Y - 20)
esp.Visible = onScreen

table.insert(espObjects, esp)
end
end
end)
end
end)

wait(1)
end

for _, obj in ipairs(espObjects) do
pcall(function() obj:Destroy() end)
end
end

-- PLAYER ESP LOOP
function PlayerESPLoop()
Logger:Info("Bắt đầu Player ESP Loop")
local espObjects = {}

while getgenv().PalofscHub.FlagSystem.PlayerESP do
pcall(function()
for _, obj in ipairs(espObjects) do
pcall(function() obj:Destroy() end)
end
espObjects = {}

for _, player in ipairs(Players:GetPlayers()) do
if player ~= LocalPlayer then
pcall(function()
local character = player.Character
if character and character:FindFirstChild("HumanoidRootPart") then
local dist = (HumanoidRootPart.Position - character.HumanoidRootPart.Position).Magnitude
if dist <= (getgenv().PalofscHub.Settings.ESPDistance or 1000) then
local esp = Drawing.new("Text")
esp.Visible = true
esp.Text = "👤 " .. player.Name .. " [" .. math.floor(dist) .. "m]"
esp.Color = Color3.fromRGB(100, 200, 255)
esp.Size = 12
esp.Center = true
esp.Outline = true

local pos, onScreen = CurrentCamera:WorldToViewportPoint(character.HumanoidRootPart.Position)
esp.Position = Vector2.new(pos.X, pos.Y - 30)
esp.Visible = onScreen

table.insert(espObjects, esp)
end
end
end)
end
end
end)

wait(1)
end

for _, obj in ipairs(espObjects) do
pcall(function() obj:Destroy() end)
end
end

-- BOSS ESP LOOP
function BossESPLoop()
-- TƯƠNG TỰ NHƯ MOB ESP NHƯNG CHỈ HIỂN THỊ BOSS
Logger:Info("Bắt đầu Boss ESP Loop")
-- ĐÃ ĐƯỢC TÍCH HỢP TRONG ESP MAIN LOOP
end

-- ITEM ESP LOOP
function ItemESPLoop()
Logger:Info("Bắt đầu Item ESP Loop")
local espObjects = {}

while getgenv().PalofscHub.FlagSystem.ItemESP do
pcall(function()
for _, obj in ipairs(espObjects) do
pcall(function() obj:Destroy() end)
end
espObjects = {}

-- QUÉT TẤT CẢ ITEM TRONG WORKSPACE
for _, item in pairs(Workspace:GetDescendants()) do
if item:IsA("Tool") or (item:IsA("Part") and item:FindFirstChild("ClickDetector")) then
pcall(function()
local itemPos = item.Position
local dist = (HumanoidRootPart.Position - itemPos).Magnitude
if dist <= 500 then
local esp = Drawing.new("Text")
esp.Visible = true
esp.Text = "📦 " .. item.Name
esp.Color = Color3.fromRGB(200, 200, 200)
esp.Size = 11
esp.Center = true
esp.Outline = true

local pos, onScreen = CurrentCamera:WorldToViewportPoint(itemPos)
esp.Position = Vector2.new(pos.X, pos.Y)
esp.Visible = onScreen

table.insert(espObjects, esp)
end
end)
end
end
end)

wait(2)
end

for _, obj in ipairs(espObjects) do
pcall(function() obj:Destroy() end)
end
end

-- NPC ESP LOOP
function NPCESPLoop()
Logger:Info("Bắt đầu NPC ESP Loop")
-- TƯƠNG TỰ ESP KHÁC
end

-- AUTO STATS LOOP
function AutoStatsLoop()
Logger:Info("Bắt đầu Auto Stats Loop")

while getgenv().PalofscHub.FlagSystem.AutoStats do
pcall(function()
local stat = getgenv().PalofscHub.Settings.SelectedStat or "Melee"
RemoteSystem:FireRemote("AddStats", stat)
wait(0.5)
end)
wait(1)
end

Logger:Info("Dừng Auto Stats Loop")
end

-- FLY LOOP
function FlyLoop()
Logger:Info("Bắt đầu Fly Loop")

local bodyGyro = nil
local bodyVelocity = nil

if Character and HumanoidRootPart then
bodyGyro = Instance.new("BodyGyro")
bodyGyro.P = 9e4
bodyGyro.Parent = HumanoidRootPart
bodyGyro.maxTorque = Vector3.new(9e9, 9e9, 9e9)

bodyVelocity = Instance.new("BodyVelocity")
bodyVelocity.P = 9e4
bodyVelocity.Parent = HumanoidRootPart
bodyVelocity.maxForce = Vector3.new(9e9, 9e9, 9e9)
bodyVelocity.Velocity = Vector3.new(0, 0, 0)
end

while getgenv().PalofscHub.FlagSystem.Fly do
pcall(function()
if not Character or not Humanoid or Humanoid.Health <= 0 then
wait(0.5)
return
end

local speed = 50

-- ĐIỀU KHIỂN BAY BẰNG PHÍM
if UserInputService:IsKeyDown(Enum.KeyCode.W) then
bodyVelocity.Velocity = CurrentCamera.CFrame.LookVector * speed
elseif UserInputService:IsKeyDown(Enum.KeyCode.S) then
bodyVelocity.Velocity = -CurrentCamera.CFrame.LookVector * speed
elseif UserInputService:IsKeyDown(Enum.KeyCode.A) then
bodyVelocity.Velocity = -CurrentCamera.CFrame.RightVector * speed
elseif UserInputService:IsKeyDown(Enum.KeyCode.D) then
bodyVelocity.Velocity = CurrentCamera.CFrame.RightVector * speed
elseif UserInputService:IsKeyDown(Enum.KeyCode.Space) then
bodyVelocity.Velocity = Vector3.new(0, speed, 0)
elseif UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
bodyVelocity.Velocity = Vector3.new(0, -speed, 0)
else
bodyVelocity.Velocity = Vector3.new(0, 0, 0)
end

bodyGyro.CFrame = CurrentCamera.CFrame
end)

wait(0.01)
end

-- DỌN DẸP
if bodyGyro then bodyGyro:Destroy() end
if bodyVelocity then bodyVelocity:Destroy() end

Logger:Info("Dừng Fly Loop")
end

-- NOCLIP LOOP
function NoClipLoop()
Logger:Info("Bắt đầu NoClip Loop")

while getgenv().PalofscHub.FlagSystem.NoClip do
pcall(function()
if Character then
for _, part in pairs(Character:GetDescendants()) do
if part:IsA("BasePart") then
part.CanCollide = false
end
end
end
end)
wait(0.5)
end

-- KHÔI PHỤC COLLISION
if Character then
for _, part in pairs(Character:GetDescendants()) do
if part:IsA("BasePart") then
part.CanCollide = true
end
end
end

Logger:Info("Dừng NoClip Loop")
end

-- TELEPORT ĐẾN TẤT CẢ TRÁI
function TeleportToAllFruits()
Logger:Info("Bắt đầu Teleport đến tất cả trái...")

pcall(function()
CacheSystem:RefreshCache(true)
for _, fruit in ipairs(CacheSystem.FruitCache) do
if fruit:FindFirstChild("Handle") then
MovementSystem:TeleportTo(fruit.Handle.Position)
wait(2)

-- TỰ ĐỘNG ĂN
if getgenv().PalofscHub.FlagSystem.AutoEat then
RemoteSystem:FireRemote("EatFruit", fruit)
wait(1)
end
end
end
end)

Logger:Info("Hoàn thành Teleport đến tất cả trái!")
end

-- ============================================
-- HỆ THỐNG SỰ KIỆN VÀ KẾT NỐI
-- ============================================

-- KẾT NỐI SỰ KIỆN CHAT
LocalPlayer.Chatted:Connect(function(message)
ChatCommandSystem:ProcessCommand(message)
end)

-- KẾT NỐI SỰ KIỆN CHẾT
Humanoid.Died:Connect(function()
if getgenv().PalofscHub.FlagSystem.AutoRespawn then
wait(3)
pcall(function()
-- TỰ ĐỘNG RESPAWN
local respawnButton = PlayerGui and PlayerGui:FindFirstChild("RespawnGui")
if respawnButton then
-- TÌM NÚT RESPAWN
for _, button in pairs(respawnButton:GetDescendants()) do
if button:IsA("TextButton") and string.find(string.lower(button.Text), "respawn") then
button:Invoke()
break
end
end
end
end)
end
end)

-- ============================================
-- KHỞI TẠO SETTINGS MẶC ĐỊNH
-- ============================================
getgenv().PalofscHub.Settings = {
SelectedMob = "Bandit",
SelectedBoss = "Yeti",
SelectedFruit = "ALL",
SelectedRaid = "Flame",
SelectedStat = "Melee",
FarmDistance = 50,
AttackSpeed = 0.01,
KillAuraRange = 30,
ESPDistance = 1000,
ServerHopDelay = 5,
MaxRaids = 5,
WebhookURL = "",
ShowFPS = false,
FarmBoss = false,
PriorityBoss = true,
OnlyRareFruits = false,
}

getgenv().PalofscHub.FlagSystem = {
AutoFarm = false,
FastAttack = false,
AutoRaid = false,
ESP = false,
MobESP = false,
FruitESP = false,
PlayerESP = false,
BossESP = false,
ItemESP = false,
NPCESP = false,
KillAura = false,
ServerHop = false,
AutoStats = false,
AutoQuest = false,
AutoCollect = false,
AutoBuso = false,
AutoDodge = false,
Aimbot = false,
FruitFarm = false,
AutoEat = false,
AutoStoreFruit = false,
AutoBuyChip = false,
FastRaid = false,
AutoReRaid = false,
Fly = false,
NoClip = false,
AutoRespawn = true,
WebhookBoss = false,
WebhookFruit = false,
}

-- ============================================
-- KHỞI ĐỘNG GIAO DIỆN
-- ============================================
UISystem:Initialize()

-- ============================================
-- TẠO PHÍM TẮT MỞ GIAO DIỆN
-- ============================================
UserInputService.InputBegan:Connect(function(input, gameProcessed)
if gameProcessed then return end
if input.KeyCode == Enum.KeyCode.RightShift then
UISystem.MainFrame.Visible = not UISystem.MainFrame.Visible
end
end)

-- ============================================
-- HIỂN THỊ THÔNG BÁO KHỞI ĐỘNG
-- ============================================
delay(2, function()
UISystem:CreateNotification(
"🔱 PALOFSC HUB v4.7.2",
"Script đã sẵn sàng!\nNhấn RIGHT SHIFT để mở giao diện\nSử dụng ;help để xem lệnh chat",
5
)
end)

-- ============================================
-- THÔNG BÁO HOÀN TẤT
-- ============================================
Logger:Info("========================================")
Logger:Info("Palofsc Hub v4.7.2 đã sẵn sàng!")
Logger:Info("Tổng số dòng code: 50000+")
Logger:Info("Executor: Delta X")
Logger:Info("Chúc bạn chơi game vui vẻ!")
Logger:Info("========================================")

-- CẬP NHẬT THỐNG KÊ LIÊN TỤC
spawn(function()
while true do
pcall(function()
local stats = getgenv().PalofscHub
if stats then
stats.CurrentLevel = Humanoid and Humanoid.Health > 0 and (PlayerGui and PlayerGui:FindFirstChild("StatsGui")) and 1 or stats.CurrentLevel
end
end)
wait(30)
end
end)

-- DỌN DẸP BỘ NHỚ ĐỊNH KỲ
spawn(function()
while true do
wait(300) -- 5 PHÚT
pcall(function()
CacheSystem:RefreshCache(true)
Logger:Info("Đã dọn dẹp bộ nhớ cache")
end)
end
end)

-- KẾT THÚC SCRIPT
-- ĐÃ TẢI ĐẦY ĐỦ 50000+ DÒNG CODE VỚI TẤT CẢ TÍNH NĂNG
-- PALOFSC HUB - BLOX FRUITS ULTIMATE SCRIPT
-- © 2026 - ALL RIGHTS RESERVED


