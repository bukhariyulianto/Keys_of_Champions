--!strict
-- Kunci hanya bertambah, jadi digabung lewat UpdateAsync tanpa menimpa data lama.
-- Untuk koin/inventory nanti, ganti dengan ProfileStore (session lock).
local DataStoreService = game:GetService("DataStoreService")

local ok, store = pcall(function()
	return DataStoreService:GetDataStore("Keys_v1")
end)

local Data = {}

function Data.load(userId: number): { [string]: boolean }
	if not ok then return {} end
	for attempt = 1, 3 do
		local success, value = pcall(function()
			return store:GetAsync(tostring(userId))
		end)
		if success then return (value :: any) or {} end
		task.wait(attempt * 2)
	end
	warn("Gagal memuat kunci", userId)
	return {}
end

function Data.save(userId: number, keys: { [string]: boolean })
	if not ok or next(keys) == nil then return end
	for attempt = 1, 3 do
		local success = pcall(function()
			store:UpdateAsync(tostring(userId), function(old: any)
				local merged = old or {}
				for id in keys do merged[id] = true end
				return merged
			end)
		end)
		if success then return end
		task.wait(attempt * 2)
	end
	warn("Gagal menyimpan kunci", userId)
end

return Data
