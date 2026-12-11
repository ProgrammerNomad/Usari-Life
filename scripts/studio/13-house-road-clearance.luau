local w=workspace.UsariLife.World
local op=OverlapParams.new();op.FilterType=Enum.RaycastFilterType.Include;op.FilterDescendantsInstances={w.Roads.ROAD_MAIN_PROVISIONAL,w.Roads.ROAD_EAST_MAIN}
local moved={}
for _,home in ipairs(w.Residential:GetChildren()) do
 local cf=home:GetPivot();local parts={}
 for _,p in ipairs(home:GetDescendants()) do if p:IsA("BasePart") then table.insert(parts,p) end end
 local function clear(offset)
  for _,p in ipairs(parts) do if #workspace:GetPartBoundsInBox(p.CFrame+offset,Vector3.new(p.Size.X+4,35,p.Size.Z+4),op)>0 then return false end end
  return true
 end
 if not clear(Vector3.zero) then
  local chosen
  for radius=2,40,2 do
   for _,sign in ipairs({cf.Z<25 and -1 or 1}) do
    local delta=Vector3.new(0,0,radius*sign)
    if clear(delta) then chosen=delta;break end
   end
   if chosen then break end
  end
  assert(chosen,"No safe offset "..home.Name)
  home:PivotTo(cf+chosen)
  local f=w.Terrain:FindFirstChild(home.Name.."_Footing");if f then f.CFrame+=chosen end
  local lane=w.Roads:FindFirstChild(home.Name.."_Lane")
  if lane then
   local gate=(cf+chosen):PointToWorldSpace(Vector3.new(0,0,home.Size.Z/2+19))
   local nearest,dist
   for _,p in ipairs(lane:GetChildren()) do if p:IsA("BasePart") then local d=(p.Position-gate).Magnitude;if not dist or d<dist then nearest=p;dist=d end end end
   if nearest then
    local a=nearest.Position;local b=gate-Vector3.new(0,.15,0)
    local p=nearest:Clone();p.Name="GateConnector";p.Size=Vector3.new(6,.25,(a-b).Magnitude+1);p.CFrame=CFrame.lookAt((a+b)/2,b);p.Parent=lane
   end
  end
  table.insert(moved,{id=home.Name,from={cf.X,cf.Y,cf.Z},to={home:GetPivot().X,home:GetPivot().Y,home:GetPivot().Z}})
 end
end
return moved
