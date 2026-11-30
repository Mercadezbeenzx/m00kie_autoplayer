-- Made by m00kie
local Players = game:GetService("Players")
local lp = Players.LocalPlayer or Players.PlayerAdded:Wait()
local ps = lp:WaitForChild("PlayerScripts", 10)
local actor = ps and ps:FindFirstChild("ClientActor")

if not actor then
	warn("[m00kie] ClientActor not found in PlayerScripts!")
	return
end

local url = "https://raw.githubusercontent.com/Mercadezbeenzx/m00kie_autoplayer/refs/heads/main/payload.lua"
local ok, src = pcall(game.HttpGet, game, url)

if ok and type(src) == "string" and #src > 0 then
	run_on_actor(actor, src)
else
	warn("[m00kie] Failed to download payload: " .. tostring(src))
end
