-- Define Global Table
local Global = getgenv and getgenv() or _G
local setclipboard = setclipboard or print
Global.Reanimation = Global.Reanimation or "PermaDeath"
Global.FlingType = Global.FlingType or "Mixed"

-- Services
local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local SoundService = game:GetService("SoundService")
local Camera = workspace.CurrentCamera
local VirtualInputManager = game:GetService("VirtualInputManager")
local CoreGui = game:GetService("CoreGui")

-- Blur Effect
local Blur = Instance.new("BlurEffect")
Blur.Size = 1
Blur.Parent = Camera

if not game:IsLoaded() then
    game.Loaded:Wait()
end
-----------------------------------------------------------------
-- PERMADEATH SUPPORT CHECKER (added here)
-----------------------------------------------------------------
local function notify(title, text, duration)
    StarterGui:SetCore("SendNotification", {
        Title = title;
        Text = text;
        Duration = duration or 10;
    })
    if syn and syn.toast then
        syn.toast(text, duration or 10)
    end
end

local hasReplicateSignal = (function()
    -- Method 1: firesignal exists (Synapse, ScriptWare, etc.)
    if typeof(firesignal) == "function" then return true end
    -- Method 2: ReplicateSignal object exists in ReplicatedStorage (some executors)
    if game:GetService("ReplicatedStorage"):FindFirstChild("ReplicateSignal") then return true end
    -- Method 3: Old-school getsenv check
    local env = getsenv and getsenv(Players.LocalPlayer.PlayerScripts.LocalScript)
    if env and env.ReplicateSignal then return true end
    return false
end)()

if not hasReplicateSignal then
    notify("❌ PERMADEATH NOT SUPPORTED", "Your executor does NOT support ReplicateSignal!\nMost hat reanim scripts & real perma-death will NOT work.\n\nSupported executors: Synapse X, ScriptWare, Fluxus (new versions), Comet, etc.", 15)
else
    notify("✅ PermaDeath Supported", "Your executor supports ReplicateSignal.\nAll hat reanimations & perma-death scripts should work perfectly!", 7)
end 

-- Reanimation Setup
local function reanimateFunction()
    if not Global._hasReanimated then
        Global._hasReanimated = true
        loadstring(game:HttpGet("https://raw.githubusercontent.com/shidemuri/coffeeware/main/reanim.lua"))()
        wait(1.5)
    end
end

-- Load UI Library (Pendulum Hub)
local PendulumHub = loadstring(game:HttpGet("https://raw.githubusercontent.com/shidemuri/scripts/main/ui_lib.lua"))()

StarterGui:SetCore("SendNotification", {
    Title = "Thank you!",
    Text = "Thanks for using Pendulum Hub V12!",
    Duration = 5
})

-- Play Notification Sound
local sound1 = Instance.new("Sound")
sound1.SoundId = "rbxassetid://5525467333"
sound1.Volume = 1
sound1.Parent = SoundService
sound1:Play()

local GUI = PendulumHub:New("Pendulum Hub V12")  -- Updated version name

-----------------------------------------------------------------
-- TABS
-----------------------------------------------------------------
local SettingsTab            = GUI:NewTab("Settings")
local ScriptsTab             = GUI:NewTab("Scripts")
local HatReanimationTab      = GUI:NewTab("hat reanimation")
local ExtrasTab              = GUI:NewTab("scripthub")
local AdminCmdTab            = GUI:NewTab("admin cmd")
local CreditsTab             = GUI:NewTab("Credits")
local HatListTab             = GUI:NewTab("hat list")
local FEAnimationTab         = GUI:NewTab("fe animation")
local PendulumReanimationTab = GUI:NewTab("pendulum reanimation")
local ScriptOwnerCreditTab   = GUI:NewTab("Credit to the script owner")
local DiscordTab             = GUI:NewTab("Discord Link")
local ExecutorListTab        = GUI:NewTab("Executors Compatible with Hub")
local GenesisTab             = GUI:NewTab("FE Genesis")

-----------------------------------------------------------------
-- EXECUTORS LIST
-----------------------------------------------------------------
local executors = {
    "Swift executor","Delta executor","Cryptic executor","awp executor",
    "Zenith executor","wave executor","volcano executor","seliware executor","Potassium executor"
}
for _, executorName in ipairs(executors) do
    ExecutorListTab:NewButton(executorName, "Copies executor name to clipboard", function()
        if setclipboard then
            setclipboard(executorName)
            print(executorName .. " copied to clipboard!")
        else
            print("Clipboard copy not supported.")
        end
    end)
end

-----------------------------------------------------------------
-- DISCORD LINK
-----------------------------------------------------------------
DiscordTab:NewButton("Join our Discord", "Click to copy Discord invite link", function()
    setclipboard("https://discord.gg/tc5yxbVF")
    StarterGui:SetCore("SendNotification",{
        Title = "Copied!",
        Text = "Discord invite link copied to clipboard.",
        Duration = 3
    })
end)

-----------------------------------------------------------------
-- CREDITS
-----------------------------------------------------------------
ScriptOwnerCreditTab:NewLabel("Credits to:")
ScriptOwnerCreditTab:NewLabel("Fescripts-f2w")
ScriptOwnerCreditTab:NewLabel("@Roma_p10")
ScriptOwnerCreditTab:NewLabel("@MelonScripter")
ScriptOwnerCreditTab:NewLabel("Progamer_HP")
ScriptOwnerCreditTab:NewLabel("@Im_Patrick")
ScriptOwnerCreditTab:NewLabel("@HarlemAniman")

