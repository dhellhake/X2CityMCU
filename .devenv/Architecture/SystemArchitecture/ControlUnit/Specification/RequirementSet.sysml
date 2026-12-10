package X2CitySpecification_ControlUnit_RequirementSet {
    private import X2CityComponent_ControlUnit::*;
    private import RequirementTypes::*;

    requirement controlUnitRequirements : SystemRequirement {
        doc /* Organizational conjunction of ControlUnit and child obligations. Status: Draft. */
        subject controlUnit:ControlUnit = X2CitySystemArchitecture::x2CityVehicle.epcs.controlUnit;
        require X2CitySpecification_ControlUnit_Requirements::selectedControlUnitComposition;
        require X2CitySpecification_AuxiliaryPowerSupply_RequirementSet::auxiliaryPowerSupplyRequirements;
        require X2CitySpecification_MotorDriver_Requirements::tractionBridgeAndStageEvidence;
        require X2CitySpecification_MotorDriver_Requirements::independentTractionHardwareInhibit;
        require X2CitySpecification_MotorDriver_Requirements::tractionTemperatureAndRailEvidence;
        require X2CitySpecification_MotorDriver_Requirements::hardwareExcitationProtectionPriority;
        require X2CitySpecification_MotorDriver_Requirements::appliedBridgeModulationEvidence;
        require X2CitySpecification_ComputePlatform_Requirements::computeElectricalPowerSupply;
        require X2CitySpecification_ComputeHardware_Requirements::controllerPowerLockWakeInput;
        require X2CitySpecification_ComputeHardware_Requirements::controllerElectricalPowerInput;
        require X2CitySpecification_ComputeHardware_Requirements::qualifiedControllerSleepHandoff;
        require X2CitySpecification_Platform_Requirements::runtimeInitializationQualification;
        require X2CitySpecification_Platform_Requirements::sleepEntryGrantValidation;
        require X2CitySpecification_Platform_SystemInterfaceAllocations::acquisitionRecordSeparation;
        require X2CitySpecification_Platform_SystemInterfaceAllocations::platformDispatchAndFastAccess;
        require X2CitySpecification_Platform_SystemInterfaceAllocations::platformContextInvalidation;
        require X2CitySpecification_Platform_SystemInterfaceAllocations::compiledCalibrationValidation;
        require X2CitySpecification_Platform_SystemHardwareSoftwareInterface::endpointContextRequalification;
    }
    satisfy controlUnitRequirements by X2CitySystemArchitecture::x2CityVehicle.epcs.controlUnit;

    #derivation connection def ControlUnitCompositionDerivation {
        end #original original : Requirements::RequirementCheck;
        end #derive computeSupply : Requirements::RequirementCheck;
        end #derive motorDriver : Requirements::RequirementCheck;
        end #derive controllerSupply : Requirements::RequirementCheck;
        end #derive lightingSupply : Requirements::RequirementCheck;
    }
    #derivation connection controlUnitCompositionDerivation : ControlUnitCompositionDerivation {
        end original ::> X2CitySpecification_ControlUnit_Requirements::selectedControlUnitComposition;
        end computeSupply ::> X2CitySpecification_ComputePlatform_Requirements::computeElectricalPowerSupply;
        end motorDriver ::> X2CitySpecification_MotorDriver_Requirements::tractionBridgeAndStageEvidence;
        end controllerSupply ::> X2CitySpecification_AuxiliaryPowerSupply_Requirements::nominalControllerSupply;
        end lightingSupply ::> X2CitySpecification_AuxiliaryPowerSupply_Requirements::nominalLightingSupply;
    }
    #derivation connection def ComputeSupplyDerivation {
        end #original original : Requirements::RequirementCheck;
        end #derive hardwareInput : Requirements::RequirementCheck;
    }
    #derivation connection computeSupplyDerivation : ComputeSupplyDerivation {
        end original ::> X2CitySpecification_ComputePlatform_Requirements::computeElectricalPowerSupply;
        end hardwareInput ::> X2CitySpecification_ComputeHardware_Requirements::controllerElectricalPowerInput;
    }
}
