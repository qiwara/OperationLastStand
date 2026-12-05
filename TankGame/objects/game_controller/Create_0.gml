/// Audio Limiter
audio_falloff_set_model(audio_falloff_linear_distance)
audio_channel_num(8)

music_id = -1
music_track = -1

scr_workshop_ui_init()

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
global.workshop_pending_choice = -1
// Prepare the workshop state before the first wave can be cleared.
scr_workshop_roll_options()

// The player persists between rooms; create it once at the start of a run.
if (!instance_exists(obj_player)) {
    instance_create_layer(room_width / 2, room_height / 2, "Instances", obj_player)
}
