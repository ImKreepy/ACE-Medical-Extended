class ACE_Medical_Treatment_Actions {
    class BasicBandage {};
    class CheckAirways: BasicBandage {
        displayName = CSTRING(Actions_CheckAirways);
        displayNameProgress = CSTRING(Actions_CheckAirways_Progress);
        icon = "";
        category = "advanced";
        treatmentLocations = TREATMENT_LOCATIONS_ALL;
        allowedSelections[] = {"Head"};
        allowSelfTreatment = 0;
        medicRequired = 0;
        treatmentTime = 0.01;
        items[] = {};
        condition = QFUNC(canCheckAirways);
        callbackSuccess = QFUNC(checkAirways);
        callbackFailure = "";
        callbackProgress = "";
        callbackStart = "";
        animationMedic = "";
        animationMedicProne = "";
        animationMedicSelf = "";
        animationMedicSelfProne = "";
        consumeItem = 0;
        litter[] = {};
    };
    class ClearAirways: CheckAirways {
        displayName = CSTRING(Actions_ClearAirways);
        displayNameProgress = CSTRING(Actions_ClearAirways_Progress);
        treatmentTime = 0.01;
        items[] = {};
        condition = QFUNC(canClearAirways);
        callbackSuccess = QFUNC(clearAirways);
    };
    class ProtectAirways: CheckAirways {
        displayName = CSTRING(Actions_ProtectAirways);
        displayNameProgress = CSTRING(Actions_ProtectAirways_Progress);
        treatmentTime = 0.01;
        items[] = {};
        condition = QFUNC(canProtectAirways);
        callbackSuccess = QFUNC(protectAirways);
    };
};
