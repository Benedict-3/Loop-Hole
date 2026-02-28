/// @description Bobbing

y = start_y + sin(current_time / 150 + bob_offset) * 3;
image_angle += 1;