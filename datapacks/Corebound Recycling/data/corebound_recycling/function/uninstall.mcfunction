# === Cleanup for CoreBound: AIOT ===

# Remove storage keys

# Remove scoreboards created by CoreBound: AIOT

# Cancel any scheduled CoreBound: Recipes functions

# Remove custom recipes
function corebound_recycling:recycling_take

tellraw @a [{"text":"[Corebound: Recyclcing] ", "color": "gold"}, {"text": "Uninstalled cleanly.","color":"yellow"}]
