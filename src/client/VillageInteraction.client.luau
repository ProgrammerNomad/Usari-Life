local p=game.Players.LocalPlayer
local g=Instance.new("ScreenGui");g.Name="VillageInteractionHUD";g.ResetOnSpawn=false;g.Parent=p:WaitForChild("PlayerGui")
local text=Instance.new("TextLabel");text.Size=UDim2.new(.7,0,0,80);text.Position=UDim2.new(.15,0,0,60);text.BackgroundColor3=Color3.fromRGB(34,49,39);text.BackgroundTransparency=.15;text.TextColor3=Color3.new(1,1,1);text.TextSize=18;text.TextWrapped=true;text.Font=Enum.Font.Gotham;text.Visible=false;text.Parent=g
local corner=Instance.new("UICorner");corner.Parent=text
local token=0
p:GetAttributeChangedSignal("VillageMessageSerial"):Connect(function()
 token+=1;local mine=token;text.Text=p:GetAttribute("VillageMessage") or "";text.Visible=true
 task.delay(6,function() if token==mine then text.Visible=false end end)
end)
