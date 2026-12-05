/*
	Wave Start
		Initializes a wave and returns the game to combat if not in combat.
	
	Args:
		@_wave_number: The number of wave to begin.
	
*/
function scr_wave_start(_wave_number) {
    // Do not carry enemy shots into a new wave if this is called directly.
    with (obj_enemyBullet) {
        instance_destroy()
    }

    global.wave_number = _wave_number
    global.wave_config = scr_wave_get_config(_wave_number)
    global.wave_enemy_total = global.wave_config.enemy_total
    global.wave_spawned = 0
    global.wave_spawned_by_type = array_create(
        array_length(global.wave_config.enemy_counts), 0
    )
    global.wave_next_enemy_type = 0
    global.wave_spawn_timer = room_speed
    global.wave_spawn_interval = global.wave_config.spawn_interval
    global.wave_active_limit = global.wave_config.active_limit
    global.game_state = GameState.COMBAT

    if (instance_exists(obj_player)) {
        obj_player.plating_shield = obj_player.plating_charges
    }
}

/*
    Wave Configuration
        Returns the manual enemy counts and settings for one wave.

    Args:
        @_wave_number: The wave being configured
*/
function scr_wave_get_config(_wave_number) {
    // Waves 1-4 introduce enemies in small groups before the first boss.
    var enemy_counts = []

    switch (_wave_number) {
        case 1:
            enemy_counts = [
                {object: obj_patroller, count: 4}
            ]
            break

        case 2:
            enemy_counts = [{object: obj_patroller, count: 5}]
            break

        case 3:
            enemy_counts = [
                {object: obj_patroller, count: 4},
                {object: obj_cruiser, count: 2}
            ]
            break

        case 4:
            enemy_counts = [
                {object: obj_patroller, count: 4},
                {object: obj_cruiser, count: 2},
                {object: obj_minesweeper, count: 2}
            ]
            break

        default:
            if (_wave_number mod 5 == 0) {
                // Boss waves contain Dreadnoughts only.
                enemy_counts = [{object: obj_dreadnought, count: 1}]
            } else if (_wave_number mod 2 == 0) {
                // Even waves reuse the default composition.
                enemy_counts = [
                    {object: obj_patroller, count: 4},
                    {object: obj_cruiser, count: 4},
                    {object: obj_minesweeper, count: 3},
                ]
            } else {
                // Odd waves reuse a different composition.
                enemy_counts = [
                    {object: obj_patroller, count: 5},
                    {object: obj_cruiser, count: 2},
                    {object: obj_ironclad, count: 2}
                ]
            }
            break
    }

    // Keep configured wave totals within the existing 10-enemy queue limit.
    var enemy_total = 0

    for (var enemy_index = 0;
        enemy_index < array_length(enemy_counts); enemy_index++) {
        enemy_total += enemy_counts[enemy_index].count
    }

    // The active limit controls how many enemies can be on screen at once.
    return {
        enemy_total: min(enemy_total, 10),
        spawn_interval: room_speed * 2,
        active_limit: 5,
        enemy_counts: enemy_counts
    }
}

/*
	Wave Enemy Spawning
		Spawns one wave enemy at a clear point near the room edge.
*/
function scr_wave_spawn_enemy() {
    // Find the next enemy type that still has quota.
    var enemy_counts = global.wave_config.enemy_counts
    var enemy_type_count = array_length(enemy_counts)
    var selected_enemy_index = -1

    for (var search_offset = 0;
        search_offset < enemy_type_count; search_offset++) {
        var candidate_index = (global.wave_next_enemy_type + search_offset)
            mod enemy_type_count

        if (global.wave_spawned_by_type[candidate_index]
            < enemy_counts[candidate_index].count) {
            selected_enemy_index = candidate_index
            break
        }
    }

    if (selected_enemy_index < 0) {
        return false
    }

    // Sample areas near the edge until one avoids the rocks, tanks, and player.
    var spawn_x = 0
    var spawn_y = 0
    var spawn_found = false
    var spawn_margin = sprite_get_width(spr_patroller_hull) / 2 + 8

    for (var attempt = 0; attempt < 40; attempt++) {
        var spawn_side = irandom(3)

        if (spawn_side < 2) {
            spawn_x = choose(spawn_margin, room_width - spawn_margin)
            spawn_y = random_range(spawn_margin, room_height - spawn_margin)
        } else {
            spawn_x = random_range(spawn_margin, room_width - spawn_margin)
            spawn_y = choose(spawn_margin, room_height - spawn_margin)
        }

        var spawn_is_clear = collision_circle(
            spawn_x, spawn_y, 28, obj_trap, true, true
        ) == noone
        spawn_is_clear = spawn_is_clear and collision_circle(
            spawn_x, spawn_y, 64, obj_enemy_parent, true, true
        ) == noone

        if (spawn_is_clear and instance_exists(obj_player)) {
            spawn_is_clear = point_distance(
                spawn_x, spawn_y, obj_player.x, obj_player.y
            ) >= 300
        }

        if (spawn_is_clear) {
            spawn_found = true
            break
        }
    }

    if (!spawn_found) {
        return false
    }

    // Update quotas only after the selected enemy is created successfully.
    var enemy = instance_create_layer(
        spawn_x, spawn_y, "Instances", enemy_counts[selected_enemy_index].object
    )

    if (enemy == noone) {
        return false
    }

    global.wave_spawned_by_type[selected_enemy_index] += 1
    global.wave_spawned += 1
    global.wave_next_enemy_type = (selected_enemy_index + 1) mod enemy_type_count
    return true
}
