/// @description Enemy base with facing direction

enemy_radius = 12;
enemy_speed = 2;
move_direction = random(360);
chase_distance = 300;
flee_from_player = false;
chase_when_bigger = true;
pulse_glow = false;
change_dir_timer = 60 + irandom(120);

// Store original sprite dimensions
sprite_w = sprite_get_width(sprite_index);
sprite_h = sprite_get_height(sprite_index);

// Scale sprite
image_xscale = (enemy_radius * 2) / sprite_w;
image_yscale = (enemy_radius * 2) / sprite_h;

// FACING DIRECTION VARIABLES
facing_angle = 0;  // Current facing angle
rotation_speed = 0.1;  // How fast they turn (lower = smoother)