#include "..\script_component.hpp"
/*
 * Author: Glowbal, Im Kreepy
 * Packages open wounds on the given body part of the patient.
 *
 * Arguments:
 * 0: Medic <OBJECT>
 * 1: Patient <OBJECT>
 * 2: Body Part <STRING>
 * 3: medical_treatment <STRING>
 * 4: Item User <OBJECT>
 * 5: Used Item <STRING>
 * 6: Create litter <BOOL>
 * 7: Bandage effectiveness coefficient <NUMBER> (default: 1)
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, cursorObject, "Head", "FieldDressing"] call ame_treatment_fnc_packWound
 *
 * Public: No
 */

_this set [7, _this param [7, 1]]; // set package effectiveness coefficient
[QGVAR(packWound), _this] call CBA_fnc_localEvent; // Raise event with reference so mods can modify this

params ["_medic", "_patient", "_bodyPart", "_classname", "", "", "", "_packageEffectiveness"];

[_patient, "activity", CSTRING(Activity_PackWound), [[_medic, false, true] call ACEFUNC(common,getName)]] call ACEFUNC(medical_treatment,addToLog);

[QGVAR(packWoundLocal), [_patient, _bodyPart, _classname, _packageEffectiveness], _patient] call CBA_fnc_targetEvent;
