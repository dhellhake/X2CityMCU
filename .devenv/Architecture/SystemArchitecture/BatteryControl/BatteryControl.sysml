package X2CityContract_BatteryControl {
    private import X2CitySharedContracts::*;

    item def BatteryPower {
        doc /*
            Physical bidirectional pack-energy-path power boundary. It conveys discharge and regenerative
            charging energy without selecting voltage, conductors, switching, protection topology, or a
            software protection credit.
        */
    }

    enum def BmsReadRecordKind {
        enum Basic;
        enum FourteenGroup;
    }

    item def BmsReadRequest {
        doc /*
            A selected UART request for one BMSIF-001 record: Basic or FourteenGroup. It is
            read-only: it cannot write configuration, override protection, or command charging.
        */
        attribute recordKind:BmsReadRecordKind;
    }

    item def TemperatureObservation {
        doc /*
            One available BMS temperature reading. probeIdentifier is its 1-based Basic (0x03) source
            ordinal: 1=MOS, 2=T1, 3=T2 (physical probe at the centre of the cell pack). Availability does
            not imply seventy cell sensors.
        */
        attribute probeIdentifier:Integer;
        attribute temperatureCelsius:Real;
    }

    item def ProtectionPathState {
        doc /*
            Supplied BMS protection flags and the independent discharge/charge path states. It is source
            evidence, not a project protection decision.
        */
        attribute protectionFlags:Integer;
        attribute dischargePathEnabled:Boolean;
        attribute chargePathEnabled:Boolean;
    }

    item def BmsSocSourceEvidence {
        doc /*
            Reported BMS identity/configuration evidence needed by BMSIF-001 to qualify source SOC against
            the fixed compiled configuration. Remaining capacity, standard nominal capacity, series-group
            count, and version are Basic (0x03) evidence; nominal capacity is not optional learned FCC and
            requires scale and profile calibration qualification. A response carries only its applicable
            evidence and does not establish
            calibration, capacity acceptance, or a BMS write/configuration action.
        */
        attribute reportedRemainingCapacityAmpereHours:Real[0..1];
        attribute reportedNominalCapacityAmpereHours:Real[0..1];
        attribute reportedSeriesGroupCount:Integer[0..1];
        attribute reportedBmsVersion:String[0..1];
    }

    item def BmsTelemetry {
        doc /*
            Discriminated supplied BMS source response. Basic (0x03) carries its pack voltage/current,
            candidate SOC, available temperatures, protection/path state, capacity/group-count, and version
            evidence; FourteenGroup (0x04) carries exactly the fourteen group voltages. Fields outside
            the selected recordKind are absent/unavailable,
            never fabricated or treated as current.
        */
        attribute recordKind:BmsReadRecordKind;
        attribute packVoltageVolts:Real[0..1];
        attribute packCurrentAmperes:Real[0..1];
        attribute stateOfChargeCandidatePercent:Real[0..1];
        attribute cellGroupVoltagesVolts:Real[0..14] {
            doc /*
                Present only for FourteenGroup (0x04), which carries all fourteen group voltages.
            */
        }
        item availableTemperatures:TemperatureObservation[0..*];
        item protectionPathState:ProtectionPathState[0..1];
        item socSourceEvidence:BmsSocSourceEvidence[0..1];
    }

    port def BatteryPowerPort {
        doc /*
            Physical bidirectional battery-power connection between BatteryControl and EnergyPath.
        */
        inout item batteryPower:BatteryPower;
    }

    port def BmsReadRequestOutputPort {
        doc /*
            Sends a read-only UART information request from BatterySupervision to the supplied BMS.
        */
        out item request:BmsReadRequest;
    }

    port def BmsReadRequestInputPort {
        doc /*
            Receives a read-only UART information request at the supplied BMS.
        */
        in item request:BmsReadRequest;
    }

    port def BmsTelemetryOutputPort {
        doc /*
            Sends selected BMS source fields from the supplied BMS to BatterySupervision over the read-only
            UART route.
        */
        out item telemetry:BmsTelemetry;
    }

    port def BmsTelemetryInputPort {
        doc /*
            Receives selected BMS source fields at BatterySupervision for qualification.
        */
        in item telemetry:BmsTelemetry;
    }

    port def BatteryStatusOutputPort {
        doc /*
            Publishes independent qualified Boolean reports of current battery fault, MOS-disabled state,
            and low discharge voltage. Each condition carries its own qualification. Reporting does not set
            operating limits.
        */
        out item batteryFault:QualifiedBoolean {
            doc /*
                Any known present current cause under REQ-SYS-BATSUP-017, -022 or -023 is true. False is
                qualified only when all applicable cause assessments are known absent; otherwise unknown.
            */
        }
        out item mosDisabledWarning:QualifiedBoolean {
            doc /*
                Requires both MOS path states to be qualified: true if either is disabled, false if both
                are enabled, and unknown otherwise (REQ-SYS-BATSUP-006).
            */
        }
        out item lowDischargeVoltageWarning:QualifiedBoolean {
            doc /*
                Requires qualified readings for all fourteen group voltages and qualified discharge cutoff
                calibration: true when Vl <= Dcut, false when Vl > Dcut, and unknown otherwise
                (REQ-SYS-BATSUP-026).
            */
        }
    }

    port def BatteryStatusInputPort {
        doc /* Receives three independent qualified Boolean reporting conditions at RidingControl. */
        in item batteryFault:QualifiedBoolean;
        in item mosDisabledWarning:QualifiedBoolean;
        in item lowDischargeVoltageWarning:QualifiedBoolean;
    }

    port def BatteryOperatingLimitsOutputPort {
        doc /*
            Publishes independently qualified total discharge and regenerative-charge current bounds to
            RidingControl under BMSPOL-001. Each assessment includes applicable shared and branch-specific
            checks. Effective limits are ordinary operating ceilings calculated from selected temperature
            and voltage curves, subject to path status, qualification and current faults. Physical current
            protection remains configured in the supplied BMS. Unqualified limits are zero and dependent
            operation is unavailable; zero alone does not qualify a limit. Battery current sign is not a
            wheel-torque sign.
        */
        out item dischargeCurrentLimitAmperes:QualifiedCurrent {
            doc /*
                Finite nonnegative effective discharge ceiling. Qualification includes applicable shared
                and discharge-specific evidence, configuration, protection and path checks. When
                unqualified, value is zero. Qualified zero means known zero discharge capability.
            */
        }
        out item regenerativeChargeCurrentLimitAmperes:QualifiedCurrent {
            doc /*
                Finite nonnegative effective regenerative charge ceiling. Qualification includes
                applicable shared and charge-specific evidence, configuration, protection and path checks;
                missing charge-only evidence does not invalidate discharge. When unqualified, value is zero.
                Qualified zero means known zero charge acceptance.
            */
        }
    }

    port def BatteryOperatingLimitsInputPort {
        doc /*
            Receives independently qualified total discharge and regenerative-charge current bounds at
            RidingControl.
        */
        in item dischargeCurrentLimitAmperes:QualifiedCurrent;
        in item regenerativeChargeCurrentLimitAmperes:QualifiedCurrent;
    }

    port def BatteryStateOfChargeOutputPort {
        doc /*
            Publishes independently qualified actual SOC to HMIControl, distinct from the supplied BMS
            candidate. Unavailable measurements are not fabricated.
        */
        out item actualStateOfChargePercent:QualifiedPercentage;
    }

    port def BatteryStateOfChargeInputPort {
        doc /*
            Receives qualified actual SOC at HMIControl.
        */
        in item actualStateOfChargePercent:QualifiedPercentage;
    }

    port def BatteryCurrentOutputPort {
        doc /*
            Publishes independently qualified signed pack current to
            RidingControl.CurrentConsumptionCoordination and HMIControl. Positive means charging and
            negative means discharging. Unavailable measurements are not fabricated.
        */
        out item signedPackCurrentAmperes:QualifiedCurrent;
    }

    port def BatteryCurrentInputPort {
        doc /*
            Receives qualified signed pack current at RidingControl.CurrentConsumptionCoordination or
            HMIControl.
        */
        in item signedPackCurrentAmperes:QualifiedCurrent;
    }

    interface def IfA003BatteryStatus {
        end producer:BatteryStatusOutputPort;
        end consumer:BatteryStatusInputPort;
        flow producer.batteryFault to consumer.batteryFault;
        flow producer.mosDisabledWarning to consumer.mosDisabledWarning;
        flow producer.lowDischargeVoltageWarning to consumer.lowDischargeVoltageWarning;
    }

    interface def IfA003BatteryOperatingLimits {
        end producer:BatteryOperatingLimitsOutputPort;
        end consumer:BatteryOperatingLimitsInputPort;
        flow producer.dischargeCurrentLimitAmperes to consumer.dischargeCurrentLimitAmperes;
        flow producer.regenerativeChargeCurrentLimitAmperes to consumer.regenerativeChargeCurrentLimitAmperes;
    }

    interface def IfA003BatteryStateOfCharge {
        end producer:BatteryStateOfChargeOutputPort;
        end consumer:BatteryStateOfChargeInputPort;
        flow producer.actualStateOfChargePercent to consumer.actualStateOfChargePercent;
    }

    interface def IfA003BatteryCurrent {
        end producer:BatteryCurrentOutputPort;
        end consumer:BatteryCurrentInputPort;
        flow producer.signedPackCurrentAmperes to consumer.signedPackCurrentAmperes;
    }

    interface def IfA009BmsReadRequest {
        end producer:BmsReadRequestOutputPort;
        end consumer:BmsReadRequestInputPort;
        flow producer.request to consumer.request;
    }

    interface def IfA009BmsTelemetry {
        end producer:BmsTelemetryOutputPort;
        end consumer:BmsTelemetryInputPort;
        flow producer.telemetry to consumer.telemetry;
    }

    interface def IfA010BatteryPower {
        end batteryControl:BatteryPowerPort;
        end energyPath:BatteryPowerPort;
        flow batteryControl.batteryPower to energyPath.batteryPower;
        flow energyPath.batteryPower to batteryControl.batteryPower;
    }
}

