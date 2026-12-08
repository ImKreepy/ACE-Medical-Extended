class ACE_Medical_Treatment_Actions {
    class BasicBandage {};
    class DirectPressure: BasicBandage {
        displayName = CSTRING(Actions_DirectPressure);
        displayNameProgress = CSTRING(Actions_DirectPressure);
        icon = "";
        category = "advanced";
        treatmentLocations = TREATMENT_LOCATIONS_ALL;
        allowedSelections[] = {"Body", "LeftArm", "RightArm", "LeftLeg", "RightLeg"};
        allowSelfTreatment = 0;
        medicRequired = 0;
        treatmentTime = 0.01;
        items[] = {};
        condition = QFUNC(canDirectPressure);
        callbackSuccess = "";
        callbackFailure = "";
        callbackProgress = "";
        callbackStart = QFUNC(startDirectPressure);
        animationMedic = "";
        animationMedicProne = "";
        animationMedicSelf = "";
        animationMedicSelfProne = "";
        consumeItem = 0;
        litter[] = {};
    };
};
