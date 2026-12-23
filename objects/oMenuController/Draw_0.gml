// In oMenuController - Draw GUI Event

// --- Set all drawing settings for the menu ---
draw_set_font(-1); // Resets to the default font
draw_set_halign(fa_center);
draw_set_valign(fa_top);

// Draw the menu title
draw_set_color(c_white);
draw_text(menu_x, menu_y - 80, Translate("SELECT A LEVEL", "SELECIONE UMA FASE"));

// Loop through and draw each room name
for (var i = 0; i < num_rooms; i++) {
    var item_y = menu_y + (i * menu_item_height);
    
    var room_name = Translate("Map ", "Mapa ") + string(i + 1);
    
    var current_color = (i == selected_option) ? color_selected : color_normal;
    draw_set_color(current_color);
    
    draw_text(menu_x, item_y, room_name);
}

// The language option
draw_set_color((selected_option == num_rooms) ? color_selected : color_normal);
draw_text(menu_x, language_y, Translate("Language: English", "Idioma: Portugues"));

// --- IMPORTANT: Reset all drawing settings ---
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);