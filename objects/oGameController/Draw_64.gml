draw_set_font(fGame);
draw_set_color(c_black);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_text(32, 8, Translate("Pickups: ", "Coletas: ") + string(global.pickup_count));
draw_set_halign(fa_right);
draw_text(display_get_gui_width() - 32, 8, Translate("All-Time Best: ", "Recorde: ") + string(global.high_score));
draw_set_halign(fa_left);
