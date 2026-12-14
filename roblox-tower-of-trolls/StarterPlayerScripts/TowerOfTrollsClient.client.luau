--!nonstrict
-- TOWER OF TROLLS 2.7. Put in StarterPlayerScripts.
-- Uses standard Roblox chat; no special commands.
local Players=game:GetService("Players")
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local MarketplaceService=game:GetService("MarketplaceService")
local TweenService=game:GetService("TweenService")
local RunService=game:GetService("RunService")

local player=Players.LocalPlayer
local studio=RunService:IsStudio()
local UserInputService=game:GetService("UserInputService")
local events=ReplicatedStorage:WaitForChild("RainbowRushEvents")
local ability=events:WaitForChild("TowerAbility")
local messageEvent=events:WaitForChild("Message") :: RemoteEvent
local info=events:WaitForChild("PassInfo") :: RemoteFunction
local catalog=events:WaitForChild("ShopCatalog") :: RemoteFunction
local replay=events:WaitForChild("ReplayCourse") :: RemoteEvent
local practice=events:WaitForChild("PracticeBoost") :: RemoteEvent
local checkpointReset=events:WaitForChild("ResetCheckpoint") :: RemoteEvent
local playerGui=player:WaitForChild("PlayerGui")
-- A persistent HUD must be owned by a persistent PlayerScripts controller.
if not script:IsDescendantOf(player:WaitForChild("PlayerScripts")) then warn("Move Tower client into StarterPlayerScripts, not StarterCharacterScripts.");return end
for _,name in ipairs({"RainbowRushHUD","TrollPrisonUI"}) do local old=playerGui:FindFirstChild(name);if old then old:Destroy() end end
local gui=Instance.new("ScreenGui")
gui.Name="RainbowRushHUD"
gui.ResetOnSpawn=false
gui.IgnoreGuiInset=false
gui.DisplayOrder=10
gui.Parent=player:WaitForChild("PlayerGui")

local function label(name:string,txt:string,pos:UDim2,size:UDim2,textSize:number):TextLabel
 local element=Instance.new("TextLabel")
 element.Name=name;element.Text=txt;element.Position=pos;element.Size=size
 element.Font=Enum.Font.GothamBold;element.TextSize=textSize;element.TextWrapped=true
 element.TextColor3=Color3.fromRGB(255,255,255)
 element.TextStrokeTransparency=.55
 element.BackgroundColor3=Color3.fromRGB(23,31,70)
 element.BackgroundTransparency=0;element.BorderSizePixel=0
 element.Parent=gui
 local round=Instance.new("UICorner");round.CornerRadius=UDim.new(0,12);round.Parent=element
 return element
end
local function stylePanel(target:GuiObject,c1:Color3,c2:Color3)
 target.BackgroundColor3=c1:Lerp(c2,.25)
 if target:IsA("TextLabel") or target:IsA("TextButton") then target.TextColor3=Color3.new(1,1,1);target.TextStrokeTransparency=1 end
 local stroke=Instance.new("UIStroke")
 stroke.Color=Color3.fromRGB(242,241,255)
 stroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border;stroke.Transparency=.65;stroke.Thickness=1.4;stroke.Parent=target
end
local stageNames={
 "The Floor Is Lying",
 "Free Coins",
 "Jump Prison",
 "Ghost Twins",
 "Laser Kitchen",
 "Vanishing Act",
 "Wrong Button",
 "Tiny Steps",
 "Fake Shortcut",
 "Spin Cycle",
 "Invisible Edge",
 "Almost There",
 "Trust Nobody",
 "Side Quest",
 "Moving Target",
 "False Hope",
 "Laser Laundry",
 "Thin Ice",
 "Wrong Door",
 "Ghost Town",
 "Precision Panic",
 "The Floor Quit",
 "Spin Doctor",
 "Fake Checkpoint",
 "Needle Walk",
 "No Refunds",
 "Laser Sandwich",
 "The Betrayal",
 "Sky Needles",
 "Halfway (Maybe)",
 "Floor Problems",
 "Ghost Factory",
 "The Long Way",
 "Moving Madness",
 "Tiny Trouble",
 "Double Trouble",
 "False Victory",
 "Laser Ballet",
 "Disappearing Steps",
 "Wrong Turn",
 "No Easy Mode",
 "The Narrow Road",
 "Spin Again",
 "Troll Toll",
 "Cloud Nine",
 "Invisible Ink",
 "The Final Exam",
 "Just One More",
 "Fake Ending",
 "Gravity Wins",
 "Needle Tower",
 "The Last Lie",
 "Ghost Elevator",
 "Laser Circus",
 "Trust Issues",
 "Final Final Exam",
 "Definitely Done",
 "Not Done",
 "Last Laugh",
 "Actually the End",
 "FINAL BOSS: THE IMPOSSIBLE EXAM"
}
stageNames[5]="Laser Switchback"
stageNames[15]="Needle Marathon"
stageNames[25]="Balance Labyrinth"
stageNames[35]="Wall Wrap Academy"
stageNames[45]="Ghost Forks"
stageNames[55]="Collapsing Nightmare"
stageNames[7]="Moving Mayhem"
stageNames[27]="Pulse Panic"
stageNames[47]="Spinner Showdown"
-- Distinct named layouts for every expansion floor, shared with the HUD.
do
 local districts={"Steelworks","Glass Heights","Storm Deck","Crane Yard","Reactor","Night Shift","Sky Foundry"}
 local trials={"Needle Chain","Moving Ledges","Balance Beams","Ghost Fork","Offset Pillars","Laser Crossing","Zigzag","Collapse Run","Wall Weave","Spinner Island","Staggered Steps","Narrow Arc","Switchback","Twin Ledges","Pulse Deck","Long Jump","Stepping Stones","Broken Bridge","Precision Spiral","Last Edge"}
 for floor=61,199 do
  local district=math.min(7,math.floor((floor-61)/20)+1)
  local trial=(floor-61)%20+1
  stageNames[floor]=districts[district].." / "..trials[trial]
 end
 stageNames[200]="FINAL BOSS: THE IMPOSSIBLE EXAM"
