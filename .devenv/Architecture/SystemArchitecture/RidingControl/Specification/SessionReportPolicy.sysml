package X2CitySpecification_RidingControl_SessionReportPolicy {
    private import X2CityComponent_RidingControl::RidingControl;
    private import RequirementTypes::*;

    requirement <'REQ-VEH-HMI-006'> currentFaultReportLifetime : SystemRequirement {
        doc /*
            Current fault recovery amendment: Draft; prior status and approval metadata are historical.
            Status: Draft. Current amendment: 2026-10-31.
            Original source:
            .devenv/Requirements/System_Requirements/Session_Report_Policy.md#req-veh-hmi-006 (line 7).
            Original target: LE-RIDING.
            Original type: System Requirement.
            Historical status: unspecified in source.
            ID: <a id="req-veh-hmi-006"></a>`REQ-VEH-HMI-006`
            Original obligation column: Requirement
            Planned verification / distinguishing cases: `I`, `T-SYS`, `T-FI`: present, cleared and unknown
            conditions, restart, and independently evaluated current functional inhibition.
            Sources:
            [DEC-FLT-003](../../../DEC-001_Decisions_and_Open_Issues.md#dec-flt-003),
            [DEC-FLT-004](../../../DEC-001_Decisions_and_Open_Issues.md#dec-flt-004),
            [DEC-FLT-006](../../../DEC-001_Decisions_and_Open_Issues.md#dec-flt-006),
            [DEC-FLT-008](../../../DEC-001_Decisions_and_Open_Issues.md#dec-flt-008),
            [DEC-FLT-002](../../../DEC-001_Decisions_and_Open_Issues.md#dec-flt-002),
            [DEC-STA-001](../../../DEC-001_Decisions_and_Open_Issues.md#dec-sta-001)
            Open dependencies / qualifications: `WS-OI-007/008/009/010/012/018/019`. Report withdrawal
            does not itself establish valid operational evidence; ordinary startup
            qualification alone is not a recognized fault.
        */
        subject owner:RidingControl = X2CitySystemArchitecture::x2CityVehicle.epcs.ridingControl;
        require constraint {
            doc /*
                A fault code shall be reportable while its current fault condition is
                qualified present. Qualified absence or unknown evidence shall withdraw
                that fault's report evidence. Functional inhibition shall follow current fault conditions
                and required operational evidence independently of reporting.
            */
        }
    }
    satisfy currentFaultReportLifetime by X2CitySystemArchitecture::x2CityVehicle.epcs.ridingControl;

    requirement <'REQ-VEH-HMI-009'> batteryWarningReportComposition : SystemRequirement {
        doc /*
            Status: Draft. Current amendment: 2026-10-31.
            Original source:
            .devenv/Requirements/System_Requirements/Session_Report_Policy.md#req-veh-hmi-009 (line 9).
            Original target: LE-RIDING.
            Original type: System Requirement.
            Historical status: Draft.
            ID: <a id="req-veh-hmi-009"></a>`REQ-VEH-HMI-009` **Draft successor; historical approval
            retained**
            Original obligation column: Requirement
            Planned verification / distinguishing cases: `I`, `T-SYS`: both warning causes alone and together,
            unknown evidence, cutoff,
            independent clearance and coexistence with faults.
            Sources:
            [DEC-SOC-001](../../../DEC-001_Decisions_and_Open_Issues.md#dec-soc-001)
            Open dependencies / qualifications: `WS-OI-005/008/009/010/017`. Voltage warning uses
            qualified lowest group voltage and discharge cutoff,
            independent of SOC and aggregate current capability.
        */
        subject owner:RidingControl = X2CitySystemArchitecture::x2CityVehicle.epcs.ridingControl;
        require constraint {
            doc /*
                Include 0x01 as a reportable code while BatteryStatus indicates known true
                lowDischargeVoltageWarning or known true MOS-disabled warning. Clear each
                cause independently when qualified false; absent, stale or unknown
                evidence withdraws that cause without establishing a healthy state.
                Neither cause requires restart.
            */
        }
    }
    satisfy batteryWarningReportComposition by X2CitySystemArchitecture::x2CityVehicle.epcs.ridingControl;

    requirement <'REQ-VEH-HMI-010'> distinctCurrentCodeInclusion : SystemRequirement {
        doc /*
            Status: Draft. Current amendment: 2026-10-31.
            Original source:
            .devenv/Requirements/System_Requirements/Session_Report_Policy.md#req-veh-hmi-010 (line 10).
            Original target: LE-RIDING.
            Original type: System Requirement.
            Historical status: Draft.
            ID: <a id="req-veh-hmi-010"></a>`REQ-VEH-HMI-010` **Draft successor — 2026-10-26**
            Original obligation column: Requirement
            Planned verification / distinguishing cases: `I`, `T-SYS`, `T-FI`: concurrent warning and fault codes,
            duplicate causes and
            independent clearance.
            Sources:
            [DEC-SOC-001](../../../DEC-001_Decisions_and_Open_Issues.md#dec-soc-001),
            [DEC-FLT-003](../../../DEC-001_Decisions_and_Open_Issues.md#dec-flt-003),
            [DEC-FLT-006](../../../DEC-001_Decisions_and_Open_Issues.md#dec-flt-006),
            [DEC-FLT-008](../../../DEC-001_Decisions_and_Open_Issues.md#dec-flt-008)
            Open dependencies / qualifications: `WS-OI-007/008/009/010/017/018/019`. Current fault and
            warning codes coexist without priority; equal codes are deduplicated.
        */
        subject owner:RidingControl = X2CitySystemArchitecture::x2CityVehicle.epcs.ridingControl;
        require constraint {
            doc /*
                All currently reportable fault codes and 0x01 when its warning is present
                shall be included together without priority or masking. Multiple causes
                assigned the same code contribute only one distinct code.
            */
        }
    }
    satisfy distinctCurrentCodeInclusion by X2CitySystemArchitecture::x2CityVehicle.epcs.ridingControl;

    requirement <'REQ-VEH-HMI-014'> currentTemperatureFaultReport : SystemRequirement {
        doc /*
            Status: Draft. Current amendment: 2026-10-31.
            Original source:
            .devenv/Requirements/System_Requirements/Session_Report_Policy.md#req-veh-hmi-014 (line 11).
            Original target: LE-RIDING.
            Original type: System Requirement.
            Historical status: unspecified in source.
            ID: <a id="req-veh-hmi-014"></a>`REQ-VEH-HMI-014`
            Original obligation column: Requirement
            Planned verification / distinguishing cases: `I`, `T-SYS`, `T-FI`: temperature normalization, unknown
            evidence, restart and
            independently retained functional response.
            Sources:
            [DEC-TMP-001](../../../DEC-001_Decisions_and_Open_Issues.md#dec-tmp-001)
            Open dependencies / qualifications: `WS-OI-007/008/009/010/019`. Report withdrawal does not
            clear the retained functional response or itself force
            auxiliary shutdown.
        */
        subject owner:RidingControl = X2CitySystemArchitecture::x2CityVehicle.epcs.ridingControl;
        require constraint {
            doc /*
                Include 0x06 while an independently recognized temperature-limit condition
                is qualified present; withdraw its report evidence on qualified
                normalization or unknown evidence. This does not clear the required
                retained functional response.
            */
        }
    }
    satisfy currentTemperatureFaultReport by X2CitySystemArchitecture::x2CityVehicle.epcs.ridingControl;
}
