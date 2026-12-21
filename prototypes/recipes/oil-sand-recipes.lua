RECIPE{
    type = "recipe",
    name = "crush-oil-sand",
    categories = {"crusher"},
    enabled = false,
    energy_required = 1.5,
    ingredients = {
        {type = "item", name = "oil-sand", amount = 3},
    },
    results = {
        {type = "item", name = "crushed-oil-sand", amount = 1},
        {type = "item", name = "stone",            amount = 1, independent_probability = 0.5},
    },
    main_product = "crushed-oil-sand",
    icon = "__pypetroleumhandlinggraphics__/graphics/icons/crusher-oil-sand.png",
    icon_size = 32,
    subgroup = "py-petroleum-handling-oil-sand-recipes",
    order = "a",
}:add_unlock("oil-sands")

RECIPE{
    type = "recipe",
    name = "bitumen-to-sulfur",
    categories = {"upgrader"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "fluid", name = "bitumen", amount = 100},
        {type = "fluid", name = "water",   amount = 200},
    },
    results = {
        {type = "item", name = "sulfur", amount = 10},
    },
    main_product = "sulfur",
    icon = "__base__/graphics/icons/sulfur.png",
    icon_size = 64,
    subgroup = "py-petroleum-handling-oil-sand-recipes",
    order = "a",
}:add_unlock("oil-sands")

RECIPE{
    type = "recipe",
    name = "bitumen-to-heavy-oil",
    categories = {"upgrader"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "bitumen",  amount = 100},
        {type = "fluid", name = "water",    amount = 200},
        {type = "item",  name = "chromium", amount = 1},
    },
    results = {
        {type = "fluid", name = "heavy-oil", amount = 100},
    },
    main_product = "heavy-oil",
    icon = "__base__/graphics/icons/fluid/heavy-oil.png",
    icon_size = 64,
    subgroup = "py-petroleum-handling-recipes",
    order = "a",
}:add_unlock("oil-sands")

RECIPE{
    type = "recipe",
    name = "bitumen-gasification",
    categories = {"cracker"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "bitumen", amount = 100},
        {type = "fluid", name = "steam",   amount = 300},
    },
    results = {
        {type = "fluid", name = "dirty-syngas", amount = 100},
    },
    main_product = "dirty-syngas",
    icon = "__pypetroleumhandlinggraphics__/graphics/icons/dirty-syngas.png",
    icon_size = 32,
    subgroup = "py-petroleum-handling-oil-sand-recipes",
    order = "a",
}:add_unlock("coal-processing-3")

if mods["pyrawores"] then
    RECIPE{
        type = "recipe",
        name = "quenching-dirty-syngas",
        categories = {"quenching-tower"},
        enabled = false,
        energy_required = 24,
        ingredients = {
            {type = "fluid", name = "dirty-syngas",     amount = 400},
            {type = "item",  name = "filtration-media", amount = 1},
            {type = "fluid", name = "water",            amount = 1600},
        },
        results = {
            {type = "fluid", name = "purified-syngas", amount = 400},
            {type = "fluid", name = "flue-gas",        amount = 4000},
            {type = "item",  name = "soot",            amount = 8},
        },
        main_product = "purified-syngas",
        icon = "__pypetroleumhandlinggraphics__/graphics/icons/purified-syngas.png",
        icon_size = 32,
        subgroup = "py-petroleum-handling-oil-sand-recipes",
        order = "a",
    }:add_unlock("oil-sands")
else
    RECIPE{
        type = "recipe",
        name = "quenching-dirty-syngas",
        categories = {"quenching-tower"},
        enabled = false,
        energy_required = 24,
        ingredients = {
            {type = "fluid", name = "dirty-syngas",     amount = 400},
            {type = "item",  name = "filtration-media", amount = 1},
            {type = "fluid", name = "water",            amount = 1600},
        },
        results = {
            {type = "fluid", name = "hot-syngas", amount = 400},
            {type = "fluid", name = "flue-gas",   amount = 4000},
            {type = "item",  name = "ash",        amount = 8},
        },
        main_product = "hot-syngas",
        icon = "__pypetroleumhandlinggraphics__/graphics/icons/hot-syngas.png",
        icon_size = 32,
        subgroup = "py-petroleum-handling-oil-sand-recipes",
        order = "a",
    }:add_unlock("coal-processing-3")
end

RECIPE{
    type = "recipe",
    name = "hot-syngas-cooldown",
    categories = {"heat-exchanger"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "hot-syngas", amount = 100},
        {type = "fluid", name = "water",      amount = 300},
    },
    results = {
        {type = "fluid", name = "syngas", amount = 500},
        {type = "fluid", name = "steam",  amount = 300, temperature = 250, ignored_by_productivity = 300, ignored_by_stats = 300},
    },
    main_product = "syngas",
    subgroup = "py-petroleum-handling-oil-sand-recipes",
    order = "a",
}:add_unlock("coal-processing-3")