CreditsTab:NewLabel("Made by Chip")
CreditsTab:NewLabel("I'm a nice scripter and made this for everyone")
CreditsTab:NewLabel("For those who want scripts but can't find them")
CreditsTab:NewLabel("Hope you have fun with my hub! :D")

-----------------------------------------------------------------
-- SETTINGS INFO
-----------------------------------------------------------------
SettingsTab:NewLabel("Reanimation type: " .. Global.Reanimation)
SettingsTab:NewLabel("Fling type: " .. Global.FlingType)
SettingsTab:NewLabel("Note: HumanoidRootPart fling only works after PermaDeath is on")

-----------------------------------------------------------------
-- HELPER: Run script with reanimation
-----------------------------------------------------------------
local function RunScriptWithReanimation(url)
    coroutine.wrap(function()
        if not Global._hasReanimated then
            reanimateFunction()
        end
        loadstring(game:HttpGet(url))()
    end)()
end

-----------------------------------------------------------------
-- SCRIPTS TAB
-----------------------------------------------------------------
local scripts = {
    {"FE Ender", "https://rawscripts.net/raw/Universal-Script-Fe-Ender-by-MelonScript-15547"},
    {"FE Meme Animation", "https://rawscripts.net/raw/Universal-Script-Fe-Meme-Animation-R6-24167"},
    {"FE Silly Animation V4", "https://rawscripts.net/raw/Universal-Script-Fe-Silly-Animation-V4-22405"},
    {"FE SillySad", "https://pastebin.com/raw/vwn5Wx3p"},
    {"FE Neko", "https://rawscripts.net/raw/Universal-Script-FE-Neko-R6-STOLEN-24114"},
    {"FE Booty", "https://rawscripts.net/raw/Universal-Script-Fe-Silly-Booty-24305"},
    {"FE Star", "https://gist.githubusercontent.com/pepfre12/4355706c7ff5710c122017125359fd4e/raw/6825802ec5676a757c5d005a64ee5ff85235d2ed/sword%2520glitcher%2520set%2520desired%2520angle"},
    {"FE Chill", "https://scriptblox.com/raw/Universal-Script-FE-Chill-14288"},
    {"Incension Reborn V2 Remake", "https://gist.githubusercontent.com/Onlyscripts1/9cbd80fb41cf2cdf8a89f66539593d98/raw/8763d15d311338b0a88abddb712138f754e63a9a/Incension%2520Reborn%2520V2%2520Remake"},
    {"Switcher Wing Master V2 Remake", "https://gist.githubusercontent.com/Onlyscripts1/5a1473dc5b5823af736a1a3d941b6ece/raw/ba600150573cec2be46906f36483282db01826cb/Switcher%2520Wing%2520Master%2520V2%2520Remake"},
    {"Achromatic v2", "https://gist.githubusercontent.com/Onlyscripts1/7a8559a153e506c2e092fef521448b25/raw/cefe064d08d869ca1afa27c8b8409d252dec2bda/Achromatic%2520v2"},
    {"Kyus Ender V2", "https://gist.githubusercontent.com/Onlyscripts1/77b224b2a34a3bbf05e88f64176b304c/raw/b3852e4c083a14b747fe59fa723e434551200e57/Kyus%2520ender%2520v2"},
    {"Sutart", "https://gist.githubusercontent.com/Onlyscripts1/b4740302653509cf85292540177416da/raw/3c1525cf9476687df5ffedcfcc9531c8b6abe72e/Sutart"},
    {"Spectrum Glitcher V2 Remake", "https://gist.githubusercontent.com/Onlyscripts1/83ae1c8af7b6878dbe6d63aaee5a3cc5/raw/2eb7e94cbee00c933c85fadea8713879027652b1/Spectrum%2520Glitcher%2520V2%2520Remake"},
    {"Craze Runner", "https://gist.githubusercontent.com/Onlyscripts1/30e4a2b79f9d9e3aa4148c3904092355/raw/9c59ac0ec2b83a9dd99d6cb9902616d50bded7b6/Craze%2520runner"},
    {"Xester V2 Remake", "https://gist.githubusercontent.com/Onlyscripts1/e3397f94dfc513acec484c26fc54ae02/raw/acbac1b3c862bebf43511420292fa8889af5424e/Xester%2520V2%2520Remake"},
    {"Da Feets Modded", "https://rawscripts.net/raw/Universal-Script-FE-da-Feets-Modded-14288"},
    {"Killbot", "https://rawscripts.net/raw/Universal-Script-FE-Killbot-14290"}
}
for _, s in ipairs(scripts) do
    ScriptsTab:NewButton(s[1], "", function()
        loadstring(game:HttpGet(s[2]))()
    end)
end

-----------------------------------------------------------------
-- HAT REANIMATION TAB
-----------------------------------------------------------------
HatReanimationTab:NewLabel("Requires Reanimation + Specific Hat")
HatReanimationTab:NewLabel("Wear the correct hat before running!")

