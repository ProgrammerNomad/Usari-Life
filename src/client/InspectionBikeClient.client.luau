-- Uses Roblox's existing VehicleSeat controls; no global input-system migration.
local player=game.Players.LocalPlayer
local bike=workspace:WaitForChild("UsariLife"):WaitForChild("Vehicles"):WaitForChild("BIKE_INSPECTION_01")
local seat=bike:WaitForChild("DriverSeat")
local remote=game.ReplicatedStorage:WaitForChild("UsariLife"):WaitForChild("InspectionBikeInput")
local gui=Instance.new("ScreenGui");gui.Name="InspectionBikeHUD";gui.ResetOnSpawn=false;gui.Enabled=false;gui.Parent=player:WaitForChild("PlayerGui")
local frame=Instance.new("Frame");frame.Size=UDim2.fromOffset(430,100);frame.Position=UDim2.new(.5,-215,1,-120);frame.BackgroundColor3=Color3.fromRGB(28,35,39);frame.BackgroundTransparency=.1;frame.Parent=gui
local corner=Instance.new("UICorner");corner.CornerRadius=UDim.new(0,10);corner.Parent=frame
local info=Instance.new("TextLabel");info.Size=UDim2.new(1,-16,0,42);info.Position=UDim2.fromOffset(8,4);info.BackgroundTransparency=1;info.TextColor3=Color3.new(1,1,1);info.TextSize=16;info.Font=Enum.Font.Gotham;info.Text="W/S: drive & brake   A/D: steer   Space: get off";info.Parent=frame
local function button(text,x)
 local b=Instance.new("TextButton");b.Size=UDim2.fromOffset(195,38);b.Position=UDim2.fromOffset(x,52);b.BackgroundColor3=Color3.fromRGB(62,91,73);b.TextColor3=Color3.new(1,1,1);b.TextSize=16;b.Font=Enum.Font.Gotham;b.Text=text;b.Parent=frame;return b
end
local boost=button("Fast mode: OFF",12);local reset=button("Reset bike to village",223)
local fast=false
boost.Activated:Connect(function() fast=not fast;boost.Text=fast and "Fast mode: ON" or "Fast mode: OFF" end)
reset.Activated:Connect(function() remote:FireServer("Reset") end)
local generation=0
local function bind(character)
 generation+=1;local mine=generation
 local hum=character:WaitForChild("Humanoid")
 local function seated()
  local riding=hum.SeatPart==seat;gui.Enabled=riding
  if riding then
   task.spawn(function()
    while generation==mine and hum.Parent and hum.SeatPart==seat do
     remote:FireServer("Drive",seat.ThrottleFloat,seat.SteerFloat,fast)
     task.wait(.05)
    end
   end)
  else fast=false;boost.Text="Fast mode: OFF" end
 end
 hum.Seated:Connect(seated);seated()
end
player.CharacterAdded:Connect(bind);if player.Character then bind(player.Character) end
