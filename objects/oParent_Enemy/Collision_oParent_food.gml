/// @description Enemy eats food

// Get the food
var food = other;

// Increase size
enemy_radius += food.food_value;
enemy_speed += 0.1;

// Scale the sprite
image_xscale = (enemy_radius * 2) / sprite_w;
image_yscale = (enemy_radius * 2) / sprite_h;

// Destroy food
instance_destroy(food);