end
local stageHints={}
for i=1,200 do stageHints[i]="Good luck." end
local function button(name:string,txt:string,pos:UDim2,size:UDim2):TextButton
 local element=Instance.new("TextButton")
 element.Name=name;element.Text=txt;element.Position=pos;element.Size=size
 element.Font=Enum.Font.GothamBlack;element.TextScaled=true;element.TextWrapped=true
 element.TextColor3=Color3.new(1,1,1)
 element.BackgroundColor3=Color3.fromRGB(117,58,204)
 element.BorderSizePixel=0;element.Parent=gui
 local round=Instance.new("UICorner");round.CornerRadius=UDim.new(0,12);round.Parent=element
 return element
end

local banner=label("GameTitle","😂 TOWER OF TROLLS 2.7",UDim2.new(.5,-135,0,7),UDim2.fromOffset(270,28),15)
banner.BackgroundColor3=Color3.fromRGB(91,44,159)
stylePanel(banner,Color3.fromRGB(94,48,204),Color3.fromRGB(211,68,173))
local progress=label("Progress","Floor 1 / 200",UDim2.new(.5,-90,0,39),UDim2.fromOffset(180,28),15)
stylePanel(progress,Color3.fromRGB(41,74,168),Color3.fromRGB(34,138,190))
local currency=label("Currency","🪙 Coins: 0   🏆 Wins: 0",UDim2.new(0,13,0,63),UDim2.fromOffset(226,36),14)
local timer=label("RaceTimer","⏱️ 00:00.0   🥇 BEST —",UDim2.new(1,-208,0,8),UDim2.fromOffset(196,28),12)
timer.BackgroundColor3=Color3.fromRGB(34,59,105)
local stageTitle=label("StageTheme","STAGE 1 · ROOKIE RAINBOW",
 UDim2.new(.5,-130,0,83),UDim2.fromOffset(260,25),12)
stageTitle.BackgroundColor3=Color3.fromRGB(59,92,142)
stylePanel(stageTitle,Color3.fromRGB(46,104,178),Color3.fromRGB(91,62,167))
local progressBack=Instance.new("Frame")
progressBack.Name="ProgressBack"
progressBack.Position=UDim2.new(.5,-90,0,71)
progressBack.Size=UDim2.fromOffset(180,6)
progressBack.BackgroundColor3=Color3.fromRGB(45,40,93)
progressBack.BorderSizePixel=0;progressBack.Parent=gui
local progressFill=Instance.new("Frame")
progressFill.Name="ProgressFill";progressFill.Size=UDim2.fromScale(0,1)
progressFill.BackgroundColor3=Color3.fromRGB(92,251,188)
progressFill.BorderSizePixel=0;progressFill.Parent=progressBack
local instructions=label("Instructions","Trust nothing.",UDim2.new(.5,-130,0,112),UDim2.fromOffset(260,22),11)
local notification=label("Notification","",UDim2.new(.5,-155,1,-120),UDim2.fromOffset(310,42),14)
notification.Visible=false
notification.ZIndex=30
notification.BackgroundColor3=Color3.fromRGB(24,100,99)

local shop=button("CosmeticShop","🛒 SHOP",UDim2.new(0,13,0,107),UDim2.fromOffset(155,43))
local boost=button("PracticeBoost","⚡ BOOST · 40 COINS",UDim2.new(0,13,0,157),UDim2.fromOffset(155,43))
boost.BackgroundColor3=Color3.fromRGB(29,138,162)
boost.Activated:Connect(function()practice:FireServer()end)
local resetButton=button("ResetCheckpoint","📍 CHECKPOINT",UDim2.new(0,13,0,207),UDim2.fromOffset(155,42))
resetButton.BackgroundColor3=Color3.fromRGB(86,86,152)
resetButton.Activated:Connect(function()checkpointReset:FireServer()end)
local deaths=0
local deathLabel=label("Deaths","Deaths: 0",UDim2.fromOffset(13,257),UDim2.fromOffset(155,32),14)
local function watchDeath(character)
 local humanoid=character:WaitForChild("Humanoid",10)
 if humanoid and humanoid:IsA("Humanoid") then
  humanoid.Died:Connect(function()
   deaths+=1
   deathLabel.Text="Deaths: "..deaths
  end)
 end
