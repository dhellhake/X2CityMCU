# ControlUnit

`LE-CONTROL-UNIT` groups three EPCS system-electronics responsibilities under one logical owner. It owns exactly three children: [ComputePlatform](ComputePlatform/ComputePlatform.md), [MotorDriver](MotorDriver/MotorDriver.md), and [AuxiliaryPowerSupply](AuxiliaryPowerSupply/AuxiliaryPowerSupply.md). The logical functions hosted by ComputePlatform remain owned by their existing system components. In particular, MotorPositionEstimation remains a Traction function owner of Hall and phase-observation processing; the MotorDriver board may contribute physical circuitry to that measurement path without becoming its logical owner.

ControlUnit receives `batteryPower` from BatteryControl. It routes that battery power bidirectionally to MotorDriver for traction, and feeds AuxiliaryPowerSupply. The auxiliary supply provides nominal 5 V `controllerSupplyPower` to ComputePlatform and nominal 12 V `lightingSupplyPower` outward to LightControl. BatteryControl supplies the VD18MT directly from its BMS-protected pack output through DriverInteraction; the voltage class and compatibility remain acceptance gates.

The enclosure shared by these three assemblies is a fixed packaging constraint. This architecture does not define mechanical enclosure design.

## Responsibility and interfaces

| Element | Responsibility | Navigation |
| --- | --- | --- |
| `LE-CONTROL-UNIT` | Contains ComputePlatform, MotorDriver and AuxiliaryPowerSupply, and joins the battery, motor-actuation, controller-supply and lighting-supply boundaries. The selected boards and common housing are fixed realization and packaging constraints. | [SysML model](ControlUnit.sysml), [requirements](Specification/Requirements.sysml) |
| `LE-TRACTION-HW` (`MotorDriver`) | Provides the selected traction driver board contribution and its physical actuation boundary. It does not own MotorPositionEstimation. | [MotorDriver record](MotorDriver/MotorDriver.md) |
| `LE-COMPUTE` | Vehicle compute infrastructure and host for system software realizations. | [ComputePlatform record](ComputePlatform/ComputePlatform.md) |
| `LE-AUXILIARY-POWER-SUPPLY` | Provides controller and lighting supply interfaces from battery-derived power. | [AuxiliaryPowerSupply record](AuxiliaryPowerSupply/AuxiliaryPowerSupply.md) |

```mermaid
flowchart LR
    BatteryControl[BatteryControl] <-->|batteryPower| CU[ControlUnit]
    CU <-->|batteryPower| MD[MotorDriver]
    CU -->|batteryPower| APS[AuxiliaryPowerSupply]
    APS -->|nominal 5 V controllerSupplyPower| CP[ComputePlatform]
    APS -->|nominal 12 V lightingSupplyPower| LightControl[LightControl]
    APS -->|battery-voltage-class passthrough; distinct from 5 V/12 V rails| DriverInteraction[VD18MT via DriverInteraction]
    CU -->|physicalMotorActuation| Motor[installed motor / external physical context]
    TractionControl[TractionControl] -->|phase-excitation command| MD
    MD -->|stage and protection evidence| TractionControl
    MD -. physical circuitry contribution .-> MPE[MotorPositionEstimation remains Traction-owned]
```

<a id="context-energy-and-protection-energy-and-protection"></a>
<a id="context-energy-and-protection-energy-and-protection-requirements"></a>
<a id="context-energy-and-protection-energy-state-configuration-and-protection-acceptance"></a>

## Power interfaces and acceptance gates

Battery current coordination remains with BatteryControl and RidingControl; ControlUnit distributes physical power without numerical current-ceiling enforcement. Supplied BMS undervoltage protection addresses unavoidable controller, display and residual loads under accepted settings, while its protective threshold, physical coverage and residual current remain to be derived and verified separately from normal operating capability. The system energy and protection requirements remain controlling for all-load, abnormal-condition, residual and generated-energy responses: [REQ-SYS-ENE-001–004](../Specification/EnergyAndProtection.sysml).

The nominal 5 V and 12 V rails are fixed system constraints, not completed rail designs. The existing normal-Ready and traction allocation reserve must account for controller-board consumption, DC/DC input draw and conversion losses. Its fixed 0.2 A lighting calibration is a battery-side equivalent; it is not a 12 V lighting-load current, and changing the output rail does not change that interpretation. Rail input range and tolerance, output tolerance, current capacity, thermal behavior, startup/sleep behavior, and margins across simultaneous loads remain unqualified engineering gates. No numerical rating or converter implementation is selected here. ComputePlatform's STM32 board retains its stated 3.3 V logic domain.

The EVM reference includes a 3.3 V Hall supply option, while the observed motor installation used a 5 V Hall supply and external 3.3 V pull-ups. The required Hall supply allocation, loading, acceptance and relationship to the new rails remain to be resolved; this overview does not claim that the auxiliary supply meets or is connected to that need.

Wake and sleep enable availability remain required across the physical supply implementation. An independent traction inhibit is still mandatory; the selected EVM's lack of that solution remains an open acceptance issue and is not solved by ControlUnit allocation. VD18MT power is supplied directly from BatteryControl’s BMS-protected pack output, independent of the ControlUnit’s nominal 5 V and 12 V rails. Physical protection, residual energy, generated energy and load continuity retain their governing system requirements and verification gates.

**Status:** Draft. See [REQ-SYS-CU-001](Specification/Requirements.sysml), [ARCH-002](../../ARCH-002_Hardware_Architecture.md), and the [owner decision](../../DEC-001_Decisions_and_Open_Issues.md#dec-cu-001).
