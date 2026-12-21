RECIPE{
    type = "recipe",
    name = "heavy-oil-refinery-mk01",
    energy_required = 2,
    enabled = false,
    ingredients = {
        {type = "item", name = "stone-furnace",      amount = 2},
        {type = "item", name = "steel-plate",        amount = 40},
        {type = "item", name = "small-parts-01",     amount = 10},
        {type = "item", name = "iron-plate",         amount = 100},
        {type = "item", name = "steam-engine",       amount = 10},
        {type = "item", name = "electronic-circuit", amount = 30},
    },
    results = {
        {type = "item", name = "heavy-oil-refinery-mk01", amount = 1},
    },
}:add_unlock("oil-machines-mk01")

RECIPE{
    type = "recipe",
    name = "heavy-oil-refinery-mk02",
    energy_required = 2,
    enabled = false,
    ingredients = {
        {type = "item", name = "heavy-oil-refinery-mk01", amount = 1},
        {type = "item", name = "advanced-circuit",        amount = 5},
        {type = "item", name = "small-parts-02",          amount = 20},
        {type = "item", name = "concrete",                amount = 40},
        {type = "item", name = "engine-unit",             amount = 12},
        {type = "item", name = "pipe",                    amount = 40},
        {type = "item", name = "niobium-plate",           amount = 10},
    },
    results = {
        {type = "item", name = "heavy-oil-refinery-mk02", amount = 1},
    },
}:add_unlock("oil-machines-mk02")

RECIPE{
    type = "recipe",
    name = "heavy-oil-refinery-mk03",
    energy_required = 2,
    enabled = false,
    ingredients = {
        {type = "item", name = "heavy-oil-refinery-mk02", amount = 1},
        {type = "item", name = "processing-unit",         amount = 15},
        {type = "item", name = "small-parts-03",          amount = 30},
        {type = "item", name = "concrete",                amount = 40},
        {type = "item", name = "electric-engine-unit",    amount = 20},
        {type = "item", name = "engine-unit",             amount = 10},
    },
    results = {
        {type = "item", name = "heavy-oil-refinery-mk03", amount = 1},
    },
}:add_unlock("oil-machines-mk03")

RECIPE{
    type = "recipe",
    name = "heavy-oil-refinery-mk04",
    energy_required = 2,
    enabled = false,
    ingredients = {
        {type = "item", name = "heavy-oil-refinery-mk03", amount = 1},
        {type = "item", name = "low-density-structure",   amount = 20},
        {type = "item", name = "nbfe-alloy",              amount = 20},
    },
    results = {
        {type = "item", name = "heavy-oil-refinery-mk04", amount = 1},
    },
}:add_unlock("oil-machines-mk04")

