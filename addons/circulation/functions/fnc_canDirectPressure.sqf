#include "..\script_component.hpp"
/*
 * Author: Im Kreepy
 * Prevents apply Direct Pressure action from showing if selected body part isn't bleeding.
 *
 * Arguments:
 * 0: Medic <OBJECT>
 * 1: Patient <OBJECT>
 * 2: Body Part <STRING>
 *
 * Return Value:
 * Can Apply Pressure <BOOL>
 *
 * Example:
 * [player, cursorTarget, "Head"] call ame_circulation_fnc_canDirectPressure
 *
 * Public: No
 */

params ["_medic", "_patient", "_bodyPart"];
_bodyPart = toLowerANSI _bodyPart;

// If patient is swimming, don't allow bandage actions.
if (_patient call ACEFUNC(common,isSwimming)) exitWith {false};

private _canPressure = false;

{
    _x params ["", "_amountOf", "_bleeding"];

    // If any single wound on the bodypart is bleeding Pack can go ahead
    if (_amountOf * _bleeding > 0) exitWith {
        _canPressure = true;
    };
} forEach ((GET_OPEN_WOUNDS(_patient)) getOrDefault [_bodyPart, []]);

_canPressure
