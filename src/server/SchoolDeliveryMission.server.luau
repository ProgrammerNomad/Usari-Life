-- Session-scoped school delivery quest; server owns progression and rewards.
local Players=game:GetService("Players")
local u=workspace:WaitForChild("UsariLife")
local pickup=u.InteractiveObjects.VillageBookPickup.Books
local teacher=u.Characters.SchoolCast.TEACHER_01.Head
local function near(p,part)
 local c=p.Character;local root=c and c:FindFirstChild("HumanoidRootPart");local hum=c and c:FindFirstChildOfClass("Humanoid")
 return root and hum and hum.Health>0 and (root.Position-part.Position).Magnitude<=13
end
local function toast(p,s)
 p:SetAttribute("VillageMessage",s);p:SetAttribute("VillageMessageSerial",(p:GetAttribute("VillageMessageSerial") or 0)+1)
end
local function parcel(p)
 local c=p.Character;local root=c and c:FindFirstChild("HumanoidRootPart");if not root then return end
 local old=c:FindFirstChild("SchoolBookParcel");if old then old:Destroy() end
 if p:GetAttribute("BookDeliveryState")~="Carrying" then return end
 local box=Instance.new("Part");box.Name="SchoolBookParcel";box.Size=Vector3.new(1.6,1.8,.7);box.Color=Color3.fromRGB(170,126,71);box.Material=Enum.Material.Wood;box.CanCollide=false;box.CanTouch=false;box.Massless=true;box.CFrame=root.CFrame*CFrame.new(0,.3,1);box.Parent=c
 local weld=Instance.new("WeldConstraint");weld.Part0=root;weld.Part1=box;weld.Parent=box
end
local function makePrompt(part,name,text)
 local prompt=Instance.new("ProximityPrompt");prompt.Name=name;prompt.ActionText=text;prompt.ObjectText="School book delivery";prompt.KeyboardKeyCode=Enum.KeyCode.E;prompt.HoldDuration=.5;prompt.RequiresLineOfSight=false;prompt.MaxActivationDistance=10;prompt.Parent=part;return prompt
end
makePrompt(pickup,"CollectBooks","Accept & collect books").Triggered:Connect(function(p)
 if not near(p,pickup) then return end
 local state=p:GetAttribute("BookDeliveryState") or "NotStarted"
 if state=="Completed" then toast(p,"You already delivered the books. Thank you!");return end
 if state=="Carrying" then toast(p,"Take your books to the school teacher.");return end
 p:SetAttribute("BookDeliveryState","Carrying");parcel(p)
 toast(p,"Books collected! Take them to the school teacher. You can use your bike.")
end)
makePrompt(teacher,"DeliverBooks","Talk / deliver books").Triggered:Connect(function(p)
 if not near(p,teacher) then return end
 if p:GetAttribute("BookDeliveryState")~="Carrying" then
  toast(p,p:GetAttribute("BookDeliveryState")=="Completed" and "The class has its books. Shukriya!" or "Please collect our books from the village pickup table.");return
 end
 -- State changes before awarding, preventing duplicate rewards.
 p:SetAttribute("BookDeliveryState","Completed")
 p:SetAttribute("VillageReputation",(p:GetAttribute("VillageReputation") or 0)+20)
 p:SetAttribute("VillageCoins",(p:GetAttribute("VillageCoins") or 0)+25)
 p:SetAttribute("BookDeliveriesCompleted",(p:GetAttribute("BookDeliveriesCompleted") or 0)+1)
 parcel(p);toast(p,"Delivery complete! +25 village coins, +20 reputation (this session).")
 u.Characters.SchoolCast.TEACHER_01:SetAttribute("LastResponse","Thank you for the books!")
end)
local function joined(p)
 if p:GetAttribute("BookDeliveryState")==nil then p:SetAttribute("BookDeliveryState","NotStarted") end
 p.CharacterAdded:Connect(function(c) c:WaitForChild("HumanoidRootPart");task.wait(.2);parcel(p) end)
 if p.Character then parcel(p) end
end
Players.PlayerAdded:Connect(joined);for _,p in ipairs(Players:GetPlayers()) do joined(p) end
