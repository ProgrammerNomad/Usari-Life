local w=workspace.UsariLife.World
w.Roads.ROAD_HOME_ACCESS:Destroy();local oldLane=w.Roads:FindFirstChild("HOME_SEPARATE_01_Lane");if oldLane then oldLane:Destroy() end
local m=Instance.new("Model");m.Name="ROAD_HOME_ACCESS";m:SetAttribute("VerificationStatus","UNVERIFIED");m.Parent=w.Roads
local points={{200,0},{280,-12},{360,18},{440,-8},{520,12},{555,-48},{650,-48},{650,0},{633.5,0}}
local function height(x,z) return 10+3*math.sin(x/100)*math.cos(z/95)+2*math.sin(z/55)+95*math.exp(-((x+320)^2/10000+(z+260)^2/8000)) end
for k=1,#points-1 do
 local a,b=points[k],points[k+1];local len=(Vector2.new(a[1],a[2])-Vector2.new(b[1],b[2])).Magnitude;local count=math.ceil(len/10)
 for i=1,count do
  local t0=(i-1)/count;local t1=i/count
  local x0,z0=a[1]+(b[1]-a[1])*t0,a[2]+(b[2]-a[2])*t0
  local x1,z1=a[1]+(b[1]-a[1])*t1,a[2]+(b[2]-a[2])*t1
  local p0=Vector3.new(x0,height(x0,z0)+1.85,z0);local p1=Vector3.new(x1,height(x1,z1)+1.85,z1)
  local p=Instance.new("Part");p.Name="Surface";p.Size=Vector3.new(9,3,(p1-p0).Magnitude+.8);p.CFrame=CFrame.lookAt((p0+p1)/2,p1);p.Anchored=true;p.Material=Enum.Material.Ground;p.Color=Color3.fromRGB(159,137,96);p:SetAttribute("VerificationStatus","UNVERIFIED");p.Parent=m
 end
end
-- Short shallow entry steps at the home gate keep the road and courtyard connected.
local home=w.Residential.HOME_SEPARATE_01;local gate=home:GetPivot():PointToWorldSpace(Vector3.new(0,0,33.5))
for i=1,3 do
 local p=Instance.new("Part");p.Name="HomeEntryStep";p.Size=Vector3.new(2,.5*i,6);p.CFrame=CFrame.new(gate.X+5-i*1.5,gate.Y-.25+i*.25,gate.Z);p.Anchored=true;p.Material=Enum.Material.Concrete;p.Color=Color3.fromRGB(155,143,115);p:SetAttribute("VerificationStatus","UNVERIFIED");p.Parent=workspace.UsariLife.InteractiveObjects
end
return {gate=tostring(gate),roadParts=#m:GetChildren()}
