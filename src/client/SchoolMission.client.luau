local p=game.Players.LocalPlayer
local u=workspace:WaitForChild("UsariLife")
local pickup=u:WaitForChild("InteractiveObjects"):WaitForChild("VillageBookPickup"):WaitForChild("Books")
local teacher=u.Characters:WaitForChild("SchoolCast"):WaitForChild("TEACHER_01"):WaitForChild("Head")
local g=Instance.new("ScreenGui");g.Name="SchoolMissionHUD";g.ResetOnSpawn=false;g.Parent=p:WaitForChild("PlayerGui")
local panel=Instance.new("TextLabel");panel.Size=UDim2.fromOffset(320,100);panel.Position=UDim2.new(0,16,0,150);panel.BackgroundColor3=Color3.fromRGB(35,51,42);panel.BackgroundTransparency=.15;panel.TextColor3=Color3.new(1,1,1);panel.Font=Enum.Font.Gotham;panel.TextSize=16;panel.TextWrapped=true;panel.Parent=g
Instance.new("UICorner",panel)
local marker=Instance.new("BillboardGui");marker.Name="BookMissionMarker";marker.Size=UDim2.fromOffset(160,46);marker.StudsOffset=Vector3.new(0,4,0);marker.AlwaysOnTop=true;marker.Parent=g
local text=Instance.new("TextLabel");text.Size=UDim2.fromScale(1,1);text.BackgroundColor3=Color3.fromRGB(228,190,66);text.BackgroundTransparency=.15;text.TextColor3=Color3.fromRGB(32,36,29);text.TextSize=15;text.Font=Enum.Font.GothamBold;text.Parent=marker
local function update()
 local state=p:GetAttribute("BookDeliveryState") or "NotStarted"
 marker.Enabled=state~="Completed";marker.Adornee=state=="Carrying" and teacher or pickup
 text.Text=state=="Carrying" and "DELIVER BOOKS" or "COLLECT BOOKS"
 local objective=state=="Carrying" and "Take the books to the school teacher. Press E nearby." or (state=="Completed" and "Books delivered! The class thanks you." or "School needs books! Find the yellow marker near spawn and press E.")
 panel.Text=(u:GetAttribute("VillageDayPhase") or "Morning chores").."\n"..objective.."\nCoins: "..(p:GetAttribute("VillageCoins") or 0).."  Reputation: "..(p:GetAttribute("VillageReputation") or 0)
end
for _,a in ipairs({"BookDeliveryState","VillageCoins","VillageReputation"}) do p:GetAttributeChangedSignal(a):Connect(update) end
u:GetAttributeChangedSignal("VillageDayPhase"):Connect(update);update()