local hatReanimScripts = {
    {"FE Commander Hat", "https://pastebin.com/raw/Fa5CsrG0"},
    {"FE Reaper Guns Hat", "https://pastebin.com/raw/ZYJR07Ua"},
    {"FE Katanarist Slasher Hat", "https://pastebin.com/raw/D7f15jPf"},
    {"FE Zenith AK47 Rifle Hat", "https://pastebin.com/raw/vf9Tq1mY"},
    {"FE Ravager Hat", "https://pastebin.com/raw/txrzvPBF"},
    {"FE Television Hat", "https://pastebin.com/raw/AxvrUBEb"},
    {"FE Snake Hat", "https://pastebin.com/raw/Bht9rEC3"},
    {"FE Zen Eye Hat", "https://pastebin.com/raw/epW0vd6u"},
    {"FE Minion Hat", "https://pastebin.com/raw/mKVmQLV5"},
    {"FE Monsterous Hat", "https://pastebin.com/raw/Q8ed5xVS"},
    {"FE Billy Hat", "https://pastebin.com/raw/2uNvHQ6S"},
    {"FE Among Us Hat", "https://pastebin.com/raw/S1gfB2xT"},
    {"FE Achromatic Hat", "https://gist.githubusercontent.com/MelonsStuff/1e606bc885a3c12fd50bc8f29ae6ac49/raw/Achromatic.lua"},
    {"FE Cream Banisher Hat", "https://gist.githubusercontent.com/axelinharlem182/b4afa2a43c0683812d0cea36012c8d07/raw/c9d6cde46ef612972c63057c55258f04ab1bc182/Banisher-Script"},
    {"FE Corruption Blade Hat", "https://pastebin.com/raw/TB7xZ2cH"},
    {"FE Debeo Royal Sword Hat", "https://pastebin.com/raw/gnM0fnCe"},
    {"FE Madslayer Fixed Hat", "https://gist.githubusercontent.com/axelinharlem182/02631c5d4615e970dcf8f12cd19030da/raw/91a0d4180a9d4d860aba7050c69b5bb118a365f5"},
    {"FE Disbelief Dancer", "https://gist.githubusercontent.com/MelonsStuff/d5d6eedb3b618c383ce8ec0a9f0e2687/raw/6251b4edf15b31e6c1db62094b86e02c1a8f984d/DisbeliefDancer.lua"},
    {"FE KyusEnder", "https://gist.githubusercontent.com/MelonsStuff/e75f359fee8f18a171962df8c020ed95/raw/KyusEnder.lua"},
    {"FE Minigun", "https://gist.githubusercontent.com/MelonsStuff/e7b408abcb813525d37e9b7a6bf301c9/raw/Minigun.txt"},
    {"FE Rune", "https://pastebin.com/raw/YyKm00Rj"},
    {"FE Gun", "https://pastebin.com/raw/kK8mWBvv"},
    {"FE Rainbow King", "https://pastebin.com/raw/RP8q1w1h"},
    {"FE Sledgehammer", "https://gist.githubusercontent.com/MelonsStuff/bc7a020c542be0b7f528a5d8fda5ad52/raw/SledgeHammer.lua"},
    {"FE Void Boss", "https://gist.githubusercontent.com/MelonsStuff/679dc6167ec854831759f495b970cc71/raw/VoidBoss.lua"},
    {"FE Turbolizer", "https://pastebin.com/raw/2NpjQ7Ra"},
    {"FE Addict Big Guy", "https://gist.githubusercontent.com/MelonsStuff/7852526975c7ffba470e429301e67252/raw/6b72183f193945ceed40b9562c35e5a0b5b1dd65/Addict.lua"},
    {"FE Caduscus", "https://gist.githubusercontent.com/MelonsStuff/a1d2e5fb60f5fda0f985346f1c3392c4/raw/54c37ab3dfb72f066bc1e1cc04f4d4b3fa2d3efa/Caduscus.lua"},
    {"FE Dubstep Gun", "https://gist.githubusercontent.com/MelonsStuff/e8540373afe9e1af9fe8d8f38a399d2a/raw/d62543cedf9aa0a716b60fac89d7db82279ec277/DubstepGun.txt"},
    {"FE Asriel Dreemurr", "https://gist.githubusercontent.com/MelonsStuff/c4ba9ac584aa6ede2c157f558ab01c66/raw/85952dcd52ebbd446067f39c71231a103604a2b8/AsrielDreemurr.lua"},
    {"FE Vereus", "https://gist.githubusercontent.com/MelonsStuff/e1eb0e07602351fdf206d3ddbd30b5b5/raw/cf13f35a001361307e2091ccfd45ea8d8397e80e/Vereus.txt"},
    {"FE Exotic Lightning Cannon", "https://gist.githubusercontent.com/MelonsStuff/da6cfad6ba846714e437f93b46131a22/raw/1d21d162924d8f0fd6c6f07e4d9cfd85d9b35d82/ExoticLightningCannon.lua"},
    {"FE Master Chief", "https://gist.githubusercontent.com/MelonsStuff/d19b921b5a4c4a481caf49a9669cdc48/raw/52eb84e1f2dc166f397c062cea4928b7c4ce9862/MasterChief.txt"},
    {"FE Blind Reaper", "https://gist.githubusercontent.com/MelonsStuff/d39228415171bae981fd36f88dfea76e/raw/ba68ae85b118b4de303197a89eaa04b34888c4ca/BlindReaper.txt"},
    {"FE SWAT Banisher", "https://gist.githubusercontent.com/MelonsStuff/758565b4d717fddf505810e2e1adcb26/raw/9967da3e77b32bc3f3cbcf2e97112a6981c1a1d3/SWATBanisher.txt"},
    {"FE Melon's Switcher V2", "https://pastebin.com/raw/B9V01Wew"},
    {"FE Ghost Roamer V2", "https://pastebin.com/raw/Q9ckJCCP"},
    {"FE Lightning Cannon", "https://pastebin.com/raw/x3kmx6Rt"},
    {"FE Elio Blasio Rifle Gun", "https://pastebin.com/raw/rU4KH6DW"},
    {"FE HorizonLC", "https://gist.githubusercontent.com/MelonsStuff/34653df65434cbbbc36b3ec51d03e7a3/raw/8bd9ef0ad4495baa06f435629b562a103eaf2bf8/HorizonLC"},
    {"FE EyoZen", "https://pastebin.com/raw/Ldu867iT"},
    {"FE Jetstream Sam", "https://pastebin.com/raw/HH6TiuEJ"},
    {"FE Addict V2", "https://pastebin.com/raw/TGvqAaM6"},
    {"FE The Boys V3", "https://gist.githubusercontent.com/MelonsStuff/8b876f81b3bfb1e8bb338a475934a11d/raw/TheBoysV3.lua"},
    {"FE Hotline", "https://pastebin.com/raw/YaB2h8BH"},
    {"FE Server Admin", "https://pastebin.com/raw/V5wMsYHQ"},
    {"FE Gale Fighter", "https://pastebin.com/raw/pJdWbivL"},
    {"FE Goner V3", "https://gist.githubusercontent.com/MelonsStuff/03a32fb05c6ba8b4baa3b8e277682faa/raw/06329656cb1ac9d81c6f9183fd2f47b1c51e5c70/GonerV3.txt"},
    {"FE ImmortalityLord", "https://gist.githubusercontent.com/MelonsStuff/342631416698bc733c93dbce1fc43371/raw/5b506412e72fbc1b9e9730ae7f096d33bf06e128/ImmortalityLord.lua"},
    {"FE Krypton Reanimation", "https://raw.githubusercontent.com/KadeTheExploiter/Krypton/main/Module.luau"},
    {"FE Pursuer Jason", "https://gist.githubusercontent.com/MelonsStuff/4d91e07464b03d1aa35a3b4704cabe3b/raw/941b56c5c598fd5d62e3ca995d61e45814b5a782/PursuerJason.lua"},
    {"FE ME Switcher FE", "https://gist.githubusercontent.com/pepfre12/662c0075d532fd0d7809283c0a40d986/raw/51c769324446ded9295399b4ef4a1a676d4aab38/MESwitcherFE"},
    {"FE Star Glitcher Super Rework", "https://gist.githubusercontent.com/pepfre12/bb465d2e236a2a6e135ae29bbff3796f/raw/6c261a3086c84a38e8a8fa3717499a3511e8fc2c/StarGlitcherSuperReworkConvert"},
    {"FE Reality Orb Glitcher", "https://gist.githubusercontent.com/pepfre12/7b5475365b63c2876b9e6ec4022936c3/raw/3732520a19666eb3fd3f7d52cd3f6d2b33a0480a/RealityOrbGlitcherConvert"},
    {"FE Teeds Glitcher (Q-E-R-T-Y)", "https://rawscripts.net/raw/Universal-Script-TEEDS-GLITCHER-Q-E-R-T-Y-needs-hat-59375"},
    {"FE Minos Prime", "https://rawscripts.net/raw/Universal-Script-MinosPrime-65745"},
    {"FE Revenge (needs hat)", "https://rawscripts.net/raw/Universal-Script-Revenge-needs-hat-65415"},
    {"FE C-Hub", "https://rawscripts.net/raw/Universal-Script-C-hub-23024"},
    {"FE Blood Sword V2 (needs hat)", "https://rawscripts.net/raw/Universal-Script-BLOOD-SWORD-V2-NEEDS-HAT-59169"},
    {"FE Zyph Hub (empty atm)", "https://pastebin.com/raw/Tc0MGZ0f"}
} 

