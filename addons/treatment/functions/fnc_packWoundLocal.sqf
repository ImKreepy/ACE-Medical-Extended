#include "..\script_component.hpp"
/*
 * Author: Glowbal, Im Kreepy
 * Local callback for packaging a patient's open wounds.
 *
 * Arguments:
 * 0: Patient <OBJECT>
 * 1: Body Part <STRING>
 * 2: Treatment <STRING>
 * 3: Bandage effectiveness coefficient <NUMBER> (default: 1)
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, "Head", "FieldDressing"] call ame_treatment_fnc_packWoundLocal
 *
 * Public: No
 */

params ["_patient", "_bodyPart", "_pack", ["_packEffectiveness", 1, [0]]];
TRACE_4("packWoundLocal",_patient,_bodyPart,_pack,_packEffectiveness);
_bodyPart = toLowerANSI _bodyPart;

private _openWounds = GET_OPEN_WOUNDS(_patient);
private _woundsOnPart = _openWounds getOrDefault [_bodyPart, []];
if (_woundsOnPart isEqualTo []) exitWith {};

// Figure out which injuries for this bodypart are the best choice to bandage
private _targetWounds = [_patient, _pack, _bodyPart, _packEffectiveness * (2 / ACEGVAR(medical_treatment,bandageEffectiveness))] call FUNC(findMostEffectiveWounds_Packing);

// Everything is patched up on this body part already
if (count _targetWounds == 0) exitWith {};

private _clearConditionCache = false;

{
    private _wound = _x;
    _wound params ["_classID", "_amountOf", "_bleeding", "_damage"];
    _y params ["_effectiveness", "_woundIndex", "_impact"];

    // clear condition cache if we stopped all bleeding for this injury
    if (!_clearConditionCache) then {
        _clearConditionCache = (_effectiveness >= _amountOf);
    };

    // Reduce the amount this injury is present
    (_woundsOnPart select _woundIndex) set [1, _amountOf - _impact];

    // Handle reopening packaged wounds
    if (_impact > 0 && {ACEGVAR(medical_treatment,advancedBandages) == 2}) then {
        [_patient, _impact, _bodyPart, _woundIndex, _wound, _pack] call FUNC(handlePackOpening);
    };

    if (_impact > 0 && {ACEGVAR(medical_treatment,advancedBandages) == 1}) then {

        private _packedWounds = GET_PACKED_WOUNDS(_patient);
        private _exist = false;
        {
            _x params ["_id", "_amountOf"];
            if (_id == _classID) exitWith {
                _x set [1, _amountOf + _impact];
                TRACE_2("adding to existing packedWound",_id,_bodyPart);
                _exist = true;
            };
        } forEach (_packedWounds getOrDefault [_bodyPart, []]);

        if (!_exist) then {
            TRACE_2("adding new packedWound",_classID,_bodyPart);
            private _packedInjury = +_wound;
            _packedInjury set [1, _impact];
            (_packedWounds getOrDefault [_bodyPart, [], true]) pushBack _packedInjury;
        };

        _patient setVariable [VAR_PACKED_WOUNDS, _packedWounds, true];
    };

} forEach _targetWounds;

_patient setVariable [VAR_OPEN_WOUNDS, _openWounds, true];

[_patient] call ACEFUNC(medical_status,updateWoundBloodLoss);

// Check if we fixed limping from this treatment
if (
    ACEGVAR(medical,limping) == 1
    && {_clearConditionCache}
    && {_bodyPart in ["leftleg", "rightleg"]}
    && {_patient getVariable [ACEQGVAR(medical,isLimping), false]}
) then {
    [_patient] call ACEFUNC(medical_engine,updateDamageEffects);
};

// Reset treatment condition cache for nearby players if we stopped all bleeding
if (_clearConditionCache) then {
    private _nearPlayers = (_patient nearEntities ["CAManBase", 6]) select {_x call ACEFUNC(common,isPlayer)};
    TRACE_1("clearConditionCaches: bandage",_nearPlayers);
    [ACEQGVAR(interact_menu,clearConditionCaches), [], _nearPlayers] call CBA_fnc_targetEvent;
};
