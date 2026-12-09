#include "..\script_component.hpp"
/*
 * Authors: Im Kreepy
 * Checks if the unit can have their airways checked.
 *
 * Arguments:
 * 0: Medic <OBJECT>
 * 1: Patient <OBJECT>
 *
 * Return Value:
 * Can Check Airways <BOOL>
 *
 * Example:
 * [[player, cursorTarget] call ame_breathing_fnc_canCheckAirways
 *
 * Public: No
 */

params ["_medic", "_patient"];
TRACE_1("fnc_canCheckAirways",_this);

