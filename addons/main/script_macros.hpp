#include "\x\cba\addons\main\script_macros_common.hpp"
#include "\x\cba\addons\xeh\script_xeh.hpp"

#ifdef DISABLE_COMPILE_CACHE
    #undef PREP
    #undef PREPMAIN
    #define PREP(fncName) FUNC(fncName) = compile preprocessFileLineNumbers QPATHTOF(functions\DOUBLES(fnc,fncName))
    #define PREPMAIN(fncName) FUNCMAIN(fncName) = compile preprocessFileLineNumbers QPATHTOF(functions\DOUBLES(fnc,fncName))
#else
    #undef PREP
    #undef PREPMAIN
    #define PREP(fncName) [QPATHTOF(functions\DOUBLES(fnc,fncName)), QFUNC(fncName)] call CBA_fnc_compileFunction
    #define PREPMAIN(fncName) [QPATHTOF(functions\DOUBLES(fnc,fncName)), QFUNCMAIN(fncName)] call CBA_fnc_compileFunction
#endif

#define ACE_PREFIX ace
#define ACEADDON DOUBLES(ACE_PREFIX,COMPONENT_ACE)
#define ACEGVAR(module,var) TRIPLES(ACE_PREFIX,module,var)
#define ACEFUNC(module,var) TRIPLES(ACE_PREFIX,module,DOUBLES(fnc,var))
#define ACEQGVAR(module,var) QUOTE(ACEGVAR(module,var))
#define ACEQFUNC(module,var) QUOTE(ACEFUNC(module,var))
#define ACECSTRING(module,var) QUOTE(TRIPLES($STR,DOUBLES(ACE_PREFIX,module),var))
