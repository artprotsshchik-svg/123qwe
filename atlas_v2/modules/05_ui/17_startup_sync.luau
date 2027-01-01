-- [AtlasV2 Module] 05_ui/17_startup_sync.luau
-- Domain: ui | Initial preset sync & chunk return
	t18._suppressPresetSave = true
	local _okU33, _errU33 = pcall(u33, t8, true)
	t18._suppressPresetSave = false
	if not _okU33 then
		warn("Atlas startup UI sync warning: " .. tostring(_errU33))
	end
	return
end
