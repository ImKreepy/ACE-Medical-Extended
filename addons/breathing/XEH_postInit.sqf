#include "script_component.hpp"

[QGVAR(clearAirwaysLocal), FUNC(clearAirwaysLocal)] call CBA_fnc_addEventHandler;
[QGVAR(protectAirwaysLocal), FUNC(protectAirwaysLocal)] call CBA_fnc_addEventHandler;

[ACEQGVAR(medical_treatment,fullHealLocalMod), FUNC(fullHealLocal)] call CBA_fnc_addEventHandler;
