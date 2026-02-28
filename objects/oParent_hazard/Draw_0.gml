/// @description Draw hazard

draw_self();
var alpha = 0.3 + 0.2 * sin(pulse);
draw_set_color(hazard_color);
draw_set_alpha(alpha);
draw_circle(x, y, 16, true);
draw_set_alpha(1);