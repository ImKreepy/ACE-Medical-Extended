class ACE_Medical_Treatment_Actions {
    class BasicBandage {
        items[] = {"ACE_fieldDressing", "ACE_elasticBandage"};

        condition = QFUNC(canBandage);
        treatmentTime = QFUNC(getBandageTime);
    };
    class BasicPack: BasicBandage {
        displayName = CSTRING(Actions_PackWound);
        displayNameProgress = CSTRING(Progress_PackWound);

        items[] = {"ACE_fieldDressing", "ACE_packingBandage", "ACE_quikclot"};

        condition = QFUNC(canPack);
        treatmentTime = QFUNC(getPackingTime);
        callbackSuccess = QFUNC(packWound);
    };
    class PackingBandage: BasicPack {
        displayName = ACECSTRING(medical_treatment,Actions_PackingBandage);
        items[] = {"ACE_packingBandage"};
        litter[] = {
            {"ACE_MedicalLitter_packingBandage"},
            {"ACE_MedicalLitter_clean"},
            {{"ACE_MedicalLitter_bandage2", "ACE_MedicalLitter_bandage3"}}
        };
    };
    class QuikClot: BasicPack {
        displayName = ACECSTRING(medical_treatment,Actions_QuikClot);
        items[] = {"ACE_quikclot"};
        litter[] = {
            {"ACE_MedicalLitter_QuickClot"},
            {"ACE_MedicalLitter_clean"},
            {{"ACE_MedicalLitter_bandage2", "ACE_MedicalLitter_bandage3"}}
        };
    };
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
