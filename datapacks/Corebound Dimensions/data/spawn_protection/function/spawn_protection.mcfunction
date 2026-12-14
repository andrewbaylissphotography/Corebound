# PLAYER SURVIVAL <-> ADVENTURE
# Tag Survival players inside spawn
execute in corebound_dimensions:corebound_spawn as @a[gamemode=survival] run tag @s add cb_spawn_survival
execute in corebound_dimensions:corebound_spawn as @a[gamemode=survival] run title @s actionbar "you are at spawn. you are in adventure mode"



# Switch tagged players to Adventure
execute in corebound_dimensions:corebound_spawn as @a[tag=cb_spawn_survival,gamemode=survival] run gamemode adventure

# Restore Survival when leaving spawn
execute as @a[tag=cb_spawn_survival,gamemode=adventure] at @s unless dimension corebound_dimensions:corebound_spawn run title @s actionbar "no longer at spawn, survival mode restored"
execute as @a[tag=cb_spawn_survival] at @s unless dimension corebound_dimensions:corebound_spawn run gamemode survival
execute as @a[tag=cb_spawn_survival] at @s unless dimension corebound_dimensions:corebound_spawn run tag @s remove cb_spawn_survival


# ENTITY PROTECTION
# Protect entities inside spawn
execute in corebound_dimensions:corebound_spawn as @e[nbt=!{Invulnerable:1b}] run tag @s add cb_spawn_invulnerable
execute in corebound_dimensions:corebound_spawn as @e[tag=cb_spawn_invulnerable] run data merge entity @s {Invulnerable:1b}

# Remove protection from tracked entities outside spawn
execute as @e[tag=cb_spawn_invulnerable] at @s unless dimension corebound_dimensions:corebound_spawn run data merge entity @s {Invulnerable:0b}
execute as @e[tag=cb_spawn_invulnerable] at @s unless dimension corebound_dimensions:corebound_spawn run tag @s remove cb_spawn_invulnerable
