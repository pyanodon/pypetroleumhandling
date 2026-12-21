RECIPE{
    type = "recipe",
    name = "upgrader-mk01",
    energy_required = 2,
    enabled = false,
    ingredients = {
        {type = "item", name = "reformer-mk01",      amount = 1},
        {type = "item", name = "steel-plate",        amount = 30},
        {type = "item", name = "pipe",               amount = 30},
        {type = "item", name = "electronic-circuit", amount = 30},
        {type = "item", name = "small-parts-01",     amount = 10},
    },
    results = {
        {type = "item", name = "upgrader-mk01", amount = 1},
    },
}:add_unlock("oil-machines-mk01")

RECIPE{
    type = "recipe",
    name = "upgrader-mk02",
    energy_required = 2,
    enabled = false,
    ingredients = {
        {type = "item", name = "upgrader-mk01",    amount = 1},
        {type = "item", name = "advanced-circuit", amount = 10},
        {type = "item", name = "plastic-bar",      amount = 40},
        {type = "item", name = "engine-unit",      amount = 10},
        {type = "item", name = "niobium-plate",    amount = 20},
        {type = "item", name = "small-parts-02",   amount = 20},
    },
    results = {
        {type = "item", name = "upgrader-mk02", amount = 1},
    },
}:add_unlock("oil-machines-mk02")

RECIPE{
    type = "recipe",
    name = "upgrader-mk03",
    energy_required = 2,
    enabled = false,
    ingredients = {
        {type = "item", name = "upgrader-mk02",        amount = 1},
        {type = "item", name = "processing-unit",      amount = 15},
        {type = "item", name = "concrete",             amount = 40},
        {type = "item", name = "electric-engine-unit", amount = 10},
        {type = "item", name = "small-parts-03",       amount = 30},
    },
    results = {
        {type = "item", name = "upgrader-mk03", amount = 1},
    },
}:add_unlock("oil-machines-mk03")

RECIPE{
    type = "recipe",
    name = "upgrader-mk04",
    energy_required = 2,
    enabled = false,
    ingredients = {
        {type = "item", name = "upgrader-mk03",         amount = 1},
        {type = "item", name = "low-density-structure", amount = 20},
        {type = "item", name = "nbfe-alloy",            amount = 20},
    },
    results = {
        {type = "item", name = "upgrader-mk04", amount = 1},
    },
}:add_unlock("oil-machines-mk04")

