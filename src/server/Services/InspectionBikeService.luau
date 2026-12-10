-- Server-owned input validation and a 20 Hz occupied-only inspection-bike controller.
local Service={}
function Service.Start(bike,remote)
 local Players=game:GetService("Players")
 local root=bike.Chassis;local seat=bike.DriverSeat;local prompt=seat.RidePrompt
 local spawn=bike:GetPivot();local drive=root.Drive;local balance=root.Balance
 local throttle,steer,fast,speed=0,0,false,0
 local lastInput,lastReset=0,0
 local token=0
 local function yawOf(cf) return math.atan2(-cf.LookVector.X,-cf.LookVector.Z) end
 local yaw=yawOf(root.CFrame)
 local function stop()
  throttle=0;steer=0;speed=0;drive.PlaneVelocity=Vector2.zero
  for _,h in ipairs(root:GetChildren()) do if h:IsA("HingeConstraint") then h.AngularVelocity=0 end end
 end
 local function reset()
  stop();bike:PivotTo(spawn);yaw=yawOf(spawn);balance.CFrame=CFrame.Angles(0,yaw,0)
  for _,p in ipairs(bike:GetDescendants()) do if p:IsA("BasePart") then p.AssemblyLinearVelocity=Vector3.zero;p.AssemblyAngularVelocity=Vector3.zero end end
 end
 prompt.Triggered:Connect(function(player)
  local h=player.Character and player.Character:FindFirstChildOfClass("Humanoid")
  local hr=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
  if not seat.Occupant and h and h.Health>0 and hr and (hr.Position-seat.Position).Magnitude<=14 then seat:Sit(h) end
 end)
 remote.OnServerEvent:Connect(function(player,action,t,s,f)
  local occupant=seat.Occupant
  if not occupant or Players:GetPlayerFromCharacter(occupant.Parent)~=player then return end
  if action=="Reset" then
   if os.clock()-lastReset>3 then lastReset=os.clock();reset() end
   return
  end
  if action~="Drive" or typeof(t)~="number" or typeof(s)~="number" or t~=t or s~=s or math.abs(t)>1 or math.abs(s)>1 then return end
  local now=os.clock();if now-lastInput<.025 then return end
  throttle=t;steer=s;fast=f==true;lastInput=now
 end)
 local function occupantChanged()
  token+=1;stop();prompt.Enabled=seat.Occupant==nil
  if not seat.Occupant then root.Anchored=true;return end
  root.Anchored=false;yaw=yawOf(root.CFrame);lastInput=os.clock()
  local myToken=token
  task.spawn(function()
   local previous=os.clock()
   while bike.Parent and seat.Occupant and token==myToken do
    task.wait(.05)
    if token~=myToken then break end
    local now=os.clock();local dt=math.min(now-previous,.15);previous=now
    if now-lastInput>.4 then throttle=0;steer=0 end
    local cruise=math.clamp(bike:GetAttribute(fast and "FastSpeed" or "CruiseSpeed") or 40,10,70)
    local target=throttle>=0 and throttle*cruise or throttle*10
    local accel=(throttle==0 or speed*target<0) and 36 or 20
    speed+=math.clamp(target-speed,-accel*dt,accel*dt)
    local turning=1.1/(1+math.abs(speed)/45)
    yaw-=steer*turning*dt*math.clamp(math.abs(speed)/5,0,1)*(speed>=0 and 1 or -1)
    local facing=CFrame.Angles(0,yaw,0)
    balance.CFrame=facing
    local v=facing.LookVector*speed;drive.PlaneVelocity=Vector2.new(v.X,v.Z)
    drive.MaxForce=math.max(10000,root.AssemblyMass*150)
    for _,h in ipairs(root:GetChildren()) do if h:IsA("HingeConstraint") then h.AngularVelocity=-speed/1.3 end end
    if root.Position.Y<0 then reset() end
   end
  end)
 end
 seat:GetPropertyChangedSignal("Occupant"):Connect(occupantChanged)
 occupantChanged()
 return {Reset=reset}
end
return Service
