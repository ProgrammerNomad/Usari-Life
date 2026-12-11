-- Small fictional daily schedule. Non-colliding ambient walkers follow computed routes.
local Pathfinding=game:GetService("PathfindingService")
local world=workspace.UsariLife
local cast=world.Characters.Residents
local phases={"Morning chores","Daytime walk","Evening at home"}
local phaseSeconds=world:GetAttribute("RoutinePhaseSeconds") or 45
world:SetAttribute("RoutinePhaseSeconds",phaseSeconds)
local function prompts(r,on)
 for _,p in ipairs(r:GetDescendants()) do if p:IsA("ProximityPrompt") then p.Enabled=on end end
end
local function bottom(m)
 local bb,size=m:GetBoundingBox();return bb.Position.Y-size.Y/2
end
local function walk(r,destination)
 local start=r:GetPivot().Position
 local offset=start.Y-bottom(r)
 local path=Pathfinding:CreatePath({AgentRadius=1.5,AgentHeight=5,AgentCanJump=false,WaypointSpacing=3,Costs={Water=math.huge}})
 local ok=pcall(function() path:ComputeAsync(start-Vector3.new(0,offset-.5,0),destination) end)
 if not ok or path.Status~=Enum.PathStatus.Success then r:SetAttribute("LastPathStatus","NoPath");return false end
 r:SetAttribute("LastPathStatus","Success")
 local blocked=false;local nextIndex=1
 local conn=path.Blocked:Connect(function(i) if i>=nextIndex then blocked=true end end)
 local locals={};for _,p in ipairs(r:GetChildren()) do if p:IsA("BasePart") then locals[p]=r:GetPivot():ToObjectSpace(p.CFrame) end end
 local time=0
 for i,wp in ipairs(path:GetWaypoints()) do
  nextIndex=i
  local a=r:GetPivot().Position;local b=wp.Position+Vector3.new(0,offset,0)
  local flat=Vector3.new(b.X-a.X,0,b.Z-a.Z)
  if flat.Magnitude>.1 then
   local duration=(b-a).Magnitude/5
   local elapsed=0
   while elapsed<duration do
    if blocked then conn:Disconnect();return false end
    local dt=task.wait(.08);elapsed+=dt;time+=dt
    local pos=a:Lerp(b,math.min(1,elapsed/duration))
    local cf=CFrame.lookAt(pos,pos+flat.Unit);r:PivotTo(cf)
    for p,localCF in pairs(locals) do
     local swing=(p.Name=="Leg" or p.Name=="WorkingArm" or p.Name=="LeftArm") and math.sin(time*10)*(localCF.X>0 and 1 or -1)*.25 or 0
     p.CFrame=cf*localCF*CFrame.Angles(swing,0,0)
    end
   end
  end
 end
 local final=r:GetPivot();for p,cf in pairs(locals) do p.CFrame=final*cf end
 conn:Disconnect();return true
end
for _,r in ipairs(cast:GetChildren()) do
 if r:GetAttribute("Activity")~="Resting on charpai" then
  task.spawn(function()
   local home=world.World.Residential[r:GetAttribute("HomeId")]
   local homePose=r:GetPivot();local nextDay=1
   while r.Parent do
    while world:GetAttribute("VillageDayPhase")~="Daytime walk" or (world:GetAttribute("VillageDay") or 1)<nextDay do task.wait(.5) end
    nextDay=(world:GetAttribute("VillageDay") or 1)+1
    r:SetAttribute("TravelRequested",true);prompts(r,false)
    while not r:GetAttribute("AnimationPaused") do task.wait(.1) end
    r:SetAttribute("RoutineState","Walking outside")
    local gate=home:GetPivot():PointToWorldSpace(Vector3.new(0,.5,home.Size.Z/2+23))
    local success=walk(r,gate)
    if success then
     r:SetAttribute("OutsideTrips",(r:GetAttribute("OutsideTrips") or 0)+1)
     r:SetAttribute("RoutineState","Outside / greeting neighbours");task.wait(6)
     r:SetAttribute("RoutineState","Returning home")
     local target=homePose.Position-Vector3.new(0,4.3,0)
     local returned=walk(r,target)
     if returned then r:PivotTo(homePose);r:SetAttribute("HomeReturns",(r:GetAttribute("HomeReturns") or 0)+1) end
    end
    r:SetAttribute("TravelRequested",false);prompts(r,true)
    task.wait(1)
   end
  end)
 end
end
task.spawn(function()
 local day=1
 while true do
  world:SetAttribute("VillageDay",day)
  for _,phase in ipairs(phases) do world:SetAttribute("VillageDayPhase",phase);task.wait(world:GetAttribute("RoutinePhaseSeconds") or phaseSeconds) end
  day+=1
 end
end)
-- School children alternate lessons and a short, obstacle-free playground circuit.
for index,npc in ipairs(world.Characters.SchoolCast:GetChildren()) do
 if npc:GetAttribute("Role")=="Student" then
  task.spawn(function()
   local home=npc:GetPivot();local offset=home.Y-bottom(npc)
   while npc.Parent do
    npc:SetAttribute("SchoolState","Lesson");task.wait(12+index)
    npc:SetAttribute("SchoolState","Playtime")
    walk(npc,home.Position+Vector3.new(4,-offset,5))
    walk(npc,home.Position-Vector3.new(0,offset,0));npc:PivotTo(home)
    npc:SetAttribute("PlayCycles",(npc:GetAttribute("PlayCycles") or 0)+1)
   end
  end)
 end
end