for _, s in ipairs(hatReanimScripts) do
    HatReanimationTab:NewButton(s[1], "Hat Required | Auto Reanimates", function()
        RunScriptWithReanimation(s[2])
    end)
end

-- Special case for Gale Fighter (dual load)
HatReanimationTab:NewButton("FE Gale Fighter (Dual Load)", "Loads both parts", function()
    RunScriptWithReanimation("https://pastebin.com/raw/pJdWbivL")
    RunScriptWithReanimation("https://pastebin.com/raw/jUEHuDJ1")
end)

-- FINAL: Force Reanimate – Uses Infinite Yield & Instructs Player to Type "permadeath"
HatReanimationTab:NewButton("Force Reanimate (PermaDeath)", "Opens Infinite Yield and tells you to type 'permadeath'", function()
    local IYGui = CoreGui:FindFirstChild("Infinite Yield")
    local cmdBar

    -- Check if Infinite Yield is already open
    if IYGui and IYGui:FindFirstChild("Frame") and IYGui.Frame:FindFirstChild("TextBox") then
        cmdBar = IYGui.Frame.TextBox
    else
        -- Load Infinite Yield if not open
        loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
        wait(4) -- Wait for GUI to load

        IYGui = CoreGui:WaitForChild("Infinite Yield", 10)
        if not IYGui then
            StarterGui:SetCore("SendNotification", {
                Title = "Error",
                Text = "Infinite Yield failed to load.",
                Duration = 5
            })
            return
        end
        cmdBar = IYGui:WaitForChild("Frame", 5)
        if cmdBar then
            cmdBar = cmdBar:WaitForChild("TextBox", 5)
        end
    end

    if not cmdBar then
        StarterGui:SetCore("SendNotification", {
            Title = "Error",
            Text = "Could not find Infinite Yield command bar.",
            Duration = 5
        })
        return
    end

    -- Focus the command bar
    cmdBar:CaptureFocus()
    cmdBar.Text = ""

    -- Show instruction notification
    StarterGui:SetCore("SendNotification", {
        Title = "Type 'permadeath'",
        Text = "Now type 'permadeath' in the Infinite Yield command bar and press Enter.",
        Duration = 8,
        Icon = "rbxassetid://44582977"
    })

    -- Optional: Auto-monitor for success message (no auto-type)
    local confirmed = false
    local connection
    connection = CoreGui.ChildAdded:Connect(function(child)
        if child:IsA("ScreenGui") and child:FindFirstChild("TextLabel") then
            local label = child.TextLabel
            if label.Text:find("PermaDeath is now on") then
                confirmed = true
                connection:Disconnect()

                StarterGui:SetCore("SendNotification", {
                    Title = "Success!",
                    Text = "PermaDeath activated successfully!",
                    Duration = 5,
                    Icon = "rbxassetid://44582977"
                })
            end
        end
    end)

    -- Timeout fallback
    wait(15)
    if not confirmed and connection then
        connection:Disconnect()
        StarterGui:SetCore("SendNotification", {
            Title = "Reminder",
            Text = "Did you type 'permadeath' yet?",
            Duration = 5
        })
    end
end)

