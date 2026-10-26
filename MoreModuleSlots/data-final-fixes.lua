local function starts_with(str, start)
  return str:sub(1, #start) == start
end

-- nil means the prototype does not restrict effects. A single effect is a string.
-- An empty array means the machine rejects modules and beacons.
local function has_allowed_effects(effects)
  if effects == nil then
    return true
  end
  if type(effects) == 'string' then
    return effects ~= ''
  end
  if type(effects) ~= 'table' then
    return false
  end
  if #effects > 0 then
    return true
  end
  return next(effects) ~= nil
end

-- ItemStackIndex is a 16-bit count. Startup factor is a double, so the result
-- has to be a whole number before it is written back to the prototype.
local function clamp_slots(value)
  local slots = math.floor(value)
  if slots < 0 then
    slots = 0
  elseif slots > 65535 then
    slots = 65535
  end
  return slots
end

local more_module_slots_defines = require('defines')

local can_have_modules = {
  ['assembling-machine'] = settings.startup[more_module_slots_defines.names.settings.assembling_machine].value,
  ['furnace'] = settings.startup[more_module_slots_defines.names.settings.furnace].value,
  ['mining-drill'] = settings.startup[more_module_slots_defines.names.settings.mining_drill].value,
  ['rocket-silo'] = settings.startup[more_module_slots_defines.names.settings.rocket_silo].value,
  ['beacon'] = settings.startup[more_module_slots_defines.names.settings.beacon].value,
  ['lab'] = settings.startup[more_module_slots_defines.names.settings.lab].value,
  ['agricultural-tower'] = settings.startup[more_module_slots_defines.names.settings.agricultural_tower].value
}

local base_effects = {
  'consumption',
  'speed',
  'productivity',
  'pollution'
}

for name, add_more_modules in pairs(can_have_modules) do
  if add_more_modules then
    for _, entity in pairs(data.raw[name] or {}) do
      if not starts_with(entity.name, 'creative') and has_allowed_effects(entity.allowed_effects) then
        log('[INFO] MMS: Processing ' .. entity.name)
        if entity.module_slots and entity.module_slots > 0 then
          local num_slots = entity.module_slots
          local factor = settings.startup[more_module_slots_defines.names.settings.factor].value
          if settings.startup[more_module_slots_defines.names.settings.multiplicative_module_slots].value then
            num_slots = num_slots * factor
          else
            num_slots = num_slots + factor
          end
          entity.module_slots = clamp_slots(num_slots)
        elseif settings.startup[more_module_slots_defines.names.settings.add_to_nonmoduled_entities].value then
          entity.module_slots = clamp_slots(settings.startup[more_module_slots_defines.names.settings.factor].value)
          entity.allowed_effects = {
            base_effects[1],
            base_effects[2],
            base_effects[3],
            base_effects[4]
          }

          if mods['quality'] and settings.startup[more_module_slots_defines.names.settings.allow_quality_in_nonmoduled_entities].value then
            table.insert(entity.allowed_effects, 'quality')
          end

          -- 2.1 machines can opt out of module effects. Slots only matter if effects apply.
          if entity.effect_receiver and entity.effect_receiver.uses_module_effects == false then
            entity.effect_receiver.uses_module_effects = true
          end
        end
      end
    end
  end
end
