#include "..\script_component.hpp"
/*
 * Author: Im Kreepy
 * Deserializes the medical state of a unit and applies it.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: State <CBA_NAMESPACE>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, _state] call ame_fnc_deserializeState
 *
 * Public: Yes
 */
params [
    ["_unit", objNull, [objNull]],
    ["_state"]
];

{
    _x params ["_var", "_default"];
    private _value = _state getVariable _x;

    // Handle wound hashmaps deserialized as CBA_namespaces
    if (typeName _value == "LOCATION") then {
        private _keys = allVariables _value;
        private _values = _keys apply {_value getVariable _x};
        _value = _keys createHashMapFromArray _values;
    };

    // Treat null as nil
    if (_value isEqualTo objNull) then {
        _value = _default;
    };

    _unit setVariable [_var, _value, true];

} forEach [

    [VAR_PACKED_WOUNDS, createHashMap],
    [VAR_PRESSURED_LIMBS, createHashMap],
    [VAR_AIRWAY_STATUS, [0, 0, 0]]
];
