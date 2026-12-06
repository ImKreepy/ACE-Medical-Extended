#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        author = AUTHOR;
        authors[] = {"Im Kreepy"};
        url = ECSTRING(main,url);
        name = COMPONENT_NAME;
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {"ame_main","ace_medical_engine"};
        units[] = {};
        weapons[] = {};
        VERSION_CONFIG;

         
    };
};

#include "CfgEventHandlers.hpp"
#include "CfgFunctions.hpp"
