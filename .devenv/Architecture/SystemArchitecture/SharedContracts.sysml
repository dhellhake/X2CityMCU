package X2CitySharedContracts {
    enum def Qualification {
        doc /*
            Qualified means the quantity-specific evidence and qualification criteria currently hold;
            Unqualified means this has not been established. Qualification describes evidence quality,
            not health: a known true fault or warning can be Qualified. Reportable faults remain separate
            under AG-001.
        */
        enum Unqualified;
        enum Qualified;
    }

    item def QualifiedCurrent {
        doc /*
            The value is in amperes. Initialize qualification to Unqualified; update value and
            qualification coherently. Qualified zero is known zero, distinct from Unqualified.
        */
        attribute value:Real;
        attribute qualification:Qualification;
    }

    item def QualifiedBoolean {
        doc /*
            A Boolean quantity paired with its own evidence qualification. Initialize qualification to
            Unqualified; update value and qualification coherently. Ignore value when Unqualified.
        */
        attribute value:Boolean;
        attribute qualification:Qualification;
    }

    item def QualifiedPercentage {
        doc /*
            The value is in percent. Initialize qualification to Unqualified; update value and
            qualification coherently. Qualified zero is known zero, distinct from Unqualified.
        */
        attribute value:Real;
        attribute qualification:Qualification;
    }

    attribute def ValidityStatus;
    attribute def Expiry;

    item def QualifiedInformationRecord {
        attribute validity:ValidityStatus;
    }

}
