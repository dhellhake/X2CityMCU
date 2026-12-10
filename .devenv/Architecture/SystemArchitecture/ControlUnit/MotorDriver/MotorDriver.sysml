package X2CityComponent_MotorDriver {
    private import X2CityContract_TractionControl::*;
    private import X2CityContract_MotorControl::*;
    private import X2CityContract_BatteryControl::*;

    part def MotorDriver { // LE-TRACTION-HW
        /* DR8300DRGE-EVM realization constraint for physical PVDD/GVDD and motor/traction-board temperature measurement, traction-energy conversion and the physical motor-actuation boundary. It applies its protections independently of software command; Hall/current/phase-voltage observation remains logically owned by MotorPositionEstimation, with its physical board contribution allocated separately; MotorDriver does not decide Session policy. */
        port batteryPower:BatteryPowerPort { doc /* Bidirectional battery energy for propulsion and regenerative return. */ }
        port temperatureMeasurementOut:TemperatureMeasurementOutputPort { doc /* Physical motor/board sensor-response measurement evidence. */ }
        port supplyVoltageMeasurementOut:SupplyVoltageMeasurementOutputPort { doc /* Physical PVDD/GVDD measurement evidence. */ }
        port phaseExcitationCommandIn:PhaseExcitationCommandInputPort { doc /* Requested phase-voltage vector and software inhibition; protections remain independent. */ }
        port tractionStageEvidenceOut:TractionStageEvidenceOutputPort { doc /* Physical output-stage evidence; it does not echo a request as proof. */ }
        port appliedTractionModulationEvidenceOut:AppliedTractionModulationEvidenceOutputPort { doc /* Qualified applied modulation and permit effects for local DC-current estimation. */ }
        port tractionHardwareProtectionEvidenceOut:TractionHardwareProtectionEvidenceOutputPort { doc /* Independent hardware protection evidence. */ }
        port physicalMotorActuation:PhysicalMotorActuationPort { doc /* Explicit physical motor-actuation boundary. */ }
    }
}
