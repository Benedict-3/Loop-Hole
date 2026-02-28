event_inherited();
enemy_radius = irandom_range(28, 36);
enemy_speed = irandom_range(1, 2);
flee_from_player = false;
chase_when_bigger = true;
pulse_glow = true;

sprite_w = sprite_get_width(sEnemy_3);
image_xscale = (enemy_radius * 2) / sprite_w;
image_yscale = image_xscale;