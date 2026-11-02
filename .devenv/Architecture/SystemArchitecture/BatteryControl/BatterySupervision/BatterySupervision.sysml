package X2CityComponent_BatterySupervision {
    private import X2CityContract_BatteryControl::*;

    enum def BmsRecordKind {
        enum Basic;
        enum FourteenGroup;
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

    item def DecodedBmsResponse {
        doc /*
            Internal representation following host decoding, not a BMS port contract.
            Discriminated supplied BMS source response. Basic (0x03) carries its pack voltage/current,
            candidate SOC, available temperatures, protection/path state, capacity/group-count, and version
            evidence; FourteenGroup (0x04) carries exactly the fourteen group voltages. Fields outside
            the selected recordKind are absent/unavailable,
            never fabricated or treated as current.
        */
        attribute recordKind:BmsRecordKind;
        attribute packVoltageVolts:Real[0..1];
        attribute packCurrentAmperes:Real[0..1];
        attribute stateOfChargeCandidatePercent:Real[0..1];
        attribute cellGroupVoltagesVolts:Real[0..14] ordered nonunique {
            doc /*
                Values are in BMS series-group order: position 1 identifies group 1 through
                position 14, which identifies group 14. Equal voltage readings are allowed.
                Present only for FourteenGroup (0x04); qualification requires all fourteen
                values under REQ-SYS-BMSIF-006.
            */
        }
        item availableTemperatures:TemperatureObservation[0..*];
        item protectionPathState:ProtectionPathState[0..1];
        item socSourceEvidence:BmsSocSourceEvidence[0..1];
    }

    attribute def BatteryVoltageDeratingCalibration {
        doc /*
            Endpoints in volts per series group: discharge uses Vl and regeneration uses Vh.
        */
        attribute dischargeFullCurrentVoltageVolts:Real {
            doc /*
                Discharge voltage factor is 1; other constraints may reduce final current.
            */
        }
        attribute dischargeCutoffVoltageVolts:Real {
            doc /*
                Discharge voltage factor is 0.
            */
        }
        attribute regenerativeFullCurrentVoltageVolts:Real {
            doc /*
                Regenerative voltage factor is 1; other constraints may reduce final current.
            */
        }
        attribute regenerativeCutoffVoltageVolts:Real {
            doc /*
                Regenerative voltage factor is 0.
            */
        }
    }

    part def BatterySupervision { // LE-BATTERY-SUPERVISION
        doc /*
            Vehicle-host logical responsibility for reading and qualifying BMS information, capability and
            operating policy. Software realization is pending; supplied BMS internals remain outside it.
        */
        attribute voltageDeratingCalibration:BatteryVoltageDeratingCalibration {
            doc /*
                Immutable compiled calibration set; these current values await product validation.
            */
            :>> dischargeFullCurrentVoltageVolts = 3.40;
            :>> dischargeCutoffVoltageVolts = 3.10;
            :>> regenerativeFullCurrentVoltageVolts = 4.00;
            :>> regenerativeCutoffVoltageVolts = 4.10;
        }
        port bmsResponseBytesIn:BmsResponseBytesInputPort {
            doc /*
                Raw ordered UART response octets from the supplied BMS. Each delivery may be a fragment, a
                frame, or multiple frames; delivery boundaries do not establish validity. BatterySupervision
                owns envelope validation, correlation, status/timing, decoding, scales, NTC count, and field
                qualification. Receiver-local timing and errors belong to its realization.
            */
        }
        port bmsRequestBytesOut:BmsRequestBytesOutputPort {
            doc /*
                BatterySupervision constructs ordered UART request octets for host-selected read-only 0x03/0x04
                information requests. This models request data, not hardware UART transport or a claim that
                the BMS cannot accept other commands.
            */
        }
        port batteryStatusOut:BatteryStatusOutputPort {
            doc /*
                Publishes current BMS fault and independent both-MOS-disabled and low-discharge-voltage
                warnings. Each condition carries its own qualification and is updated independently of
                operating limits. Battery fault is true for any known current BMS fault, startup fault, or
                failure of required battery information; warnings require their respective known evidence.
                This reporting does not impose operating limits.
            */
        }
        port batteryOperatingLimitsOut:BatteryOperatingLimitsOutputPort {
            doc /*
                Publishes independent charge/discharge assessments for RidingControl budgeting.
            */
        }
        port stateOfChargeOut:BatteryStateOfChargeOutputPort {
            doc /*
                Publishes qualified actual SOC to HMI for display and range information.
            */
        }
        port batteryCurrentOut:BatteryCurrentOutputPort {
            doc /*
                Publishes independently qualified signed pack current in amperes to
                RidingControl.CurrentConsumptionCoordination and HMIControl.
            */
        }
    }

}