end
player.CharacterAdded:Connect(watchDeath)
if player.Character then task.spawn(watchDeath,player.Character) end
local replayButton=button("ReplayCourse","🏁 REPLAY COURSE",UDim2.new(.5,-107,1,-74),UDim2.fromOffset(214,49))
replayButton.BackgroundColor3=Color3.fromRGB(63,163,119)
replayButton.Visible=false
replayButton.Activated:Connect(function()replay:FireServer()end)
shop.BackgroundColor3=Color3.fromRGB(81,137,205)
stylePanel(shop,Color3.fromRGB(51,115,220),Color3.fromRGB(120,72,207))
stylePanel(boost,Color3.fromRGB(20,183,172),Color3.fromRGB(30,111,186))
stylePanel(resetButton,Color3.fromRGB(88,89,174),Color3.fromRGB(124,81,156))
stylePanel(replayButton,Color3.fromRGB(44,182,132),Color3.fromRGB(48,125,208))
-- The shop lists actual Roblox Marketplace prices; IDs remain 0 until configured.
local fullShop=Instance.new("Frame")
fullShop.Name="ShopPanel";fullShop.AnchorPoint=Vector2.new(.5,.5)
fullShop.Position=UDim2.fromScale(.5,.5)
fullShop.Size=UDim2.new(.86,0,.8,0)
fullShop.BackgroundColor3=Color3.fromRGB(24,22,62)
fullShop.BorderSizePixel=0;fullShop.Visible=false;fullShop.Parent=gui;fullShop.ZIndex=20
stylePanel(fullShop,Color3.fromRGB(30,25,78),Color3.fromRGB(19,56,107))
local sizeLimit=Instance.new("UISizeConstraint")
sizeLimit.MaxSize=Vector2.new(620,640);sizeLimit.MinSize=Vector2.new(290,280)
sizeLimit.Parent=fullShop
local round=Instance.new("UICorner")
round.CornerRadius=UDim.new(0,18);round.Parent=fullShop
local header=Instance.new("TextLabel")
header.Text="😂 TROLL OBBY SHOP"
header.Size=UDim2.new(1,-92,0,49);header.Position=UDim2.fromOffset(14,7)
header.Font=Enum.Font.GothamBlack;header.TextScaled=true;header.TextColor3=Color3.fromRGB(255,222,125)
header.BackgroundTransparency=1;header.Parent=fullShop
local x=Instance.new("TextButton")
x.Text="✕";x.Size=UDim2.fromOffset(48,43);x.Position=UDim2.new(1,-58,0,8)
x.TextSize=25;x.Font=Enum.Font.GothamBold
x.BackgroundColor3=Color3.fromRGB(111,62,102);x.TextColor3=Color3.new(1,1,1)
x.Parent=fullShop
local xRound=Instance.new("UICorner");xRound.CornerRadius=UDim.new(0,9);xRound.Parent=x
local infoText=Instance.new("TextLabel")
infoText.Text="FREE TO PLAY · Paid upgrades are optional · Official Roblox checkout"
infoText.Size=UDim2.new(1,-18,0,36);infoText.Position=UDim2.fromOffset(9,56)
infoText.Font=Enum.Font.Gotham;infoText.TextSize=12
infoText.TextWrapped=true;infoText.BackgroundTransparency=1
infoText.TextColor3=Color3.fromRGB(211,234,255);infoText.Parent=fullShop
local scrolling=Instance.new("ScrollingFrame")
scrolling.Size=UDim2.new(1,-18,1,-103);scrolling.Position=UDim2.fromOffset(9,96)
scrolling.CanvasSize=UDim2.fromOffset(0,0);scrolling.ScrollBarThickness=6
scrolling.ScrollingDirection=Enum.ScrollingDirection.Y
scrolling.AutomaticCanvasSize=Enum.AutomaticSize.Y
scrolling.BackgroundTransparency=1;scrolling.BorderSizePixel=0;scrolling.Parent=fullShop
local list=Instance.new("UIListLayout")
list.Padding=UDim.new(0,7);list.Parent=scrolling
local rawCatalog=nil
local okCatalog,catalogData=pcall(function()return catalog:InvokeServer()end)
if okCatalog and typeof(catalogData)=="table" then rawCatalog=catalogData end
local passes=rawCatalog and rawCatalog.passes or {}
local products=rawCatalog and rawCatalog.products or {}
local offers={
 {"Slap Glove","slap","pass","Knock a nearby player backwards. 12-second cooldown; safe zones and victim protection."},
 {"FINAL BOSS SKIP","skip_boss","product","One credit: finish Floor 200 without an earned win."},
 {"Speed Coil","speed","pass","Toggle +50% running speed."},
 {"Gravity Coil","gravity","pass","Toggle +30% jump power."},
 {"Fusion Coil","fusion","pass","Toggle both coil abilities together."},
 {"Double Jump","double_jump","pass","Press jump again in midair."},
 {"VIP","vip","pass","Golden trail, name tag and VIP lounge."},
 {"Magic Carpet","carpet","pass","Explore in flight; exit returns to saved floor. No progress during flight."}
}
local function row(titleText:string,key:string,kind:string,detail:string)
 local holder=Instance.new("Frame")
 holder.Name=key;holder.Size=UDim2.new(1,-8,0,89)
 holder.BackgroundColor3=Color3.fromRGB(46,48,100);holder.BorderSizePixel=0;holder.Parent=scrolling
 local radius=Instance.new("UICorner");radius.CornerRadius=UDim.new(0,10);radius.Parent=holder
 local title=Instance.new("TextLabel")
 title.Size=UDim2.new(.60,0,0,28);title.Position=UDim2.fromOffset(10,5)
 title.BackgroundTransparency=1;title.TextXAlignment=Enum.TextXAlignment.Left
 title.Text=titleText;title.Font=Enum.Font.GothamBold;title.TextSize=15
 title.TextColor3=Color3.new(1,1,1);title.Parent=holder
 local explanation=Instance.new("TextLabel")
 explanation.Size=UDim2.new(.59,0,0,49);explanation.Position=UDim2.fromOffset(10,34)
 explanation.BackgroundTransparency=1;explanation.TextXAlignment=Enum.TextXAlignment.Left
 explanation.TextWrapped=true;explanation.Text=detail;explanation.Font=Enum.Font.Gotham
 explanation.TextSize=12;explanation.TextColor3=Color3.fromRGB(209,224,247);explanation.Parent=holder
 local buy=Instance.new("TextButton")
 buy.Size=UDim2.new(.35,-8,0,53);buy.Position=UDim2.new(.65,0,.5,-26)
 buy.BackgroundColor3=Color3.fromRGB(121,61,189);buy.BorderSizePixel=0
 buy.Font=Enum.Font.GothamBold;buy.TextScaled=true;buy.TextWrapped=true
 buy.TextColor3=Color3.new(1,1,1);buy.Parent=holder
 local buyRound=Instance.new("UICorner");buyRound.CornerRadius=UDim.new(0,8);buyRound.Parent=buy
 local id=(kind=="pass" and passes[key] or products[key]) or 0
 if typeof(id)~="number" or id<=0 then
  buy.Text="COMING SOON"
  buy.BackgroundColor3=Color3.fromRGB(77,77,98)
 else
  local price="VIEW PRICE"
  local function refresh()
   buy.BackgroundColor3=Color3.fromRGB(121,61,189)
   if kind=="pass" and player:GetAttribute("Own_"..key) then buy.Text="OWNED";buy.BackgroundColor3=Color3.fromRGB(43,125,80)
   elseif key=="skip_boss" and (player:GetAttribute("BossSkipCredits") or 0)>0 then buy.Text="REDEEM CREDIT"
   elseif studio and key=="skip_boss" then buy.Text="TEST SKIP"
   else buy.Text=price end
  end
  if kind=="pass" then player:GetAttributeChangedSignal("Own_"..key):Connect(refresh) end
  if key=="skip_boss" then player:GetAttributeChangedSignal("BossSkipCredits"):Connect(refresh) end
  refresh()
  task.spawn(function()
   local success,product=pcall(function()
    return MarketplaceService:GetProductInfo(id,kind=="pass" and Enum.InfoType.GamePass or Enum.InfoType.Product)
   end)
   if success and typeof(product)=="table" and typeof(product.PriceInRobux)=="number" then
    price=tostring(product.PriceInRobux).." ROBUX";refresh()
   end
  end)
  buy.Activated:Connect(function()
   if kind=="pass" and player:GetAttribute("Own_"..key) then return end
   if not studio and not (rawCatalog and rawCatalog.live) then notification.Text="Shop is being tested. Purchases disabled.";notification.Visible=true;task.delay(3,function() notification.Visible=false end);return end
   if studio then
    if key=="skip_boss" then events:WaitForChild("RedeemBossSkip"):FireServer();fullShop.Visible=false;return end
    notification.Text="Studio test: click TEST ALL PASSES.";notification.Visible=true;task.delay(3,function() notification.Visible=false end);return
   end
   if key=="skip_boss" then
    local stats=player:FindFirstChild("leaderstats")
    local stage=stats and stats:FindFirstChild("Stage")
    if not stage or stage.Value~=200 or player:GetAttribute("TrollPrison") or not player:GetAttribute("TowerDataReady") then
     notification.Text="Boss skip is available at floor 200 when saving is online."
     notification.Visible=true
     task.delay(3,function() notification.Visible=false end)
     return
    end
    if (player:GetAttribute("BossSkipCredits") or 0)>0 then
     events:WaitForChild("RedeemBossSkip"):FireServer();return
    end
   end
   if key=="skip_1" or key=="skip_3" then
    local stats=player:FindFirstChild("leaderstats")
    local stage=stats and stats:FindFirstChild("Stage")
    if not stage or stage.Value>=191 then
     notification.Text="No checkpoint skips available beyond floor 191."
     notification.Visible=true
     task.delay(3,function() notification.Visible=false end)
     return
    end
   end
   if studio or not rawCatalog or rawCatalog.live~=true then return end
   local success=pcall(function()
    if kind=="pass" then
     MarketplaceService:PromptGamePassPurchase(player,id)
    else
     MarketplaceService:PromptProductPurchase(player,id)
    end
   end)
   if not success then
    notification.Text="Purchase couldn't open. Try again later."
    notification.Visible=true
    task.delay(3,function()notification.Visible=false end)
   end
  end)
 end
