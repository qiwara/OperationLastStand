/*	
	Ability Catalog
		Returns the data-driven definitions for abilities.
*/
function scr_ability_catalog() {
    // Keep ability values and presentation text together in each definition.
    // Add a matching effect handler below when introducing a new effect type.
    return [
        {
            id: "ram_dash",
            name: "Ram Dash",
            type: "active",
            cooldown: 8,
            description: "Damage enemies in your path.",
            effect: "dash",
            icon: spr_ram
        },
        {
            id: "emp",
            name: "EMP",
            type: "active",
            cooldown: 12,
            description: "Freeze enemies for 5 seconds.",
            effect: "emp",
            icon: spr_empty
        },
        {
            id: "heavy_bullets",
            name: "Heavy Bullets",
            type: "passive",
            cooldown: 0,
            description: "Double cannon damage.",
            effect: "damage_multiplier",
            value: 2,
            icon: spr_heavybullet
        },
        {
            id: "reinforced_tracks",
            name: "Reinforced Tracks",
            type: "passive",
            cooldown: 0,
            description: "Increase movement speed by 50%.",
            effect: "speed_multiplier",
            value: 1.5,
            icon: spr_reinforcedtracks
        },
		{
			id: "sturdy_plating",
			name: "Sturdy Plating",
			type: "passive",
			cooldown: 0,
			description: "Blocks one instance of damage each wave",
			effect: "plating_shield",
			icon: spr_sturdyplating
		},
		{
			id: "laser_cannon",
			name: "Laser Cannon",
			type: "active",
			cooldown: 6,
			description: "Shoots a 60-damage ray in a straight line, passing through all enemies and walls",
			effect: "laser",
			value: 60,
			icon: spr_laser
		},
		{
			id: "lifesteal",
			name: "Lifesteal",
			type: "passive",
			cooldown: 0,
			description: "Each 5 enemy kills heals the tank by 20 health points",
			effect: "lifesteal",
			value: 20,
			kills_needed: 5,
			icon: spr_lifesteal
		}
    ]
}

/* 
	Ability Catalog
		Retrieves an ability description by its ID
		
	Args:
		@_ability_id: The string id of the ability
*/
function scr_ability_definition(_ability_id) {
    // Resolve IDs through the catalog so callers do not duplicate definitions.
    var catalog = scr_ability_catalog()

    for (var i = 0; i < array_length(catalog); i++) {
        if (catalog[i].id == _ability_id) {
            return catalog[i]
        }
    }

    return undefined
}

/*
	Ability Stats Initializer
		Initializes the player's fixed ability slots and modifiers.
		
	Args:
		@_player: The target player instance
		
*/
function scr_ability_initialize(_player) {
    // Slots hold definition structs; cooldowns are stored in frames
    _player.ability_slots = array_create(3, undefined)
    _player.ability_cooldowns = array_create(3, 0)
    _player.ability_base_damage = _player.dmg
    _player.ability_base_min_speed = _player.minSpeed
    _player.ability_base_max_speed = _player.maxSpeed
	_player.plating_shield = false
	_player.kill_count = 0
	scr_ability_rebuild_passives(_player)
}

/* 
	Ability Equip
		Equips an ability in a slot, replacing its prior ability.
		
	Args:
		@_player: The target player instance
		@_slot: The target ability slot
		@_ability_id: The ability that will occupy that slot
*/
function scr_ability_equip(_player, _slot, _ability_id) {
    // Reject invalid instances and convert the public 1-based slot to an index.
    if (!instance_exists(_player) or _slot < 1 or _slot > 3) {
        return false
    }

    var definition = scr_ability_definition(_ability_id)

    if (is_undefined(definition)) {
        return false
    }

    _player.ability_slots[_slot - 1] = definition
    _player.ability_cooldowns[_slot - 1] = 0
	
    // Rebuild from base stats so replacing a passive removes its old modifier.
    scr_ability_rebuild_passives(_player)
    return true
}

/*
	Ability rebuild passive
		Recomputes passive stats from equipped abilities.
		
	Args:
		@_player: The target player instance
*/
function scr_ability_rebuild_passives(_player) {
    // Reset first, then apply currently equipped passives once each.
    _player.dmg = _player.ability_base_damage
    _player.minSpeed = _player.ability_base_min_speed
    _player.maxSpeed = _player.ability_base_max_speed
    _player.has_plating = false
    _player.has_lifesteal = false
    _player.lifesteal_heal = 0
    _player.lifesteal_kills_needed = 0

    for (var i = 0; i < array_length(_player.ability_slots); i++) {
        var ability = _player.ability_slots[i]

        // Empty slots and active abilities do not change persistent stats.
        if (is_undefined(ability) or ability.type != "passive") {
            continue
        }

        switch (ability.effect) {
            case "damage_multiplier":
                _player.dmg *= ability.value
                break
            case "speed_multiplier":
                _player.minSpeed *= ability.value
                _player.maxSpeed *= ability.value
                break
            case "plating_shield":
                _player.has_plating = true
                break
            case "lifesteal":
                _player.has_lifesteal = true
                _player.lifesteal_heal = ability.value
                _player.lifesteal_kills_needed = ability.kills_needed
                break
        }
    }

    if (!_player.has_plating) {
        _player.plating_shield = false
    }
}

