#include "..\script_component.hpp"
/*
 * Author: kymckay, Im Kreepy
 * Prevents Pack actions from showing if selected body part isn't bleeding.
 * Toggles between showing all or only basic Pack action for advanced setting.
 *
 * Arguments:
 * 0: Medic <OBJECT>
 * 1: Patient <OBJECT>
 * 2: Body Part <STRING>
 * 3: Treatment <STRING>
 *
 * Return Value:
 * Can Pack <BOOL>
 *
 * Example:
 * [player, cursorTarget, "Head", "FieldDressing"] call ame_treatment_fnc_canPack
 *
 * Public: No
 */

params ["_medic", "_patient", "_bodyPart", "_pack"];
_bodyPart = toLowerANSI _bodyPart;

// If patient is swimming, don't allow bandage actions.
if (_patient call ACEFUNC(common,isSwimming)) exitWith {false};

// Bandage type and bandage setting XNOR to show only active actions
if ((_pack == "BasicPack") isEqualTo (ACEGVAR(medical_treatment,advancedBandages) != 0)) exitWith {false};

private _canPack = false;

{
    _x params ["", "_amountOf", "_bleeding"];

    // If any single wound on the bodypart is bleeding Pack can go ahead
    if (_amountOf * _bleeding > 0) exitWith {
        _canPack = true;
    };
} forEach ((GET_OPEN_WOUNDS(_patient)) getOrDefault [_bodyPart, []]);

_canPack