end
for _,offer in ipairs(offers) do row(offer[1],offer[2],offer[3],offer[4]) end
for _,obj in ipairs(fullShop:GetDescendants()) do if obj:IsA("GuiObject") then obj.ZIndex=21 end end
-- A compact abilities menu, separate from the purchase shop.
local powerButton=button("PowerMenu","ABILITIES",UDim2.fromOffset(13,295),UDim2.fromOffset(155,39))
local powers=Instance.new("Frame");powers.Name="Powers";powers.Size=UDim2.fromOffset(205,282);powers.Position=UDim2.fromOffset(175,100);powers.BackgroundColor3=Color3.fromRGB(25,30,58);powers.Visible=false;powers.Parent=gui
local powerList=Instance.new("UIListLayout");powerList.Padding=UDim.new(0,5);powerList.Parent=powers
local function powerRow(key,caption,action,value)
 local b=Instance.new("TextButton");b.Size=UDim2.new(1,0,0,35);b.TextColor3=Color3.new(1,1,1);b.BackgroundColor3=Color3.fromRGB(80,65,160);b.Font=Enum.Font.GothamBold;b.TextSize=14;b.Parent=powers
 local function update()
  local own=key=="normal" or (key=="training" and (player:GetAttribute("SpeedLevel") or 0)>0) or player:GetAttribute("Own_"..key)==true
  b.Visible=own;b.Text=caption
  if action=="mode" and player:GetAttribute("PowerMode")==value then b.Text=caption.." [ON]" end
  if key=="carpet" and player:GetAttribute("CarpetFlying") then b.Text="EXIT CARPET" end
  if key=="vip" and player:GetAttribute("VIPLounge") then b.Text="EXIT VIP LOUNGE" end
 end
 b.Activated:Connect(function() ability:FireServer(action,value) end)
 for _,attr in ipairs({"Own_"..key,"PowerMode","CarpetFlying","VIPLounge","SpeedLevel"}) do player:GetAttributeChangedSignal(attr):Connect(update) end
 update()