HatReanimationTab:NewLabel("")
HatReanimationTab:NewLabel("Tip: Use the 'hat list' tab to copy hat links!")

-----------------------------------------------------------------
-- EXTRAS (scripthub) TAB
-----------------------------------------------------------------
local extras = {
    {"Ez Industries Launcher", "https://raw.githubusercontent.com/debug42O/Ez-Industries-Launcher-Data/master/Launcher.lua"},
    {"Quiz Bot", "https://rawscripts.net/raw/Universal-Script-Quiz-Bot-36390"},
    {"Darkmoonx Hub", "https://raw.githubusercontent.com/Darkmoonxhubscript/New_scripts/refs/heads/main/hub.lua"},
    {"FeHUB (Delta)", "https://raw.githubusercontent.com/ILoveScripting680/FeHUB/refs/heads/main/Fehub/WorkOnlyDelta/1938/866/77/87/188/Worjing/Commited"},
    {"True SS Hub", "https://raw.githubusercontent.com/C00LMelon/True-SS-%20Hub/main/Protected.lua%20(4).txt"},
    {"Gelatek Hub", "https://raw.githubusercontent.com/Gelatekussy/GelatekHub/main/Main.lua"},
    {"Dead Rails Tbao", "https://raw.githubusercontent.com/ovxrloadEzploits/Dead-Rails/refs/heads/main/Tbao.lua"},
    {"ALEXHUB Premium", "https://rawscripts.net/raw/Universal-Script-ALEXHUB-Premium-36698"},
    {"Oxide Reanimation", "https://rawscripts.net/raw/Universal-Script-Oxide-Reanimation-38262"},
    {"Style Hub 0.8", "https://raw.githubusercontent.com/nig2aotsos/Roblox/refs/heads/main/Style-Hub(0.8)"},
    {"VegaX EXE", "https://rawscripts.net/raw/Universal-Script-VegaX-Exe-27696"},
    {"Rael Hub (auto translate)", "https://raw.githubusercontent.com/Laelmano24/Rael-Hub/main/main.txt"},
    {"YumeHub Loader", "https://raw.githubusercontent.com/Artifacttx/YumeHub/main/Loader.lua"},
    {"1x1x1x1x1x1 Hub", "https://rawscripts.net/raw/Universal-Script-1x1x1x1x1x1x1x1-Hub-script-26742"},
    {"Lazy Hub", "https://gist.githubusercontent.com/Lazy1Hub/59fb9d8a25a1918addc4c88d22419a0f/raw/10ffcbf40e90ca1f71a3bf5bf2aaf56cfa929ec0/LAZY%2520HUB"},
    {"Simple GUI V1", "https://rawscripts.net/raw/Universal-Script-Simple-GUI-V1-39993"},
    {"R6 Animations Menu", "https://rawscripts.net/raw/Universal-Script-R6-Animations-Menu-By-Me-19427"},
    {"AquaMatrix 320 FE", "https://rawscripts.net/raw/Universal-Script-AquaMatrix-320-FE-ANIMATIONS-KEYLESS-VERY-OP-24517"},
    {"Patchma Hub V27", "https://rawscripts.net/raw/Universal-Script-Patchma-hub-V27-13075"},
    {"Melon Animation GUI", "https://gist.githubusercontent.com/MelonsStuff/f018928d2f010789a150b4924e279b16/raw/8de399eb9cbccbde430fcd37270cd4ff171f8b8e/AnimationGUI.txt"},
    {"Sky Hub FE Trolling", "https://raw.githubusercontent.com/yofriendfromschool1/Sky-Hub/main/FE%20Trolling%20GUI.luau"},
    {"Neptune Hub", "https://raw.githubusercontent.com/JinxTheCatto/Neptune/main/NeptuneHub.lua"},
    {"Hiso Hub", "https://rawscripts.net/raw/Universal-Script-Hiso-Hub-9583"},
    {"Pendulum Hub Fix", "https://rawscripts.net/raw/Universal-Script-Pendulum-hub-fix-18363"},
    {"Super Ring V4", "https://rawscripts.net/raw/Natural-Disaster-Survival-Super-ring-V4-24296"},
    {"OpFinality", "https://rawscripts.net/raw/OpFinality_590"},
    {"Selenix Animation Changer", "https://rawscripts.net/raw/Universal-Script-Selenix-Animation-Changer-V1-17880"},
    {"FE Collection Hub", "https://raw.githubusercontent.com/sypcerr/FECollection/refs/heads/main/script.lua"},
    {"AutoKill V3", "https://pastebin.com/raw/Piw5bqGq"},
    {"Ghost Hub", "https://raw.githubusercontent.com/GhostPlayer352/Test4/main/GhostHub"},
    {"Kill Aura + More", "https://rawscripts.net/raw/Kill-aura-+-more_625"},
    {"Hamsterball Script", "https://rawscripts.net/raw/Universal-Script-Remade-hamsterball-script-41893"},
    {"Animation Bundle", "https://raw.githubusercontent.com/lORhZ/Animation-Bundle-/refs/heads/main/Animation%20Bundle"},
    {"MoonUI v13", "https://raw.githubusercontent.com/IlikeyocutgHAH/MoonUI-v13-102-SCRIPTS/main/MoonUI%20v13!"},
    {"Null Fire", "https://raw.githubusercontent.com/InfernusScripts/Null-Fire/main/Loader"},
    {"FE Bypass", "https://raw.githubusercontent.com/g00lXploiter/g00lXploiter/main/Fe%20bypass"},
    {"Chillz Workshop Script Searcher", "https://raw.githubusercontent.com/AZYsGithub/chillz-workshop/main/ScriptSearcher"},
    {"Selexity Hub", "https://raw.githubusercontent.com/stangithuboffical/selexity/main/Main"},
    {"Katerhub V3", "https://rawscripts.net/raw/Universal-Script-Katerhub-V3-25156"},
    {"FE Anim Pack", "https://pastefy.app/59mJGQGe/raw"},
    {"Touch Fling (NPC Kill)", "https://rawscripts.net/raw/Universal-Script-Touch-fling-10457"},
    {"Bectes Script Hub", "https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"}
}
for _, x in ipairs(extras) do
    ExtrasTab:NewButton(x[1], "Loads " .. x[1], function()
        local success, err = pcall(function()
            loadstring(game:HttpGet(x[2], true))()
        end)
        if not success then
            StarterGui:SetCore("SendNotification",{
                Title = "Error Loading Script",
                Text = x[1] .. " failed: " .. tostring(err),
                Duration = 5
            })
        end
    end)
