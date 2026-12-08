#include "..\script_component.hpp"
/*
 * Author: Im Kreepy, Blue
 * Starts the Direct Pressure action on the given body part of the patient.
 *
 * Arguments:
 * 0: Medic <OBJECT>
 * 1: Patient <OBJECT>
 * 2: Body Part <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, cursorObject, "Head"] call ame_circulation_fnc_startDirectPressure
 *
 * Public: No
 */

_this set [7, _this param [7, 1]]; // set package effectiveness coefficient
[QGVAR(startDirectPressure), _this] call CBA_fnc_localEvent; // Raise event with reference so mods can modify this

params ["_medic", "_patient", "_bodyPart"];
_bodyPart = toLowerANSI _bodyPart;

private _pressure = GET_PRESSURED_LIMBS(_patient);
private _pressureOnPart = _pressure getOrDefault [_bodyPart, objNull, true];

if !(isNull _pressureOnPart) exitWith {
    [LLSTRING(DirectPressure_Already), 2, _medic] call ACEFUNC(common,displayTextStructured);
};

/* private _fnc_doAnimation = {
    params ["_medic"];

    if (GVAR(loopPressure)) then {
        [ACEQGVAR(common,switchMove), [_medic, "ACM_CPR"]] call CBA_fnc_globalEvent;
        _medic addEventHandler ["AnimDone", {
	        params ["_medic", "_anim"];

            if !(GVAR(loopPressure)) exitWith {
                _medic removeEventHandler [_thisEvent, _thisEventHandler];
            };

            [ACEQGVAR(common,switchMove), [_medic, "ACM_CPR"]] call CBA_fnc_globalEvent;
        }];
    };
}; */

_pressure set [_bodyPart, _medic];
_patient setVariable [VAR_PRESSURED_LIMBS, _pressure, true];
_medic setVariable [QGVAR(isApplingPressure), true, true];

GVAR(PressureTarget) = _patient;
GVAR(DOUBLES(_bodyPart,PressureActivity)) = [_bodyPart, objNull];

GVAR(PressureCancel_EscapeID) = [0x01, [false, false, false], {
    private _pressure = GET_PRESSURED_LIMBS(GVAR(PressureTarget));
    _pressure set GVAR(DOUBLES(_bodyPart,PressureActivity));

    GVAR(PressureTarget) setVariable [VAR_PRESSURED_LIMBS, _pressure, true];
}, "keydown", "", false, 0] call CBA_fnc_addKeyHandler;

GVAR(PressureCancel_MouseID) = [0xF0, [false, false, false], {
    private _pressure = GET_PRESSURED_LIMBS(GVAR(PressureTarget));
    _pressure set GVAR(DOUBLES(_bodyPart,PressureActivity));
    
    GVAR(PressureTarget) setVariable [VAR_PRESSURED_LIMBS, _pressure, true];
}, "keydown", "", false, 0] call CBA_fnc_addKeyHandler;

ACEGVAR(medical_gui,pendingReopen) = false; // Prevent medical menu from reopening

if (dialog) then { // If another dialog is open (medical menu) close it
    closeDialog 0;
};

private _notInVehicle = isNull objectParent _medic;

if (_notInVehicle) then {
    [_medic, "AinvPknlMstpSnonWnonDnon_AinvPknlMstpSnonWnonDnon_medic", 1] call ACEFUNC(common,doAnimation);
    GVAR(loopPressure) = true;
} else {
    if (currentWeapon _medic != "") then {
        [_medic] call ACEFUNC(weaponselect,putWeaponAway);
    };
};

private _startDelay = 2.0;

if (animationState _medic in ["amovpercmstpsnonwnondnon", "amovpknlmstpsnonwnondnon_gear", "amovpknlmstpsnonwnondnon"]) then { // Wack
    _startDelay = 1.8;
};

[{
    params ["_medic", "_patient", "_notInVehicle", "_bodyPart"];

    if (currentWeapon _medic != "") then {
        [_medic] call ACEFUNC(weaponselect,putWeaponAway);
    };

    [LLSTRING(DirectPressure_Stop), "", ""] call ACEFUNC(interaction,showMouseHint);
    [_patient, "activity", CSTRING(Activity_DirectPressure_Start), [[_medic, false, true] call ACEFUNC(common,getName),_bodyPart]] call ACEFUNC(medical_treatment,addToLog);

    [{
        params ["_args", "_idPFH"];
        _args params ["_medic", "_patient", "_notInVehicle", "_bodyPart"];

        private _pressure = GET_PRESSURED_LIMBS(_patient);
        private _pressureOnPart = _pressure getOrDefault [_bodyPart, objNull, true];

        private _medicCondition = (!(alive _medic) || IS_UNCONSCIOUS(_medic) || _medic isEqualTo objNull);
        private _vehicleCondition = (objectParent _medic isNotEqualTo objectParent _patient);
        private _distanceCondition = (_patient distance2D _medic > ACEGVAR(medical_gui,maxDistance));
 
        if (_medicCondition || {!(alive _pressureOnPart) || isNull _pressureOnPart} || dialog || {(!_notInVehicle && _vehicleCondition) || {(_notInVehicle && _distanceCondition)}}) exitWith { // Stop CPR
            [_idPFH] call CBA_fnc_removePerFrameHandler;
            [] call ACEFUNC(interaction,hideMouseHint);
            [GVAR(PressureCancel_EscapeID), "keydown"] call CBA_fnc_removeKeyHandler;
            [GVAR(PressureCancel_MouseID), "keydown"] call CBA_fnc_removeKeyHandler;

            if (_notInVehicle) then {
                [_medic, "AinvPknlMstpSnonWnonDnon_medicEnd", 2] call ACEFUNC(common,doAnimation);
            };

            [_patient, "activity", CSTRING(Activity_DirectPressure_Stop), [[_medic, false, true] call ACEFUNC(common,getName),_bodyPart]] call ACEFUNC(medical_treatment,addToLog);

            if !(isNull _pressureOnPart) then {
                _pressure set [_bodyPart, objNull];
                _patient setVariable [VAR_PRESSURED_LIMBS, _pressure, true];
            };

            _medic setVariable [QGVAR(isApplingPressure), false, true];

            closeDialog 0;

            GVAR(loopPressure) = false;
        };

        _pressure set [_bodyPart, _medic];
        _patient setVariable [VAR_PRESSURED_LIMBS, _pressure, true];
        _medic setVariable [QGVAR(isApplingPressure), true, true];
        
    }, 0, [_medic, _patient, _notInVehicle, _bodyPart]] call CBA_fnc_addPerFrameHandler;
    
    [QGVAR(handleDirectPressure), [_patient, _bodyPart], _patient] call CBA_fnc_targetEvent;

}, [_medic, _patient, _notInVehicle, _bodyPart], _startDelay] call CBA_fnc_waitAndExecute;
