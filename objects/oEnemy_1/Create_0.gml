event_inherited();
enemy_radius = irandom_range(8, 14);
enemy_speed = irandom_range(2, 3);
flee_from_player = true;
chase_when_bigger = false;

// Update sprite scale for this specific enemy
sprite_w = sprite_get_width(sEnemy_1);
image_xscale = (enemy_radius * 2) / sprite_w;
image_yscale = image_xscale;