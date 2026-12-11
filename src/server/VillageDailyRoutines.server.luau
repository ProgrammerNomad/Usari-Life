-- Small fictional daily schedule. Non-colliding ambient walkers follow computed routes.
local Motion=require(game.ReplicatedStorage.UsariLife.Shared.Utilities.CharacterMotion)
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
 local locals=Motion.Capture(r)
 local heading=r:GetPivot().Rotation
 local time=0
 for i,wp in ipairs(path:GetWaypoints()) do
  nextIndex=i
  local a=r:GetPivot().Position;local b=wp.Position+Vector3.new(0,offset,0)
  local flat=Vector3.new(b.X-a.X,0,b.Z-a.Z)
  if flat.Magnitude>.1 then
   local duration=(b-a).Magnitude/5
   local elapsed=0
   while elapsed<duration do
    if blocked then Motion.Apply(r,r:GetPivot(),locals,0,0);conn:Disconnect();return false end
    local dt=task.wait(1/30);elapsed+=dt;time+=dt
    local pos=a:Lerp(b,math.min(1,elapsed/duration))
    local desired=CFrame.lookAt(Vector3.zero,flat.Unit)
    heading=heading:Lerp(desired,math.min(1,dt*7))
    local cf=CFrame.new(pos+Vector3.new(0,math.sin(time*14)*.025,0))*heading
    Motion.Apply(r,cf,locals,time*7,math.min(1,time*3))
   end
  end
 end
 Motion.Apply(r,r:GetPivot(),locals,0,0)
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
-- Seated reading/writing, classroom lessons and staggered supervised breaks.
local school=world.World.Facilities.SCHOOL_01
local teacher=world.Characters.SchoolCast.TEACHER_01
task.spawn(function()
 local arm=teacher.WorkingArm;local neutral=arm.CFrame
 local head=teacher.Head;local face=head.CFrame;local lesson=0
 local board=school.Classroom.Blackboard.SurfaceGui.Lesson
 local topics={"MATHEMATICS\n2 + 3 = 5\n5 + 4 = ?", "READING\nRiver • Village • School\nRead aloud together", "ENVIRONMENT\nSave water • Plant trees\nKeep our village clean"}
 while teacher.Parent do
  lesson+=1;teacher:SetAttribute("TeachingCycles",lesson)
  teacher:SetAttribute("SchoolState","Explaining lesson");board.Text=topics[(lesson-1)%#topics+1]
  Motion.Pose(arm,Motion.Shoulder(arm,neutral,-1.1,-.3),.8)
  Motion.Pose(head,face*CFrame.Angles(0,.22,0),.7)
  task.wait(2)
  Motion.Pose(arm,neutral,.8);Motion.Pose(head,face,.7)
  teacher:SetAttribute("SchoolState","Listening to pupils");task.wait(4)
 end
end)
for index,npc in ipairs(world.Characters.SchoolCast:GetChildren()) do
 if npc:GetAttribute("Role")=="Student" then
  task.spawn(function()
   local home=npc:GetPivot();local offset=home.Y-bottom(npc);local standing=Motion.Capture(npc)
   local seated={}
   for p,cf in pairs(standing) do
    seated[p]=cf
    if p.Name=="LegLeft" or p.Name=="LegRight" then seated[p]=Motion.Shoulder(p,cf,1.35) end
    if p.Name=="WorkingArm" or p.Name=="LeftArm" then seated[p]=Motion.Shoulder(p,cf,.85) end
   end
   for p,cf in pairs(seated) do
    local follow=p:GetAttribute("FollowPart");local driver=follow and npc:FindFirstChild(follow)
    if driver and standing[driver] then seated[p]=seated[driver]*standing[driver]:ToObjectSpace(standing[p]) end
   end
   while npc.Parent do
    Motion.Apply(npc,home,seated,0,0)
    npc:SetAttribute("SchoolState","Reading / writing")
    local arm=npc.WorkingArm;local neutral=arm.CFrame;local head=npc.Head;local face=head.CFrame
    for i=1,3 do
     Motion.Pose(head,face*CFrame.Angles(.18,0,0),.7)
     Motion.Pose(arm,Motion.Shoulder(arm,neutral,.12,.06),.8)
     Motion.Pose(arm,neutral,.8);Motion.Pose(head,face,.7)
     task.wait(1+index*.15)
    end
    npc:SetAttribute("SchoolState","Raising hand")
    Motion.Pose(arm,Motion.Shoulder(arm,neutral,1.5),.6);task.wait(1);Motion.Pose(arm,neutral,.6)
    task.wait(3+index)
    Motion.Apply(npc,home,standing,0,0)
    npc:SetAttribute("SchoolState","Playtime")
    local ok=walk(npc,Vector3.new(-68+(index%3)*5,15,-143))
    if ok then task.wait(3);ok=walk(npc,home.Position-Vector3.new(0,offset,0)) end
    if ok then
     Motion.Apply(npc,home,standing,0,0)
     npc:SetAttribute("PlayCycles",(npc:GetAttribute("PlayCycles") or 0)+1)
    else
     -- Stay visible and retry the classroom route before resuming the seated pose.
     repeat task.wait(3);ok=walk(npc,home.Position-Vector3.new(0,offset,0)) until ok or not npc.Parent
     if npc.Parent then Motion.Apply(npc,home,standing,0,0) end
    end
   end
  end)
 end
end
