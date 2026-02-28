/// @description Player eats food

// Get the food
var food = other;

// Increase size and score
current_radius += food.food_value;
player_score += food.points_value;

// DEBUG
show_debug_message("ATE FOOD - Score: " + string(player_score) + " (+" + string(food.points_value) + ")");

// Scale the sprite
image_xscale = (current_radius * 2) / sprite_width_original;
image_yscale = (current_radius * 2) / sprite_height_original;

// Visual feedback
flash = 5;

// Screen shake
if (instance_exists(oGameController)) {
    with (oGameController) screen_shake = 3;
}

// Destroy food
instance_destroy(food);