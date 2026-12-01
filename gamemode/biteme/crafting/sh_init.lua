ITEMS = {}
ITEMS.ITEM = {}
COUNT = COUNT or {}
if SERVER then
	util.AddNetworkString("TimerToPlux")
	local Queues = {}
	local MAX_QUEUE = 10
	local function StopCrafting(id, ply)
		timer.Remove("Craft" .. id)
		local front = Queues[id] and Queues[id][1]
		if front and IsValid(ply) then RustNotifyRemove(ply, front.item.Name) end
		Queues[id] = nil
	end

	local function StartCraft(ply)
		local id = ply:SteamID64()
		local job = Queues[id] and Queues[id][1]
		if not job then return StopCrafting(id, ply) end
		job.finish = CurTime() + job.time
		timer.Create("Craft" .. id, 1, 0, function()
			if not IsValid(ply) or not ply:Alive() then return StopCrafting(id, ply) end
			local item = job.item
			local left = math.Round(job.finish - CurTime())
			RustNotify(ply, item.Name, item.Name, left, "effect", 8)
			if left > 0 then return end
			print((job.amount or 1) * (job.crateAmount or 1))
			AddItemsToGmodeS(ply, item["InfoTag"], math.random(50, 60), item.Weapon, (job.amount or 1) * (job.crateAmount or 1))
			RustNotifyRemove(ply, item.Name)
			table.remove(Queues[id], 1)
			StartCraft(ply) -- starts the next job, or cleans up if the queue is empty
		end)
	end

	hook.Add("PlayerDisconnected", "CraftQueueCleanup", function(ply) StopCrafting(ply:SteamID64(), nil) end)
	util.AddNetworkString("CraftingAbility")
	net.Receive("CraftingAbility", function(len, ply)
		local tbl = net.ReadTable()
		local craftAmount = net.ReadUInt(16)
		local category = net.ReadString()
		if category == "ADMIN" and not ply:IsAdmin() then return end
		if craftAmount < 1 then craftAmount = 1 end
		local item = ITEMS:GetItem(tbl[1].Info)
		if not item or not item.Craft then return end
		local craftData = item:Craft()
		local materials = {}
		local toTime = 30
		local crateAmount = 1
		for k, v in pairs(craftData) do
			toTime = v.Time or toTime
			if v.CrateAmount then crateAmount = v.CrateAmount end
			for items, itemData in pairs(v) do
				if isnumber(items) and itemData.ITEM and itemData.AMOUNT then
					table.insert(materials, {
						ITEM = itemData.ITEM,
						AMOUNT = itemData.AMOUNT * craftAmount,
					})
				end
			end
		end


		if category == "ADMIN" and ply:IsAdmin() then
			AddItemsToGmodCount(ply, item["InfoTag"], math.random(50, 60), tbl[2].Weapon, item["StackSize"])
			for _, m in ipairs(materials) do
				GInv_RemoveItem(ply, m.ITEM, m.AMOUNT)
			end
			return
		end

		-- Verify the player has enough of every material for the requested amount
		for _, m in ipairs(materials) do
			local bool, amount = CalcItem(ply, m.ITEM)
			if amount < m.AMOUNT then return end
		end

		local id = ply:SteamID64()
		Queues[id] = Queues[id] or {}
		if #Queues[id] >= MAX_QUEUE then return end
		-- Remove the materials multiplied by the craft amount
		for _, m in ipairs(materials) do
			GInv_RemoveItem(ply, m.ITEM, m.AMOUNT)
		end

		table.insert(Queues[id], {
			item = item,
			time = toTime,
			amount = craftAmount,
			crateAmount = crateAmount,
		})

		if #Queues[id] == 1 then StartCraft(ply) end
	end)
end

ITEMS.Catergories = {
	[1] = {"FAVORITE", Material("icons/favorite_inactive.png", "noclamp nobips")},
	[2] = {"COMMON", Material("icons/servers.png", "noclamp nobips")},
	[3] = {"CONSTRUCTION", Material("icons/construction.png", "noclamp nobips")},
	[4] = {"ITEMS", Material("icons/extinguish.png", "noclamp nobips")},
	[5] = {"RESOURCES", Material("icons/servers.png", "noclamp nobips")},
	[6] = {"CLOTHING", Material("icons/servers.png", "noclamp nobips")},
	[7] = {"TOOLS", Material("icons/tools.png", "noclamp nobips")},
	[8] = {"MEDICAL", Material("icons/medical.png", "noclamp nobips")},
	[9] = {"WEAPONS", Material("icons/weapon.png", "noclamp nobips")},
	[10] = {"AMMO", Material("icons/ammo.png", "noclamp nobips")},
	[11] = {"ELECTRICAL", Material("icons/electric.png", "noclamp nobips")},
	[12] = {"FUN", Material("icons/dots.png", "noclamp nobips")},
	[13] = {"OTHER", Material("icons/dots.png", "noclamp nobips")},
	[14] = {"ADMIN", Material("icons/servers.png", "noclamp nobips")}
}

function ITEMS:RegisterItem(itemName, items, category)
	if items.InfoTag == nil then return end
	self[itemName] = items
	local countz = 0
	for k, v in pairs(ITEMS) do
		if type(v) == "table" and v.Category == category then countz = countz + 1 end
	end

	COUNT[string.lower(category)] = countz
end

function ITEMS:GetItem(itemName)
	return self[itemName]
end