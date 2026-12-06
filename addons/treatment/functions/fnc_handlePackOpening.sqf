#include "..\script_component.hpp"
/*
 * Author: Glowbal, Im Kreepy
 * Handles the packing of a patient's wounds.
 *
 * Arguments:
 * 0: The target <OBJECT>
 * 1: The impact <NUMBER>
 * 2: Body part <STRING>
 * 3: Injury index <NUMBER>
 * 4: Injury <ARRAY>
 * 5: Used Bandage type <STRING>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_target", "_impact", "_part", "_injuryIndex", "_injury", "_pack"];
TRACE_6("handlePackOpening",_target,_impact,_part,_injuryIndex,_injury,_pack);

_injury params ["_classID"];

private _className = ACEGVAR(medical_damage,woundClassNamesComplex) select _classID;
private _reopeningChance = DEFAULT_BANDAGE_REOPENING_CHANCE;
private _reopeningMinDelay = DEFAULT_BANDAGE_REOPENING_MIN_DELAY;
private _reopeningMaxDelay = DEFAULT_BANDAGE_REOPENING_MAX_DELAY;

// Get the default values for the used bandage
private _config = configFile >> QUOTE(ACEADDON) >> "Packing";

if (isClass (_config >> _pack)) then {
    _config = _config >> _pack;
    _reopeningChance = getNumber (_config >> "reopeningChance");
    _reopeningMinDelay = getNumber (_config >> "reopeningMinDelay");
    _reopeningMaxDelay = getNumber (_config >> "reopeningMaxDelay") max _reopeningMinDelay;
} else {
    WARNING_2("No config for bandage [%1] config base [%2]",_pack,_config);
};

if (isClass (_config >> _className)) then {
    private _woundTreatmentConfig = _config >> _className;

    if (isNumber (_woundTreatmentConfig >> "reopeningChance")) then {
        _reopeningChance = getNumber (_woundTreatmentConfig >> "reopeningChance");
    };

    if (isNumber (_woundTreatmentConfig >> "reopeningMinDelay")) then {
        _reopeningMinDelay = getNumber (_woundTreatmentConfig >> "reopeningMinDelay");
    };

    if (isNumber (_woundTreatmentConfig >> "reopeningMaxDelay")) then {
        _reopeningMaxDelay = getNumber (_woundTreatmentConfig >> "reopeningMaxDelay") max _reopeningMinDelay;
    };
} else {
    WARNING_2("No config for wound type [%1] config base [%2]",_className,_config);
};
TRACE_5("configs",_pack,_className,_reopeningChance,_reopeningMinDelay,_reopeningMaxDelay);

private _packedWounds = GET_PACKED_WOUNDS(_target);
private _exist = false;
{
    _x params ["_id", "_amountOf"];
    if (_id == _classID) exitWith {
        _x set [1, _amountOf + _impact];
        TRACE_2("adding to existing packedWound",_id,_part);
        _exist = true;
    };
} forEach (_packedWounds getOrDefault [_part, []]);

if (!_exist) then {
    TRACE_2("adding new packedWound",_classID,_part);
    private _packedInjury = +_injury;
    _packedInjury set [1, _impact];
    (_packedWounds getOrDefault [_part, [], true]) pushBack _packedInjury;
};

_target setVariable [VAR_PACKED_WOUNDS, _packedWounds, true];

// _reopeningChance = 1;
// _reopeningMinDelay = 5;
// _reopeningMaxDelay = 6;

TRACE_1("",_reopeningChance);
// Check if we are ever going to reopen this
if (random 1 <= _reopeningChance * ACEGVAR(medical_treatment,woundReopenChance)) then {
    private _delay = _reopeningMinDelay + random (_reopeningMaxDelay - _reopeningMinDelay);
    TRACE_1("Will open",_delay);
    [{
        params ["_target", "_impact", "_part", "_injuryIndex", "_injury"];
        TRACE_5("reopen delay finished",_target,_impact,_part,_injuryIndex,_injury);

        private _openWounds = GET_OPEN_WOUNDS(_target);
        private _woundsOnPart = _openWounds getOrDefault [_part, []];
        if (count _woundsOnPart - 1 < _injuryIndex) exitWith { TRACE_2("index bounds",_injuryIndex,count _woundsOnPart); };

        _injury params ["_classID"];

        private _selectedInjury = _woundsOnPart select _injuryIndex;
        _selectedInjury params ["_selClassID", "_selAmount", "", "_selDamage"];
        if (_selClassID == _classID) then { // matching the IDs
            private _packedWounds = GET_PACKED_WOUNDS(_target);
            private _exist = false;
            {
                _x params ["_id", "_amountOf"];
                if (_id == _classID) exitWith {
                    TRACE_2("packedWound exists",_id,_classID);
                    _x set [1, 0 max (_amountOf - _impact)];
                    _exist = true;
                };
            } forEach (_packedWounds getOrDefault [_part, []]);

            if (_exist) then {
                TRACE_2("Reopening Wound",_packedWounds,_openWounds);
                _selectedInjury set [1, _selAmount + _impact];
                _target setVariable [VAR_PACKED_WOUNDS, _packedWounds, true];
                _target setVariable [VAR_OPEN_WOUNDS, _openWounds, true];

                [_target] call ACEFUNC(medical_status,updateWoundBloodLoss);

                private _partIndex = ALL_BODY_PARTS find _part;

                // Re-add trauma and damage visuals
                if (ACEGVAR(medical_treatment,clearTrauma) == 2) then {
                    [_target, _part, _selDamage * _impact] call ACEFUNC(medical_treatment,addTrauma);
                };

                // Check if we gained limping from this wound re-opening
                if ((ACEGVAR(medical,limping) == 1) && {_partIndex > 3}) then {
                    [_target] call ACEFUNC(medical_engine,updateDamageEffects);
                };
            };
        } else {
            TRACE_3("no match",_selectedInjury,_classID,_part);
        };
    }, [_target, _impact, _part, _injuryIndex, +_injury], _delay] call CBA_fnc_waitAndExecute;
};
