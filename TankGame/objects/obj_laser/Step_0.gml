if (global.game_state != GameState.COMBAT) {
    instance_destroy()
    exit
}

life -= 1
if (life <= 0) {
    instance_destroy()
}
