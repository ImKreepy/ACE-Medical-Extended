#include "..\script_component.hpp"
/*
 * Author: kymckay, Im Kreepy
 * Prevents bandage actions from showing if selected body part doesn't have packed wounds.
 * Toggles between showing all or only basic bandage action for advanced setting.
 *
 * Arguments:
 * 0: Medic <OBJECT>
 * 1: Patient <OBJECT>
 * 2: Body Part <STRING>
 * 3: Treatment <STRING>
 *
 * Return Value:
 * Can Bandage <BOOL>
 *
 * Example:
 * [player, cursorTarget, "Head", "FieldDressing"] call ame_treatment_fnc_canBandage
 *
 * Public: No
 */

params ["_medic", "_patient", "_bodyPart", "_bandage"];
_bodyPart = toLowerANSI _bodyPart;

// If patient is swimming, don't allow bandage actions.
if (_patient call ACEFUNC(common,isSwimming)) exitWith {false};

// Bandage type and bandage setting XNOR to show only active actions
if ((_bandage == "BasicBandage") isEqualTo (ACEGVAR(medical_treatment,advancedBandages) != 0)) exitWith {false};

private _canBandage = false;

{
    _x params ["", "_amountOf", "_bleeding"];

    // If there are packed wounds on the bodypart, bandaging can go ahead
    if (_amountOf > 0) exitWith {
        _canBandage = true;
    };
} forEach ((GET_PACKED_WOUNDS(_patient)) getOrDefault [_bodyPart, []]);

_canBandage
