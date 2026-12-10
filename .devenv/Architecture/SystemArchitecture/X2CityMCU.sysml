package X2CitySystemArchitecture {
    private import X2CitySharedContracts::*;
    private import X2CityContract_RidingControl::*;
    private import X2CityComponent_RidingControl::*;
    private import X2CityContract_MotorControl::*;
    private import X2CityContract_TractionControl::*;
    private import X2CityContract_BrakeSignalMeasurement::*;
    private import X2CityContract_BrakeStateIdentification::*;
    private import X2CityContract_AcceleratorSignalMeasurement::*;
    private import X2CityContract_AcceleratorPositionProcessing::*;
    private import X2CityContract_MotorSignalMeasurement::*;
    private import X2CityContract_MotorPositionProcessing::*;
    private import X2CityComponent_MotorControl::*;
    private import X2CityComponent_MotorDriver::*;
    private import X2CityComponent_TractionControl::*;
    private import X2CityComponent_MotorPositionEstimation::*;
    private import X2CityComponent_AcceleratorPositionIdentification::*;
    private import X2CityComponent_AcceleratorSignalMeasurement::*;
    private import X2CityComponent_AcceleratorPositionProcessing::*;
    private import X2CityComponent_MechanicalBrakeDetection::*;
    private import X2CityComponent_BrakeSignalMeasurement::*;
    private import X2CityComponent_BrakeStateIdentification::*;
    private import X2CityContract_LightControl::*;
    private import X2CityComponent_LightControl::*;
    private import X2CityContract_ControlUnit::*;
    private import X2CityComponent_ControlUnit::*;
    private import X2CityContract_LightPower::*;
    private import X2CityComponent_LightPower::*;
    private import X2CityContract_BatteryControl::*;
    private import X2CityComponent_BatteryControl::*;
    private import X2CityComponent_BatteryAssembly::*;
    private import X2CityComponent_BatterySupervision::*;
    private import X2CityContract_HmiControl::*;
    private import X2CityContract_HmiElectricalInterface::*;
    private import X2CityComponent_HmiControl::*;
    private import X2CityContract_ComputeHardware::*;
    private import X2CityContract_ComputePlatform::*;
    private import X2CityComponent_ComputePlatform::*;
    private import X2CityComponent_ComputeHardware::*;
    private import X2CityComponent_Platform::*;

    alias Qualification for X2CitySharedContracts::Qualification;
    alias QualifiedCurrent for X2CitySharedContracts::QualifiedCurrent;
    alias QualifiedBoolean for X2CitySharedContracts::QualifiedBoolean;
    alias QualifiedPercentage for X2CitySharedContracts::QualifiedPercentage;
    alias ValidityStatus for X2CitySharedContracts::ValidityStatus;
        alias Expiry for X2CitySharedContracts::Expiry;
    alias QualifiedInformationRecord for X2CitySharedContracts::QualifiedInformationRecord;

    alias BrakeElectricalSignalInputPort for X2CityContract_BrakeSignalMeasurement::BrakeElectricalSignalInputPort;
    alias BrakeMeasurementOutputPort for X2CityContract_BrakeSignalMeasurement::BrakeMeasurementOutputPort;
    alias BrakeMeasurementInputPort for X2CityContract_BrakeSignalMeasurement::BrakeMeasurementInputPort;
    alias BrakeLeverStateOutputPort for X2CityContract_BrakeStateIdentification::BrakeLeverStateOutputPort;
    alias BrakeLeverStateInputPort for X2CityContract_BrakeStateIdentification::BrakeLeverStateInputPort;
    alias BrakeHealthOutputPort for X2CityContract_BrakeStateIdentification::BrakeHealthOutputPort;
    alias BrakeHealthInputPort for X2CityContract_BrakeStateIdentification::BrakeHealthInputPort;
    alias MechanicalBrakeDetection for X2CityComponent_MechanicalBrakeDetection::MechanicalBrakeDetection;
    alias BrakeSignalMeasurement for X2CityComponent_BrakeSignalMeasurement::BrakeSignalMeasurement;
    alias BrakeStateIdentification for X2CityComponent_BrakeStateIdentification::BrakeStateIdentification;
    alias TemperatureMeasurementOutputPort for X2CityContract_TractionControl::TemperatureMeasurementOutputPort;
    alias TemperatureMeasurementInputPort for X2CityContract_TractionControl::TemperatureMeasurementInputPort;
    alias QualifiedTemperatureOutputPort for X2CityContract_TractionControl::QualifiedTemperatureOutputPort;
    alias QualifiedTemperatureInputPort for X2CityContract_TractionControl::QualifiedTemperatureInputPort;
    alias SupplyVoltageMeasurementOutputPort for X2CityContract_TractionControl::SupplyVoltageMeasurementOutputPort;
    alias SupplyVoltageMeasurementInputPort for X2CityContract_TractionControl::SupplyVoltageMeasurementInputPort;
    alias FastDcLinkVoltageOutputPort for X2CityContract_TractionControl::FastDcLinkVoltageOutputPort;
    alias FastDcLinkVoltageInputPort for X2CityContract_TractionControl::FastDcLinkVoltageInputPort;
    alias AcceleratorElectricalSignal for X2CityContract_AcceleratorSignalMeasurement::AcceleratorElectricalSignal;
    alias AcceleratorElectricalSignalInputPort for X2CityContract_AcceleratorSignalMeasurement::AcceleratorElectricalSignalInputPort;
    alias AcceleratorMeasurement for X2CityContract_AcceleratorSignalMeasurement::AcceleratorMeasurement;
    alias AcceleratorMeasurementOutputPort for X2CityContract_AcceleratorSignalMeasurement::AcceleratorMeasurementOutputPort;
    alias AcceleratorMeasurementInputPort for X2CityContract_AcceleratorSignalMeasurement::AcceleratorMeasurementInputPort;
    alias AcceleratorPosition for X2CityContract_AcceleratorPositionProcessing::AcceleratorPosition;
    alias AcceleratorPositionOutputPort for X2CityContract_AcceleratorPositionProcessing::AcceleratorPositionOutputPort;
    alias AcceleratorPositionInputPort for X2CityContract_AcceleratorPositionProcessing::AcceleratorPositionInputPort;
    alias AcceleratorHealthOutputPort for X2CityContract_AcceleratorPositionProcessing::AcceleratorHealthOutputPort;
    alias AcceleratorHealthInputPort for X2CityContract_AcceleratorPositionProcessing::AcceleratorHealthInputPort;
    alias AcceleratorSignalMeasurement for X2CityComponent_AcceleratorSignalMeasurement::AcceleratorSignalMeasurement;
    alias AcceleratorPositionProcessing for X2CityComponent_AcceleratorPositionProcessing::AcceleratorPositionProcessing;
    alias AcceleratorPositionIdentification for X2CityComponent_AcceleratorPositionIdentification::AcceleratorPositionIdentification;
    alias HallSignalsOutputPort for X2CityContract_MotorSignalMeasurement::HallSignalsOutputPort;
    alias HallSignalsInputPort for X2CityContract_MotorSignalMeasurement::HallSignalsInputPort;
    alias MotorPhaseElectricalOutputPort for X2CityContract_MotorSignalMeasurement::MotorPhaseElectricalOutputPort;
    alias MotorPhaseElectricalInputPort for X2CityContract_MotorSignalMeasurement::MotorPhaseElectricalInputPort;
    alias MotorPositionEstimation for X2CityComponent_MotorPositionEstimation::MotorPositionEstimation;
    alias MotorControl for X2CityComponent_MotorControl::MotorControl;
    alias MotorDriver for X2CityComponent_MotorDriver::MotorDriver;
    alias TractionControl for X2CityComponent_TractionControl::TractionControl;
    alias RiderSettingsRequest for X2CityContract_RidingControl::RiderSettingsRequest;
    alias RidingControl for X2CityComponent_RidingControl::RidingControl;
    alias RidingAuthority for X2CityContract_RidingControl::RidingAuthority;
    alias SignedWheelTorqueRequest for X2CityContract_RidingControl::SignedWheelTorqueRequest;
    alias ActualTractionOutput for X2CityContract_MotorControl::ActualTractionOutput;
    alias ElectricalBrakingState for X2CityContract_MotorControl::ElectricalBrakingState;
    alias QualifiedVehicleMotion for X2CityContract_MotorControl::QualifiedVehicleMotion;
    alias PhaseExcitationCommand for X2CityContract_MotorControl::PhaseExcitationCommand;
    alias RequestedPhaseVoltageVector for X2CityContract_MotorControl::RequestedPhaseVoltageVector;
    alias TractionStageEvidence for X2CityContract_MotorControl::TractionStageEvidence;
    alias TractionHardwareProtectionEvidence for X2CityContract_MotorControl::TractionHardwareProtectionEvidence;
    alias TractionConditionEvidence for X2CityContract_MotorControl::TractionConditionEvidence;
    alias TractionConditionCategory for X2CityContract_MotorControl::TractionConditionCategory;
    alias PhysicalMotorActuation for X2CityContract_MotorControl::PhysicalMotorActuation;
    alias ReportableErrorCodes for X2CityContract_RidingControl::ReportableErrorCodes;
    alias NormalLightRequest for X2CityContract_LightControl::NormalLightRequest;
    alias FrontLightMode for X2CityContract_LightControl::FrontLightMode;
    alias RearLightMode for X2CityContract_LightControl::RearLightMode;
    alias LightModes for X2CityContract_LightControl::LightModes;
    alias LightingPower for X2CityContract_LightPower::LightingPower;
    alias FrontIllumination for X2CityContract_LightControl::FrontIllumination;
    alias RearIllumination for X2CityContract_LightControl::RearIllumination;
    alias BatteryPower for X2CityContract_BatteryControl::BatteryPower;
    alias BatteryPowerPort for X2CityContract_BatteryControl::BatteryPowerPort;
    alias BatteryPowerInputPort for X2CityContract_BatteryControl::BatteryPowerInputPort;
    alias Octet for X2CityContract_BatteryControl::Octet;
    alias BmsRequestBytesOutputPort for X2CityContract_BatteryControl::BmsRequestBytesOutputPort;
    alias BmsRequestBytesInputPort for X2CityContract_BatteryControl::BmsRequestBytesInputPort;
    alias BmsResponseBytesOutputPort for X2CityContract_BatteryControl::BmsResponseBytesOutputPort;
    alias BmsResponseBytesInputPort for X2CityContract_BatteryControl::BmsResponseBytesInputPort;
    alias BatteryStatusOutputPort for X2CityContract_BatteryControl::BatteryStatusOutputPort;
    alias BatteryStatusInputPort for X2CityContract_BatteryControl::BatteryStatusInputPort;
    alias BatteryOperatingLimitsOutputPort for X2CityContract_BatteryControl::BatteryOperatingLimitsOutputPort;
    alias BatteryOperatingLimitsInputPort for X2CityContract_BatteryControl::BatteryOperatingLimitsInputPort;
    alias BatteryStateOfChargeOutputPort for X2CityContract_BatteryControl::BatteryStateOfChargeOutputPort;
    alias BatteryStateOfChargeInputPort for X2CityContract_BatteryControl::BatteryStateOfChargeInputPort;
    alias BatteryCurrentOutputPort for X2CityContract_BatteryControl::BatteryCurrentOutputPort;
    alias BatteryCurrentInputPort for X2CityContract_BatteryControl::BatteryCurrentInputPort;
    alias IfA003BatteryStatus for X2CityContract_BatteryControl::IfA003BatteryStatus;
    alias IfA003BatteryOperatingLimits for X2CityContract_BatteryControl::IfA003BatteryOperatingLimits;
    alias IfA003BatteryStateOfCharge for X2CityContract_BatteryControl::IfA003BatteryStateOfCharge;
    alias IfA003BatteryCurrent for X2CityContract_BatteryControl::IfA003BatteryCurrent;
    alias IfA010BatteryPower for X2CityContract_BatteryControl::IfA010BatteryPower;
    alias IfA010BatteryPowerSupply for X2CityContract_BatteryControl::IfA010BatteryPowerSupply;
    alias BatteryControl for X2CityComponent_BatteryControl::BatteryControl;
    alias BatteryAssembly for X2CityComponent_BatteryAssembly::BatteryAssembly;
    alias BatterySupervision for X2CityComponent_BatterySupervision::BatterySupervision;

    alias RiderSettingsRequestOutputPort for X2CityContract_RidingControl::RiderSettingsRequestOutputPort;
    alias RiderSettingsRequestInputPort for X2CityContract_RidingControl::RiderSettingsRequestInputPort;
    alias RidingAuthorityOutputPort for X2CityContract_RidingControl::RidingAuthorityOutputPort;
    alias RidingAuthorityInputPort for X2CityContract_RidingControl::RidingAuthorityInputPort;
    alias ReportableErrorCodesOutputPort for X2CityContract_RidingControl::ReportableErrorCodesOutputPort;
    alias WheelTorqueCommandOutputPort for X2CityContract_RidingControl::WheelTorqueCommandOutputPort;
    alias WheelTorqueCommandInputPort for X2CityContract_RidingControl::WheelTorqueCommandInputPort;
    alias ActualTractionOutputPort for X2CityContract_MotorControl::ActualTractionOutputPort;
    alias ActualTractionInputPort for X2CityContract_MotorControl::ActualTractionInputPort;
    alias ElectricalBrakingStateOutputPort for X2CityContract_MotorControl::ElectricalBrakingStateOutputPort;
    alias ElectricalBrakingStateInputPort for X2CityContract_MotorControl::ElectricalBrakingStateInputPort;
    alias QualifiedVehicleMotionOutputPort for X2CityContract_MotorControl::QualifiedVehicleMotionOutputPort;
    alias QualifiedVehicleMotionInputPort for X2CityContract_MotorControl::QualifiedVehicleMotionInputPort;
    alias PhaseExcitationCommandOutputPort for X2CityContract_MotorControl::PhaseExcitationCommandOutputPort;
    alias PhaseExcitationCommandInputPort for X2CityContract_MotorControl::PhaseExcitationCommandInputPort;
    alias TractionStageEvidenceOutputPort for X2CityContract_MotorControl::TractionStageEvidenceOutputPort;
    alias TractionStageEvidenceInputPort for X2CityContract_MotorControl::TractionStageEvidenceInputPort;
    alias TractionHardwareProtectionEvidenceOutputPort for X2CityContract_MotorControl::TractionHardwareProtectionEvidenceOutputPort;
    alias TractionHardwareProtectionEvidenceInputPort for X2CityContract_MotorControl::TractionHardwareProtectionEvidenceInputPort;
    alias TractionConditionEvidenceOutputPort for X2CityContract_MotorControl::TractionConditionEvidenceOutputPort;
    alias TractionConditionEvidenceInputPort for X2CityContract_MotorControl::TractionConditionEvidenceInputPort;
    alias PhysicalMotorActuationPort for X2CityContract_MotorControl::PhysicalMotorActuationPort;
    alias NormalLightRequestOutputPort for X2CityContract_LightControl::NormalLightRequestOutputPort;
    alias NormalLightRequestInputPort for X2CityContract_LightControl::NormalLightRequestInputPort;
    alias LightModesOutputPort for X2CityContract_LightControl::LightModesOutputPort;
    alias LightModesInputPort for X2CityContract_LightControl::LightModesInputPort;
    alias LightingPowerOutputPort for X2CityContract_LightPower::LightingPowerOutputPort;
    alias LightingPowerInputPort for X2CityContract_LightPower::LightingPowerInputPort;
    alias FrontIlluminationOutputPort for X2CityContract_LightControl::FrontIlluminationOutputPort;
    alias RearIlluminationOutputPort for X2CityContract_LightControl::RearIlluminationOutputPort;
    alias LightControl for X2CityComponent_LightControl::LightControl;
    alias LightPower for X2CityComponent_LightPower::LightPower;
    alias HMIControl for X2CityComponent_HmiControl::HMIControl;
    alias HmiDisplayRequestData for X2CityContract_HmiElectricalInterface::HmiDisplayRequestData;
    alias HmiControllerReportData for X2CityContract_HmiElectricalInterface::HmiControllerReportData;
    alias HmiDevicePort for X2CityContract_HmiElectricalInterface::HmiDevicePort;
    alias HmiPowerLockSignal for X2CityContract_HmiElectricalInterface::HmiPowerLockSignal;
    alias ControllerWakeSignal for X2CityContract_ComputeHardware::ControllerWakeSignal;
    alias ControllerWakeOutputPort for X2CityContract_ComputeHardware::ControllerWakeOutputPort;
    alias ControllerWakeInputPort for X2CityContract_ComputeHardware::ControllerWakeInputPort;
    alias IfA006ControllerWake for X2CityContract_ComputeHardware::IfA006ControllerWake;
    alias HmiPowerLockObservationState for X2CityContract_HmiControl::HmiPowerLockObservationState;
    alias HmiPowerLockObservation for X2CityContract_HmiControl::HmiPowerLockObservation;
    alias HmiPowerLockObservationOutputPort for X2CityContract_HmiControl::HmiPowerLockObservationOutputPort;
    alias HmiPowerLockObservationInputPort for X2CityContract_HmiControl::HmiPowerLockObservationInputPort;
    alias VehicleOperationRequestState for X2CityContract_HmiControl::VehicleOperationRequestState;
    alias VehicleOperationRequestQualification for X2CityContract_HmiControl::VehicleOperationRequestQualification;
    alias VehicleOperationRequest for X2CityContract_HmiControl::VehicleOperationRequest;
    alias VehicleOperationRequestOutputPort for X2CityContract_HmiControl::VehicleOperationRequestOutputPort;
    alias VehicleOperationRequestInputPort for X2CityContract_HmiControl::VehicleOperationRequestInputPort;
    alias IfA006HmiPowerLockObservation for X2CityContract_HmiControl::IfA006HmiPowerLockObservation;
    alias ComputeRuntimeInitialization for X2CityContract_ComputePlatform::ComputeRuntimeInitialization;
    alias ComputeRuntimeInitializationOutputPort for X2CityContract_ComputePlatform::ComputeRuntimeInitializationOutputPort;
    alias ComputeRuntimeInitializationInputPort for X2CityContract_ComputePlatform::ComputeRuntimeInitializationInputPort;
    alias ComputeSleepRequest for X2CityContract_ComputePlatform::ComputeSleepRequest;
    alias ComputeSleepRequestOutputPort for X2CityContract_ComputePlatform::ComputeSleepRequestOutputPort;
    alias ComputeSleepRequestInputPort for X2CityContract_ComputePlatform::ComputeSleepRequestInputPort;
    alias IfA006VehicleOperationRequest for X2CityContract_HmiControl::IfA006VehicleOperationRequest;
    alias IfA006ComputeRuntimeInitialization for X2CityContract_ComputePlatform::IfA006ComputeRuntimeInitialization;
    alias IfA006ComputeSleepRequest for X2CityContract_ComputePlatform::IfA006ComputeSleepRequest;

    interface def IfA005ActualTractionOutput {
        end producer:ActualTractionOutputPort;
        end consumer:ActualTractionInputPort;
        flow producer.payload to consumer.payload;
    }
    interface def IfA005QualifiedVehicleMotion {
        end producer:QualifiedVehicleMotionOutputPort;
        end consumer:QualifiedVehicleMotionInputPort;
        flow producer.payload to consumer.payload;
    }
    alias DriverInteraction for X2CityComponent_DriverInteraction::DriverInteraction;

    part def Traction { // LE-TRACTION
        part tractionControl:TractionControl;
        part motorPositionEstimation:MotorPositionEstimation;
        port ridingAuthorityIn:RidingAuthorityInputPort;
        port wheelTorqueCommandIn:WheelTorqueCommandInputPort;
        port qualifiedVehicleMotionOut:QualifiedVehicleMotionOutputPort;
        port actualTractionOutputOut:ActualTractionOutputPort;
        port electricalBrakingStateOut:ElectricalBrakingStateOutputPort;
        port motorPositionOut:MotorPositionOutputPort { doc /* Delivers the estimator's full electrical Position/Qualification composite to platform and Session fault supervision. */ }
        port hallSignalsIn:HallSignalsInputPort;
        port motorPhaseElectricalIn:MotorPhaseElectricalInputPort;
        port qualifiedTemperatureOut:QualifiedTemperatureOutputPort;
        port fastDcLinkVoltageOut:FastDcLinkVoltageOutputPort;
        port tractionConditionEvidenceOut:TractionConditionEvidenceOutputPort;
        flow ridingAuthorityToTractionControl from ridingAuthorityIn.payload to tractionControl.ridingAuthorityIn.payload;
        flow wheelTorqueCommandToTractionControl from wheelTorqueCommandIn.payload to tractionControl.wheelTorqueCommandIn.payload;
        flow hallSignalsToMotorPositionEstimation from hallSignalsIn.hallSignals to motorPositionEstimation.hallSignalsIn.hallSignals;
        flow motorPhaseElectricalToMotorPositionEstimation from motorPhaseElectricalIn.motorPhaseElectrical to motorPositionEstimation.motorPhaseElectricalIn.motorPhaseElectrical;
        interface motorPositionToTractionControl : X2CityContract_MotorPositionProcessing::IfA005MotorPosition
            connect motorPositionEstimation.motorPositionOut to tractionControl.motorPositionIn;
        interface phaseCurrentToTractionControl : X2CityContract_MotorPositionProcessing::IfA005PhaseCurrentMeasurements
            connect motorPositionEstimation.phaseCurrentOut to tractionControl.phaseCurrentIn;
        flow motorPositionFromEstimation from motorPositionEstimation.motorPositionOut.motorPosition to motorPositionOut.motorPosition;
        flow qualifiedTemperatureFromTractionControl from tractionControl.qualifiedTemperatureOut.payload to qualifiedTemperatureOut.payload;
        flow fastDcLinkVoltageFromTractionControl from tractionControl.fastDcLinkVoltageOut.payload to fastDcLinkVoltageOut.payload;
        flow localConditionFromTractionControl from tractionControl.tractionConditionEvidenceOut.payload to tractionConditionEvidenceOut.payload;
        flow qualifiedMotionFromTractionControl from tractionControl.qualifiedVehicleMotionOut.payload to qualifiedVehicleMotionOut.payload;
        flow actualOutputFromTractionControl from tractionControl.actualTractionOutputOut.payload to actualTractionOutputOut.payload;
        flow electricalBrakingFromTractionControl from tractionControl.electricalBrakingStateOut.payload to electricalBrakingStateOut.payload;
    }





    alias ComputePlatform for X2CityComponent_ComputePlatform::ComputePlatform;
    alias ComputeHardware for X2CityComponent_ComputeHardware::ComputeHardware;
    alias Platform for X2CityComponent_Platform::Platform;

    part def X2CityMCU { // LE-EPCS
        part ridingControl:RidingControl { doc /* LE-RIDING System composite containing the riding-policy and shared-current-coordination software leaves; routes their interfaces. */ }
        part driverInteraction:DriverInteraction;
        part traction:Traction;
        part batteryControl:BatteryControl { doc /* Removable BatteryAssembly and vehicle-host BatterySupervision composite. */ }
        part controlUnit:ControlUnit;
        part lightControl:LightControl;
        bind traction.tractionControl.motorDriver = controlUnit.motorDriver;
        allocate batteryControl.batterySupervision to controlUnit.computePlatform;
        allocate ridingControl.ridingPolicy to controlUnit.computePlatform;
        allocate ridingControl.currentConsumptionCoordination to controlUnit.computePlatform;
        allocate driverInteraction.hmiControl.hmiInformationProcessing to controlUnit.computePlatform;
        allocate driverInteraction.accelerator.positionProcessing to controlUnit.computePlatform;
        allocate driverInteraction.mechanicalBrakeDetection.stateIdentification to controlUnit.computePlatform;
        allocate traction.motorPositionEstimation.positionProcessing to controlUnit.computePlatform;
        allocate traction.motorPositionEstimation.signalMeasurement to controlUnit.motorDriver { doc /* The motor-driver board contributes physical Hall capture; this is a partial hardware contribution, not sole hosting or ownership of the signal-measurement function. */ }
        allocate traction.motorPositionEstimation.signalMeasurement to controlUnit.computePlatform { doc /* MCU ADC and Hall-capture resources contribute to signal measurement; this is a partial hardware contribution, not sole hosting or ownership of the function. */ }
        allocate traction.tractionControl.motorControl to controlUnit.computePlatform;
        allocate lightControl.lightModeSelection to controlUnit.computePlatform;
        allocate controlUnit.computePlatform.platform to controlUnit.computePlatform;
        interface batteryPowerToControlUnit : IfA010BatteryPower
            connect batteryControl.batteryPower to controlUnit.batteryPower;
        interface lightingSupplyToLightControl : IfA010LightingSupplyPower
            connect controlUnit.lightingSupplyPowerOut to lightControl.lightingSupplyPowerIn;
        interface displayPowerFromBattery : IfA010BatteryPowerSupply
            connect batteryControl.batteryPower to driverInteraction.displayPowerIn;
        interface controllerWakeToCompute : IfA006ControllerWake
            connect driverInteraction.controllerWakeOut to controlUnit.computePlatform.controllerWakeIn;
        interface vehicleOperationRequestToRidingControl : IfA006VehicleOperationRequest
            connect driverInteraction.vehicleOperationRequestOut to ridingControl.vehicleOperationRequestIn;
        interface computeRuntimeInitializationToRidingControl : IfA006ComputeRuntimeInitialization
            connect controlUnit.computePlatform.runtimeInitializationOut to ridingControl.runtimeInitializationIn;
        interface ridingControlSleepRequestToCompute : IfA006ComputeSleepRequest
            connect ridingControl.sleepRequestOut to controlUnit.computePlatform.sleepRequestIn;
        interface motorPositionToPlatform : X2CityContract_MotorPositionProcessing::IfA005MotorPosition
            connect traction.motorPositionOut to controlUnit.computePlatform.platform.motorPositionIn;
        interface motorPositionToRidingControl : X2CityContract_MotorPositionProcessing::IfA005MotorPosition
            connect traction.motorPositionOut to ridingControl.motorPositionIn;
        interface brakeToRidingControl : X2CityContract_BrakeStateIdentification::IfA001BrakeLeverState
            connect driverInteraction.brakeLeverStateOut to ridingControl.brakeLeverStateIn;
        interface brakeToLightControl : X2CityContract_BrakeStateIdentification::IfA001BrakeLeverState
            connect driverInteraction.brakeLeverStateOut to lightControl.brakeLeverStateIn;
        interface brakeHealthToPlatform : X2CityContract_BrakeStateIdentification::IfA008BrakeHealth
            connect driverInteraction.brakeHealthOut to controlUnit.computePlatform.platform.brakeHealthIn;
        interface temperatureToRidingControl : X2CityContract_TractionControl::IfA008QualifiedTemperature
            connect traction.qualifiedTemperatureOut to ridingControl.qualifiedTemperatureIn;
        interface temperatureToPlatform : X2CityContract_TractionControl::IfA008QualifiedTemperature
            connect traction.qualifiedTemperatureOut to controlUnit.computePlatform.platform.qualifiedTemperatureIn;
        interface fastDcLinkVoltageToPlatform : X2CityContract_TractionControl::IfA008FastDcLinkVoltage
            connect traction.fastDcLinkVoltageOut to controlUnit.computePlatform.platform.fastDcLinkVoltageIn;
        interface tractionConditionToRidingControl : X2CityContract_MotorControl::IfA005TractionConditionEvidence
            connect traction.tractionConditionEvidenceOut to ridingControl.tractionConditionEvidenceIn;
        interface ridingAuthorityToTraction : X2CityContract_RidingControl::IfA004RidingAuthority
            connect ridingControl.ridingAuthorityOut to traction.ridingAuthorityIn;
        interface wheelTorqueCommandToTraction : X2CityContract_RidingControl::IfA004WheelTorqueCommand
            connect ridingControl.wheelTorqueCommandOut to traction.wheelTorqueCommandIn;
        interface acceleratorToRidingControl : X2CityContract_AcceleratorPositionProcessing::IfA001AcceleratorPosition
            connect driverInteraction.acceleratorPositionOut to ridingControl.acceleratorPositionIn;
        interface vehicleMotionToRidingControl : X2CityContract_MotorControl::IfA005QualifiedVehicleMotion
            connect traction.qualifiedVehicleMotionOut to ridingControl.qualifiedVehicleMotionIn;
        interface settingsToRidingControl : X2CityContract_RidingControl::IfA002RiderSettingsRequest
            connect driverInteraction.ridingSettingsOut to ridingControl.hmiRiderSettingsRequestIn;
        interface batteryStatusToRidingControl : X2CityContract_BatteryControl::IfA003BatteryStatus
            connect batteryControl.batteryStatusOut to ridingControl.batteryStatusIn;
        interface batteryLimitsToRidingControl : X2CityContract_BatteryControl::IfA003BatteryOperatingLimits
            connect batteryControl.batteryOperatingLimitsOut to ridingControl.batteryOperatingLimitsIn;
        interface actualTractionOutputToRidingControl : X2CityContract_MotorControl::IfA005ActualTractionOutput
            connect traction.actualTractionOutputOut to ridingControl.actualTractionOutputIn;
    }

    // EPCS assembly used for realization binding; supplied BMW mechanics and performance conditions are external qualification context.
    part def ProjectVehicleModel {
        part epcs:X2CityMCU;
    }

    // The selected detailed vehicle binds this System reference to the one MotorControl pilot
    // occurrence; System flows retain their logical IF ownership and do not add a live bridge.
    ref part x2CityVehicle:ProjectVehicleModel;

    // IF-A-001: qualified rider inputs and traction-owned motion feed RidingControl once.
    flow ifA001AcceleratorToRidingControl from x2CityVehicle.epcs.driverInteraction.acceleratorPositionOut.acceleratorPosition to x2CityVehicle.epcs.ridingControl.acceleratorPositionIn.acceleratorPosition;
    flow ifA001VehicleMotionToRidingControl from x2CityVehicle.epcs.traction.qualifiedVehicleMotionOut.payload to x2CityVehicle.epcs.ridingControl.qualifiedVehicleMotionIn.payload;
    flow ifA001AcceleratorToPlatform from x2CityVehicle.epcs.driverInteraction.acceleratorHealthOut.qualification to x2CityVehicle.epcs.controlUnit.computePlatform.platform.acceleratorHealthIn.qualification;

    // IF-A-002: HMI settings request remains qualified; active settings are internal RidingControl state.
    interface ifA002HmiToRidingControl : X2CityContract_RidingControl::IfA002RiderSettingsRequest
        connect x2CityVehicle.epcs.driverInteraction.ridingSettingsOut to x2CityVehicle.epcs.ridingControl.hmiRiderSettingsRequestIn;

    // IF-A-003: RidingControl receives battery evidence directly; HMI retains its separate SOC/current observations.
    interface ifA003BatteryStatusToRidingControl : IfA003BatteryStatus
        connect x2CityVehicle.epcs.batteryControl.batteryStatusOut to x2CityVehicle.epcs.ridingControl.batteryStatusIn;
    interface ifA003LimitsToRidingControl : IfA003BatteryOperatingLimits
        connect x2CityVehicle.epcs.batteryControl.batteryOperatingLimitsOut to x2CityVehicle.epcs.ridingControl.batteryOperatingLimitsIn;
    interface ifA003SocToHmi : IfA003BatteryStateOfCharge
        connect x2CityVehicle.epcs.batteryControl.stateOfChargeOut to x2CityVehicle.epcs.driverInteraction.stateOfChargeIn;
    interface ifA003CurrentToHmi : IfA003BatteryCurrent
        connect x2CityVehicle.epcs.batteryControl.batteryCurrentOut to x2CityVehicle.epcs.driverInteraction.batteryCurrentIn;
    interface ifA003CurrentToRidingControl : IfA003BatteryCurrent
        connect x2CityVehicle.epcs.batteryControl.batteryCurrentOut to x2CityVehicle.epcs.ridingControl.batteryCurrentIn;

    // IF-A-004: independent RidingControl authority and signed demand reach Traction as separate outputs.
    flow ifA004Authority from x2CityVehicle.epcs.ridingControl.ridingAuthorityOut.payload to x2CityVehicle.epcs.traction.ridingAuthorityIn.payload;
    flow ifA004WheelTorqueCommand from x2CityVehicle.epcs.ridingControl.wheelTorqueCommandOut.payload to x2CityVehicle.epcs.traction.wheelTorqueCommandIn.payload;

    // IF-A-005: traction feedback reaches RidingControl once and HMI's motion view remains separate.
    flow ifA005TractionToRidingControl from x2CityVehicle.epcs.traction.actualTractionOutputOut.payload to x2CityVehicle.epcs.ridingControl.actualTractionOutputIn.payload;
    interface ifA005VehicleMotionToHmi : IfA005QualifiedVehicleMotion
        connect x2CityVehicle.epcs.traction.qualifiedVehicleMotionOut to x2CityVehicle.epcs.driverInteraction.vehicleMotionIn;
    interface ifA005ElectricalBrakingToLightControl : IfA005ElectricalBrakingState
        connect x2CityVehicle.epcs.traction.electricalBrakingStateOut to x2CityVehicle.epcs.lightControl.electricalBrakingStateIn;

    // IF-A-006: RidingControl supplies current reportable codes; HMI cycles and encodes them.
    interface ifA006ReportableErrorCodesToHmi : X2CityContract_RidingControl::IfA006ReportableErrorCodes
        connect x2CityVehicle.epcs.ridingControl.reportableErrorCodesOut to x2CityVehicle.epcs.driverInteraction.reportableErrorCodesIn;
    interface ifA006HmiToLightControl : IfA006NormalLightRequest
        connect x2CityVehicle.epcs.driverInteraction.runningLightStateOut to x2CityVehicle.epcs.lightControl.runningLightStateIn;
}