end
powerRow("normal","Normal movement","mode","normal")
powerRow("training","Trained speed","mode","training")
powerRow("speed","Speed Coil","mode","speed")
powerRow("gravity","Gravity Coil","mode","gravity")
powerRow("fusion","Fusion Coil","mode","fusion")
powerRow("carpet","Magic Carpet","carpet")
powerRow("vip","VIP Lounge","lounge")
powerButton.Activated:Connect(function() powers.Visible=not powers.Visible;fullShop.Visible=false end)
UserInputService.JumpRequest:Connect(function()
 if not player:GetAttribute("Own_double_jump") or player:GetAttribute("CarpetFlying") then return end
 local h=player.Character and player.Character:FindFirstChildOfClass("Humanoid")
 if h and h.FloorMaterial==Enum.Material.Air then ability:FireServer("double") end
end)
local up,down=false,false
local upButton=button("CarpetUp","UP",UDim2.new(1,-90,.5,-40),UDim2.fromOffset(75,45))
local downButton=button("CarpetDown","DOWN",UDim2.new(1,-90,.5,10),UDim2.fromOffset(75,45))
upButton.Visible=false;downButton.Visible=false
upButton.MouseButton1Down:Connect(function() up=true end);upButton.MouseButton1Up:Connect(function() up=false end)
downButton.MouseButton1Down:Connect(function() down=true end);downButton.MouseButton1Up:Connect(function() down=false end)
local function updateFlight() local on=player:GetAttribute("CarpetFlying")==true;upButton.Visible=on;downButton.Visible=on;up=false;down=false end
player:GetAttributeChangedSignal("CarpetFlying"):Connect(updateFlight);updateFlight()
local flightTick=0
RunService.RenderStepped:Connect(function(dt)
 if not player:GetAttribute("CarpetFlying") then return end
 flightTick+=dt;if flightTick<.1 then return end;flightTick=0
 local h=player.Character and player.Character:FindFirstChildOfClass("Humanoid");if not h then return end
 local v=h.MoveDirection;local y=0
 if up or UserInputService:IsKeyDown(Enum.KeyCode.Space) then y+=1 end
 if down or UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then y-=1 end
 v=Vector3.new(v.X,y,v.Z);if v.Magnitude>1 then v=v.Unit end
 ability:FireServer("move",v)
end)
if studio then
 local tester=events:WaitForChild("StudioTestPasses",5)
 if tester then local b=button("TestPowers","TEST ALL PASSES",UDim2.new(0,13,1,-55),UDim2.fromOffset(155,35));b.Activated:Connect(function() tester:FireServer() end) end
end
local bossShopButton=button("BossShopShortcut","FINAL BOSS SHOP",UDim2.new(1,-174,0,65),UDim2.fromOffset(160,42))
bossShopButton.Visible=false
bossShopButton.Activated:Connect(function() fullShop.Visible=true end)
shop.Text="🛒 SHOP · 8 ITEMS"
shop.Activated:Connect(function()fullShop.Visible=not fullShop.Visible;powers.Visible=false end)
x.Activated:Connect(function()fullShop.Visible=false end)

local function timeText(milliseconds:number):string
 local tenths=math.floor(milliseconds/100)%10
 local seconds=math.floor(milliseconds/1000)%60
 local minutes=math.floor(milliseconds/60000)
 return string.format("%02d:%02d.%d",minutes,seconds,tenths)
end
local function updateTimer()
 local started=player:GetAttribute("RunStartedAt")
 local lastTime=player:GetAttribute("LastTimeMs")
 local best=player:GetAttribute("BestTimeMs") or 0
 local stageStats=player:FindFirstChild("leaderstats")
 local stageValue=stageStats and stageStats:FindFirstChild("Stage")
 local finished=stageValue and stageValue:IsA("IntValue") and stageValue.Value>200
 local current=0
 if finished and type(lastTime)=="number" and lastTime>0 then
  current=lastTime
 elseif not finished and type(started)=="number" then
  current=math.max(0,(workspace:GetServerTimeNow()-started)*1000)
 end
 timer.Text="⏱️ "..timeText(current).."   🥇 BEST "..(best>0 and timeText(best) or "—")
