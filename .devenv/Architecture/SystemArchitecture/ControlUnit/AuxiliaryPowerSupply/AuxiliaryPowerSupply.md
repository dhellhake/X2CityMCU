# AuxiliaryPowerSupply

`LE-AUXILIARY-POWER-SUPPLY` is a ControlUnit-owned hardware responsibility. It receives battery-derived power and provides nominal 5 V controller supply to ComputePlatform and nominal 12 V lighting supply outward through ControlUnit to LightControl. BatteryControl supplies VD18MT directly from its BMS-protected pack output through DriverInteraction; compatibility with the VD18MT voltage class remains an acceptance gate.

## Interfaces

| Flow | Boundary | Fixed constraint |
| --- | --- | --- |
| Battery input | ControlUnit `batteryPower` to `batteryPowerIn` | Battery-derived source; detailed range and protection remain to be qualified. |
| Controller supply | `controllerSupplyPowerOut` through ControlUnit to ComputePlatform | Nominal 5 V. Compute board logic remains 3.3 V. |
| Lighting supply | `lightingSupplyPowerOut` through ControlUnit to LightControl | Nominal 12 V. |

See the [SysML model](AuxiliaryPowerSupply.sysml) and [requirements](Specification/Requirements.sysml).

## Design and qualification boundary

No rail topology, regulator, input range, tolerance, capacity, efficiency, thermal rating or protection design is selected. These and startup, wake/sleep availability, load-sharing, simultaneous-load and current/thermal margin acceptance remain downstream engineering gates.

The existing motor Hall interface requires a supply allocation to be evaluated. The selected EVM provides a 3.3 V option, while the observed motor installation used 5 V Hall power and external 3.3 V pull-ups. This document does not claim a compatible 5 V connection, capacity or acceptance from this supply element. See [ControlUnit power interfaces](../ControlUnit.md#power-interfaces-and-acceptance-gates).

**Status:** Draft. Requirements: [REQ-SYS-APS-001 (nominal 5 V controller supply) and REQ-SYS-APS-002 (nominal 12 V lighting supply)](Specification/Requirements.sysml). The VD18MT is supplied directly from BatteryControl’s BMS-protected pack output.
