# TractionControl
## Traction control

`LE-TRACTION-CONTROL` is the Traction child responsible for commanding phase excitation and for motor/traction-board temperature plus rail observation. It contains software `LE-MOTOR-CTRL` and holds a non-owning reference to ControlUnit-owned `LE-TRACTION-HW` (`MotorDriver`). `LE-MOTOR-POSITION` remains an independent Traction sibling: it is the sole logical owner of Hall and phase-current/voltage measurement evidence and final electrical position. The ControlUnit-owned MotorDriver is referenced by TractionControl for its physical interface; the same board may contribute Hall/phase observation circuitry to MotorPositionEstimation without transferring that logical ownership.

```mermaid
flowchart LR
    subgraph TR["LE-TRACTION"]
        direction LR
        subgraph TC["LE-TRACTION-CONTROL"]
            MC["LE-MOTOR-CTRL\nsoftware"]
        end
        MD["ControlUnit-owned LE-TRACTION-HW\nMotorDriver"]
        TC -.->|non-owning reference| MD
        subgraph MPE["LE-MOTOR-POSITION\nindependent sibling"]
            MSM["LE-MOTOR-SIGNAL"]
        end
    end
    MPE -->|qualified angle and phase current| MC
    MD -->|motor / board temperature\nPVDD / GVDD physical evidence| MC
    MC -->|phase-excitation command| MD
    MD -->|protection and physical-stage evidence| MC
    MC -->|startup prerequisite and categorized condition evidence| S["Session"]
    MSRC["motor-signal physical source\noutside TractionControl"] -->|direct Hall / phase / bridge evidence| MSM
```

`MotorControl` owns semantic qualification and the control law. It consumes qualified electrical angle and phase current from MotorPositionEstimation, then commands the selected Hall-sensored FOC phase excitation. A zero torque command, `PhaseExcitationCommand.actuationInhibited`, and `TractionStageEvidence` of physical output are three different facts. `TractionHardwareProtectionEvidence` records independent hardware shutdown, which remains effective independently of software. HC-TRACTION-POWER/HC-INPUT-FE can physically support both logical roles without creating a logical `LE-TRACTION-HW` to MotorSignalMeasurement observation route.

GVDD measurement, qualification, and local operating-condition evaluation remain inside TractionControl. RidingControl receives the resulting startup prerequisite and categorized condition evidence for current-fault response and report selection, without restart-dependent fault retention; no numeric qualified GVDD value crosses the boundary. Generic acquisition/conversion health continues over its existing service-health route.

| Boundary | Rationale |
|---|---|
| `LE-MOTOR-POSITION` → `LE-MOTOR-CTRL` | Qualified rotor angle and current are control inputs; direct Hall and phase observations remain with MotorSignalMeasurement. |
| `LE-TRACTION-HW` → `LE-MOTOR-CTRL` | Temperature and PVDD/GVDD remain physical evidence until MotorControl qualifies their semantics. Fast PVDD and regular GVDD stay distinct; qualified GVDD and its operating-condition decision remain local to TractionControl. |
| `LE-MOTOR-CTRL` → `LE-TRACTION-HW` | `PhaseExcitationCommand` is a command with explicit `actuationInhibited`; `TractionStageEvidence` and `TractionHardwareProtectionEvidence` return separately. |

See [parent requirements](TractionControl.md), [MotorControl allocation](MotorControl/MotorControl.md), and [MotorDriver allocation](../../ControlUnit/MotorDriver/MotorDriver.md). Numerical thresholds, settling periods, detection budgets and protection coverage remain derivation and acceptance gates.

## Traction control requirements

**Draft successor allocation — 2026-10-02.** **Type:** System Requirement. **Target:** `LE-TRACTION-CONTROL`, which owns `LE-MOTOR-CTRL` and references ControlUnit-owned `LE-TRACTION-HW` (`MotorDriver`).

This successor moves the residual traction temperature and PVDD/GVDD responsibilities from the obsolete generic Input leaves into TractionControl. GVDD measurement, qualification, and operating-condition evaluation are local; only the resulting startup prerequisite and categorized condition evidence cross to RidingControl, which applies functional vehicle fault inhibition only while current faults or required unqualified conditions remain and composes the current reportable code set; HMIControl owns code cycling. A currently applicable temperature-limit or required-temperature-information fault inhibits both signs while present or unqualified, then recovers automatically when absent and current requirements qualify. It adds no derating behavior.



The direct Hall and phase-current/voltage observations are outside this component's logical measurement boundary. [MotorPositionEstimation](../MotorPositionEstimation/MotorPositionEstimation.md) owns `LE-MOTOR-SIGNAL`; hardware can provide the shared physical realization without making MotorDriver the logical producer.

## Specification

- [Requirements](Specification/Requirements.sysml)
