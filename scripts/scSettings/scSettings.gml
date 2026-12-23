// Best score and language, kept in settings.ini in the game's save folder.
#macro SETTINGS_FILE "settings.ini"

function LoadSettings() {
	ini_open(SETTINGS_FILE);
	global.high_score = ini_read_real("score", "best", 0);
	global.language = ini_read_real("options", "language", 0); // 0 = English, 1 = Portuguese
	ini_close();
}

function SaveSettings() {
	ini_open(SETTINGS_FILE);
	ini_write_real("score", "best", global.high_score);
	ini_write_real("options", "language", global.language);
	ini_close();
}

// Returns the text for the current language.
function Translate(_en, _pt) {
	return (global.language == 1) ? _pt : _en;
}