package X2CityComponent_BatteryControl {
    private import X2CityContract_BatteryControl::*;
    private import X2CityComponent_BatteryAssembly::*;
    private import X2CityComponent_BatterySupervision::*;
    part def BatteryControl { // LE-BATTERY-CONTROL
        doc /*
            EPCS battery composite. It contains exactly the removable physical BatteryAssembly and
            vehicle-host BatterySupervision, separating supplied BMS protection from project
            read/qualification and operating policy.
        */
        part batteryAssembly:BatteryAssembly {
            doc /*
                The sole removable physical 14S5P pack assembly.
            */
        }
        part batterySupervision:BatterySupervision {
            doc /*
                Project vehicle-host supervision for BMS reading, qualification, and battery operating
                policy.
            */
        }
        port batteryPower:BatteryPowerPort {
            doc /*
                External physical bidirectional pack-to-EnergyPath boundary for discharge and regeneration.
            */
        }
        port batteryStatusOut:BatteryStatusOutputPort {
            doc /*
                External current BMS fault and independent warnings for both-MOS-disabled and low
                discharge voltage. Each is reported only when its own evidence is qualified. Reporting
                is independent of operating-limit and operating-policy decisions.
            */
        }
        port batteryOperatingLimitsOut:BatteryOperatingLimitsOutputPort {
            doc /*
                External total battery operating limits for RidingControl budgeting across both current-sign
                branches.
            */
        }
        port stateOfChargeOut:BatteryStateOfChargeOutputPort {
            doc /*
                External qualified actual-SOC publication for HMI.
            */
        }
        port batteryCurrentOut:BatteryCurrentOutputPort {
            doc /*
                External qualified signed-current publication for
                RidingControl.CurrentConsumptionCoordination and HMI.
            */
        }
        flow assemblyPowerToBoundary from batteryAssembly.batteryPower.batteryPower to
            batteryPower.batteryPower;
        flow boundaryPowerToAssembly from batteryPower.batteryPower to
            batteryAssembly.batteryPower.batteryPower;
        interface bmsReadRequestToAssembly : IfA009BmsReadRequest
        connect batterySupervision.bmsReadRequestOut to batteryAssembly.bms.bmsReadRequestIn;
        interface bmsTelemetryFromAssembly : IfA009BmsTelemetry
        connect batteryAssembly.bms.bmsTelemetryOut to batterySupervision.bmsTelemetryIn;
        flow batteryFaultFromSupervision from batterySupervision.batteryStatusOut.batteryFault to batteryStatusOut.batteryFault;
        flow mosDisabledWarningFromSupervision from batterySupervision.batteryStatusOut.mosDisabledWarning to batteryStatusOut.mosDisabledWarning;
        flow lowDischargeVoltageWarningFromSupervision from batterySupervision.batteryStatusOut.lowDischargeVoltageWarning to batteryStatusOut.lowDischargeVoltageWarning;
        flow dischargeLimitFromSupervision from batterySupervision.batteryOperatingLimitsOut.dischargeCurrentLimitAmperes to
            batteryOperatingLimitsOut.dischargeCurrentLimitAmperes;
        flow regenerativeChargeLimitFromSupervision from batterySupervision.batteryOperatingLimitsOut.regenerativeChargeCurrentLimitAmperes to
            batteryOperatingLimitsOut.regenerativeChargeCurrentLimitAmperes;
        flow socFromSupervision from batterySupervision.stateOfChargeOut.actualStateOfChargePercent to
            stateOfChargeOut.actualStateOfChargePercent;
        flow currentFromSupervision from batterySupervision.batteryCurrentOut.signedPackCurrentAmperes to
            batteryCurrentOut.signedPackCurrentAmperes;
    }

    doc /*
        System Requirements allocated to LE-BATTERY-CONTROL. Current requirement usages are Draft
        successors; historical approval applies only to the released REQ-001-R1.6 record, and integrated
        acceptance remains open. They implement owner-confirmed
        [DEC-BAT-002](../../DEC-001_Decisions_and_Open_Issues.md#dec-bat-002).
        [BAT-001](BatteryAssembly/BatteryAssembly.md#fixed-inputs-and-provenance) is the canonical component/rating
        reference; selection and reported initial fit are settled. Apply the
        [REQ-001 model and verification rules](../../REQ-001_Requirements.md).
    */


}
