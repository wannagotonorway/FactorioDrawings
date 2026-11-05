local function enable_water_pumpjack_recipe()
    for _, force in pairs(game.forces) do
        local technology = force.technologies["fluid-handling"]
        local recipe = force.recipes["water-pumpjack"]

        if technology and recipe and technology.researched then
            recipe.enabled = true
        end
    end
end

script.on_init(enable_water_pumpjack_recipe)
script.on_configuration_changed(enable_water_pumpjack_recipe)
