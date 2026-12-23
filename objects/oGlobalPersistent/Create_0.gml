// Every map has one of these, so entering a new map would add another copy:
// keep only the first, or F11 is handled twice and the best score is reset.
if (instance_number(oGlobalPersistent) > 1) {
	instance_destroy();
	exit;
}
if (!variable_global_exists("high_score")) LoadSettings();
