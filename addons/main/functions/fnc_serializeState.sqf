#include "..\script_component.hpp"
/*
 * Author: Im Kreepy
 * Serializes the medical state of a unit into a string.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: State <CBA_NAMESPACE>
 *
 * Return Value:
 * Serialized state as JSON string <STRING>
 *
 * Example:
 * [player, _state] call ame_fnc_serializeState
 *
 * Public: Yes
 */
params [
    ["_unit", objNull, [objNull]],
    ["_state"]
];

// For variables, see: EFUNC(medical_status,initUnit)
{
    _x params ["_var"];
    _state setVariable [_var, _unit getVariable _x];
    
} forEach [

    [VAR_PACKED_WOUNDS, createHashMap],
    [VAR_PRESSURED_LIMBS, createHashMap],
    [VAR_AIRWAY_STATUS, [0, 0, 0]]
];
