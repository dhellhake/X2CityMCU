package X2CityComponent_AuxiliaryPowerSupply {
    private import X2CityContract_BatteryControl::*;
    private import X2CityContract_ControlUnit::*;
    part def AuxiliaryPowerSupply { // LE-AUXILIARY-POWER-SUPPLY
        doc /* Provides nominal 5 V controller and nominal 12 V lighting rails from batteryPowerIn. Input ranges, tolerances and current capacity await hardware acceptance. */
        port batteryPowerIn:BatteryPowerInputPort;
        port controllerSupplyPowerOut:ControllerSupplyPowerOutputPort { doc /* Provides nominal 5 V to ControlUnit for ComputePlatform. */ }
        port lightingSupplyPowerOut:LightingSupplyPowerOutputPort { doc /* Provides nominal 12 V to ControlUnit for delivery to LightControl. */ }
    }
}
