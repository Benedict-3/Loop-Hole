event_inherited();
enemy_radius = irandom_range(20, 28);
enemy_speed = irandom_range(2, 3);
flee_from_player = true;
chase_when_bigger = true;

sprite_w = sprite_get_width(sEnemy_4);
image_xscale = (enemy_radius * 2) / sprite_w;
image_yscale = image_xscale;