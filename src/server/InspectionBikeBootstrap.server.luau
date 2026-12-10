local bike=workspace:WaitForChild("UsariLife"):WaitForChild("Vehicles"):WaitForChild("BIKE_INSPECTION_01")
local remote=game.ReplicatedStorage:WaitForChild("UsariLife"):WaitForChild("InspectionBikeInput")
require(script.Parent.Services.InspectionBikeService).Start(bike,remote)
