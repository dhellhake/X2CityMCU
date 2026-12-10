package X2CitySpecification_ControlUnit_Requirements {
    private import X2CityComponent_ControlUnit::ControlUnit;
    private import RequirementTypes::*;

    requirement <'REQ-SYS-CU-001'> selectedControlUnitComposition : SystemRequirement {
        doc /*
            Original source: control-unit owner decision, 2026-11-04.
            Original target: LE-CONTROL-UNIT.
            Original type: System Requirement.
            Status: Draft.
            Derived from / governing architecture: selected ControlUnit integration and project-level board
            selection. Child allocations: [REQ-SYS-CMP-002](../ComputePlatform/Specification/Requirements.sysml),
            [REQ-SYS-TRQHW-001](../MotorDriver/Specification/Requirements.sysml),
            [REQ-SYS-APS-001](../AuxiliaryPowerSupply/Specification/Requirements.sysml),
            [REQ-SYS-APS-002](../AuxiliaryPowerSupply/Specification/Requirements.sysml).
            Planned verification / remaining gate: `I`, `A`, `T-SYS`: inspect the selected integration
            configuration for the three required responsibilities and common-housing/selected-board
            configuration. Housing implementation, board compatibility, interfaces and electrical acceptance
            remain open; this requirement does not select detailed construction.
        */
        subject owner:ControlUnit =
            X2CitySystemArchitecture::x2CityVehicle.epcs.controlUnit;
        require X2CitySpecification_ComputePlatform_Requirements::computeElectricalPowerSupply;
        require X2CitySpecification_MotorDriver_Requirements::tractionBridgeAndStageEvidence;
        require X2CitySpecification_AuxiliaryPowerSupply_Requirements::nominalControllerSupply;
        require X2CitySpecification_AuxiliaryPowerSupply_Requirements::nominalLightingSupply;
        require constraint {
            doc /*
                ControlUnit shall integrate MotorDriver, ComputePlatform and AuxiliaryPowerSupply
                within one common housing.
            */
        }
    }
    satisfy selectedControlUnitComposition by X2CitySystemArchitecture::x2CityVehicle.epcs.controlUnit;
}