for i = 1, 4 do
    local name = "upgrader-mk0" .. i
    local icon = "__pypetroleumhandlinggraphics__/graphics/icons/upgrader-mk0" .. i .. ".png"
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
        fast_replaceable_group = "upgrader",
        max_health = 100,
        corpse = "medium-remnants",
        dying_explosion = "big-explosion",
        collision_box = {{-3.4, -3.4}, {3.4, 3.4}},
        selection_box = {{-3.5, -3.5}, {3.5, 3.5}},
        use_mirroring = true,
        module_slots = i,
        allowed_effects = {"speed", "productivity", "consumption", "pollution", "quality"},
        crafting_categories = {"upgrader"},
        crafting_speed = i,
        energy_source = {
            type = "electric",
            usage_priority = "secondary-input",
            emissions_per_minute = {pollution = 50},
        },
        energy_usage = (400 + (200 * i)) .. "kW",
        tall = true,
        graphics_set = {
            working_visualisations = {
                {
                    north_position = util.by_pixel(-48, -128),
                    west_position = util.by_pixel(-48, -128),
                    south_position = util.by_pixel(-48, -128),
                    east_position = util.by_pixel(-48, -128),
                    animation = {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/upgrader-mk01/left-light.png",
                        --priority = "low",
                        frame_count = 80,
                        line_length = 16,
                        width = 128,
                        height = 224,
                        animation_speed = 0.5,
                        allow_reducing_frames = true,
                    },
                },
                {
                    north_position = util.by_pixel(64, -128),
                    west_position = util.by_pixel(64, -128),
                    south_position = util.by_pixel(64, -128),
                    east_position = util.by_pixel(64, -128),
                    animation = {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/upgrader-mk01/right-light.png",
                        --priority = "low",
                        frame_count = 80,
                        line_length = 16,
                        width = 96,
                        height = 224,
                        animation_speed = 0.5,
                        allow_reducing_frames = true,
                    },
                },
            },
            animation = {
                layers = {
                    {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/upgrader-mk01/left-mk01.png",
                        width = 128,
                        height = 352,
                        line_length = 16,
                        frame_count = 80,
                        animation_speed = 0.6 - (i * 0.1),
                        shift = util.by_pixel(-48, -64),
                        allow_reducing_frames = true,
                    },
                    {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/upgrader-mk01/left-mk01-mask.png",
                        width = 128,
                        height = 352,
                        line_length = 16,
                        frame_count = 80,
                        animation_speed = 0.6 - (i * 0.1),
                        shift = util.by_pixel(-48, -64),
                        allow_reducing_frames = true,
                        tint = py.tints[i],
                    },
                    {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/upgrader-mk01/right-mk01.png",
                        width = 128,
                        height = 352,
                        line_length = 16,
                        frame_count = 80,
                        animation_speed = 0.6 - (i * 0.1),
                        shift = util.by_pixel(80, -64),
                        allow_reducing_frames = true,
                    },
                    {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/upgrader-mk01/right-mk01-mask.png",
                        width = 128,
                        height = 352,
                        line_length = 16,
                        frame_count = 80,
                        animation_speed = 0.6 - (i * 0.1),
                        shift = util.by_pixel(80, -64),
                        allow_reducing_frames = true,
                        tint = py.tints[i],
                    },
                },
            },
        },
        fluid_boxes_off_when_no_fluid_recipe = false,
        fluid_boxes = {
            --1
            {
                production_type = "input",
                pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {0.0, -0.75}, nil, nil),
                pipe_covers = py.pipe_covers(false, true, true, true),
                volume = 100,
                pipe_connections = {{flow_direction = "input", position = {0.0, -3.0}, direction = defines.direction.north}},
            },
            {
                production_type = "input",
                pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {0.0, -0.75}, nil, nil),
                pipe_covers = py.pipe_covers(false, true, true, true),
                volume = 100,
                pipe_connections = {{flow_direction = "input", position = {2.0, -3.0}, direction = defines.direction.north}},
            },
            {
                production_type = "input",
                pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {0.0, -0.75}, nil, nil),
                pipe_covers = py.pipe_covers(false, true, true, true),
                volume = 100,
                pipe_connections = {{flow_direction = "input", position = {-2.0, -3.0}, direction = defines.direction.north}},
            },
            {
                production_type = "output",
                pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {0.0, -0.75}, nil, nil),
                pipe_covers = py.pipe_covers(false, true, true, true),
                volume = 100,
                pipe_connections = {{flow_direction = "output", position = {0.0, 3.0}, direction = defines.direction.south}},
            },
            {
                production_type = "output",
                pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {0.0, -0.75}, nil, nil),
                pipe_covers = py.pipe_covers(false, true, true, true),
                volume = 100,
                pipe_connections = {{flow_direction = "output", position = {-2.0, 3.0}, direction = defines.direction.south}},
            },
            {
                production_type = "output",
                pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {0.0, -0.75}, nil, nil),
                pipe_covers = py.pipe_covers(false, true, true, true),
                volume = 100,
                pipe_connections = {{flow_direction = "output", position = {2.0, 3.0}, direction = defines.direction.south}},
            },
        },
        impact_category = "metal-large",
        working_sound = {
            sound = {filename = "__pypetroleumhandlinggraphics__/sounds/upgrader.ogg", volume = 1.1},
            idle_sound = {filename = "__pypetroleumhandlinggraphics__/sounds/upgrader.ogg", volume = 0.3},
        },
    }
end
