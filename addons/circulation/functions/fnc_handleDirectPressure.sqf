#include "..\script_component.hpp"
/*
 * Author: Im Kreepy, Blue
 * Handle DirectPressure being performed on patient (LOCAL)
 *
 * Arguments:
 * 0: Patient <OBJECT>
 * 1: BodyPart <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorTarget, "leftLeg"] call ame_circulation_fnc_handleDirectPressure;
 *
 * Public: No
 */

params ["_patient", "_bodyPart"];

if (_patient getVariable [QGVAR(DirectPressure_PFH), -1] != -1) exitWith {};

private _openWounds = GET_OPEN_WOUNDS(_patient);

private _reduction = GVAR(DirectPressure_Reduction) / 100;

{
    _x params ["", "", "_bleeding"];
    _reduction = _bleeding * _reduction;
    _bleeding = _bleeding - _reduction;
    _x set [2, _bleeding];

} forEach (_openWounds get _bodyPart);

_patient setVariable [VAR_OPEN_WOUNDS, _openWounds, true];
_patient call ACEFUNC(medical_status,updateWoundBloodLoss);

private _PFH = [{
    params ["_args", "_idPFH"];
    _args params ["_patient", "_bodyPart", "_reduction"];

    private _pressure = GET_PRESSURED_LIMBS(_patient);
    private _medic = _pressure getOrDefault [_bodyPart, objNull, true];

    if (!(alive _medic) || isNull _medic) exitWith {

        private _openWounds = GET_OPEN_WOUNDS(_patient);

        {
            _x params ["", "", "_bleeding"];
            _bleeding = _bleeding + _reduction;
            _x set [2, _bleeding];

        } forEach (_openWounds get _bodyPart);

        _patient setVariable [VAR_OPEN_WOUNDS, _openWounds, true];
        _patient call ACEFUNC(medical_status,updateWoundBloodLoss);

        _patient setVariable [QGVAR(CPR_PFH), -1];
        [_idPFH] call CBA_fnc_removePerFrameHandler;
    };

}, 5, [_patient, _bodyPart, _reduction]] call CBA_fnc_addPerFrameHandler;

_patient setVariable [QGVAR(DirectPressure_PFH), _PFH];
