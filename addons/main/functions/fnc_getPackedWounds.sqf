#include "..\script_component.hpp"
/*
 * Author: LinkIsGrim, Im Kreepy
 * Returns a copy of unit's packed wounds on a body part.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Body Part <STRING>
 *
 * Return Value:
 * Wounds <ARRAY of ARRAYs>:
 *    0: Wound Class ID <NUMBER>
 *    1: Wound Bandaged Amount <NUMBER>
 *    2: Wound Bleeding Coef <NUMBER>
 *    3: Wound Damage <NUMBER>
 *
 * Example:
 * [player, "head"] call ame_fnc_getPackedWounds
 *
 * Public: Yes
 */

params [
    ["_unit", objNull, [objNull]],
    ["_bodyPart", "", [""]]
];

if (isNull _unit) exitWith {
    ERROR("getPackedWounds - null unit");

    []
};

if !(_unit isKindOf "CAManBase") exitWith {
    ERROR_2("getPackedWounds - unit %1 is not child of CAManBase - type %2",_unit,typeOf _unit);

    []
};

_bodyPart = toLowerANSI _bodyPart;

if !(_bodyPart in ALL_BODY_PARTS) exitWith {
    ERROR_2("getPackedWounds - invalid body part %1, expected one of %2",_bodyPart,ALL_BODY_PARTS);

    []
};

private _packedWounds = [];

{
    _packedWounds pushBack +_x; // manual deep copy so modification doesn't affect unit state
} forEach (GET_PACKED_WOUNDS(_unit) getOrDefault [_bodyPart, []]);

_packedWounds
