package X2CityContract_HmiElectricalInterface {
    private import X2CitySharedContracts::*;
    private import X2CityContract_HmiControl::*;
    private import X2CityContract_BatteryControl::*;
    private import X2CityContract_ComputeHardware::*;

    item def HmiDisplayRequestData {
        doc /* Raw protocol bytes received from the supplied display. Qualification, integrity/context, framing and meaning are established inside the vehicle; this type makes no supplied-display metadata claim. */
        attribute bytes:Integer[*];
    }
    item def HmiControllerReportData {
        doc /* Raw protocol bytes sent from the vehicle to the supplied display. It makes no physical-transmission or display-acknowledgement claim. */
        attribute bytes:Integer[*];
    }
    item def HmiPowerLockSignal {
        doc /* Raw supplied VD18MT power-lock line. It is a supplied electrical signal that must be conditioned to an MCU-safe wake signal by vehicle hardware; it is not a UART/software command. Physical voltage, pin and conditioning realization belong to ARCH-002. */
    }
    port def HmiDevicePort {
        doc /* Vehicle-side logical VD18MT exchange boundary. It carries supplied-display energy, raw protocol bytes and the supplied power-lock signal; conductor, pin, ground and voltage-class realization belongs to ARCH-002. Receive integrity/context is vehicle-local evidence, not metadata asserted by the supplied display. */
        out item displayPower:BatteryPower;
        out item informationToDisplay:HmiControllerReportData;
        in item informationFromDisplay:HmiDisplayRequestData;
        in item powerLock:HmiPowerLockSignal;
    }
}

package X2CityComponent_HmiElectricalInterface {
    private import X2CityContract_HmiControl::*;
    private import X2CityContract_HmiElectricalInterface::*;
    private import X2CityContract_BatteryControl::*;
    private import X2CityContract_ComputeHardware::*;

    part def HmiElectricalInterface { // LE-HMI-ELECTRICAL
        /* Hardware responsibility transforms System logical HMI energy and information exchanges to their physical realization. It supplies vehicle-local transport evidence with received bytes, transmits software-prepared bytes, identifies and qualifies the conditioned physical power-lock state while awake, and conditions the supplied raw power-lock line to an MCU-safe controller wake signal. Framing and protocol interpretation remain HmiInformationProcessing responsibilities. ARCH-002 owns conductors, pins, ground, voltage class and connector detail. BatteryControl makes protected battery power available directly to the display independently of MCU startup and sleep; the wake path is hardware-level and does not require UART or running software. */
        port vd18mtConnection:HmiDevicePort { doc /* Vehicle-side logical VD18MT connection. */ }
        port displayPowerIn:BatteryPowerInputPort { doc /* Direct protected battery power available to the VD18MT on/off function independently of MCU startup and sleep. */ }
        port uartReceivedDataOut:HmiUartReceivedDataOutputPort { doc /* Received display UART bytes plus electrical-interface integrity for software parsing. */ }
        port uartTransmittedDataIn:HmiUartTransmittedDataInputPort { doc /* Software-prepared controller UART bytes plus integrity for electrical transmission. */ }
        port powerLockObservationOut:HmiPowerLockObservationOutputPort { doc /* Publishes awake Active/Inactive/Unknown state and separate integrity for the conditioned physical VD18MT power-lock signal. */ }
        port controllerWakeOut:ControllerWakeOutputPort { doc /* Conditioned MCU-safe wake signal derived from the supplied raw power-lock line. */ }
        flow batteryPowerToDisplay from displayPowerIn.batteryPower to vd18mtConnection.displayPower;
        flow informationToDisplay from uartTransmittedDataIn.transmittedData.transmittedBytes to vd18mtConnection.informationToDisplay.bytes;
        flow informationFromDisplay from vd18mtConnection.informationFromDisplay.bytes to uartReceivedDataOut.receivedData.receivedBytes;
    }
}

package X2CityHardware_Vd18mtElectricalConnection {
    private import X2CityContract_HmiElectricalInterface::*;

    item def Vd18mtGroundReturn {
        doc /* VD18MT pin 1 / black wire: common ground return. */
    }
    item def Vd18mtBatteryPositiveSupply {
        doc /* VD18MT pin 3 / yellow wire: battery-positive P+ supply from the vehicle into the display. */
    }
    item def Vd18mtUartTransmit5VClass {
        doc /* VD18MT pin 2 / green wire: controller TX to display RX, 5-V UART class. */
    }
    item def Vd18mtUartReceive5VClass {
        doc /* VD18MT pin 4 / white wire: display TX to controller RX, 5-V UART class. */
    }

    port def Vd18mtElectricalPort {
        doc /* Physical five-wire VD18MT endpoint; it carries power, reference, UART signals and switched power lock. */
        inout item groundReturn:Vd18mtGroundReturn { doc /* Pin 1 / black wire: common ground return. */ }
        out item batteryPositiveSupply:Vd18mtBatteryPositiveSupply { doc /* Pin 3 / yellow wire: vehicle P+ supply to the display. */ }
        out item uartTransmit:Vd18mtUartTransmit5VClass { doc /* Pin 2 / green wire: controller TX to display RX. */ }
        in item uartReceive:Vd18mtUartReceive5VClass { doc /* Pin 4 / white wire: display TX to controller RX. */ }
        in item powerLock:HmiPowerLockSignal { doc /* Pin 5 / red wire: switched battery-positive power lock from the display. */ }
    }

    interface def IfA006Vd18mtElectricalConnection {
        doc /* Physical VD18MT wire connection. Ground is a common electrical reference, not a data message. */
        end vehicleHarness:Vd18mtElectricalPort;
        end suppliedDisplay:~Vd18mtElectricalPort;
        connect vehicleHarness.groundReturn to suppliedDisplay.groundReturn;
        flow vehicleHarness.batteryPositiveSupply to suppliedDisplay.batteryPositiveSupply;
        flow vehicleHarness.uartTransmit to suppliedDisplay.uartTransmit;
        flow suppliedDisplay.uartReceive to vehicleHarness.uartReceive;
        flow suppliedDisplay.powerLock to vehicleHarness.powerLock;
    }

    part def Vd18mtElectricalConnectionContext {
        doc /* Connection context for the existing HC-VEH-HARNESS and HC-RIDER boundaries. These ports represent boundaries only; this context adds no hardware item or containment. */
        port vehicleHarness:Vd18mtElectricalPort;
        port suppliedDisplay:~Vd18mtElectricalPort;
        interface vd18mtDeviceConnection:IfA006Vd18mtElectricalConnection
            connect vehicleHarness to suppliedDisplay;
    }
}