end

-----------------------------------------------------------------
-- ADMIN CMD TAB
-----------------------------------------------------------------
AdminCmdTab:NewButton("Infinite Yield", "", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
end)
AdminCmdTab:NewButton("Sirius Admin", "", function()
    loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Sirius-6661"))()
end)
AdminCmdTab:NewButton("Nameless Admin", "", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/FilteringEnabled/NamelessAdmin/main/Source"))()
end)
AdminCmdTab:NewButton("Dex Explorer", "", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/infyiff/backup/main/dex.lua"))()
end)

-----------------------------------------------------------------
-- FE ANIMATION TAB
-----------------------------------------------------------------
local feAnimScripts = {
    "https://pastebin.com/raw/5K1jpZs6",
    "https://pastebin.com/raw/apzME85h",
    "https://pastebin.com/raw/zF8505VM",
    "https://pastebin.com/raw/rDMtPDAS",
    "https://pastefy.app/59mJGQGe/raw",
    "https://rawscripts.net/raw/Universal-Script-Touch-fling-10457",
    "https://pastefy.app/YsJgITXR/raw",
    "https://pastefy.app/2C3cRXXp/raw",
    "https://raw.githubusercontent.com/lORhZ/Animation-Bundle-/refs/heads/main/Animation%20Bundle",
    "https://rawscripts.net/raw/Universal-Script-Remade-hamsterball-script-41893"
}
for i, url in ipairs(feAnimScripts) do
    FEAnimationTab:NewButton("FE Anim Script " .. i, "", function()
        loadstring(game:HttpGet(url, true))()
    end)
end