/*
	Ability Activation 
		Activates an equipped active ability if its cooldown is ready.
		
	Args: 
		@_player: The target player instance
		@_slot: The slot to activate the ability from
*/
function scr_ability_activate_slot(_player, _slot) {
    // Validate the selected slot before reading it or starting its cooldown.
    if (!instance_exists(_player) or _slot < 1 or _slot > 3) {
        return false
    }

    var index = _slot - 1
    var ability = _player.ability_slots[index]

    // Passives cannot be activated, and abilities wait for their own timer.
    if (is_undefined(ability) or ability.type != "active") {
        return false
    }

    if (_player.ability_cooldowns[index] > 0) {
        return false
    }

    var succeeded = false

    // Each effect handler performs one action and reports whether it succeeded.
    switch (ability.effect) {
        case "dash":
            // Move in short increments so the tank stops before a solid obstacle.
            var dash_distance = 180
            var dash_direction = _player.direction
            var destination_x = _player.x
            var destination_y = _player.y
            var traveled = 0

            while (traveled < dash_distance) {
                var next_distance = min(traveled + 8, dash_distance)
                var next_x = clamp(
                    _player.x + lengthdir_x(next_distance, dash_direction),
                    24, room_width - 24
                )
                var next_y = clamp(
                    _player.y + lengthdir_y(next_distance, dash_direction),
                    24, room_height - 24
                )

                if (place_meeting(next_x, next_y, obj_trap)) {
                    break
                }

                destination_x = next_x
                destination_y = next_y
                traveled = next_distance
            }

            var dash_start_x = _player.x
            var dash_start_y = _player.y

            // Damage every enemy crossed by the dash, not just the first one.
            for (var enemy_index = 0;
                enemy_index < instance_number(obj_enemy_parent);
                enemy_index++) {
                var enemy = instance_find(obj_enemy_parent, enemy_index)

                if (collision_line(dash_start_x, dash_start_y,
                    destination_x, destination_y, enemy, true, true)) {
                    scr_take_damage(enemy, 40)
                }
            }

            _player.x = destination_x
            _player.y = destination_y
            succeeded = true
            break

        case "emp":
            // The shared enemy parent pauses each affected tank for five seconds.
            with (obj_enemy_parent) {
                emp_stun_timer = room_speed * 5
            }
            succeeded = true
            break

        case "laser":
            var laser_dir = point_direction(_player.x, _player.y, mouse_x, mouse_y)
            var laser_len = room_width + room_height
            var laser_end_x = _player.x + lengthdir_x(laser_len, laser_dir)
            var laser_end_y = _player.y + lengthdir_y(laser_len, laser_dir)
            var laser_hits = ds_list_create()
            var hit_count = collision_line_list(
                _player.x, _player.y, laser_end_x, laser_end_y,
                obj_enemy_parent, true, true, laser_hits, false
            )

            for (var h = 0; h < hit_count; h++) {
                scr_take_damage(laser_hits[| h], ability.value)
            }
            ds_list_destroy(laser_hits)

            var beam = instance_create_depth(_player.x, _player.y, -1000, obj_laser)
            beam.end_x = laser_end_x
            beam.end_y = laser_end_y

            audio_play_sound(snd_tankFiring, 1, false)
            succeeded = true
            break
    }

    if (succeeded) {
        // Convert the catalog cooldown from seconds into game frames.
        _player.ability_cooldowns[index] = round(ability.cooldown * room_speed)
    }

    return succeeded
}

/* 
	Ability Update
		Ticks cooldowns during combat and processes the three ability keybinds.
		
	Args:
		@_player: The target player instance
*/
function scr_ability_update(_player) {
    // Slot order maps directly to Q, E, and Space for active abilities.
    var keys = [ord("Q"), ord("E"), vk_space]

    for (var i = 0; i < array_length(_player.ability_cooldowns); i++) {
        _player.ability_cooldowns[i] = max(_player.ability_cooldowns[i] - 1, 0)

        if (keyboard_check_pressed(keys[i])) {
            scr_ability_activate_slot(_player, i + 1)
        }
    }
}

/* 
	Ability First Empty
		Returns the first open slot index, or -1 when full.
		
	Args: 
		@_player: The target player instance
		
	Notes:
		Returns a zero-based index for the first open slot. The workshop uses it
		to fill open slots automatically and asks for a replacement only when
		all three slots are occupied.
*/
function scr_ability_first_empty(_player) {
    // Return a zero-based index; -1 tells the workshop that all slots are full.
    for (var i = 0; i < array_length(_player.ability_slots); i++) {
        if (is_undefined(_player.ability_slots[i])) {
            return i
        }
    }

    return -1
}

/* 
	Workshop Roll Options
		Draws up to three distinct abilities from the catalog for the shop.

	Notes:
		The catalog is copied before items are removed, so rolling options does
		not change the definitions used by equipped abilities.
*/
function scr_workshop_roll_options() {
    // Copy definitions into a temporary pool so this roll cannot repeat an ID.
    var catalog = scr_ability_catalog()
    var pool = []
    var options = []

    for (var i = 0; i < array_length(catalog); i++) {
        var owned = false

        if (instance_exists(obj_player)) {
            for (var s = 0; s < array_length(obj_player.ability_slots); s++) {
                var equipped = obj_player.ability_slots[s]
                if (!is_undefined(equipped) and equipped.id == catalog[i].id) {
                    owned = true
                }
            }
        }

        if (!owned) {
            array_push(pool, catalog[i])
        }
    }

    repeat (min(3, array_length(pool))) {
        // Remove each selected item from the pool before drawing the next one.
        var selected = irandom(array_length(pool) - 1)
        array_push(options, pool[selected])
        array_delete(pool, selected, 1)
    }

    global.workshop_options = options
    global.workshop_needs_slot = false
}
