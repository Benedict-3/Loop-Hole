/// @description Draw food

draw_self();
draw_set_color(c_yellow);
draw_set_alpha(0.3 + 0.2 * sin(current_time / 150));
draw_circle(x, y, 10, true);
draw_set_alpha(1);