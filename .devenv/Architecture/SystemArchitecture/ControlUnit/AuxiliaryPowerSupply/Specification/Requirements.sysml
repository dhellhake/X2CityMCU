package X2CitySpecification_AuxiliaryPowerSupply_Requirements {
    private import X2CityComponent_AuxiliaryPowerSupply::AuxiliaryPowerSupply;
    private import RequirementTypes::*;

    requirement <'REQ-SYS-APS-001'> nominalControllerSupply : AbstractHardwareRequirement {
        doc /*
            Original source: control-unit owner decision, 2026-11-04.
            Original target: LE-AUXILIARY-POWER-SUPPLY.
            Original type: Abstract Hardware Requirement.
            Status: Draft.
            Derived from: [REQ-SYS-CU-001](../../Specification/Requirements.sysml); selected controller
            integration.
            Planned verification / remaining gate: `I`, `A`, `T-HW`, `T-SYS`: trace the battery-derived
            supply path and characterize nominal output and load behavior at the selected configuration.
            Output tolerance, current capacity, input envelope, protection, startup and sleep/wake availability
            remain explicit derivation and acceptance gates; none is claimed validated here.
        */
        subject owner:AuxiliaryPowerSupply =
            X2CitySystemArchitecture::x2CityVehicle.epcs.controlUnit.auxiliaryPowerSupply;
        require constraint {
            doc /*
                AuxiliaryPowerSupply shall provide nominal 5 V for ComputePlatform from
                batteryPowerIn at controllerSupplyPowerOut.
            */
        }
    }
    satisfy nominalControllerSupply by X2CitySystemArchitecture::x2CityVehicle.epcs.controlUnit.auxiliaryPowerSupply;

    requirement <'REQ-SYS-APS-002'> nominalLightingSupply : AbstractHardwareRequirement {
        doc /*
            Original source: control-unit owner decision, 2026-11-04.
            Original target: LE-AUXILIARY-POWER-SUPPLY.
            Original type: Abstract Hardware Requirement.
            Status: Draft.
            Derived from: [REQ-SYS-CU-001](../../Specification/Requirements.sysml); selected lighting
            integration.
            Planned verification / remaining gate: `I`, `A`, `T-HW`, `T-SYS`: trace the battery-derived
            supply path and characterize nominal output and lighting load behavior at the selected
            configuration. Output tolerance, current capacity, input envelope, protection, availability and
            physical acceptance remain explicit derivation and acceptance gates; none is claimed validated.
        */
        subject owner:AuxiliaryPowerSupply =
            X2CitySystemArchitecture::x2CityVehicle.epcs.controlUnit.auxiliaryPowerSupply;
        require constraint {
            doc /*
                AuxiliaryPowerSupply shall provide nominal 12 V for lighting from batteryPowerIn
                at lightingSupplyPowerOut.
            */
        }
    }
    satisfy nominalLightingSupply by X2CitySystemArchitecture::x2CityVehicle.epcs.controlUnit.auxiliaryPowerSupply;

}