end
local lastTimerUpdate=0
RunService.RenderStepped:Connect(function()
 if os.clock()-lastTimerUpdate>.1 then lastTimerUpdate=os.clock();updateTimer() end
end)
local stats=player:WaitForChild("leaderstats",30)
if stats then
 local stage=stats:WaitForChild("Stage",20)
 local coins=stats:WaitForChild("Coins",20)
 local wins=stats:WaitForChild("Wins",20)
 local function update()
  if stage and stage:IsA("IntValue") then
   progress.Text=stage.Value>200 and "🏆 ALL 200 FLOORS COMPLETE!" or ("☁️ Floor "..stage.Value.." / 200")
   replayButton.Visible=stage.Value>200
   bossShopButton.Visible=stage.Value==200
   local index=math.clamp(stage.Value,1,200)
   stageTitle.Text=stage.Value>200 and "🏆 CHAMPION · COURSE COMPLETE" or
    ("FLOOR "..index.." · "..string.upper(stageNames[index]))
   instructions.Text=stage.Value>200 and "Replay for a new record!" or
    (index>=191 and "Saved floor: 191 | Next: FINISH (no more checkpoints)" or ("Saved floor: "..(1+math.floor((index-1)/10)*10).." | Next: "..(11+math.floor((index-1)/10)*10)))
   local fraction=math.clamp((stage.Value-1)/200,0,1)
   TweenService:Create(progressFill,TweenInfo.new(.25),{Size=UDim2.fromScale(fraction,1)}):Play()
  end
  currency.Text="🪙 Coins: "..(coins and tostring(coins.Value) or "0").."    🏆 Wins: "..(wins and tostring(wins.Value) or "0")
 end
 for _,value in {stage,coins,wins} do
  if value and value:IsA("IntValue") then value.Changed:Connect(update) end
 end
 update()
end
local seq=0
messageEvent.OnClientEvent:Connect(function(msg:any)
 seq+=1;local current=seq
 notification.Text=tostring(msg):sub(1,160)
 notification.Visible=true
 TweenService:Create(notification,TweenInfo.new(.15),{BackgroundTransparency=.1}):Play()
 task.delay(3.2,function()if current==seq then notification.Visible=false end end)
end)

-- Text-only Rickroll prison interface.
local prisonPress=events:WaitForChild("PrisonPress")
local jail=Instance.new("ScreenGui")
jail.Name="TrollPrisonUI";jail.ResetOnSpawn=false;jail.DisplayOrder=200;jail.Enabled=false;jail.Parent=player:WaitForChild("PlayerGui")
local panel=Instance.new("Frame");panel.AnchorPoint=Vector2.new(.5,.5);panel.Position=UDim2.fromScale(.5,.5);panel.Size=UDim2.fromScale(.7,.46);panel.BackgroundColor3=Color3.fromRGB(25,25,30);panel.Parent=jail
local limit=Instance.new("UISizeConstraint");limit.MaxSize=Vector2.new(520,340);limit.Parent=panel
local corner=Instance.new("UICorner");corner.CornerRadius=UDim.new(0,16);corner.Parent=panel
local text=Instance.new("TextLabel");text.Size=UDim2.fromScale(.92,.56);text.Position=UDim2.fromScale(.04,.04);text.BackgroundTransparency=1;text.TextColor3=Color3.new(1,1,1);text.Font=Enum.Font.GothamBlack;text.TextScaled=true;text.TextWrapped=true;text.Parent=panel
local escape=Instance.new("TextButton");escape.Size=UDim2.fromScale(.86,.25);escape.Position=UDim2.fromScale(.07,.67);escape.BackgroundColor3=Color3.fromRGB(230,75,120);escape.TextColor3=Color3.new(1,1,1);escape.Font=Enum.Font.GothamBlack;escape.TextScaled=true;escape.Parent=panel
local lines={"YOU JUST GOT RICKROLLED!", "RICKROLLED AGAIN!", "Rickroll loading...", "That was another Rickroll.", "Halfway to freedom!", "Still here? Rickrolled!", "Seven Rickrolls. Impressive.", "The box says hello.", "One more Rickroll!", "RICKROLL COMPLETE!"}
local function updatePrison()
 local active=player:GetAttribute("TrollPrison")==true
 local count=player:GetAttribute("PrisonCount") or 0
 jail.Enabled=active
 gui.Enabled=not active
 text.Text=count==0 and "YOU GOT BOXED!\nPress 10 times to escape." or lines[math.clamp(count,1,10)]
 escape.Text="RICKROLL ME • "..count.." / 10"
end
escape.Activated:Connect(function() prisonPress:FireServer() end)
player:GetAttributeChangedSignal("TrollPrison"):Connect(updatePrison)
player:GetAttributeChangedSignal("PrisonCount"):Connect(updatePrison)
updatePrison()

-- Studio testing panel, absent in the published game.
if studio then
 local test=events:WaitForChild("StudioTestFloor",10)
 if test then
  local testBox=Instance.new("TextBox");testBox.Size=UDim2.fromOffset(100,35);testBox.Position=UDim2.new(1,-220,1,-50);testBox.Text="200";testBox.PlaceholderText="Floor 1-200";testBox.BackgroundColor3=Color3.fromRGB(35,40,65);testBox.TextColor3=Color3.new(1,1,1);testBox.TextSize=18;testBox.Parent=gui
  local go=button("StudioGo","TEST GO",UDim2.new(1,-112,1,-50),UDim2.fromOffset(100,35))
  go.Activated:Connect(function() local n=tonumber(testBox.Text);if n then test:FireServer(n) end end)
 end
