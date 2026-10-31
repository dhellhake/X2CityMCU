package X2CitySpecification_Cells_RequirementSet {
    private import X2CityComponent_Cells::*;
    private import RequirementTypes::*;

    requirement cellsRequirements : AbstractHardwareRequirement {
        doc /*
            Organizational conjunction of canonical obligations for the Cells architectural
            occurrence.
            Status: Approved.
            Approved by Dominik (project owner), 2026-10-31.
        */
        subject fixedCells:Cells =
            X2CitySystemArchitecture::x2CityVehicle.epcs.batteryControl.batteryAssembly.cells;
        require X2CitySpecification_Cells_CellBankComposition::fixedCellBankComposition;
    }
    satisfy cellsRequirements by
        X2CitySystemArchitecture::x2CityVehicle.epcs.batteryControl.batteryAssembly.cells;
}
