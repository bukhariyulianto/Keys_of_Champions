--!strict
local Net = { Folder = "MuseumRemotes", Show = "Show", Answer = "Answer", Shoot = "Shoot" }

-- Posisi sasaran dihitung dari waktu server, sama di klien dan server.
function Net.targetOffset(t: number): number
	return math.sin(t * 2) * 7
end

return Net
