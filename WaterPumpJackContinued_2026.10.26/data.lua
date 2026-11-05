local pumpjack = data.raw["mining-drill"]["pumpjack"]

local animation = {
    layers = {
        {
            filename = "__base__/graphics/entity/pumpjack/pumpjack-base.png",
            priority = "extra-high",
            width = 261,
            height = 273,
            shift = util.by_pixel(-2.25, -4.75),
            scale = 0.5,
            frame_count = 1,
            repeat_count = 40
        },
        {
            filename = "__base__/graphics/entity/pumpjack/pumpjack-base-shadow.png",
            width = 261,
            height = 273,
            scale = 0.5,
            draw_as_shadow = true,
            shift = util.by_pixel(-2, -5),
            frame_count = 1,
            repeat_count = 40
        },
        {
            priority = "high",
            filename = "__WaterPumpJackContinued__/graphics/water-pumpjack-horsehead.png",
            animation_speed = 0.5,
            scale = 0.5,
            line_length = 8,
            width = 206,
            height = 202,
            frame_count = 40,
            shift = util.by_pixel(-4, -24)
        },
        {
            priority = "high",
            filename = "__base__/graphics/entity/pumpjack/pumpjack-horsehead-shadow.png",
            animation_speed = 0.5,
            draw_as_shadow = true,
            line_length = 8,
            width = 292,
            height = 78,
            frame_count = 40,
            scale = 0.5,
            shift = util.by_pixel(17.75, 14.5)
        }
    }
}

local water_pumpjack = {
    type = "assembling-machine",
    name = "water-pumpjack",
    icon = "__WaterPumpJackContinued__/graphics/water-pumpjack-icon.png",
    icon_size = 32,
    flags = {"placeable-neutral", "player-creation"},
    minable = {mining_time = 1, result = "water-pumpjack"},
    max_health = 200,
    corpse = "water-pumpjack-remnants",
    dying_explosion = "pumpjack-explosion",
    fast_replaceable_group = "water-pumpjack",
    collision_box = {{-1.2, -1.2}, {1.2, 1.2}},
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    drawing_box_vertical_extension = 1,
    crafting_categories = {"water-pumpjack-pumping"},
    crafting_speed = 1,
    fixed_recipe = "water-pumpjack-pumping",
    disabled_when_recipe_not_researched = false,
    show_recipe_icon = false,
    match_animation_speed_to_activity = true,
    module_slots = (pumpjack and pumpjack.module_slots) or 2,
    allowed_effects = (pumpjack and pumpjack.allowed_effects) or {"consumption", "speed", "productivity", "pollution", "quality"},
    energy_source = {
        type = "electric",
        usage_priority = "secondary-input"
    },
    energy_usage = "300kW",
    fluid_boxes = {
        {
            production_type = "output",
            volume = 1000,
            filter = "water",
            pipe_covers = pipecoverspictures(),
            pipe_connections = table.deepcopy(pumpjack.output_fluid_box.pipe_connections)
        }
    },
    graphics_set = {
        animation = {
            north = animation,
            east = animation,
            south = animation,
            west = animation
        }
    },
    working_sound = {
        sound = {filename = "__base__/sound/pumpjack.ogg", volume = 0.7},
        max_sounds_per_type = 3,
        audible_distance_modifier = 0.6,
        fade_in_ticks = 4,
        fade_out_ticks = 10
    },
    circuit_connector = pumpjack and pumpjack.circuit_connector or nil,
    circuit_wire_max_distance = (pumpjack and pumpjack.circuit_wire_max_distance) or default_circuit_wire_max_distance
}

if mods["space-age"] then
    water_pumpjack.surface_conditions = {
        {
            property = "pressure",
            min = 1000,
            max = 2000
        }
    }
end

data:extend({
    {
        type = "recipe-category",
        name = "water-pumpjack-pumping"
    },
    {
        type = "recipe",
        name = "water-pumpjack-pumping",
        enabled = true,
        hidden = true,
        hide_from_player_crafting = true,
        categories = {"water-pumpjack-pumping"},
        energy_required = 1,
        ingredients = {},
        results = {{type = "fluid", name = "water", amount = 10000}},
        allow_productivity = true
    },
    water_pumpjack,
    {
        type = "recipe",
        name = "water-pumpjack",
        enabled = false,
        categories = {"crafting", "hand-crafting"},
        energy_required = 5,
        ingredients = {
            {type = "item", name = "steel-plate", amount = 5},
            {type = "item", name = "iron-gear-wheel", amount = 10},
            {type = "item", name = "electronic-circuit", amount = 5},
            {type = "item", name = "pipe", amount = 10}
        },
        results = {{type = "item", name = "water-pumpjack", amount = 1}}
    },
    {
        type = "item",
        name = "water-pumpjack",
        icon = "__WaterPumpJackContinued__/graphics/water-pumpjack-icon.png",
        icon_size = 32,
        subgroup = "extraction-machine",
        order = "b[fluids]-a[water-pumpjack]",
        place_result = "water-pumpjack",
        stack_size = 20,
        weight = 50 * kg
    },
    {
        type = "corpse",
        name = "water-pumpjack-remnants",
        icon = "__WaterPumpJackContinued__/graphics/water-pumpjack-icon.png",
        icon_size = 32,
        flags = {"placeable-neutral", "not-on-map"},
        subgroup = "remnants",
        order = "a-d-a",
        selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
        tile_width = 3,
        tile_height = 3,
        selectable_in_game = false,
        time_before_removed = 60 * 60 * 15,
        final_render_layer = "remnants",
        remove_on_tile_placement = false,
        animation = make_rotated_animation_variations_from_sheet(
            2,
            {
                filename = "__WaterPumpJackContinued__/graphics/remnants/water-pumpjack-remnants.png",
                line_length = 1,
                width = 274,
                height = 284,
                frame_count = 1,
                direction_count = 1,
                shift = util.by_pixel(0, 3.5),
                scale = 0.5
            }
        )
    }
})

local technology = data.raw["technology"] and data.raw["technology"]["fluid-handling"]
if technology then
    technology.effects = technology.effects or {}
    table.insert(technology.effects, 1, {type = "unlock-recipe", recipe = "water-pumpjack"})
end
