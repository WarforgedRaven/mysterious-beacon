function destroy_existing_beacons(surface)
	local existing_beacons = surface.find_entities_filtered({ name = "mysterious-beacon-entity" })
	for _, beacon in pairs(existing_beacons) do
		beacon.destroy()
	end
end

function spawn_beacon_entity(player, surface)
	local not_so_far_position = {
		x = player.position.x + math.random(-50, 50),
		y = player.position.y + math.random(-50, 50),
	}

	local spawn_position = surface.find_non_colliding_position("mysterious-beacon-entity", not_so_far_position, 50, 1)

	surface.create_entity({
		name = "mysterious-beacon-entity",
		position = spawn_position,
		force = "neutral",
	})
end

script.on_nth_tick(3600, function()
	local players = game.connected_players
	if #players > 0 then
		local random_player = players[math.random(#players)]
		local surface = random_player.surface
		destroy_existing_beacons(surface)
		spawn_beacon_entity(random_player, surface)
	end
end)

script.on_event(defines.events.on_gui_opened, function(event)
	if event.gui_type == 1 then
		local inventory = event.entity.get_output_inventory()
		local chance = math.random(1, 100)
		if
			chance > 95
			and inventory
			and inventory.get_item_count({ name = "mysterious-beacon-item" }) < 1
			and inventory.can_insert({ name = "mysterious-beacon-item" })
		then
			inventory.insert({ name = "mysterious-beacon-item" })
		end
	end
end)
