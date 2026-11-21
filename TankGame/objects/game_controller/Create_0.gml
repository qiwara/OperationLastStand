/// Audio Limiter
audio_falloff_set_model(audio_falloff_linear_distance)
audio_channel_num(8)

// A new room run always begins in combat. The GameState enum is declared in
// scr_game_state and is shared by the controller and gameplay objects.
global.game_state = GameState.COMBAT

// AI Navigation
global.nav_cell = 152
global.nav_grid = mp_grid_create(0, 0, room_width div global.nav_cell, room_height div global.nav_cell, global.nav_cell, global.nav_cell)
mp_grid_add_instances(global.nav_grid, obj_trap, true)

// Start the first wave after navigation data is ready.
scr_wave_start(1)

global.workshop_options = []
global.workshop_needs_slot = false
// Prepare the workshop state before the first wave can be cleared.
scr_workshop_roll_options()
