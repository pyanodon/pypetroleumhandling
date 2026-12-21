RECIPE{
    type = "recipe",
    name = "oil-sand-extractor-mk01",
    energy_required = 15,
    enabled = false,
    ingredients = {
        {type = "item", name = "electric-mining-drill", amount = 4},
        {type = "item", name = "steel-plate",           amount = 30},
        {type = "item", name = "electronic-circuit",    amount = 10},
        {type = "item", name = "steam-engine",          amount = 10},
        {type = "item", name = "small-parts-01",        amount = 10},
    },
    results = {
        {type = "item", name = "oil-sand-extractor-mk01", amount = 1},
    },
}:add_unlock("oil-sands")

RECIPE{
    type = "recipe",
    name = "oil-sand-extractor-mk02",
    energy_required = 15,
    enabled = false,
    ingredients = {
        {type = "item", name = "oil-sand-extractor-mk01", amount = 1},
        {type = "item", name = "advanced-circuit",        amount = 25},
        {type = "item", name = "concrete",                amount = 20},
        {type = "item", name = "engine-unit",             amount = 3},
        {type = "item", name = "plastic-bar",             amount = 40},
        {type = "item", name = "niobium-plate",           amount = 30},
        {type = "item", name = "small-parts-02",          amount = 20},
    },
    results = {
        {type = "item", name = "oil-sand-extractor-mk02", amount = 1},
    },
}:add_unlock("oil-machines-mk02")

RECIPE{
    type = "recipe",
    name = "oil-sand-extractor-mk03",
    energy_required = 15,
    enabled = false,
    ingredients = {
        {type = "item", name = "oil-sand-extractor-mk02", amount = 1},
        {type = "item", name = "processing-unit",         amount = 25},
        {type = "item", name = "electric-engine-unit",    amount = 10},
        {type = "item", name = "small-parts-03",          amount = 30},
    },
    results = {
        {type = "item", name = "oil-sand-extractor-mk03", amount = 1},
    },
}:add_unlock("oil-machines-mk03")

RECIPE{
    type = "recipe",
    name = "oil-sand-extractor-mk04",
    energy_required = 15,
    enabled = false,
    ingredients = {
        {type = "item", name = "oil-sand-extractor-mk03", amount = 1},
        {type = "item", name = "low-density-structure",   amount = 20},
        {type = "item", name = "nbfe-alloy",              amount = 20},
    },
    results = {
        {type = "item", name = "oil-sand-extractor-mk04", amount = 1},
    },
}:add_unlock("oil-machines-mk04")

