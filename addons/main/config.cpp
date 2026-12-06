#include "script_component.hpp"

class CfgPatches {
    class MAIN_ADDON {
        author = AUTHOR;
        authors[] = {"Im Kreepy"};
        url = ECSTRING(main,url);
        name = COMPONENT_NAME;
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {"cba_main","cba_xeh",ACE_MEDICAL};
        units[] = {};
        weapons[] = {};
        VERSION_CONFIG;

         
    };
};

#include "CfgEventHandlers.hpp"

class CfgAddons {
    class PreloadAddons {
        class AME_Preload {
            list[] = {
                "cba_main",
                "cba_xeh",
                QUOTE(MAIN_ADDON)
            };
        };
    };
};

class CfgMods {
    class Mod_Base;
	class AME: Mod_Base {
		dir="@ACE: Medical Extended";
        name = "ACE: Medical Extended";
        author = "Im Kreepy";
        description = "ACE: Medical Extended ups the ante on the medical system in ACE 3";

        action = "https://github.com/ImKreepy/ACE_Medical_Extended";
        actionName = "GitHub";

        tooltip = "ACE: Medical Extended";
        tooltipOwned = "ACE: Medical Extended Owned";

        picture = "\ik\ame\addons\main\logos\ame_logotitle_512_ca.paa"; // Logo displayed in expansions menu
        logo = "\ik\ame\addons\main\logos\ame_logo_ca.paa"; // Image displayed on the main menu (128x)
        logoOver = "\ik\ame\addons\main\logos\ame_logoover_ca.paa"; // Image displayed when the mouse hovers over the image on the main menu (128x)
        logoSmall = "\ik\ame\addons\main\logos\ame_logo_small_ca.paa"; // Image displayed in Arsenal or 3DEN (32x)

        overview = "ACE: Medical Extended is a mod for ACE 3 that expands medical injuries, treatments, and items providing a more immersive and realistic medical experience for players while still being new player friendly.";
        overviewText = "ACE: Medical Extended";
        overviewPicture = "\ik\ame\addons\main\logos\ame_logo_ca.paa";
        overviewFootnote = "\ik\ame\addons\main\logos\ame_logo_ca.paa";
	};
};
