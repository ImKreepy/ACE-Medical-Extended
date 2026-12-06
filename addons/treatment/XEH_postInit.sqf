#include "script_component.hpp"

[QGVAR(packWoundLocal), FUNC(packWoundLocal)] call CBA_fnc_addEventHandler;
[QGVAR(handleDirectPressure), FUNC(handleDirectPressure)] call CBA_fnc_addEventHandler;

[ACEQGVAR(medical_treatment,fullHealLocalMod), FUNC(fullHealLocal)] call CBA_fnc_addEventHandler;
