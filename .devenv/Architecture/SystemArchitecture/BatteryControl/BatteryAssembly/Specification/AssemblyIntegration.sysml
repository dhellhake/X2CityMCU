package X2CitySpecification_BatteryAssembly_AssemblyIntegration {
    private import X2CityComponent_BatteryAssembly::*;
    private import RequirementTypes::*;

    requirement <'REQ-SYS-BATASM-001'> removablePackIntegration : SystemRequirement {
        doc /*
            Status: Draft. Current amendment: 2026-11-02.
            Historical status: Approved.
            Historical approval: Approved by Dominik (project owner), 2026-10-31. Allocation: LE-BATTERY-ASSEMBLY.
            Parent: REQ-SYS-BAT-002. Sources: REQ-SYS-CELL-001; BAT-001; modeled cell-bank power, group-tap and
            thermal-observation interfaces.
            Planned verification: I, A. Inspect and trace the contained Cells-to-Bms connections for cell-bank
            power, each series-group tap, and available pack thermal observations; distinguish these internal
            links from the external batteryPower boundary.
            Open: electrical compatibility, protection coverage and physical integration acceptance remain
            under OI-041/045/049/061.
        */
        subject assembly:BatteryAssembly =
            X2CitySystemArchitecture::x2CityVehicle.epcs.batteryControl.batteryAssembly;
        require constraint {
            doc /*
                BatteryAssembly shall connect its contained Cells and Bms through cell-bank power, all fourteen
                series-group taps and available pack thermal observations.
            */
        }
    }
    satisfy removablePackIntegration by
        X2CitySystemArchitecture::x2CityVehicle.epcs.batteryControl.batteryAssembly;

    requirement <'REQ-SYS-BATASM-002'> protectedPackPowerConnection : SystemRequirement {
        doc /*
            Status: Draft. Current amendment: 2026-11-02.
            Parent: REQ-SYS-BAT-002. Source: REQ-SYS-BATASM-001 split; modeled protected pack-power interface.
            Planned verification: I, A. Trace external batteryPower to the protected pack-power path provided
            by the contained Bms, and distinguish that boundary connection from internal Cells-to-Bms links.
            Open: electrical compatibility, protection coverage and physical integration acceptance remain
            under OI-041/045/049/061.
        */
        subject assembly:BatteryAssembly =
            X2CitySystemArchitecture::x2CityVehicle.epcs.batteryControl.batteryAssembly;
        require constraint {
            doc /*
                BatteryAssembly shall connect its external batteryPower port to the protected pack-power path
                provided by its contained Bms.
            */
        }
    }
    satisfy protectedPackPowerConnection by
        X2CitySystemArchitecture::x2CityVehicle.epcs.batteryControl.batteryAssembly;
}
