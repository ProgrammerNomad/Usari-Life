local w=workspace.UsariLife.World
local obstacles={}
for _,h in ipairs(w.Residential:GetChildren()) do for _,p in ipairs(h:GetDescendants()) do
 if p:IsA("BasePart") and (p.Name:find("Wall") or p.Name=="FrontBoundary" or p.Name=="GatePier") then table.insert(obstacles,p) end
end end
local function blocked(x,z)
 for _,p in ipairs(obstacles) do local q=p.CFrame:PointToObjectSpace(Vector3.new(x,p.Position.Y,z))
 if math.abs(q.X)<p.Size.X/2+2 and math.abs(q.Z)<p.Size.Z/2+2 then return true end end return false
end
local main={} for _,p in ipairs(w.Roads.ROAD_MAIN_PROVISIONAL:GetChildren()) do if p:IsA("BasePart") then table.insert(main,p.Position) end end
local function goal(x,z) for _,p in ipairs(main) do if Vector2.new(x-p.X,z-p.Z).Magnitude<6 then return true end end return false end
local report={}
local archive=Instance.new("Folder");archive.Name="OldResidentialLanes_20261211";archive.Parent=game.ServerStorage.UsariLifeAssets
local rp=RaycastParams.new();rp.FilterType=Enum.RaycastFilterType.Include;rp.FilterDescendantsInstances={workspace.Terrain}
for _,h in ipairs(w.Residential:GetChildren()) do
 if h.Name:match("^HOUSE_") then
 local gate=h:GetPivot():PointToWorldSpace(Vector3.new(0,0,h.Size.Z/2+23))
 local sx,sz=math.floor(gate.X/3+.5),math.floor(gate.Z/3+.5)
 local queue={{sx,sz}};local seen={[sx..":"..sz]=true};local parent={};local head=1;local found
 while head<=#queue and head<20000 do
 local v=queue[head];head+=1
 if goal(v[1]*3,v[2]*3) then found=v;break end
 for _,d in ipairs({{1,0},{-1,0},{0,1},{0,-1}}) do
 local x,z=v[1]+d[1],v[2]+d[2];local key=x..":"..z
 if x>=-80 and x<=70 and z>=-70 and z<=75 and not seen[key] then
 seen[key]=true
 if not blocked(x*3,z*3) then parent[key]=v;table.insert(queue,{x,z}) end
 end end
 if head%500==0 then task.wait() end
 end
 assert(found,"No access route for "..h.Name)
 local points={};local v=found
 while v do table.insert(points,1,Vector3.new(v[1]*3,0,v[2]*3));v=parent[v[1]..":"..v[2]] end
 local old=w.Roads:FindFirstChild(h.Name.."_Lane");if old then old.Parent=archive end
 local lane=Instance.new("Model");lane.Name=h.Name.."_Lane";lane:SetAttribute("VerificationStatus","UNVERIFIED")
 for i=1,#points-1 do
 local a,b=points[i],points[i+1]
 local function lift(p) local hit=workspace:Raycast(Vector3.new(p.X,80,p.Z),Vector3.new(0,-120,0),rp);return Vector3.new(p.X,(hit and hit.Position.Y or h:GetPivot().Y)+.12,p.Z) end
 a=lift(a);b=lift(b)
 local p=Instance.new("Part");p.Name="Surface";p.Size=Vector3.new(3,.18,(a-b).Magnitude+1.3);p.CFrame=CFrame.lookAt((a+b)/2,b);p.Anchored=true;p.Material=Enum.Material.Ground;p.Color=Color3.fromRGB(153,128,88);p.Parent=lane
 end
 lane.Parent=w.Roads
 table.insert(report,{id=h.Name,steps=#points})
 task.wait()
 end
end
return report
