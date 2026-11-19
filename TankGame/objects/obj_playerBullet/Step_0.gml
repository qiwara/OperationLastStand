// Bullets are frozen between phases so they cannot hit anything under an
// intermission or game-over overlay.
if (global.game_state != GameState.COMBAT) {
    speed = 0
    exit
}

speed = bulletSpeed;
