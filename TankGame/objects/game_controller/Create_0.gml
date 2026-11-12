/// Audio Limiter
audio_falloff_set_model(audio_falloff_linear_distance)
audio_channel_num(8)


// AI Navigation
global.nav_cell = 152
global.nav_grid = mp_grid_create(0, 0, room_width div global.nav_cell, room_height div global.nav_cell, global.nav_cell, global.nav_cell)
mp_grid_add_instances(global.nav_grid, obj_block, true)
