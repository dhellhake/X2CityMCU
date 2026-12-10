package X2CityContract_BatteryControl {
    private import X2CitySharedContracts::*;

    item def BatteryPower {
        doc /*
            Physical bidirectional pack-energy-path power boundary. It conveys discharge and regenerative
            charging energy without selecting voltage, conductors, switching, protection topology, or a
            software protection credit.
        */
    }

    attribute def Octet :> Integer {
        attribute octet : Octet :>> self;
        assert constraint octetRange { octet >= 0 and octet <= 255 }
    }

    port def BatteryPowerPort {
        doc /*
            Physical bidirectional battery-power connection between BatteryControl and ControlUnit, plus protected pack-power source for direct battery-powered consumers.
        */
        inout item batteryPower:BatteryPower;
    }

    port def BatteryPowerInputPort {
        doc /* Receives protected battery power for a direct battery-powered load. */
        in item batteryPower:BatteryPower;
    }

    port def BmsRequestBytesOutputPort {
        doc /* Sends ordered UART request octets from BatterySupervision to the supplied BMS. */
        out attribute octets:Octet[1..*] ordered nonunique;
    }

    port def BmsRequestBytesInputPort {
        doc /* Receives ordered UART request octets at the supplied BMS. */
        in attribute octets:Octet[1..*] ordered nonunique;
    }

    port def BmsResponseBytesOutputPort {
        doc /* Sends ordered UART response octets from the supplied BMS to BatterySupervision. */
        out attribute octets:Octet[1..*] ordered nonunique;
    }

    port def BmsResponseBytesInputPort {
        doc /* Receives ordered UART response octets at BatterySupervision. */
        in attribute octets:Octet[1..*] ordered nonunique;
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

    interface def IfA009BmsRequestBytes {
        end producer:BmsRequestBytesOutputPort;
        end consumer:BmsRequestBytesInputPort;
        flow producer.octets to consumer.octets;
    }

    interface def IfA009BmsResponseBytes {
        end producer:BmsResponseBytesOutputPort;
        end consumer:BmsResponseBytesInputPort;
        flow producer.octets to consumer.octets;
    }

    interface def IfA010BatteryPower {
        end batteryControl:BatteryPowerPort;
        end controlUnit:BatteryPowerPort;
        flow batteryControl.batteryPower to controlUnit.batteryPower;
        flow controlUnit.batteryPower to batteryControl.batteryPower;
    }

    interface def IfA010BatteryPowerSupply {
        doc /* Supplies a direct protected-battery load from the BatteryControl pack-power boundary. */
        end producer:BatteryPowerPort;
        end consumer:BatteryPowerInputPort;
        flow producer.batteryPower to consumer.batteryPower;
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
                External physical bidirectional pack-to-ControlUnit boundary for discharge and regeneration; the protected pack-power boundary also supplies direct battery-powered consumers.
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
        interface bmsRequestBytesToAssembly : IfA009BmsRequestBytes
        connect batterySupervision.bmsRequestBytesOut to batteryAssembly.bms.bmsRequestBytesIn;
        interface bmsResponseBytesFromAssembly : IfA009BmsResponseBytes
        connect batteryAssembly.bms.bmsResponseBytesOut to batterySupervision.bmsResponseBytesIn;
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
