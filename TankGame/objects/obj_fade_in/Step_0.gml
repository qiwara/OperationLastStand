var _dt = min(delta_time / 1000000, 0.05)

if (hold > 0) hold -= _dt
else alpha = max(alpha - _dt / fade_time, 0)

if (alpha <= 0) instance_destroy()