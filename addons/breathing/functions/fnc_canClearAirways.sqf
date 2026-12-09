#include "..\script_component.hpp"
/*
 * Authors: Im Kreepy
 * Checks if the unit can have their airways cleared.
 *
 * Arguments:
 * 0: Medic <OBJECT>
 * 1: Patient <OBJECT>
 *
 * Return Value:
 * Can Clear Airways <BOOL>
 *
 * Example:
 * [[player, cursorTarget] call ame_breathing_fnc_canClearAirways
 *
 * Public: No
 */

params ["_medic", "_patient"];
TRACE_1("fnc_canClearAirways",_this);

