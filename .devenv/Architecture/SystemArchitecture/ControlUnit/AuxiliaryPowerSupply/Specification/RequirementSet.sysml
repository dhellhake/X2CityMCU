package X2CitySpecification_AuxiliaryPowerSupply_RequirementSet {
    private import X2CityComponent_AuxiliaryPowerSupply::*;
    private import RequirementTypes::*;

    requirement auxiliaryPowerSupplyRequirements : SystemRequirement {
        doc /* Organizational conjunction of AuxiliaryPowerSupply obligations. Status: Draft. */
        subject supply:AuxiliaryPowerSupply = X2CitySystemArchitecture::x2CityVehicle.epcs.controlUnit.auxiliaryPowerSupply;
        require X2CitySpecification_AuxiliaryPowerSupply_Requirements::nominalControllerSupply;
        require X2CitySpecification_AuxiliaryPowerSupply_Requirements::nominalLightingSupply;
    }
    satisfy auxiliaryPowerSupplyRequirements by X2CitySystemArchitecture::x2CityVehicle.epcs.controlUnit.auxiliaryPowerSupply;
}
