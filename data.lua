local physical_beacon = {
	type = "beacon",
	name = "mysterious-beacon-entity",
	energy_usage = "1W",
	energy_source = { type = "void", render_no_power_icon = false, render_no_network_icon = false },
	supply_area_distance = 0,
	distribution_effectivity = 0,
	module_slots = 0,
	loot = { { type = "item", name = "mysterious-beacon-item", amount = 1 } },
	icon = "__mysterious-beacon__/graphics/icons/beacon-icon.png",
	icon_size = 256,
	minable = { mining_time = 0.1, result = "mysterious-beacon-item" },
	collision_box = { { -0.9, -0.9 }, { 0.9, 0.9 } },
	selection_box = { { -1, -1 }, { 1, 1 } },
	remove_decoratives = "true",
	subgroup = "production-machine",
	hidden = true,
	hidden_in_factoriopedia = true,
	build_grid_size = 2,
	flags = { "placeable-neutral", "hide-alt-info", "not-flammable", "no-logistic-connection" },
	mined_sound = { filename = "__mysterious-beacon__/sounds/touched.ogg", volume = 4 },
	open_sound = { filename = "__mysterious-beacon__/sounds/choir.ogg", volume = 0.75 },
	base_picture = {
		filename = "__mysterious-beacon__/graphics/entity/beacon.png",
		width = 256,
		height = 256,
		frame_count = 16,
		line_length = 4,
		scale = 0.25,
		animation_speed = 0.25,
	},
}

local inventory_beacon = {
	type = "item",
	name = "mysterious-beacon-item",
	stack_size = 1,
	icon = "__mysterious-beacon__/graphics/icons/beacon-icon.png",
	icon_size = 256,
}

data.extend({ physical_beacon, inventory_beacon })
