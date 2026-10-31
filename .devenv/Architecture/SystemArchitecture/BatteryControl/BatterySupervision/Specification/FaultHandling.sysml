package X2CitySpecification_BatterySupervision_FaultHandling {
    private import X2CityComponent_BatterySupervision::*;
    private import RequirementTypes::*;

    requirement <'REQ-SYS-BATSUP-017'> batteryFaultRecognition : AbstractSoftwareRequirement {
        doc /*
            Status: Draft. Current amendment: 2026-10-31.
            Historical status: Approved.
            Historical approval: Approved by Dominik (project owner), 2026-10-31. Allocation: LE-BATTERY-SUPERVISION; software realization pending.
            Parent(s): [REQ-SYS-BMS-007](../../Specification/StartupAndClassification.sysml);
            [REQ-SYS-BMS-010](../../Specification/Reporting.sysml).
            Sources: FLT-005/006, BMS-007 and startup mismatch.
            Verify: T-SW/T-SYS actual BMS thermal and other faults and accepted mismatch without added
            debounce. Evidence / open: Current fault gating follows BATSUP-019.
        */
        subject supervision:BatterySupervision =
            X2CitySystemArchitecture::x2CityVehicle.epcs.batteryControl.batterySupervision;
        require constraint {
            doc /*
                BatterySupervision shall recognize a battery fault immediately upon an accepted actual
                BMS-reported fault, including a BMS thermal fault, or a current startup version or group-count mismatch from the latest accepted Basic
                response. The fault clears when the corresponding current cause clears.
            */
        }
    }
    satisfy batteryFaultRecognition by
        X2CitySystemArchitecture::x2CityVehicle.epcs.batteryControl.batterySupervision;

    requirement <'REQ-SYS-BATSUP-019'> batteryCurrentFaultEffect : AbstractSoftwareRequirement {
        doc /*
            Status: Draft. Current amendment: 2026-10-31.
            Historical status: Approved.
            Historical approval: Approved by Dominik (project owner), 2026-10-31. Allocation: LE-BATTERY-SUPERVISION; software realization pending.
            Parent(s): [REQ-SYS-BMS-007](../../Specification/StartupAndClassification.sysml).
            Sources: FLT-005/006, BMS-007 and TMP-001/002.
            Verify: T-SW/T-SYS current fault assertion and clearing, source and path recovery, and independently
            qualified measurements and branches. Evidence / open: Independent valid measurement qualification follows BMSIF.
        */
        subject supervision:BatterySupervision =
            X2CitySystemArchitecture::x2CityVehicle.epcs.batteryControl.batterySupervision;
        require constraint {
            doc /*
                While any current fault under REQ-SYS-BATSUP-017, REQ-SYS-BATSUP-022 or
                REQ-SYS-BATSUP-023 is present, BatterySupervision shall publish both operating branches
                unqualified with effective current limits zero. Once all such current faults clear, it shall
                automatically assess each branch independently using its currently qualified inputs and
                applicable path and capability criteria. A historical fault alone shall not prevent qualification.
            */
        }
    }
    satisfy batteryCurrentFaultEffect by
        X2CitySystemArchitecture::x2CityVehicle.epcs.batteryControl.batterySupervision;

    requirement <'REQ-SYS-BATSUP-023'> cyclicRequiredEvidenceFault : AbstractSoftwareRequirement {
        doc /*
            Status: Draft. Current amendment: 2026-10-31.
            Historical status: Approved.
            Historical approval: Approved by Dominik (project owner), 2026-10-31. Allocation: LE-BATTERY-SUPERVISION; software realization pending.
            Parent: [REQ-SYS-BMS-007](../../Specification/StartupAndClassification.sysml). Sources: FLT-005/006 and BMSIF-010 field
            expiry.
            Verify: T-SW/T-SYS qualified field expiry, rejected frames and optional-field loss. Open:
            OI-041/061 and WS-OI-018/019.
        */
        subject supervision:BatterySupervision =
            X2CitySystemArchitecture::x2CityVehicle.epcs.batteryControl.batterySupervision;
        require constraint {
            doc /*
                After a required cyclic field has qualified, BatterySupervision shall recognize a
                battery-information fault while that field is expired under BMSIF-010; it shall clear this cause
                when newly accepted relevant evidence requalifies the field.
            */
        }
    }
    satisfy cyclicRequiredEvidenceFault by
        X2CitySystemArchitecture::x2CityVehicle.epcs.batteryControl.batterySupervision;
}
