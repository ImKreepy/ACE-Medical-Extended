#include "..\script_component.hpp"
/*
 * Authors: Im Kreepy
 * Clears the unit's airways.
 *
 * Arguments:
 * 0: Medic <OBJECT>
 * 1: Patient <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [[player, cursorTarget] call ame_breathing_fnc_clearAirwaysLocal
 *
 * Public: No
 */

params ["_medic", "_patient"];
TRACE_1("fnc_clearAirwaysLocal",_this);

