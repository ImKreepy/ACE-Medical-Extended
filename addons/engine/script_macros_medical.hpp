#include "\z\ace\addons\medical_engine\script_macros_medical.hpp"

// ----- ACE Macros Start -----
#undef BLOOD_LOSS_KNOCK_OUT_THRESHOLD
#undef PAIN_UNCONSCIOUS
#undef FRACTURE_DAMAGE_THRESHOLD
#undef VAR_BLOOD_PRESS
#undef VAR_BLOOD_VOL
#undef VAR_WOUND_BLEEDING
#undef VAR_CRDC_ARRST
#undef VAR_HEART_RATE
#undef VAR_SPO2
#undef VAR_OXYGEN_DEMAND
#undef VAR_PAIN
#undef VAR_PAIN_SUPP
#undef VAR_PERIPH_RES
#undef VAR_OPEN_WOUNDS
#undef VAR_BANDAGED_WOUNDS
#undef VAR_STITCHED_WOUNDS
#undef VAR_BODYPART_DAMAGE
#undef VAR_MEDICATIONS
#undef VAR_HEMORRHAGE
#undef VAR_IN_PAIN
#undef VAR_TOURNIQUET
#undef VAR_FRACTURES
#undef GET_DAMAGE_THRESHOLD
#undef GET_BLOOD_LOSS
#undef GET_BLOOD_PRESSURE
#undef VAR_MEDICAL_ACTIVITY
#undef MEDICAL_ACTIVITY
#undef IS_MEDICAL_ACTIVITY

#define BLOOD_LOSS_KNOCK_OUT_THRESHOLD  ACEGVAR(medical,const_bloodLossKnockOutThreshold)
#define PAIN_UNCONSCIOUS                ACEGVAR(medical,painUnconsciousThreshold)
#define FRACTURE_DAMAGE_THRESHOLD       ACEGVAR(medical,const_fractureDamageThreshold)
#define VAR_BLOOD_PRESS         ACEQGVAR(medical,bloodPressure)
#define VAR_BLOOD_VOL           ACEQGVAR(medical,bloodVolume)
#define VAR_WOUND_BLEEDING      ACEQGVAR(medical,woundBleeding)
#define VAR_CRDC_ARRST          ACEQGVAR(medical,inCardiacArrest)
#define VAR_HEART_RATE          ACEQGVAR(medical,heartRate)
#define VAR_SPO2                ACEQGVAR(medical,spo2)
#define VAR_OXYGEN_DEMAND       ACEQGVAR(medical,oxygenDemand)
#define VAR_PAIN                ACEQGVAR(medical,pain)
#define VAR_PAIN_SUPP           ACEQGVAR(medical,painSuppress)
#define VAR_PERIPH_RES          ACEQGVAR(medical,peripheralResistance)
#define VAR_OPEN_WOUNDS         ACEQGVAR(medical,openWounds)
#define VAR_BANDAGED_WOUNDS     ACEQGVAR(medical,bandagedWounds)
#define VAR_STITCHED_WOUNDS     ACEQGVAR(medical,stitchedWounds)
#define VAR_BODYPART_DAMAGE     ACEQGVAR(medical,bodyPartDamage)
#define VAR_MEDICATIONS         ACEQGVAR(medical,medications)
#define VAR_HEMORRHAGE          ACEQGVAR(medical,hemorrhage)
#define VAR_IN_PAIN             ACEQGVAR(medical,inPain)
#define VAR_TOURNIQUET          ACEQGVAR(medical,tourniquets)
#define VAR_FRACTURES           ACEQGVAR(medical,fractures)
#define GET_DAMAGE_THRESHOLD(unit)  (unit getVariable [ACEQGVAR(medical,damageThreshold), [ACEGVAR(medical,AIDamageThreshold),ACEGVAR(medical,playerDamageThreshold)] select (isPlayer unit)])
#define GET_BLOOD_LOSS(unit)        ([unit] call ACEFUNC(medical_status,getBloodLoss))
#define GET_BLOOD_PRESSURE(unit)    ([unit] call ACEFUNC(medical_status,getBloodPressure))
#define VAR_MEDICAL_ACTIVITY        ACEQGVAR(medical,medicalActivity)
#define MEDICAL_ACTIVITY            ACEGVAR(medical,const_medicalActivity)
#define IS_MEDICAL_ACTIVITY(unit)   (unit getVariable [VAR_MEDICAL_ACTIVITY, MEDICAL_ACTIVITY])

#define TREATMENT_LOCATIONS_ALL 0
#define TREATMENT_LOCATIONS_VEHICLES 1
#define TREATMENT_LOCATIONS_FACILITIES 2
#define TREATMENT_LOCATIONS_VEHICLES_AND_FACILITIES 3
#define TREATMENT_LOCATIONS_NONE 4
// ----- ACE Macros End -----

#define VAR_PACKED_WOUNDS           EGVAR(treatment,packedWounds)
#define VAR_PRESSURED_LIMBS         EGVAR(circulation,pressuredLimbs)
#define VAR_AIRWAY_STATUS           EGVAR(breathing,airwayStatus)

#define GET_PACKED_WOUNDS(unit)     (unit getVariable [VAR_PACKED_WOUNDS, createHashMap])
#define GET_PRESSURED_LIMBS(unit)   (unit getVariable [VAR_PRESSURED_LIMBS, createHashMap])
#define GET_AIRWAY_STATUS(unit)     (unit getVariable [VAR_AIRWAY_STATUS, [0, 0, 0]]) // [isAirwayClear, isAirwayProtected, isDiagnosed] BOOL