package X2CityComponent_X2CityMCU {
    private import X2CitySharedContracts::*;
    private import X2CityComponent_RidingControl::*;
    private import X2CityContract_HmiControl::*;
    private import X2CityComponent_DriverInteraction::*;
    private import X2CityComponent_Traction::*;
    private import X2CityComponent_BatteryControl::*;
    private import X2CityComponent_ControlUnit::*;
    private import X2CityContract_BatteryControl::*;
    private import X2CityComponent_LightControl::*;
    private import X2CityContract_ControlUnit::*;
    private import X2CityContract_MotorControl::*;
    private import X2CityContract_MotorPositionProcessing::*;
    private import X2CityContract_TractionControl::*;
    private import X2CityContract_BrakeStateIdentification::*;
    private import X2CityComponent_ComputePlatform::*;
    private import X2CityContract_ComputePlatform::*;
    private import X2CityContract_ComputeHardware::*;
    private import X2CityContract_RidingControl::*;
    private import X2CityContract_LightControl::*;
    private import X2CityContract_AcceleratorPositionProcessing::*;
    part def X2CityMCU { // LE-EPCS
        /* Composes RidingControl, rider interaction, traction-owned measurement/qualification, battery, energy, lighting and compute components. */
        part ridingControl:RidingControl;
        part driverInteraction:DriverInteraction;
        part traction:Traction;
        part batteryControl:BatteryControl { doc /* Removable pack and vehicle-host battery supervision composite. */ }
        part controlUnit:ControlUnit;
        part lightControl:LightControl;
        bind traction.tractionControl.motorDriver = controlUnit.motorDriver;
        allocate batteryControl.batterySupervision to controlUnit.computePlatform;
        allocate ridingControl.ridingPolicy to controlUnit.computePlatform;
        allocate ridingControl.currentConsumptionCoordination to controlUnit.computePlatform;
        allocate driverInteraction.hmiControl.hmiInformationProcessing to controlUnit.computePlatform;
        allocate driverInteraction.accelerator.positionProcessing to controlUnit.computePlatform;
        allocate driverInteraction.mechanicalBrakeDetection.stateIdentification to controlUnit.computePlatform;
        allocate traction.motorPositionEstimation.positionProcessing to controlUnit.computePlatform;
        allocate traction.motorPositionEstimation.signalMeasurement to controlUnit.motorDriver { doc /* The motor-driver board contributes physical Hall capture; this is a partial hardware contribution, not sole hosting or ownership of the signal-measurement function. */ }
        allocate traction.motorPositionEstimation.signalMeasurement to controlUnit.computePlatform { doc /* MCU ADC and Hall-capture resources contribute to signal measurement; this is a partial hardware contribution, not sole hosting or ownership of the function. */ }
        allocate traction.tractionControl.motorControl to controlUnit.computePlatform;
        allocate lightControl.lightModeSelection to controlUnit.computePlatform;
        allocate controlUnit.computePlatform.platform to controlUnit.computePlatform;
        interface batteryPowerToControlUnit : IfA010BatteryPower
            connect batteryControl.batteryPower to controlUnit.batteryPower;
        interface lightingSupplyToLightControl : IfA010LightingSupplyPower
            connect controlUnit.lightingSupplyPowerOut to lightControl.lightingSupplyPowerIn;
        interface displayPowerFromBattery : IfA010BatteryPowerSupply
            connect batteryControl.batteryPower to driverInteraction.displayPowerIn;
        interface controllerWakeToCompute : IfA006ControllerWake
            connect driverInteraction.controllerWakeOut to controlUnit.computePlatform.controllerWakeIn;
        interface vehicleOperationRequestToRidingControl : IfA006VehicleOperationRequest
            connect driverInteraction.vehicleOperationRequestOut to ridingControl.vehicleOperationRequestIn;
        interface computeRuntimeInitializationToRidingControl : IfA006ComputeRuntimeInitialization
            connect controlUnit.computePlatform.runtimeInitializationOut to ridingControl.runtimeInitializationIn;
        interface ridingControlSleepRequestToCompute : IfA006ComputeSleepRequest
            connect ridingControl.sleepRequestOut to controlUnit.computePlatform.sleepRequestIn;
        interface motorPositionToPlatform : IfA005MotorPosition
            connect traction.motorPositionOut to controlUnit.computePlatform.platform.motorPositionIn;
        interface motorPositionToRidingControl : IfA005MotorPosition
            connect traction.motorPositionOut to ridingControl.motorPositionIn;
        interface brakeToRidingControl : IfA001BrakeLeverState
            connect driverInteraction.brakeLeverStateOut to ridingControl.brakeLeverStateIn;
        interface brakeToLightControl : IfA001BrakeLeverState
            connect driverInteraction.brakeLeverStateOut to lightControl.brakeLeverStateIn;
        interface brakeHealthToPlatform : IfA008BrakeHealth
            connect driverInteraction.brakeHealthOut to controlUnit.computePlatform.platform.brakeHealthIn;
        interface acceleratorToRidingControl : IfA001AcceleratorPosition
            connect driverInteraction.acceleratorPositionOut to ridingControl.acceleratorPositionIn;
        interface acceleratorHealthToPlatform : IfA008AcceleratorHealth
            connect driverInteraction.acceleratorHealthOut to controlUnit.computePlatform.platform.acceleratorHealthIn;
        interface settingsToRidingControl : IfA002RiderSettingsRequest
            connect driverInteraction.ridingSettingsOut to ridingControl.hmiRiderSettingsRequestIn;
        interface reportableErrorCodesToDriverInteraction : IfA006ReportableErrorCodes
            connect ridingControl.reportableErrorCodesOut to driverInteraction.reportableErrorCodesIn;
        interface ridingAuthorityToTraction : X2CityContract_RidingControl::IfA004RidingAuthority
            connect ridingControl.ridingAuthorityOut to traction.ridingAuthorityIn;
        interface wheelTorqueCommandToTraction : X2CityContract_RidingControl::IfA004WheelTorqueCommand
            connect ridingControl.wheelTorqueCommandOut to traction.wheelTorqueCommandIn;
        interface normalLightToLightControl : IfA006NormalLightRequest
            connect driverInteraction.runningLightStateOut to lightControl.runningLightStateIn;
        interface lightingAvailabilityToLightControl : IfA006LightingAvailability
            connect ridingControl.lightingAvailabilityOut to lightControl.lightingAvailabilityIn;
        interface stateOfChargeToDriverInteraction : IfA003BatteryStateOfCharge
            connect batteryControl.stateOfChargeOut to driverInteraction.stateOfChargeIn;
        interface batteryCurrentToDriverInteraction : IfA003BatteryCurrent
            connect batteryControl.batteryCurrentOut to driverInteraction.batteryCurrentIn;
        interface vehicleMotionToDriverInteraction : IfA005QualifiedVehicleMotion
            connect traction.qualifiedVehicleMotionOut to driverInteraction.vehicleMotionIn;
        interface vehicleMotionToRidingControl : X2CityContract_MotorControl::IfA005QualifiedVehicleMotion
            connect traction.qualifiedVehicleMotionOut to ridingControl.qualifiedVehicleMotionIn;
        interface temperatureToRidingControl : IfA008QualifiedTemperature
            connect traction.qualifiedTemperatureOut to ridingControl.qualifiedTemperatureIn;
        interface temperatureToPlatform : IfA008QualifiedTemperature
            connect traction.qualifiedTemperatureOut to controlUnit.computePlatform.platform.qualifiedTemperatureIn;
        interface fastDcLinkVoltageToPlatform : IfA008FastDcLinkVoltage
            connect traction.fastDcLinkVoltageOut to controlUnit.computePlatform.platform.fastDcLinkVoltageIn;
        interface tractionConditionToRidingControl : IfA005TractionConditionEvidence
            connect traction.tractionConditionEvidenceOut to ridingControl.tractionConditionEvidenceIn;
        interface actualTractionOutputToRidingControl : IfA005ActualTractionOutput
            connect traction.actualTractionOutputOut to ridingControl.actualTractionOutputIn;
        interface batteryStatusToRidingControl : IfA003BatteryStatus
            connect batteryControl.batteryStatusOut to ridingControl.batteryStatusIn;
        interface batteryLimitsToRidingControl : IfA003BatteryOperatingLimits
            connect batteryControl.batteryOperatingLimitsOut to ridingControl.batteryOperatingLimitsIn;
    }
}
