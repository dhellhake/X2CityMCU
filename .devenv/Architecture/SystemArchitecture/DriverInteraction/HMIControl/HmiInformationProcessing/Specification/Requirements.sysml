package X2CitySpecification_HmiInformationProcessing_Requirements {
    private import X2CityComponent_HmiInformationProcessing::HmiInformationProcessing;
    private import RequirementTypes::*;

    requirement <'REQ-SYS-CTL-003'> outgoingHmiReportComposition : AbstractSoftwareRequirement {
        doc /*
            Original source:
            .devenv/Architecture/SystemArchitecture/DriverInteraction/HMIControl/HmiInformationProcessing/HmiInformationProcessing.md#req-sys-ctl-003
            (line 10).
            Original target: LE-HMI.
            Original type: Abstract Software Requirement.
            Status: Draft, Approved.
            ID: <a id="req-sys-ctl-003"></a>`REQ-SYS-CTL-003` **Approved body; Draft target**
            Original obligation column: Requirement
            Derived from / governing contract: [REQ-VEH-HMI-001](../../Specification/Requirements.sysml),
            [REQ-VEH-HMI-002](../../Specification/Requirements.sysml),
            [REQ-VEH-HMI-012](../../Specification/Requirements.sysml),
            [REQ-VEH-HMI-020](../../Specification/Requirements.sysml).
            Planned verification / remaining gate: `I`, `A`, `T-SYS`, `T-SW`: inspect protocol fields
            against the independent interface with boundary, invalid-data and current-set/cycling cases.
            `IF-A-002/006`, `WS-OI-008/009/010`; no unsupported indication is added.
        */
        subject owner:HmiInformationProcessing =
            X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;
        require constraint {
            doc /*
                For each outgoing VD18MT information update, the communication policy shall form protocol
                fields from the current cycled project report, usable-charge indication and unsigned
                battery-current magnitude/fallback according to their system parents, keeping internal input
                validity separate from transmitted fallback values. If the report-code record is unqualified, encode
                0x00 as a reporting-only fallback meaning no qualified reportable code is available, not
                proof of health, while continuing the other report fields and frame updates.
            */
        }
    }
    satisfy outgoingHmiReportComposition by X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;

    requirement <'REQ-SYS-HMIP-001'> hmiRequestQualification : AbstractSoftwareRequirement {
        doc /*
            Original source:
            .devenv/Architecture/SystemArchitecture/DriverInteraction/HMIControl/HmiInformationProcessing/HmiInformationProcessing.md#req-sys-hmip-001
            (line 11).
            Original target: LE-HMI.
            Original type: Abstract Software Requirement.
            Status: Draft.
            ID: <a id="req-sys-hmip-001"></a>`REQ-SYS-HMIP-001` **Draft**
            Original obligation column: Requirement
            Derived from / governing contract: System parents:
            [REQ-SYS-HSI-002](../../../../Specification/SystemHardwareSoftwareInterface.sysml),
            [REQ-VEH-LGT-001](../../../../LightControl/Specification/LightingBehavior.sysml).
            [REQ-SYS-LVL-001](../../../../RidingControl/RidingPolicy/Specification/SettingsAndControlPolicy.sysml)
            is a consuming cross-contract.
            Planned verification / remaining gate: `T-SW`, `T-SYS`, `T-FI`: distinguish valid request,
            initialization, loss, reset and invalid transport; no invalid record creates a setting or light
            command.
        */
        subject owner:HmiInformationProcessing =
            X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;
        require constraint {
            doc /*
                `LE-HMI` shall publish qualified `ridingSettingsOut` and `runningLightStateOut` from a
                current-context VD18MT request, and shall publish invalidity for an absent, invalid, stale,
                or mismatched request.
            */
        }
    }
    satisfy hmiRequestQualification by X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;

    requirement <'REQ-SYS-HMIP-002'> qualifiedVehicleSpeedReporting : AbstractSoftwareRequirement {
        doc /*
            Original source:
            .devenv/Architecture/SystemArchitecture/DriverInteraction/HMIControl/HmiInformationProcessing/HmiInformationProcessing.md#req-sys-hmip-002
            (line 12).
            Original target: LE-HMI.
            Original type: Abstract Software Requirement.
            Status: Draft.
            ID: <a id="req-sys-hmip-002"></a>`REQ-SYS-HMIP-002` **Draft**
            Original obligation column: Requirement
            Derived from / governing contract: System parents:
            [REQ-SYS-HSI-002](../../../../Specification/SystemHardwareSoftwareInterface.sysml),
            [REQ-SYS-SPD-009](../../../../Specification/RiderControl.sysml), `CON-012`,
            [DEC-SPD-002](../../../../../DEC-001_Decisions_and_Open_Issues.md#dec-spd-002).
            [REQ-SYS-CTL-003](Requirements.sysml) is a sibling governing report-encoding contract.
            Planned verification / remaining gate: `T-SW`, `T-SYS`, `T-FI`: vary motion value and
            qualification. Selected-display speed representation, unavailable-motion treatment, precision
            and report period remain open; this row selects no speed fallback, accuracy, status bit or
            timing value.
        */
        subject owner:HmiInformationProcessing =
            X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;
        require constraint {
            doc /*
                `LE-HMI` shall form the VD18MT speed report only from current qualified vehicle-motion
                speed, preserving the motion source's distinction from the fixed nominal 16-inch
                control-speed basis.
            */
        }
    }
    satisfy qualifiedVehicleSpeedReporting by X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;

    requirement <'REQ-SYS-HMIP-003'> currentErrorCodeCycling : AbstractSoftwareRequirement {
        doc /* ID: <a id="req-sys-hmip-003"></a>`REQ-SYS-HMIP-003` **Draft**.
            Governing contract: [REQ-VEH-HMI-007](../../Specification/Requirements.sysml),
            [REQ-SYS-PLT-CAL-001](../../../../ControlUnit/ComputePlatform/Platform/Specification/SystemInterfaceAllocations.sysml).
            Verification: `T-SW`, `T-SYS`, `T-FI` as applicable for this behavior. */
        subject owner:HmiInformationProcessing =
            X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;
        require constraint {
            doc /*
                For qualified `ReportableErrorCodes` and a validated dwell calibration, `LE-HMI` shall cycle
                distinct current codes in ascending numeric order, starting at the lowest and wrapping after the
                highest. Report a single code continuously; encode 0x00 for a qualified empty set without
                asserting all sources are healthy. Causes mapped to one code produce one entry.
            */
        }
    }
    satisfy currentErrorCodeCycling by X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;

    requirement <'REQ-SYS-HMIP-004'> errorCodeDwellCalibration : AbstractSoftwareRequirement {
        doc /* ID: <a id="req-sys-hmip-004"></a>`REQ-SYS-HMIP-004` **Draft**.
            Governing contract: [REQ-VEH-HMI-007](../../Specification/Requirements.sysml),
            [REQ-SYS-PLT-CAL-001](../../../../ControlUnit/ComputePlatform/Platform/Specification/SystemInterfaceAllocations.sysml),
            [REQ-SYS-PLT-002](../../../../ControlUnit/ComputePlatform/Platform/Specification/SystemInterfaceAllocations.sysml).
            Verification: `T-SW`, `T-SYS`, `T-FI` as applicable for this behavior. */
        subject owner:HmiInformationProcessing =
            X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;
        require constraint {
            doc /*
                `LE-HMI` shall use the same `errorCodeDwellTimeSeconds` for every code, starting a fresh
                full dwell for each newly selected code and measuring it using trusted caller-provided
                monotonic time under REQ-SYS-PLT-002. This positive finite compiled calibration is
                established by vehicle validation, validated at startup under REQ-SYS-PLT-CAL-001, and
                changed only by rebuild, deployment and restart; no numeric default is specified.
            */
        }
    }
    satisfy errorCodeDwellCalibration by X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;

    requirement <'REQ-SYS-HMIP-005'> errorCodeMembershipChanges : AbstractSoftwareRequirement {
        doc /* ID: <a id="req-sys-hmip-005"></a>`REQ-SYS-HMIP-005` **Draft**.
            Governing contract: [REQ-VEH-HMI-007](../../Specification/Requirements.sysml),
            [REQ-SYS-PLT-CAL-001](../../../../ControlUnit/ComputePlatform/Platform/Specification/SystemInterfaceAllocations.sysml).
            Verification: `T-SW`, `T-SYS`, `T-FI` as applicable for this behavior. */
        subject owner:HmiInformationProcessing =
            X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;
        require constraint {
            doc /*
                When the current code clears, `LE-HMI` shall advance to the next remaining code in ascending order
                with wrap on the next processing/report opportunity, without waiting for the old dwell. Addition or
                removal of other codes shall not restart the current dwell; at dwell expiry advance to the next
                current member with wrap. If the last code clears, encode 0x00 under the qualified empty-set
                rule.
            */
        }
    }
    satisfy errorCodeMembershipChanges by X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;

    requirement <'REQ-SYS-HMIP-006'> errorCodeFrameCadence : AbstractSoftwareRequirement {
        doc /* ID: <a id="req-sys-hmip-006"></a>`REQ-SYS-HMIP-006` **Draft**.
            Governing contract: [REQ-VEH-HMI-007](../../Specification/Requirements.sysml),
            [REQ-SYS-PLT-CAL-001](../../../../ControlUnit/ComputePlatform/Platform/Specification/SystemInterfaceAllocations.sysml).
            Verification: `T-SW`, `T-SYS`, `T-FI` as applicable for this behavior. */
        subject owner:HmiInformationProcessing =
            X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;
        require constraint {
            doc /*
                `LE-HMI` shall encode the current cycled code in each outgoing VD18MT report. Report-frame cadence
                is independent of code dwell.
            */
        }
    }
    satisfy errorCodeFrameCadence by X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;

    requirement <'REQ-SYS-HMIP-007'> unqualifiedErrorCodeFallback : AbstractSoftwareRequirement {
        doc /* ID: <a id="req-sys-hmip-007"></a>`REQ-SYS-HMIP-007` **Draft**.
            Governing contract: [REQ-VEH-HMI-007](../../Specification/Requirements.sysml),
            [REQ-SYS-PLT-CAL-001](../../../../ControlUnit/ComputePlatform/Platform/Specification/SystemInterfaceAllocations.sysml).
            Verification: `T-SW`, `T-SYS`, `T-FI` as applicable for this behavior. */
        subject owner:HmiInformationProcessing =
            X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;
        require constraint {
            doc /*
                When the code-set record is unqualified or dwell calibration is unavailable, `LE-HMI` shall encode
                0x00 as a reporting-only fallback meaning no qualified reportable code is available for encoding,
                not proof of health; continue other fields and frames. This fallback has no effect on torque
                inhibition, Ready or functional recovery.
            */
        }
    }
    satisfy unqualifiedErrorCodeFallback by X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;

    requirement <'REQ-SYS-HMIP-008'> errorCodeCycleRecovery : AbstractSoftwareRequirement {
        doc /* ID: <a id="req-sys-hmip-008"></a>`REQ-SYS-HMIP-008` **Draft**.
            Governing contract: [REQ-VEH-HMI-007](../../Specification/Requirements.sysml),
            [REQ-SYS-PLT-CAL-001](../../../../ControlUnit/ComputePlatform/Platform/Specification/SystemInterfaceAllocations.sysml).
            Verification: `T-SW`, `T-SYS`, `T-FI` as applicable for this behavior. */
        subject owner:HmiInformationProcessing =
            X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;
        require constraint {
            doc /*
                `LE-HMI` shall reset the cycler on controller restart or loss of code-set qualification; on
                qualification recovery start from the current qualified set without replaying prior codes. On
                communication recovery report the current code from the current set without replaying old
                chronology.
            */
        }
    }
    satisfy errorCodeCycleRecovery by X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;

    requirement <'REQ-SYS-PLT-004'> powerLockOperationRequest : AbstractSoftwareRequirement {
        doc /*
            Original source:
            .devenv/Architecture/SystemArchitecture/DriverInteraction/HMIControl/HmiInformationProcessing/HmiInformationProcessing.md#req-sys-plt-004
            (line 13).
            Original target: LE-HMI.
            Original type: Abstract Software Requirement.
            Status: Draft.
            ID: <a id="req-sys-plt-004"></a>`REQ-SYS-PLT-004` **Draft — 2026-10-05**
            Original obligation column: Requirement
            Derived from / governing contract: [REQ-SYS-CMP-001](../../Specification/Requirements.sysml),
            [REQ-SYS-PWR-001](../../../../Specification/PowerStartupAndFaults.sysml),
            [REQ-SYS-PWR-002](../../../../Specification/PowerStartupAndFaults.sysml),
            [REQ-SYS-HSI-002](../../../../Specification/SystemHardwareSoftwareInterface.sysml); supporting
            input [REQ-SYS-CMPH-002](../../HmiElectricalInterface/Specification/Requirements.sysml);
            `HmiPowerLockObservation`, `VehicleOperationRequest`.
            Planned verification / remaining gate: `T-SW`, `T-FI`, `T-SYS`: verify On/Off mapping,
            preservation of Unknown/unavailable and invalid integrity, stale/source-context changes, and
            UART loss/recovery independence. Treat physical `Inactive` as qualified Off only after
            selected-unit compatibility and deassertion qualification; that gate remains open.
        */
        subject owner:HmiInformationProcessing =
            X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;
        require constraint {
            doc /*
                `LE-HMI` shall derive and publish `VehicleOperationRequest` with request and qualification
                distinct from the current `HmiPowerLockObservation`: only supported qualified `Active` and
                `Inactive` may represent On and Off respectively; `Unknown`, unavailable, invalid-integrity
                or stale observations shall not represent Off. The same qualified composite shall reach
                RidingControl independently of UART availability or protocol state.
            */
        }
    }
    satisfy powerLockOperationRequest by X2CitySystemArchitecture::x2CityVehicle.epcs.driverInteraction.hmiControl.hmiInformationProcessing;

}