-----------------------------------------------------------------
-- HAT LIST TAB (NO GREY RIG)
-----------------------------------------------------------------
local FedoraRig = {
    "https://www.roblox.com/catalog/3033910400/International-Fedora-Germany",
    "https://www.roblox.com/catalog/3409612660/International-Fedora-USA",
    "https://www.roblox.com/catalog/3398308134/International-Fedora-Canada",
    "https://www.roblox.com/catalog/3033908130/International-Fedora-France",
    "https://www.roblox.com/catalog/4819740796/Robox"
}
local SoldierRig = {
    "https://www.roblox.com/catalog/139102413583361/Metal-Arm",
    "https://www.roblox.com/catalog/121830551276315/Prosthetic",
    "https://www.roblox.com/catalog/99726531005445/Black-Prosthetic-Metal-Arm-RIGHT",
    "https://www.roblox.com/catalog/18989526470/Black-Prosthetic-Metal-Arm-LEFT",
    "https://www.roblox.com/catalog/74295684215899/Emo-Black-Armored-Vest",
    "https://www.roblox.com/catalog/17510626021/Black-Star-Praetorian-Helmet"
}
local SpartanRig = {
    "https://www.roblox.com/catalog/120903328751560/Prosthetic-Arm",
    "https://www.roblox.com/catalog/72858864947626/Prosthetic",
    "https://www.roblox.com/catalog/101118281111918/Metal-Arm",
    "https://www.roblox.com/catalog/98663604283708/Prosthetic-Arm",
    "https://www.roblox.com/catalog/17171230401/Black-Torso",
    "https://www.roblox.com/catalog/14898866310/Red-Alt-ODIN-Thor-Armor",
    "https://www.roblox.com/catalog/14898895385/Red-Alt-ODIN-Thor-Helmet"
}
local CyborgRig = {
    "https://www.roblox.com/catalog/2751347659/Shadow-Robot-Arm",
    "https://www.roblox.com/catalog/4980609709/Shadow-Robot-Leg",
    "https://www.roblox.com/catalog/4061412365/Shadow-Robot-Torso",
    "https://www.roblox.com/catalog/3064870933/Shadow-Robot-Head",
    "https://www.roblox.com/catalog/1741105566/Shadow-Robot-Shoulder",
    "https://www.roblox.com/catalog/2487527560/Shadow-Robot-Knee",
    "https://www.roblox.com/catalog/1270701566/Shadow-Robot-Elbow"
}
local PaidWeapons = {
    "https://www.roblox.com/catalog/5316556735/Rainbow-God-Scythe",
    "https://www.roblox.com/catalog/4623059912/Starslayer-Railgun",
    "https://www.roblox.com/catalog/6964082275/Dual-Void-Lord-Scythe",
    "https://www.roblox.com/catalog/10378851121/Barbarian-Trench-Gun",
    "https://www.roblox.com/catalog/4966333091/Oversized-Dual-Scythe",
    "https://www.roblox.com/catalog/18371877116/Thumb-Syndicates-Rifle",
    "https://www.roblox.com/catalog/18275328462/Scythe",
    "https://www.roblox.com/catalog/18631545965/Ashe-Gun",
    "https://www.roblox.com/catalog/6904783551/Royal-Void-Scythe",
    "https://www.roblox.com/catalog/16529645592/Pixel-Gun",
    "https://www.roblox.com/catalog/15254947445/24k-Gold-Plunger"
}
local FreeWeapons = {
    "https://www.roblox.com/catalog/7548993875/Slasher",
    "https://www.roblox.com/catalog/15254947445/24k-Gold-Plunger",
    "https://www.roblox.com/catalog/5552252553/Kinetic-Staff",
    "https://www.roblox.com/catalog/7168245078/Sledgehammer"
}
local ExtraItems = {
    "https://www.roblox.com/catalog/9867487176/Le-Rouge-Cross-body-Bag-3-0",
    "https://www.roblox.com/catalog/9867481700/Le-Rouge-Cross-body-Bag-1-0"
}
local KatanaWings = {
    "https://www.roblox.com/catalog/16171905812/Big-Kindle-Katana-Silver",
    "https://www.roblox.com/catalog/16171915973/Big-Kindle-Katana-Toxic-Pick",
    "https://www.roblox.com/catalog/16294169158/Big-Kindle-Katana-Deep-Blue",
    "https://www.roblox.com/catalog/16294165546/Big-Kindle-Katana-Deep-Red"
}
local GreatswordWings = {
    "https://www.roblox.com/catalog/4506945409/Corrupt-Demonic-Greatsword",
    "https://www.roblox.com/catalog/4458601937/Frozen-Demonic-Greatsword",
    "https://www.roblox.com/catalog/4794315940/Golden-Demonic-Greatsword",
    "https://www.roblox.com/catalog/4315489767/Demonic-Greatsword"
}
local FedoraWings = {
    "https://www.roblox.com/catalog/4584029953/International-Fedora-Poland",
    "https://www.roblox.com/catalog/3662265036/International-Fedora-Indonesia",
    "https://www.roblox.com/catalog/4324158403/International-Fedora-Japan",
    "https://www.roblox.com/catalog/3443038622/International-Fedora-Peru"
}

local function addHatList(category, list)
    HatListTab:NewLabel("[" .. category .. "]")
    for _, url in ipairs(list) do
        HatListTab:NewButton(url, "", function()
            setclipboard(url)
            StarterGui:SetCore("SendNotification",{
                Title = "Copied",
                Text = "Copied hat link to clipboard.",
                Duration = 3
            })
        end)
    end
end

addHatList("FREE Fedora Rig", FedoraRig)
addHatList("PAID Soldier Rig", SoldierRig)
addHatList("PAID Spartan Rig", SpartanRig)
addHatList("PAID Cyborg Rig", CyborgRig)
addHatList("PAID Weapons", PaidWeapons)
addHatList("FREE Weapons", FreeWeapons)
addHatList("Katana Wings (PAID)", KatanaWings)
addHatList("Greatsword Wings (PAID)", GreatswordWings)
addHatList("Fedora Wings (FREE)", FedoraWings)
addHatList("Extra Items", ExtraItems)

