package X2CitySpecification_HmiInformationProcessing_RequirementSet {
    #derivation connection def HmiCycleDerivation {
        end #original original : Requirements::RequirementCheck;
        end #derive rotation : Requirements::RequirementCheck;
        end #derive dwellCalibration : Requirements::RequirementCheck;
        end #derive membershipChanges : Requirements::RequirementCheck;
        end #derive frameCadence : Requirements::RequirementCheck;
        end #derive fallback : Requirements::RequirementCheck;
        end #derive recovery : Requirements::RequirementCheck;
    }
    #derivation connection hmi007ToHmiCycleLeaf : HmiCycleDerivation {
        end original ::> X2CitySpecification_HMIControl_Requirements::currentFaultCodeCycling;
        end rotation ::> X2CitySpecification_HmiInformationProcessing_Requirements::currentErrorCodeCycling;
        end dwellCalibration ::> X2CitySpecification_HmiInformationProcessing_Requirements::errorCodeDwellCalibration;
        end membershipChanges ::> X2CitySpecification_HmiInformationProcessing_Requirements::errorCodeMembershipChanges;
        end frameCadence ::> X2CitySpecification_HmiInformationProcessing_Requirements::errorCodeFrameCadence;
        end fallback ::> X2CitySpecification_HmiInformationProcessing_Requirements::unqualifiedErrorCodeFallback;
        end recovery ::> X2CitySpecification_HmiInformationProcessing_Requirements::errorCodeCycleRecovery;
    }
}
