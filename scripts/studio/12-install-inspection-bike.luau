local u=workspace.UsariLife;assert(not u.Vehicles:FindFirstChild("BIKE_INSPECTION_01"))
local rp=RaycastParams.new();rp.FilterType=Enum.RaycastFilterType.Include;rp.FilterDescendantsInstances={workspace.Terrain,u.World.Roads}
local hit=workspace:Raycast(Vector3.new(10,80,22),Vector3.new(0,-100,0),rp);assert(hit,"No parking surface")
local cf=CFrame.new(10,hit.Position.Y+2.5,22)*CFrame.Angles(0,-math.pi/2,0)
local b=require(game.ServerStorage.UsariLifeAssets.Vehicles.InspectionBikeFactory).Create(cf);b.Parent=u.Vehicles
local template=b:Clone();template.Name="InspectionBikeTemplate";template.Parent=game.ServerStorage.UsariLifeAssets.Vehicles
return {position=tostring(b:GetPivot().Position),parts=#b:GetChildren()}
