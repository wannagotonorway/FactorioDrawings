local function setting_enabled(name)
    local setting = settings.startup[name]
    return setting and setting.value
end

local function allow_on_space(prototype)
    if prototype and prototype.surface_conditions then
        -- No minimum gravity, and no other surface limits such as pressure.
        prototype.surface_conditions = {
            {
                property = "gravity"
            }
        }
    end
end

local function type_matches(prototype_type, fragments)
    if type(prototype_type) ~= "string" then
        return false
    end
    for _, fragment in ipairs(fragments) do
        if string.find(prototype_type, fragment, 1, true) then
            return true
        end
    end
    return false
end

local space_chest = setting_enabled("space-industry-space-chest")
local space_robot = setting_enabled("space-industry-space-robot")
local space_boiler = setting_enabled("space-industry-space-boiler")
local space_rail = setting_enabled("space-industry-space-rail")

local rail_fragments = { "rail", "wagon", "locomotive" }

for _, prototypes in pairs(data.raw) do
    if type(prototypes) == "table" then
        for _, prototype in pairs(prototypes) do
            if type(prototype) == "table" then
                local prototype_type = prototype.type

                if space_chest and (prototype_type == "container" or prototype_type == "logistic-container") then
                    allow_on_space(prototype)
                end

                if space_robot and (prototype_type == "roboport" or prototype_type == "construction-robot" or prototype_type == "logistic-robot") then
                    allow_on_space(prototype)
                end

                if space_boiler and prototype_type == "boiler" then
                    allow_on_space(prototype)
                end

                if space_rail and (prototype_type == "train-stop" or type_matches(prototype_type, rail_fragments)) then
                    allow_on_space(prototype)
                end
            end
        end
    end
end

if setting_enabled("space-industry-cheap-platform") and data.raw.recipe["space-platform-foundation"] then
    data.raw.recipe["space-platform-foundation"].ingredients = {
        {type = "item", name = "steel-plate", amount = 4},
        {type = "item", name = "copper-cable", amount = 4}
    }
end

if setting_enabled("space-industry-platform-capacity") and data.raw.item["space-platform-foundation"] then
    -- Rocket capacity is weight-limited. 1000 g per tile is 1000 tiles per 1 t rocket.
    data.raw.item["space-platform-foundation"].weight = 1000
end