end

-- 2.0: Slap action (mobile and desktop).
do
 local slap=events:WaitForChild("SlapGlove",10)
 if slap then
  local b=button("SlapAction","SLAP",UDim2.new(1,-125,1,-145),UDim2.fromOffset(110,45))
  local readyAt=0
  local function visibility()
   b.Visible=player:GetAttribute("Own_slap")==true and not player:GetAttribute("TrollPrison") and not player:GetAttribute("CarpetFlying") and not player:GetAttribute("VIPLounge")
  end
  for _,attr in ipairs({"Own_slap","TrollPrison","CarpetFlying","VIPLounge"}) do player:GetAttributeChangedSignal(attr):Connect(visibility) end
  visibility()
  local function doSlap()
   if not b.Visible or not gui.Enabled or os.clock()<readyAt then return end
   readyAt=os.clock()+12;slap:FireServer()
  end
  b.Activated:Connect(doSlap)
  UserInputService.InputBegan:Connect(function(input,processed) if not processed and input.KeyCode==Enum.KeyCode.F then doSlap() end end)
  task.spawn(function()
   while b.Parent do
    local left=math.ceil(readyAt-os.clock())
    b.Text=left>0 and ("SLAP "..left.."s") or "SLAP"
    task.wait(.2)
   end
  end)
 end
end

