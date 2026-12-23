global.timer++;
if(global.pickup_count > global.high_score){
	global.high_score = global.pickup_count;
	SaveSettings();
}

if (keyboard_check_pressed(vk_escape)) {
	audio_stop_all()
    room_goto(rMenu);
}