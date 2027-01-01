-- [AtlasV2 Module] 05_ui/11_tab_webhook.luau
-- Domain: ui | Orig Lines: 75001-75207 | Webhook & Dashboard tab
do
	local webhook = {}
	t8.webhook = webhook
	local Webhook, v4857 = v3815("Webhook", "rbxassetid://10723426722", true)
	local webhook2 = t12.webhook
	local Webhook2 = v3816("Webhook", Webhook)
	webhook.enabled = v3818("Enable Webhook", Webhook2, function(p770)
		if p770 and not t9:Get("webhook") then
			t9:Add("webhook", function()
				while wait(4) do
					u35:honey(true)
					wait(webhook2.interval * 60)
				end
			end)
		elseif not p770 then
			t9:Cancel("webhook")
		end
		if t8.sessionWebhook and t8.sessionWebhook.enabled and t5.ToggleSwitch then
			pcall(t5.ToggleSwitch, t8.sessionWebhook.enabled, p770, true)
		end
		if t8.sessionWebhook and t8.sessionWebhook.refresh then
			pcall(t8.sessionWebhook.refresh)
		end
	end, webhook2, "enabled")
	webhook.url = v3819("Webhook URL", Webhook2, function(p771)
		if p771 ~= "" and not (string.find(p771, "discord.com/api/webhooks/", 1, true) or string.find(p771, "discordapp.com/api/webhooks/", 1, true)) then
			webhook2.url = false
			if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
			webhook.url.Instance.Text = ""
			if t8.sessionWebhook and t8.sessionWebhook.url and t8.sessionWebhook.url.Instance then
				t8.sessionWebhook.url.Instance.Text = ""
			end
			u43("Webhook", "Invalid webhook URL")
		elseif t8.sessionWebhook and t8.sessionWebhook.url and t8.sessionWebhook.url.Instance then
			t8.sessionWebhook.url.Instance.Text = p771 or ""
		end
		if t8.sessionWebhook and t8.sessionWebhook.refresh then
			pcall(t8.sessionWebhook.refresh)
		end
	end, webhook2, "url")
	webhook.interval = v3821("Webhook Interval (minutes)", Webhook2, function(p772)
		t9:Cancel("webhook")
		if webhook2.enabled then
			t9:Add("webhook", function()
				while wait(p772 * 60) do
					u35:honey(true)
				end
			end)
		end
		if t8.sessionWebhook and t8.sessionWebhook.interval and t5.SetSlider then
			pcall(t5.SetSlider, t8.sessionWebhook.interval, p772, true)
		end
		if t8.sessionWebhook and t8.sessionWebhook.refresh then
			pcall(t8.sessionWebhook.refresh)
		end
	end, 1, 60, webhook2, "interval", {
		Left = true
	})
	v3817("Send Test", Webhook2, function()
		u35:honey()
	end)
	t5.ToggleFolder(Webhook2, true)
	local webhookSettings = v3816("Webhook Settings", Webhook, v4857)
	webhook.balloon = v3818("Send Balloon Pollen", webhookSettings, nil, webhook2, "balloon")
	webhook.nectars = v3818("Send Nectars", webhookSettings, nil, webhook2, "nectars")
	webhook.planters = v3818("Send Planters", webhookSettings, nil, webhook2, "planters")
	webhook.items = v3818("Send Items", webhookSettings, nil, webhook2, "items")
	webhook.console = v3818("Send Console", webhookSettings, nil, webhook2, "console")
	webhook.questdone = v3818("Send Quest Done", webhookSettings, nil, webhook2, "questdone")
	webhook.stickers = v3818("Send Stickers", webhookSettings, nil, webhook2, "stickers")
	local function v4861(p773)
		local t308 = {}
		for _, v in ipairs({
				"Case",
				"Storage",
				"Inbox"
			}) do
			for _, v2 in ipairs(p773.Beequips[v]) do
				if v2.IDs and v2.Q then
					table.insert(t308, {
						v2,
						v
					})
				end
			end
		end
		return t308
	end
	webhook.beequips = v3818("Send Beequips", webhookSettings, function(p774)
		if p774 and not t9:Get("beequips") then
			t9:Add("beequips", function()
				local v4867 = u60(ClientStatCache.Get)
				local v4868 = v4861(v4867)
				while wait(30) do
					if not t2.disconnect and webhook2.enabled and webhook2.url ~= "" then
						local v4869 = u60(ClientStatCache.UpdateIfOlderThan, nil, 29)
						local v4870 = v4861(v4869)
						local t309 = {}
						for _, v in ipairs(v4870) do
							local v4874 = v[1]
							local v4875
							for _, v2 in ipairs(v4868) do
								local v4878 = v2[1]
								local v4879 = true
								for i_, v3 in ipairs(v4874.IDs) do
									if v3 ~= v4878.IDs[i_] then
										v4879 = false
										break
									end
								end
								if v4879 then
									v4875 = true
									break
								end
							end
							if not v4875 then
								table.insert(t309, t11.BeequipTypes[(v[2] == "Case" and u60(v4874.FetchBeequip, v4874, v) or v4874).T].DisplayName .. " - " .. math.round(v4874.Q * 5 * 10) / 10 .. " potential")
							end
						end
						v4868 = v4870
						if#t309 > 0 then
							u35.Send("Collected Beequip(s)", table.concat(t309, "\n") .. "\nTimestamp: <t:" .. os.time() .. ":R>")
						end
					end
				end
			end)
		elseif not p774 then
			t9:Cancel("beequips")
		end
	end, webhook2, "beequips")
	webhook.drives = v3818("Send Digital Bee Drives", webhookSettings, nil, webhook2, "drives")
	webhook.dappershop = v3818("Send Dapper Bear Shop", webhookSettings, nil, webhook2, "dappershop")
	webhook.disconnect = v3818("Send Disconnect", webhookSettings, nil, webhook2, "disconnect")
	webhook.disconnectid = v3819("Disconnect Ping ID", webhookSettings, function(p775)
		if string.match(p775, "^%d+$") then
			webhook2.disconnectid = p775
			if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
		else
			webhook2.disconnectid = false
			if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
			if p775 ~= "" then
				webhook.disconnectid.Instance.Text = ""
				u43("Webhook", "Invalid ID")
			end
		end
	end, webhook2, "disconnectid")
	webhook.events = v3818("Send Events (Commando/SB/Snow/Party)", webhookSettings, nil, webhook2, "events")
	webhook.blenderdone = v3818("Send Blender Queue Done", webhookSettings, nil, webhook2, "blenderdone")
	webhook.watchdog = v3818("Send Watchdog Alerts", webhookSettings, nil, webhook2, "watchdog")
	if v98 then
		t5.ToggleFolder(webhookSettings, true)
	end
	local graphSettings = v3816("Graph Settings", Webhook)
	webhook.graphenabled = v3818("Enabled", graphSettings, function(p776)
		u35:graphtask(p776)
	end, webhook2, "graph")
	webhook.graphurl = v3819("Webhook URL", graphSettings, function(p777)
		if p777 ~= "" and not (string.find(p777, "discord.com/api/webhooks/", 1, true) or string.find(p777, "discordapp.com/api/webhooks/", 1, true)) then
			webhook2.graphurl = false
			if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
			webhook.graphurl.Instance.Text = ""
			u43("Graph", "Invalid webhook URL")
		end
	end, webhook2, "graphurl")
	v3817("Send Test", graphSettings, function()
		u35:sendgraph()
	end)
	if v98 then
		t5.ToggleFolder(graphSettings, true)
	end
	local Dashboard = v3816("Dashboard", Webhook)
	webhook.dashboard = v3818("Enable Dashboard", Dashboard, function(p778)
		u35:graphtask(p778)
		t3.dashboard(p778)
		u80(p778)
		if t8.sessionWebhook and t8.sessionWebhook.dashboard and t5.ToggleSwitch then
			pcall(t5.ToggleSwitch, t8.sessionWebhook.dashboard, p778, true)
		end
		if t8.sessionWebhook and t8.sessionWebhook.refresh then
			pcall(t8.sessionWebhook.refresh)
		end
	end, webhook2, "dashboard")
	webhook.key = v3819("API Key", Dashboard, function(p779)
		local key = webhook2.key
		webhook2.key = p779
		if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
		if t8.sessionWebhook and t8.sessionWebhook.key and t8.sessionWebhook.key.Instance then
			t8.sessionWebhook.key.Instance.Text = p779 or ""
		end
		if webhook2.dashboard and p779 ~= "" and key ~= p779 then
			t3.dashboard(false)
			t3.dashboard(true)
		end
		u80(p779)
		if t8.sessionWebhook and t8.sessionWebhook.refresh then
			pcall(t8.sessionWebhook.refresh)
		end
	end)
	v3817("Copy Link", Dashboard, function()
		setclipboard("https://gumtune.net")
		u43("Dashboard", "Copied https://gumtune.net")
	end)
	if v98 then
		t5.ToggleFolder(Dashboard, true)
	end
end
local Config, v4886