-- Egg Hunt: one panel for pets, earned speed and optional spending stats.
do
 local remote=events:WaitForChild("EggProgress",15)
 local board=events:WaitForChild("EggBoard",15)
 if remote and board then
  local petNames={"Cloud Bunny","Ember Fox","Frost Cat","Galaxy Dragon","Neon Phoenix","Troll King"}
  local petColors={Color3.fromRGB(215,240,255),Color3.fromRGB(255,118,52),Color3.fromRGB(95,210,255),Color3.fromRGB(172,96,245),Color3.fromRGB(255,205,60),Color3.fromRGB(83,240,140)}
  local open=button("EggMenu","PETS & STATS",UDim2.fromOffset(13,340),UDim2.fromOffset(155,39))
  local pane=Instance.new("Frame");pane.Name="EggPanel";pane.AnchorPoint=Vector2.new(.5,.5);pane.Position=UDim2.fromScale(.5,.5);pane.Size=UDim2.new(.9,0,.82,0);pane.BackgroundColor3=Color3.fromRGB(25,30,59);pane.Visible=false;pane.ZIndex=22;pane.Parent=gui
  local cap=Instance.new("UISizeConstraint");cap.MaxSize=Vector2.new(530,540);cap.Parent=pane
  local corner=Instance.new("UICorner");corner.CornerRadius=UDim.new(0,14);corner.Parent=pane
  local scroll=Instance.new("ScrollingFrame");scroll.Size=UDim2.new(1,-16,1,-16);scroll.Position=UDim2.fromOffset(8,8);scroll.CanvasSize=UDim2.fromOffset(0,0);scroll.AutomaticCanvasSize=Enum.AutomaticSize.Y;scroll.ScrollBarThickness=5;scroll.BackgroundTransparency=1;scroll.ZIndex=23;scroll.Parent=pane
  local layout=Instance.new("UIListLayout");layout.Padding=UDim.new(0,6);layout.Parent=scroll
  local function line(txt,height,isButton)
   local w=Instance.new(isButton and "TextButton" or "TextLabel");w.Size=UDim2.new(1,-8,0,height);w.BackgroundColor3=isButton and Color3.fromRGB(80,83,174) or Color3.fromRGB(38,45,80);w.TextColor3=Color3.new(1,1,1);w.TextSize=15;w.Font=Enum.Font.GothamBold;w.TextWrapped=true;w.Text=txt;w.ZIndex=24;w.Parent=scroll
   local round=Instance.new("UICorner");round.CornerRadius=UDim.new(0,7);round.Parent=w
   return w
  end
  local close=line("EGG HUNT / CLOSE X",34,true)
  local status=line("",65,false)
  local hatch=line("HATCH EGG (FREE)",38,true)
  local train=line("TRAIN SPEED",38,true)
  local ranks=line("SERVER WINS — refresh below",100,false)
  local spent=line("Your verified product spending: 0 R$",35,false)
  local share=line("Share my product spending: OFF",38,true)
  local support=line("Optional Robux board (products only)",85,false)
  local refresh=line("REFRESH LEADERBOARDS",34,true)
  local shared=false
  local function update()
   local n=0;local mask=player:GetAttribute("EggMask") or 0
   for i=0,5 do if bit32.band(mask,bit32.lshift(1,i))~=0 then n+=1 end end
   local hatched=player:GetAttribute("HatchedPets") or 0
   local level=player:GetAttribute("SpeedLevel") or 0
   status.Text="Eggs: "..n.."/6 | Pets: "..hatched.."/6\nEquipped: "..(petNames[hatched] or "None").." | Find eggs at floors 1, 11, 21, 31, 41, 51"
   hatch.Text=n>hatched and "HATCH NEXT EGG (FREE)" or "FIND ANOTHER EGG"
   train.Text=level>=5 and "SPEED MAX: 21 STUDS/S" or ("TRAIN SPEED "..level.."/5 • "..(50*(level+1)).." COINS")
  end
  local busy=false
  local function getBoard()
   if busy then return end;busy=true
   local ok,data=pcall(function() return board:InvokeServer() end)
   busy=false;if not ok or type(data)~="table" then return end
   local a={"SERVER WINS"};for i,r in ipairs(data.wins) do if i<=5 then table.insert(a,i..". "..r.name.." — "..r.value) end end
   ranks.Text=table.concat(a,"\n");ranks.Size=UDim2.new(1,-8,0,math.max(40,#a*20))
   spent.Text="Your verified developer-product spending: "..data.own.." R$"
   shared=data.shared;share.Text="Share my product spending: "..(shared and "ON" or "OFF")
   local b={"OPTIONAL ROBUX BOARD — PRODUCTS ONLY"};for i,r in ipairs(data.spending) do if i<=5 then table.insert(b,i..". "..r.name.." — "..r.value.." R$") end end
   if #b==1 then table.insert(b,"No opted-in supporters yet.") end
   support.Text=table.concat(b,"\n");support.Size=UDim2.new(1,-8,0,math.max(60,#b*20))
  end
  open.Activated:Connect(function() pane.Visible=not pane.Visible;if pane.Visible then powers.Visible=false;fullShop.Visible=false;update();task.spawn(getBoard) end end)
  close.Activated:Connect(function() pane.Visible=false end)
  fullShop:GetPropertyChangedSignal("Visible"):Connect(function() if fullShop.Visible then pane.Visible=false end end)
  powers:GetPropertyChangedSignal("Visible"):Connect(function() if powers.Visible then pane.Visible=false end end)
  hatch.Activated:Connect(function() remote:FireServer("hatch") end)
  train.Activated:Connect(function() remote:FireServer("speed") end)
  refresh.Activated:Connect(getBoard)
  share.Activated:Connect(function() remote:FireServer("share",not shared);task.delay(.5,getBoard) end)
  if studio then local test=line("STUDIO: ADD 500 TEST COINS",38,true);test.Activated:Connect(function() remote:FireServer("testCoins") end) end
  for _,attr in ipairs({"EggMask","HatchedPets","SpeedLevel"}) do player:GetAttributeChangedSignal(attr):Connect(update) end
  update()
  -- Client-rendered cosmetic companion, no collision or gameplay advantage.
  local model=nil;local lastPet=0
  RunService.RenderStepped:Connect(function(dt)
   local n=player:GetAttribute("HatchedPets") or 0
   if n~=lastPet then
    if model then model:Destroy();model=nil end
    lastPet=n
    if n>0 then
     model=Instance.new("Model");model.Name="LocalEggPet";model.Parent=workspace
     local function piece(name,size,offset,color)
      local p=Instance.new("Part");p.Name=name;p.Size=size;p.Shape=Enum.PartType.Ball;p.Color=color;p.Material=Enum.Material.SmoothPlastic;p.Anchored=true;p.CanCollide=false;p.CanTouch=false;p.CanQuery=false;p.CFrame=CFrame.new(offset);p.Parent=model;return p
     end
     local body=piece("Body",Vector3.new(1.45,1.45,1.45),Vector3.zero,petColors[n]);model.PrimaryPart=body
     piece("EarL",Vector3.new(.45,.85,.45),Vector3.new(-.47,.82,0),petColors[n]);piece("EarR",Vector3.new(.45,.85,.45),Vector3.new(.47,.82,0),petColors[n])
     piece("EyeL",Vector3.new(.18,.22,.15),Vector3.new(-.28,.12,-.69),Color3.fromRGB(22,22,35));piece("EyeR",Vector3.new(.18,.22,.15),Vector3.new(.28,.12,-.69),Color3.fromRGB(22,22,35))
    end
   end
   if model and player.Character then
    local root=player.Character:FindFirstChild("HumanoidRootPart")
    if root then model:PivotTo(root.CFrame*CFrame.new(3,1+math.sin(os.clock()*3)*.3,2)) end
   end
  end)
 end
end
do
 for _,obj in ipairs(gui:GetChildren()) do
  if obj:IsA("TextButton") and obj.Name~="SlapAction" then obj.BackgroundColor3=Color3.fromRGB(43,53,66)
  elseif obj:IsA("TextLabel") and obj.Name~="Notification" then obj.BackgroundColor3=Color3.fromRGB(29,37,47);obj.TextColor3=Color3.fromRGB(240,242,245) end
 end
 banner.Text="TOWER OF TROLLS | EXPEDITION 2.7"
end
-- Optional local performance mode. Does not change collisions or hazards.
do
 local b=button("GraphicsMode","DETAIL: HIGH",UDim2.new(1,-145,0,40),UDim2.fromOffset(133,30))
 b.BackgroundColor3=Color3.fromRGB(43,53,66)
 local high=true
 local function apply()
  local world=workspace:FindFirstChild("RainbowRushWorld")
  local detail=world and world:FindFirstChild("SkylineDecor")
  if detail then
   for _,part in ipairs(detail:GetDescendants()) do
    if part:IsA("BasePart") and (part.Name=="WindowBand" or part.Name=="StructuralBrace" or part.Name=="GlassFacade" or part.Name=="RoofCap") then part.LocalTransparencyModifier=high and 0 or 1 end
   end
  end
  b.Text=high and "DETAIL: HIGH" or "DETAIL: LOW"
 end
 b.Activated:Connect(function() high=not high;apply() end)
end
print("TOWER OF TROLLS 2.7 CLIENT READY")
