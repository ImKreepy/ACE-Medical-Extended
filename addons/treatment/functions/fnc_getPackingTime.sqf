#include "..\script_component.hpp"
/*
 * Author: kymckay, Im Kreepy
 * Calculates the time to pack a wound based on it's size, the patient and the medic.
 *
 * Arguments:
 * 0: Medic <OBJECT>
 * 1: Patient <OBJECT>
 * 2: Body Part <STRING>
 * 3: medical_treatment <STRING>
 *
 * Return Value:
 * medical_treatment Time <NUMBER>
 *
 * Example:
 * [player, cursorTarget, "head", "FieldDressing"] call ame_treatment_fnc_getPackingTime
 *
 * Public: No
 */

params ["_medic", "_patient", "_bodyPart", "_pack"];

private _partIndex = ALL_BODY_PARTS find toLowerANSI _bodyPart;
if (_partIndex < 0) exitWith { ERROR_1("invalid partIndex - %1",_this); 0 };

private _targetWounds = [_patient, _pack, _bodyPart] call FUNC(findMostEffectiveWounds_Packing);
TRACE_1("findMostEffectiveWounds",_targetWounds);

private _woundCount = count _targetWounds;

// Everything is patched up on this body part already
if (_woundCount == 0) exitWith {0};

// Base pack time is based on wound size and remaining percentage
private _packTimesArray = [BANDAGE_TIME_S, BANDAGE_TIME_M, BANDAGE_TIME_L];
private _packTime = 0;

{
    private _wound = _x;
    _wound params ["_classID", "", "_amountOf"];
    _y params ["_effectiveness", "", "_impact"];
    private _category = (_classID % 10);

    // Base pack time is based on wound size and remaining percentage
    private _woundTime = _packTimesArray select _category;

    // Scale pack time based on amount left and effectiveness (less time if only a little wound left)
    // Basic pack medical_treatment will have a very high effectiveness and can be ignored
    if (ACEGVAR(medical_treatment,advancedBandages) != 0) then {
        _woundTime = _woundTime * linearConversion [0, _effectiveness, _impact, 0.666, 1, true];
    };

    _packTime = _packTime + _woundTime;
} forEach _targetWounds;

// Medics are more practised at applying bandages
if ([_medic] call ACEFUNC(medical_treatment,isMedic)) then {
    _packTime = _packTime + BANDAGE_TIME_MOD_MEDIC;
};

// Bandaging yourself requires more work
if (_medic == _patient) then {
    _packTime = _packTime + BANDAGE_TIME_MOD_SELF;
};

// Bandaging multiple injuries doesn't require opening a new pack each time
if (_woundCount > 1) then {
    _packTime = _packTime - (2 * _woundCount);
};

TRACE_1("",_packTime);
// Nobody can pack instantly
_packTime max 2.25
