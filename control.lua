function destroy_existing_beacons(surface)
	local existing_beacons = surface.find_entities_filtered({ name = "mysterious-beacon-entity" })
	for _, beacon in pairs(existing_beacons) do
		beacon.destroy()
	end
end

function spawn_beacon(player, surface)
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
		spawn_beacon(random_player, surface)
	end
end)
