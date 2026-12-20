RECIPE {
    type = "recipe",
    name = "oil-boiler-mk04",
    energy_required = 2,
    enabled = false,
    ingredients = {
        {type = "item", name = "oil-boiler-mk03",                  amount = 1},
        {type = "item", name = "small-parts-03",                   amount = 30},
        {type = "item", name = "super-alloy",                      amount = 30},
        {type = "item", name = "science-coating",                  amount = 5},
        {type = "item", name = "wall-shield",                      amount = 10},
        {type = "item", name = "nbfe-alloy",                       amount = 20},
        {type = "item", name = "low-density-structure",            amount = 35},
        {type = "item", name = "boron-carbide",                    amount = 30},
    },
    results = {
        {type = "item", name = "oil-boiler-mk04", amount = 1}
    }
}:add_unlock("oil-machines-mk04")

ITEM {
    type = "item",
    name = "oil-boiler-mk04",
    icon = "__pypetroleumhandlinggraphics__/graphics/icons/oil-burner-mk04.png",
    icon_size = 32,
    flags = {},
    subgroup = "py-petroleum-handling-buildings-extras",
    order = "b",
    place_result = "oil-boiler-mk04",
    stack_size = 10
}

ENTITY {
    type = "boiler",
    name = "oil-boiler-mk04",
    icon = "__pypetroleumhandlinggraphics__/graphics/icons/oil-burner-mk04.png",
    icon_size = 32,
    flags = {"placeable-neutral", "player-creation"},
    minable = {mining_time = 0.2, result = "oil-boiler-mk04"},
    max_health = 800,
    corpse = "boiler-remnants",
    impact_category = "metal-large",
    mode = "output-to-separate-pipe",
    fast_replaceable_group = "oil-boiler",
    resistances = {
        {
            type = "fire",
            percent = 90
        },
        {
            type = "explosion",
            percent = 30
        },
        {
            type = "impact",
            percent = 30
        }
    },
    collision_box = {{-2.29, -2.29}, {2.29, 2.29}},
    selection_box = {{-2.5, -2.5}, {2.5, 2.5}},
    target_temperature = 250,
    fluid_box = {
        volume = 200,
        pipe_covers = py.pipe_covers(false, true, true, true),
        pipe_connections = {
            {flow_direction = "input-output", position = {-2.0, 0.0}, direction = defines.direction.west},
            {flow_direction = "input-output", position = {2.0, 0.0},  direction = defines.direction.east}
        },
        production_type = "input-output",
        filter = "water"
    },
    output_fluid_box = {
        volume = 200,
        pipe_covers = py.pipe_covers(false, true, true, true),
        pipe_connections = {
            {flow_direction = "output", position = {0, -2.0}, direction = defines.direction.north}
        },
        production_type = "output",
        filter = "steam"
    },
    energy_consumption = "473.76MW",
    energy_source = {
        type = "fluid",
        emissions_per_minute = {
            pollution = 480
        },
        destroy_non_fuel_fluid = false,
        fluid_box = {
            volume = 100,
            pipe_connections = {
                {flow_direction = "input", position = {0, 2.0}, direction = defines.direction.south}
            },
            pipe_covers = py.pipe_covers(false, true, true, true),
            pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {0.0, -0.75}, nil, nil),
            production_type = "input",
        },
        effectivity = 2,
        burns_fluid = true,
        scale_fluid_usage = true,
        light_flicker = {
            minimum_intensity = 0,
            maximum_intensity = 0,
            light_intensity_to_size_coefficient = 0,
            color = {0, 0, 0},
        },
        --fluid_usage_per_tick = 2,
        smoke = {{
            name = "turbine-smoke",
            north_position = util.by_pixel(0, -160),
            south_position = util.by_pixel(0, -160),
            east_position = util.by_pixel(0, -160),
            west_position = util.by_pixel(0, -160),
            frequency = 10,
            starting_vertical_speed = 0.04,
            starting_frame_deviation = 50
        }}
    },
    working_sound = {
        sound = {
            filename = "__base__/sound/boiler.ogg",
            volume = 0.8
        },
        max_sounds_per_prototype = 3
    },
    tall = true,
    pictures = {
        north = {
            structure = {
                layers = {{
                    filename = "__pypetroleumhandlinggraphics__/graphics/entity/oil-burner-mk04/off.png",
                    priority = "extra-high",
                    width = 196,
                    height = 320,
                    shift = util.by_pixel(18, -80),
                }},
            },
            fire = {
                filename = "__pypetroleumhandlinggraphics__/graphics/entity/oil-burner-mk04/anim.png",
                priority = "extra-high",
                draw_as_glow = true,
                frame_count = 80,
                line_length = 10,
                width = 96,
                height = 128,
                animation_speed = 0.4,
                shift = util.by_pixel(-1, -176),
            },
            fire_glow = {
                filename = "__pypetroleumhandlinggraphics__/graphics/entity/py-converter-valve.png",
                priority = "extra-high",
                frame_count = 1,
                width = 64,
                height = 64,
                shift = util.by_pixel(-1, -6.5),
                --blend_mode = "additive",
            },
        },
        east = {
            structure = {
                layers = {{
                    filename = "__pypetroleumhandlinggraphics__/graphics/entity/oil-burner-mk04/off.png",
                    priority = "extra-high",
                    width = 196,
                    height = 320,
                    shift = util.by_pixel(18, -80),
                }},
            },
            fire = {
                filename = "__pypetroleumhandlinggraphics__/graphics/entity/oil-burner-mk04/anim.png",
                priority = "extra-high",
                draw_as_glow = true,
                frame_count = 80,
                line_length = 10,
                width = 96,
                height = 128,
                animation_speed = 0.4,
                shift = util.by_pixel(-1, -176),
            },
            fire_glow = {
                filename = "__pypetroleumhandlinggraphics__/graphics/entity/py-converter-valve.png",
                priority = "extra-high",
                frame_count = 1,
                width = 64,
                height = 64,
                shift = util.by_pixel(-1, -6.5),
                --blend_mode = "additive",
            },
        },
        south = {
            structure = {
                layers = {{
                    filename = "__pypetroleumhandlinggraphics__/graphics/entity/oil-burner-mk04/off.png",
                    priority = "extra-high",
                    width = 196,
                    height = 320,
                    shift = util.by_pixel(18, -80),
                }},
            },
            fire = {
                filename = "__pypetroleumhandlinggraphics__/graphics/entity/oil-burner-mk04/anim.png",
                priority = "extra-high",
                draw_as_glow = true,
                frame_count = 80,
                line_length = 10,
                width = 96,
                height = 128,
                animation_speed = 0.4,
                shift = util.by_pixel(-1, -176),
            },
            fire_glow = {
                filename = "__pypetroleumhandlinggraphics__/graphics/entity/py-converter-valve.png",
                priority = "extra-high",
                frame_count = 1,
                width = 64,
                height = 64,
                shift = util.by_pixel(-1, -6.5),
                --blend_mode = "additive",
            },
        },
        west = {
            structure = {
                layers = {{
                    filename = "__pypetroleumhandlinggraphics__/graphics/entity/oil-burner-mk04/off.png",
                    priority = "extra-high",
                    width = 196,
                    height = 320,
                    shift = util.by_pixel(18, -80),
                }},
            },
            fire = {
                filename = "__pypetroleumhandlinggraphics__/graphics/entity/oil-burner-mk04/anim.png",
                priority = "extra-high",
                draw_as_glow = true,
                frame_count = 80,
                line_length = 10,
                width = 96,
                height = 128,
                animation_speed = 0.4,
                shift = util.by_pixel(-1, -176),
            },
            fire_glow = {
                filename = "__pypetroleumhandlinggraphics__/graphics/entity/py-converter-valve.png",
                priority = "extra-high",
                frame_count = 1,
                width = 64,
                height = 64,
                shift = util.by_pixel(-1, -6.5),
                --blend_mode = "additive",
            },
        },
    },

    fire_flicker_enabled = false,
    fire_glow_flicker_enabled = false,
    burning_cooldown = 20
}
