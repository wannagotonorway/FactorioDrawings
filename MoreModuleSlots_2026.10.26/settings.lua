local more_module_slots_defines = require('defines')
data:extend {
  {
    type = 'bool-setting',
    name = more_module_slots_defines.names.settings.multiplicative_module_slots,
    setting_type = 'startup',
    default_value = false,
    order = 'aaa'
  },
  {
    type = 'double-setting',
    name = more_module_slots_defines.names.settings.factor,
    setting_type = 'startup',
    default_value = 2,
    minimum_value = 0,
    order = 'aab'
  },
  {
    type = 'bool-setting',
    name = more_module_slots_defines.names.settings.add_to_nonmoduled_entities,
    setting_type = 'startup',
    default_value = false,
    order = 'aba'
  },
  {
    type = 'bool-setting',
    name = more_module_slots_defines.names.settings.assembling_machine,
    setting_type = 'startup',
    default_value = true,
    order = 'aca'
  },
  {
    type = 'bool-setting',
    name = more_module_slots_defines.names.settings.furnace,
    setting_type = 'startup',
    default_value = true,
    order = 'aca'
  },
  {
    type = 'bool-setting',
    name = more_module_slots_defines.names.settings.mining_drill,
    setting_type = 'startup',
    default_value = true,
    order = 'aca'
  },
  {
    type = 'bool-setting',
    name = more_module_slots_defines.names.settings.rocket_silo,
    setting_type = 'startup',
    default_value = true,
    order = 'aca'
  },
  {
    type = 'bool-setting',
    name = more_module_slots_defines.names.settings.beacon,
    setting_type = 'startup',
    default_value = true,
    order = 'aca'
  },
  {
    type = 'bool-setting',
    name = more_module_slots_defines.names.settings.lab,
    setting_type = 'startup',
    default_value = true,
    order = 'aca'
  },
  {
    type = 'bool-setting',
    name = more_module_slots_defines.names.settings.agricultural_tower,
    setting_type = 'startup',
    default_value = true,
    order = 'aca'
  }
}

-- if quality mod enabled, allow for additional setting
if mods["quality"] then
  data:extend { {
    type = 'bool-setting',
    name = more_module_slots_defines.names.settings.allow_quality_in_nonmoduled_entities,
    setting_type = 'startup',
    default_value = false,
    order = 'abb'
  } }
end
