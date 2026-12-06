#include "..\script_component.hpp"
/*
 * Author: kymckay, LinkIsGrim, Im Kreepy
 * Finds the most effective wounds to package on the given bodypart of the patient for the given package type and remaining overall package effectiveness.
 *
 * Arguments:
 * 0: Patient <OBJECT>
 * 1: medical_treatment classname <STRING>
 * 2: Body part <STRING>
 * 3: Amount of package remaining <NUMBER> (default: 1)
 * 4: Wounds found from prior runs of the function <HASHMAP> (default: Empty Hashmap)
 *
 * Return Value:
 * [Wound, [Effectiveness, Index, Impact]] <HASHMAP<<ARRAY>:<ARRAY<NUMBER, NUMBER, NUMBER>>>
 *
 * Example:
 * [cursorObject, "FieldDressing", "rightleg"] call ame_treatment_fnc_findMostEffectiveWounds_packing
 *
 * Public: No
 */

params ["_patient", "_packing", "_bodyPart", ["_packingRemaining", 1], ["_foundWounds", createHashMap]];
TRACE_1("findMostEffectiveWounds_packing",count _foundWounds)

// Get the default effectiveness for the used package
private _config = configFile >> QUOTE(ACEADDON) >> "Packing";
private _effectiveness = getNumber (_config >> "effectiveness");

if (isClass (_config >> _packing)) then {
    _config = (_config >> _packing);

    if (isNumber (_config >> "effectiveness")) then {
        _effectiveness = getNumber (_config >> "effectiveness");
    };
};

// Iterate over open wounds to find the most effective target
private _openWounds = GET_OPEN_WOUNDS(_patient) getOrDefault [_bodyPart, []];
if (_openWounds isEqualTo []) exitWith {_foundWounds};

private _wound = EMPTY_WOUND;
private _woundIndex = -1;
private _effectivenessFound = -1;
private _impactFound = -1;

{
    // Ignore iterated wounds
    if (_x in _foundWounds) then {continue};
    _x params ["_classID", "_amountOf", "_bleeding", "_damage"];

    private _woundEffectiveness = _effectiveness;

    // Select the classname from the wound classname storage
    private _className = ACEGVAR(medical_damage,woundClassNamesComplex) select _classID;

    // Get the effectiveness of the package on this wound type
    if (isClass (_config >> _className)) then {
        private _woundTreatmentConfig = _config >> _className;

        if (isNumber (_woundTreatmentConfig >> "effectiveness")) then {
            _woundEffectiveness = getNumber (_woundTreatmentConfig >> "effectiveness");
        };
    } else {
        // Basic medical package just has a base level config (same effectiveness for all wound types)
        if (_packing != "BasicPack") then {
            WARNING_2("No config for wound type [%1] config base [%2]",_className,_config);
        };
    };

    // Multiply by packageRemaining in case this is a rollover
    _woundEffectiveness = _woundEffectiveness * _packingRemaining;

    // Track most effective found so far
    if ((_woundEffectiveness * _amountOf * _bleeding) > (_effectivenessFound * (_wound select 1) * (_wound select 2))) then {
        _effectivenessFound = _woundEffectiveness;
        _impactFound = _amountOf min _effectivenessFound;
        _woundIndex = _forEachIndex;
        _wound = _x;
    };
} forEach _openWounds;

if (_woundIndex isEqualTo -1) exitWith {_foundWounds};

_packingRemaining = _packingRemaining - (_impactFound/_effectivenessFound);
_foundWounds set [_wound, [_effectivenessFound, _woundIndex, _impactFound]];

// recursion, run function again to find next most effective wound
if (ACEGVAR(medical_treatment,bandageRollover) && {_packingRemaining > 0}) then {
    [_patient, _packing, _bodyPart, _packingRemaining, _foundWounds] call FUNC(findMostEffectiveWounds_Packing);
};

_foundWounds // return