-----------------------------------------------------------------
-- PENDULUM REANIMATION TAB
-----------------------------------------------------------------
PendulumReanimationTab:NewButton("John Cena Factory - Basic Setup", "", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/coolsk8rboy/The-John-Cena-Factory/main/JohnCenasMain.lua"))()
    local Methods = loadstring(game:HttpGet("https://raw.githubusercontent.com/coolsk8rboy/The-John-Cena-Factory/main/JohnCenasMain.lua"))()
    Methods:SetIdleAnimation(9185707376, 0.2)
    Methods:SetWalkAnimation(9185713580, 0.2)
    Methods:SetWalkSpeed(8)
    Methods:EnableSprinting(9185718057, 0.2, 16)
    Methods:BodyPartFlingOnTouch("Right Arm")
    Methods:BodyPartFlingOnTouch("Left Arm")
    Methods:BodyPartFlingOnTouch("Right Leg")
    Methods:BodyPartFlingOnTouch("Left Leg")
end)

PendulumReanimationTab:NewButton("John Cena Factory - Advanced Setup", "", function()
    local Methods = loadstring(game:HttpGet("https://raw.githubusercontent.com/coolsk8rboy/The-John-Cena-Factory/main/JohnCenasMain.lua"))()
    Methods:SetWalkSpeed(18)
    Methods:SetIdleAnimation(14637774107, .1, 6)
    Methods:SetWalkAnimation(14637866841, .1, 6)
    Methods:NewAttack("L", "e", 14637910371, .1, 9)
    Methods:NewAttack("Floss", "f", 14637998268, .1, 6)
    Methods:NewAttack("Play", "N", 14638003545, .1, 6)
    Methods:NewAttack("Laugh", "R", 14645273120, .1, 6)
    Methods:NewAttack("Peter", "Q", 14645298787, .1, 6)
    Methods:NewAttack("Kick", "T", 14645314001, .1, 6)
    Methods:SystemMessage([[
Controls:
E - Take The L
F - Floss
N - Play with your hats
R - Laugh
Q - Peter Parker
T - Kazotsky Kick
---Innovation was here :)
]])
    Methods:SetScriptCreator("Innovation on scriptblox")
    Methods:BodyPartFlingOnTouch("Left Arm")
    Methods:RunScript()
end)

PendulumReanimationTab:NewButton("John Cena Factory - Grandmaster Attacks", "", function()
    loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Grandmaster-Revitalized-17417"))()
    local Methods = loadstring(game:HttpGet("https://raw.githubusercontent.com/coolsk8rboy/The-John-Cena-Factory/main/JohnCenasMain.lua"))()
    Methods:NewAttack("Attack1", "z", 9185669821, -.6, 5)
    Methods:NewAttack("Attack2", "x", 9185673242, -.6, 5)
    Methods:NewAttack("Attack3", "c", 9519611511, .1, 3)
    Methods:NewAttack("Attack4", "v", 9519643225, .1, 3)
    Methods:NewAttack("Attack5", "b", 9185680737, .1, 1)
    Methods:NewAttack("Attack6", "m", 9189912488, .1, 2)
    Methods:NewAttack("Attack7", "e", 9185655675, .1, 0)
    Methods:NewAttack("Attack8", "f", 9185698427, .1, 0)
    Methods:SetScriptCreator("CROAXER made and MAXILITO(animations)")
    Methods:SystemMessage([[
Controls:
z - slash 1
x - slash 2
c - grab soul 1 lol
v - grab soul 2 lol
b - blinded
e - scream
f - block attacks
m - final attack
Left Alt - Sprint
]])
    Methods:PlaySound(9047050075, true)
    Methods:RunScript()
end)

-----------------------------------------------------------------
-- GENESIS TAB
-----------------------------------------------------------------
local genesisScripts = {
    {"Genesis - AK-47", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Loadstrings/AK-47"},
    {"Genesis - Ban Hammer", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Loadstrings/Ban%20Hammer"},
    {"Genesis - Banisher", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Obfuscations/Banisher"},
    {"Genesis - Dear Sister", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Loadstrings/Dearsister"},
    {"Genesis - Karambit", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Obfuscations/Karambit"},
    {"Genesis - Good Cop Bad Cop", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Loadstrings/Good%20Cop%20Bad%20Cop"},
    {"Genesis - Krystal Dance", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Obfuscations/Krystal%20Dance"},
    {"Genesis - Motorcycle", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Loadstrings/Motorcycle"},
    {"Genesis - Pistol", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Obfuscations/Pistol"},
    {"Genesis - Sin Dragon", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Loadstrings/Sin%20Dragon"},
    {"Genesis - Sadist Genocider", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Loadstrings/Sadist%20Genocider"},
    {"Genesis - Neko", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Loadstrings/Neko"},
    {"Genesis - Puppet Master", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Loadstrings/Puppet%20Master"},
    {"Genesis - Sniper", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Loadstrings/Sniper"},
    {"Genesis - Studio Dummy", "https://raw.githubusercontent.com/GenesisFE/Genesis/main/Loadstrings/Studio%20Dummy"}
}
for _, s in ipairs(genesisScripts) do
    GenesisTab:NewButton(s[1], "", function()
        loadstring(game:HttpGet(s[2]))()
    end)
end

-----------------------------------------------------------------
-- SETTINGS: Blur toggle
-----------------------------------------------------------------
SettingsTab:NewToggle("Toggle Blur", "Turns blur on/off", function(state)
    Blur.Size = state and 10 or 0
end)

-----------------------------------------------------------------
-- FINAL MESSAGE
-----------------------------------------------------------------
print("Pendulum Hub V12 LOADED!")
