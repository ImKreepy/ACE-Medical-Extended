#include "..\script_component.hpp"
/*
 * Authors: Im Kreepy
 * Checks the unit's airways.
 *
 * Arguments:
 * 0: Medic <OBJECT>
 * 1: Patient <OBJECT>
 *
 * Return Value:
 * Is Airways Blocked <BOOL>
 *
 * Example:
 * [[player, cursorTarget] call ame_breathing_fnc_checkAirways
 *
 * Public: No
 */

params ["_medic", "_patient"];
TRACE_1("fnc_checkAirways",_this);