for i = 1, 4 do
    local name = "heavy-oil-refinery-mk0" .. i
    local icon = "__pypetroleumhandlinggraphics__/graphics/icons/hor-mk0" .. i .. ".png"
    local icon_size = 64

    ITEM{
        type = "item",
        name = name,
        icon = icon,
        icon_size = icon_size,
        flags = {},
        subgroup = "py-petroleum-handling-buildings-mk0" .. i,
        order = "b",
        place_result = name,
        stack_size = 10,
    }

    ENTITY{
        type = "assembling-machine",
        name = name,
        icon = icon,
        icon_size = icon_size,
        flags = {"placeable-neutral", "player-creation"},
        minable = {mining_time = 0.5, result = name},
        fast_replaceable_group = "heavy-oil-refinery",
        max_health = 100,
        corpse = "medium-remnants",
        dying_explosion = "big-explosion",
        collision_box = {{-6.4, -6.4}, {6.4, 6.4}},
        selection_box = {{-6.5, -6.5}, {6.5, 6.5}},
        use_mirroring = true,
        module_slots = i,
        allowed_effects = {"speed", "productivity", "consumption", "pollution", "quality"},
        crafting_categories = {"hor", "oil-processing"},
        crafting_speed = i,
        energy_source = {
            type = "electric",
            usage_priority = "secondary-input",
            emissions_per_minute = {pollution = 50},
        },
        energy_usage = (300 + (200 * i)) .. "kW",
        tall = true,
        graphics_set = {
            working_visualisations = {
                {
                    north_position = util.by_pixel(0, 62.5),
                    west_position = util.by_pixel(0, 62.5),
                    south_position = util.by_pixel(0, 62.5),
                    east_position = util.by_pixel(0, 62.5),
                    animation = {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/heavy-oil-refinery-mk01/bot.png",
                        -- priority = "low",
                        frame_count = 50,
                        line_length = 8,
                        width = 224,
                        height = 224,
                        animation_speed = 0.5,
                        allow_reducing_frames = true,
                    },
                },
                {
                    north_position = util.by_pixel(0, 62.5),
                    west_position = util.by_pixel(0, 62.5),
                    south_position = util.by_pixel(0, 62.5),
                    east_position = util.by_pixel(0, 62.5),
                    animation = {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/heavy-oil-refinery-mk01/bot-mask.png",
                        -- priority = "low",
                        frame_count = 50,
                        line_length = 8,
                        width = 224,
                        height = 224,
                        animation_speed = 0.5,
                        allow_reducing_frames = true,
                        tint = py.tints[i],
                    },
                },
                {
                    north_position = util.by_pixel(0, -177.5),
                    west_position = util.by_pixel(0, -177.5),
                    south_position = util.by_pixel(0, -177.5),
                    east_position = util.by_pixel(0, -177.5),
                    animation = {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/heavy-oil-refinery-mk01/top.png",
                        -- priority = "low",
                        frame_count = 50,
                        line_length = 8,
                        width = 224,
                        height = 256,
                        animation_speed = 0.5,
                        allow_reducing_frames = true,
                    },
                },
                {
                    north_position = util.by_pixel(0, -177.5),
                    west_position = util.by_pixel(0, -177.5),
                    south_position = util.by_pixel(0, -177.5),
                    east_position = util.by_pixel(0, -177.5),
                    animation = {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/heavy-oil-refinery-mk01/top-mask.png",
                        -- priority = "low",
                        frame_count = 50,
                        line_length = 8,
                        width = 224,
                        height = 256,
                        animation_speed = 0.5,
                        allow_reducing_frames = true,
                        tint = py.tints[i],
                    },
                },
            },
            animation = {
                layers = {
                    {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/heavy-oil-refinery-mk01/off-mk01.png",
                        width = 448,
                        height = 551,
                        frame_count = 1,
                        shift = util.by_pixel(16, -62),
                    },
                    {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/heavy-oil-refinery-mk01/off-mask.png",
                        width = 448,
                        height = 551,
                        frame_count = 1,
                        shift = util.by_pixel(16, -62),
                        tint = py.tints[i],
                    },
                },
            },
        },
        fluid_boxes_off_when_no_fluid_recipe = false,
        fluid_boxes = { -- 1
            {
                production_type = "input",
                pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {0.0, -0.75}, nil, nil),
                pipe_covers = py.pipe_covers(false, true, true, true),
                volume = 100,
                pipe_connections = {{flow_direction = "input", position = {0, -6.0}, direction = defines.direction.north}},
            },
            {
                production_type = "input",
                pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {0.0, -0.75}, nil, nil),
                pipe_covers = py.pipe_covers(false, true, true, true),
                volume = 100,
                pipe_connections = {{flow_direction = "input", position = {0, 6.0}, direction = defines.direction.south}},
            },
            {
                production_type = "output",
                pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {0.0, -0.75}, nil, nil),
                pipe_covers = py.pipe_covers(false, true, true, true),
                volume = 100,
                pipe_connections = {{flow_direction = "output", position = {-6.0, 0}, direction = defines.direction.west}},
            },
            {
                production_type = "output",
                pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {0.0, -0.75}, nil, nil),
                pipe_covers = py.pipe_covers(false, true, true, true),
                volume = 100,
                pipe_connections = {{flow_direction = "output", position = {6.0, 0}, direction = defines.direction.east}},
            },
        },
        impact_category = "metal-large",
        working_sound = {
            sound = {filename = "__pypetroleumhandlinggraphics__/sounds/hor.ogg", volume = 1.7},
            idle_sound = {filename = "__pypetroleumhandlinggraphics__/sounds/hor.ogg", volume = 0.3},
        },
    }
end
