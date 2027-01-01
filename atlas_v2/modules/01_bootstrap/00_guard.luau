-- [AtlasV2 Module] 01_bootstrap/00_guard.luau
-- Domain: bootstrap | Orig Lines: 1-2 | Duplicate-launch 15s guard
if type(_G.loading) == "number" and (os.clock() - _G.loading) < 15 then return end
_G.loading = os.clock()
