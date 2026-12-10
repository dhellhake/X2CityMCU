package X2CityContract_ControlUnit {
    item def ControllerSupplyPower { doc /* Nominal 5 V controller supply from AuxiliaryPowerSupply to ComputePlatform; input range, tolerances and current capacity await hardware acceptance. */ }
    port def ControllerSupplyPowerOutputPort { doc /* Provides the nominal 5 V controller rail from AuxiliaryPowerSupply to ComputePlatform. */ out item controllerSupplyPower:ControllerSupplyPower; }
    port def ControllerSupplyPowerInputPort { doc /* Receives the nominal 5 V controller rail from AuxiliaryPowerSupply. */ in item controllerSupplyPower:ControllerSupplyPower; }
    item def LightingSupplyPower { doc /* Nominal 12 V lighting supply from AuxiliaryPowerSupply through ControlUnit to LightControl; input range, tolerances and current capacity await hardware acceptance. */ }
    port def LightingSupplyPowerOutputPort { doc /* Provides the nominal 12 V lighting rail from AuxiliaryPowerSupply through ControlUnit to LightControl. */ out item lightingSupplyPower:LightingSupplyPower; }
    port def LightingSupplyPowerInputPort { doc /* Receives the nominal 12 V lighting rail from ControlUnit AuxiliaryPowerSupply. */ in item lightingSupplyPower:LightingSupplyPower; }
    interface def IfA010LightingSupplyPower { end producer:LightingSupplyPowerOutputPort; end consumer:LightingSupplyPowerInputPort; flow producer.lightingSupplyPower to consumer.lightingSupplyPower; }
}

package X2CityComponent_ControlUnit {
    private import X2CityContract_ControlUnit::*;
    private import X2CityContract_BatteryControl::*;
    private import X2CityContract_MotorControl::*;
    private import X2CityComponent_MotorDriver::*;
    private import X2CityComponent_ComputePlatform::*;
    private import X2CityComponent_AuxiliaryPowerSupply::*;
    part def ControlUnit { // LE-CONTROL-UNIT
        doc /* Owns the motor driver, compute platform and battery-derived auxiliary supplies. */
        part motorDriver:MotorDriver;
        part computePlatform:ComputePlatform;
        part auxiliaryPowerSupply:AuxiliaryPowerSupply;
        port batteryPower:BatteryPowerPort;
        port physicalMotorActuation:PhysicalMotorActuationPort;
        port lightingSupplyPowerOut:LightingSupplyPowerOutputPort;
        interface batteryToMotorDriver : IfA010BatteryPower connect batteryPower to motorDriver.batteryPower;
        flow batteryToAuxiliary from batteryPower.batteryPower to auxiliaryPowerSupply.batteryPowerIn.batteryPower;
        flow controllerSupplyToCompute from auxiliaryPowerSupply.controllerSupplyPowerOut.controllerSupplyPower to computePlatform.controllerSupplyPowerIn.controllerSupplyPower;
        flow lightingSupplyFromAuxiliary from auxiliaryPowerSupply.lightingSupplyPowerOut.lightingSupplyPower to lightingSupplyPowerOut.lightingSupplyPower;
        interface motorActuationFromDriver : IfA005PhysicalMotorActuation connect motorDriver.physicalMotorActuation to physicalMotorActuation;
    }
}
