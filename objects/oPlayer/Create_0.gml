/// @description Initialize player

// Size and movement
current_radius = 16;              // Current size for collision (FIXED: was radius)
base_speed = 4;
max_speed = 10;
move_speed = base_speed;

// Sprite scaling
sprite_width_original = sprite_get_width(sPlayer);
sprite_height_original = sprite_get_height(sPlayer);

// Calculate initial scale
image_xscale = (current_radius * 2) / sprite_width_original;
image_yscale = (current_radius * 2) / sprite_height_original;

// Score
player_score = 0;

// Rewind system
for (var i = 0; i < 180; i++) {
    history_x[i] = x;
    history_y[i] = y;
}
history_index = 0;
rewind_cooldown = 0;
rewind_max = 1800; // 30 seconds

// Visual
image_angle = 0;
flash = 0;