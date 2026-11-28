/// Draw Begin Event de obj_game
// Conserva el cielo del prototipo y usa el color del tema en rooms con definición.
if (is_undefined(level_theme)) {
    draw_clear(make_colour_rgb(189, 201, 198));
} else {
    draw_clear(level_theme.sky_colour);
}
