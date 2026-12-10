package X2CitySpecification_ComputePlatform_Requirements {
    private import X2CityComponent_ComputePlatform::ComputePlatform;
    private import RequirementTypes::*;

    requirement <'REQ-SYS-CMP-002'> computeElectricalPowerSupply : SystemRequirement {
        doc /*
            Original source: .devenv/Architecture/SystemArchitecture/Compute/Compute.md#req-sys-cmp-002
            (line 54).
            Original target: LE-COMPUTE; current target: ComputePlatform (LE-COMPUTE).
            Original type: System Requirement.
            Status: Draft.
            ID: <a id="req-sys-cmp-002"></a>`REQ-SYS-CMP-002` **Draft — 2026-10-05**
            Original obligation column: Requirement
            Derived from / governing contract:
            [REQ-SYS-ENE-001](../../../Specification/EnergyAndProtection.sysml);
            [REQ-SYS-APS-001](../../AuxiliaryPowerSupply/Specification/Requirements.sysml), `IF-EPCS-010`.
            Derived from: [REQ-SYS-CU-001](../../Specification/Requirements.sysml).
            Planned verification / remaining gate: `I`, `A`, `T-HW`, `T-SYS`: trace the nominal 5 V
            controller-supply path from AuxiliaryPowerSupply through ControlUnit to ComputePlatform and
            characterize compatibility and powered/unpowered behavior for the selected configuration.
            Rail tolerance, load capacity, protection, and physical acceptance remain open.
        */
        subject owner:ComputePlatform =
            X2CitySystemArchitecture::x2CityVehicle.epcs.controlUnit.computePlatform;
        require constraint {
            doc /*
                `ComputePlatform` shall receive nominal 5 V controller supply from the EPCS
                `ControlUnit.auxiliaryPowerSupply` through `controllerSupplyPowerIn` for operation of the
                controller hardware.
            */
        }
    }
    satisfy computeElectricalPowerSupply by X2CitySystemArchitecture::x2CityVehicle.epcs.controlUnit.computePlatform;

}
