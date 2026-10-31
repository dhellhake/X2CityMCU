package X2CitySharedContracts {
    enum def Qualification {
        doc /*
            Qualified means the quantity-specific required checks currently pass; Unqualified means this
            has not been established. Reportable faults remain separate under AG-001.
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
