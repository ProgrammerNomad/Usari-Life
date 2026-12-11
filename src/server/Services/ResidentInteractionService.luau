-- Local-only fictional resident interactions. Server validates distance, hold and cooldown.
local M={}
local Motion=require(game.ReplicatedStorage.UsariLife.Shared.Utilities.CharacterMotion)
local Players=game:GetService("Players")
local states={}
local function valid(player,r)
 local c=player.Character;local h=c and c:FindFirstChildOfClass("Humanoid");local root=c and c:FindFirstChild("HumanoidRootPart")
 return not r:GetAttribute("TravelRequested") and h and h.Health>0 and root and (root.Position-r.Head.Position).Magnitude<=13
end
local function message(player,text)
 player:SetAttribute("VillageMessage",text)
 player:SetAttribute("VillageMessageSerial",(player:GetAttribute("VillageMessageSerial") or 0)+1)
end
function M.Greet(player,r)
 local s=states[r];if not s or not valid(player,r) or s.busy then return false end
 s.busy=true;s.pending="Wave"
 message(player,"Namaste! "..s.line.."  Hold F to help.")
 return true
end
function M.BeginHelp(player,r)
 local s=states[r];if not s or not valid(player,r) then return false end
 s.started[player]=os.clock();return true
end
function M.CompleteHelp(player,r)
 local s=states[r];if not s or not valid(player,r) or not s.started[player] then return false end
 local elapsed=os.clock()-s.started[player];s.started[player]=nil
 if elapsed<2.8 or (s.rewarded[player] and os.clock()-s.rewarded[player]<60) then return false end
 s.rewarded[player]=os.clock()
 player:SetAttribute("VillageReputation",(player:GetAttribute("VillageReputation") or 0)+5)
 player:SetAttribute("HouseholdTasksCompleted",(player:GetAttribute("HouseholdTasksCompleted") or 0)+1)
 r:SetAttribute("HelpCount",(r:GetAttribute("HelpCount") or 0)+1)
 s.pending="Thanks";s.busy=true
 message(player,"Shukriya! "..s.done.."  +5 reputation (this session)")
 return true
end
function M.Start(cast)
 for _,r in ipairs(cast:GetChildren()) do
  local activity=r:GetAttribute("Activity")
  local watering=activity=="Watering plants";local sorting=activity=="Sorting grain"
  local s={busy=false,pending=nil,started={},rewarded={},
   line=watering and "I am watering the courtyard plants." or (sorting and "I am sorting grain for the kitchen." or "I am resting. Please bring a cup of water."),
   done=watering and "Plants watered." or (sorting and "Grain sorted." or "Water delivered.")}
  states[r]=s
  local function prompt(name,text,key,hold,offset)
   local p=Instance.new("ProximityPrompt");p.Name=name;p.ActionText=text;p.ObjectText=r:GetAttribute("HomeId").." resident";p.KeyboardKeyCode=key;p.HoldDuration=hold;p.MaxActivationDistance=10;p.RequiresLineOfSight=false;p.Exclusivity=Enum.ProximityPromptExclusivity.AlwaysShow;p.UIOffset=Vector2.new(0,offset);p.Parent=r.Head;return p
  end
  local greet=prompt("Greet","Namaste / Wave",Enum.KeyCode.E,0,-45)
  local help=prompt("Help",watering and "Water plants" or (sorting and "Sort grain" or "Offer water"),Enum.KeyCode.F,3,45)
  greet.Triggered:Connect(function(player) M.Greet(player,r) end)
  help.PromptButtonHoldBegan:Connect(function(player) M.BeginHelp(player,r) end)
  help.Triggered:Connect(function(player) M.CompleteHelp(player,r) end)
  task.spawn(function()
   local arm=r.WorkingArm;local left=r.LeftArm;local head=r.Head
   local original,other,face=arm.CFrame,left.CFrame,head.CFrame
   local cycles=0
   local function pose(part,cf,duration)
    Motion.Pose(part,cf,duration)
   end
   while r.Parent do
    if r:GetAttribute("TravelRequested") then
     r:SetAttribute("AnimationPaused",true)
     while r.Parent and r:GetAttribute("TravelRequested") do task.wait(.1) end
     original,other,face=arm.CFrame,left.CFrame,head.CFrame
     r:SetAttribute("AnimationPaused",false)
    end
    local action=s.pending;s.pending=nil
    if action then
     r:SetAttribute("RoutineState",action)
     if action=="Wave" then
      local shoulder=original*CFrame.new(0,.7,0)
      for i=1,3 do pose(arm,shoulder*CFrame.Angles(0,0,-2.4+i%2*.35)*CFrame.new(0,-.7,0),.22) end
     else
      pose(left,other*CFrame.Angles(-.6,0,-.4),.25)
      pose(arm,original*CFrame.Angles(-.6,0,.4),.25)
      pose(head,face*CFrame.Angles(.2,0,0),.3)
      pose(head,face,.3);pose(left,other,.25)
     end
     pose(arm,original,.25);s.busy=false
    else
     cycles+=1;r:SetAttribute("RoutineCycles",cycles);r:SetAttribute("RoutineState",watering and "Watering" or (sorting and "Sorting" or "Resting"))
     local drops=r:FindFirstChild("WaterDrops",true);if drops then drops.Rate=12 end
     if watering or sorting then
      pose(arm,Motion.Shoulder(arm,original,watering and -.5 or -.35,.12),.85)
      if sorting then pose(left,Motion.Shoulder(left,other,-.35,-.12),.65);pose(left,other,.65) end
      pose(arm,original,.85)
     else pose(head,face*CFrame.Angles(0,.12,0),.7);pose(head,face,.7) end
     if drops then drops.Rate=0 end
     task.wait(1.2)
    end
   end
  end)
 end
 Players.PlayerRemoving:Connect(function(p) for _,s in pairs(states) do s.started[p]=nil;s.rewarded[p]=nil end end)
end
return M