for i = 1, 4 do
    local name = "oil-sand-extractor-mk0" .. i
    local icon = "__pypetroleumhandlinggraphics__/graphics/icons/oil-sand-extractor-mk0" .. i .. ".png"
    local icon_size = 64

    ITEM{
        type = "item",
        name = name,
        icon = icon,
        icon_size = icon_size,
        flags = {},
        subgroup = "py-petroleum-handling-buildings-mk0" .. i,
        order = "a",
        place_result = name,
        stack_size = 10,
    }

    ENTITY{
        type = "mining-drill",
        name = name,
        icon = icon,
        icon_size = icon_size,
        flags = {"placeable-neutral", "player-creation"},
        minable = {mining_time = 0.5, result = name},
        fast_replaceable_group = "oil-sand-extractor",
        max_health = 700,
        resource_categories = {"oil-sand"},
        corpse = "big-remnants",
        dying_explosion = "big-explosion",
        collision_box = {{-5.1, -5.1}, {5.1, 5.1}},
        selection_box = {{-5.5, -5.5}, {5.5, 5.5}},
        module_slots = i,
        allowed_effects = {"consumption", "speed", "productivity"},
        mining_speed = i,
        energy_source = {
            type = "electric",
            usage_priority = "secondary-input",
            emissions_per_minute = {pollution = 50},
        },
        energy_usage = (300 + (200 * i)) .. "kW",
        resource_searching_radius = 6.49,
        vector_to_place_result = {0, -5.8},
        radius_visualisation_picture = {
            filename = "__base__/graphics/entity/electric-mining-drill/electric-mining-drill-radius-visualization.png",
            width = 12,
            height = 12,
        },
        circuit_connector = circuit_connector_definitions["oil-sand-extractor-mkxx"],
        circuit_wire_max_distance = _G.default_circuit_wire_max_distance,
        graphics_set = {
            animation = {
                layers = {
                    {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/oil-sand-extractor-mk01/oil-sand-extractor-mk01-a.png",
                        width = 128,
                        height = 371,
                        line_length = 16,
                        frame_count = 80,
                        animation_speed = 0.2,
                        shift = util.by_pixel(-112, -10),
                        allow_reducing_frames = true,
                    },
                    {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/oil-sand-extractor-mk01/oil-sand-extractor-mk01-a-mask.png",
                        width = 128,
                        height = 371,
                        line_length = 16,
                        frame_count = 80,
                        animation_speed = 0.2,
                        shift = util.by_pixel(-112, -10),
                        allow_reducing_frames = true,
                        tint = py.tints[i],
                    },
                    {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/oil-sand-extractor-mk01/oil-sand-extractor-mk01-b.png",
                        width = 128,
                        height = 371,
                        line_length = 16,
                        frame_count = 80,
                        animation_speed = 0.2,
                        shift = util.by_pixel(16, -10),
                        allow_reducing_frames = true,
                    },
                    {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/oil-sand-extractor-mk01/oil-sand-extractor-mk01-b-mask.png",
                        width = 128,
                        height = 371,
                        line_length = 16,
                        frame_count = 80,
                        animation_speed = 0.2,
                        shift = util.by_pixel(16, -10),
                        allow_reducing_frames = true,
                        tint = py.tints[i],
                    },
                    {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/oil-sand-extractor-mk01/oil-sand-extractor-mk01-c.png",
                        width = 96,
                        height = 371,
                        line_length = 16,
                        frame_count = 80,
                        animation_speed = 0.2,
                        shift = util.by_pixel(128, -10),
                        allow_reducing_frames = true,
                    },
                    {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/oil-sand-extractor-mk01/oil-sand-extractor-mk01-c-mask.png",
                        width = 96,
                        height = 371,
                        line_length = 16,
                        frame_count = 80,
                        animation_speed = 0.2,
                        shift = util.by_pixel(128, -10),
                        allow_reducing_frames = true,
                        tint = py.tints[i],
                    },
                    {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/oil-sand-extractor-mk01/sh-a.png",
                        width = 128,
                        height = 352,
                        line_length = 16,
                        frame_count = 80,
                        animation_speed = 0.2,
                        draw_as_shadow = true,
                        shift = util.by_pixel(-112, -10),
                        allow_reducing_frames = true,
                    },
                    {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/oil-sand-extractor-mk01/sh-b.png",
                        width = 128,
                        height = 352,
                        line_length = 16,
                        frame_count = 80,
                        animation_speed = 0.2,
                        draw_as_shadow = true,
                        shift = util.by_pixel(16, -10),
                        allow_reducing_frames = true,
                    },
                    {
                        filename = "__pypetroleumhandlinggraphics__/graphics/entity/oil-sand-extractor-mk01/sh-c.png",
                        width = 128,
                        height = 352,
                        line_length = 16,
                        frame_count = 80,
                        animation_speed = 0.2,
                        draw_as_shadow = true,
                        shift = util.by_pixel(144, -10),
                        allow_reducing_frames = true,
                    },
                },
            },
        },
        impact_category = "metal-large",
        working_sound = {
            sound = {filename = "__pypetroleumhandlinggraphics__/sounds/oil-sand-extractor.ogg", volume = 1.0},
            idle_sound = {filename = "__pypetroleumhandlinggraphics__/sounds/oil-sand-extractor.ogg", volume = 0.3},
        },
    }
end
