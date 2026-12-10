# ID-001 — Item Definition Elaboration

| Attribute | Value |
|---|---|
| Revision / release | 1.3 Draft, 2026-10-06; prior release ID-001-R1.0 in Git |
| Status | Draft: defines supplied BMW mechanical platform assumption and electrical/electronic retrofit boundary |
| Upstream | [PD-001 Draft1.6](../../README.md); released PD-001-R1.1 retained in [Git](README.md#release-and-history) |
| Related records | [Requirements](REQ-001_Requirements.md); [decisions/issues](DEC-001_Decisions_and_Open_Issues.md); [index](README.md) |

## 1. Purpose, authority and coverage

This document defines operational context, boundary interactions and safety-analysis inputs for the **Modified BMW X2City personal electric scooter**. PD-001 owns project scope, component selections, mission/performance/environment, constraints and broader scenarios. DEC-001 owns current owner decisions and their supersession. REQ-001 owns approved obligations and planned verification; the summaries here introduce no additional requirements. Its [PD obligation disposition](REQ-001_Requirements.md#pd-obligation-disposition) records upstream retention and remaining derivation across the full PD scope.

The ID-001-R1.0 input baseline and earlier safety, functional and architecture records remain historical releases in Git; this changed working revision and its scope-aligned successors are Draft. Unresolved electrical/electronic engineering and verification remain assigned downstream. Owner decisions, requirements, assumptions and demonstrated evidence remain distinct. The built pack/BMS selection is fixed. Owner-selected ControlUnit hardware has a common-housing packaging constraint, nominal 5 V controller-supply and nominal 12 V lighting-supply constraints, and a VD18MT power boundary supplied directly from BatteryControl’s BMS-protected pack output. These summarize fixed hardware context, not rail design or acceptance. Sensing, algorithms, electrical safety mechanisms and acceptance remain downstream; see [DEC-CU-001](DEC-001_Decisions_and_Open_Issues.md#dec-cu-001).

## 2. Item boundary, actors and interfaces

<a id="external-mechanical-platform-assumption"></a>
### 2.1 Vehicle item and functional development system

The item is the electrical/electronic retrofit as installed on the selected BMW X2City: the motor's electrical and control interfaces, accelerator and VD18MT, removable battery and BMS, EPCS, lights and brake-handle electrical input, wiring, electrical protection, software and calibration. The project treats the selected BMW X2City frame, running gear, steering, mechanical brakes, battery tray and lock as a supplied external platform. Their mechanical design, structural/dynamic suitability, condition, braking adequacy, retention strength and service life are assumed to be supplied and fit for the intended use; this project does not design or qualify those mechanical properties. Existing bay fit, normal access and the owner's basic tray/lock handling sequence are supplied interface facts/procedure, not mechanical engineering acceptance tasks. The EPCS project owns electrical/electronic compatibility, safe energy, electrical continuity/insulation, and motor, sensor, lighting and control behavior at its boundaries.

The **Electrical Propulsion and Control System (EPCS)** is the functional development system in PD-001 §4.4, covering energy storage/supervision, distribution, motor/rider/brake-input control, vehicle supervision, HMI, lighting and diagnostics. It is not a particular controller board; development-responsibility interfaces do not remove supplied electrical components from the functional system.

The same battery when removed remains in the project's electrical handling and storage scope. Electrically connected but unseated/unlocked is an intermediate electrical-safety configuration, not readiness. Installed regeneration is a separate riding function. The 16-inch wheel basis, payload/total-mass reference, speed, grade, range and use profiles are supplied duty inputs for electrical propulsion sizing and qualification; they do not create frame, wheel, brake, handling or structural qualification work.

### 2.2 Actors and boundary interactions

| Actor/entity | Interaction | PD-001 interface |
|---|---|---|
| Rider | Accelerator, mechanical-lever actuation (electrical state input only), VD18MT controls and supplied battery handling/locking procedure | IF-EXT-001 |
| Private paved surface | Grade, speed/load duty and disturbances supplied to EPCS performance qualification | IF-EXT-002 |
| Other people, vehicles, obstacles | External collision/interference context | IF-EXT-003 |
| Ambient/parking environment | Heat/cold, sun, moisture, contamination, snow and freeze/thaw; exposed battery bay | IF-EXT-004, IF-EXT-007 |
| Removed battery | Same pack crosses riding, handling and storage configurations | IF-EXT-005 |
| Maintainer/developer/service equipment | Inspection, isolation, measurement, calibration and controlled development | IF-EXT-006 |

The EPCS receives accelerator position, shared electrical brake-handle state information, VD18MT level/speed/light commands and the VD18MT power-control interface. The supplied mechanical steering and braking remain external platform functions; the EPCS does not create their availability or establish their mechanical adequacy.

The **fixed brake interface** is a passive, polarity-independent, resistance-coded network: each normally open contact has a parallel release resistor and permanent series resistor; two branches join through a passive Y into one two-wire trunk. Four finite codes represent neither/left/right/both pressed. It is not two independent electrical channels. The [brake reference](SystemArchitecture/DriverInteraction/MechanicalBrakeDetection/BrakeSignalMeasurement/BrakeSignalMeasurement.md) owns resistance values, terminal measurements, provenance and inherent diagnostic limits. The left lever operates the front mechanical brake; the right operates the rear. Only that interface is adopted; sensing, excitation/loading, protection, acquisition, classification, filtering, timing and diagnostic coverage must be derived (DEC-REF-002; WS-OI-012).

The [VD18MT reference](SystemArchitecture/DriverInteraction/HMIControl/HMIControl.md#vd18mt-device-reference-vd18mt-tongsheng-uart-interface) owns project-independent device/protocol facts. Vehicle meanings and selected-unit qualification belong to this workstream. Historical implementation reuse under DEC-REF-001 is not evidence for new vehicle behavior (WS-OI-008–010).

### 2.3 Fixed battery and BMS integration

The same removable pack contains **70 Samsung INR18650-35E cells in 14S5P**; construction, initial bay fit and working operation are owner-confirmed. **JBD SP14S004P14S50A** and its **UART** are selected. The owner confirms the installed BMS is JBD SP14S004 hardware V1.0 with firmware 3.2; it is connected but not fully configured, and deriving and qualifying its configuration is current engineering work. [BAT-001](SystemArchitecture/BatteryControl/BatteryAssembly/BatteryAssembly.md#fixed-inputs-and-provenance) owns ratings, derivations and source limitations; [ARCH-001](SystemArchitecture/X2CityMCU.md) allocates the cell bank and UART interpretation while treating the supplied BMS, including its firmware, as a composite integration boundary.

The nominal pack reference is 50.4 V; full-cell-test voltage 58.8 V is not an 80% actual-SOC setpoint. The cell bank gives ideal continuous discharge/charge design references of 40/10 A; these are not host software current clamps. Supplied-BMS physical over-current protection must be configured, commissioned, read back and validated against the conservatively selected assembled-pack envelope. BMS observations cover 14 parallel-group voltages and available probes, not every individual cell condition. Qualified temperature and minimum/maximum group voltage feed BatterySupervision operating curves, while physical current protection is enforced by the configured BMS; SOC quality is used for display/reporting and range qualification only, not as a capability prerequisite. A qualified zero limit means known no capability, while an unqualified physical assessment remains unknown even when its conservative effective limit is zero. Battery protection must automatically release when current qualified safe conditions are restored, without controller restart or host UART write. Vendor capability to meet this remains unverified and is an installed-unit acceptance gate; successful readback alone does not establish current safe qualification.

Resolve the non-isolated UART's manufacturer restriction, switched-negative/power references, B+ exposure and physical protection integration before interconnection. BMS charge-path interruption during motor generation, communication faults, automatic BMS protection recovery and controller restarts require coordinated vehicle energy/fault handling. Normal battery handling and detached independence remain controlling. See [battery integration requirements](SystemArchitecture/BatteryControl/BatteryControl.md), DEC-BAT-002 and PD OI-040/041/045/046/048/061.

The [battery event matrix](SystemArchitecture/BatteryControl/BatteryControl.md#battery-event-and-recovery-matrix) distinguishes initial qualification, ordinary restrictions, recognized telemetry/protection faults and expected versus failed vehicle energy paths. Required physical protection remains applicable when the vehicle controller/UART is unavailable. [ARCH-001](SystemArchitecture/X2CityMCU.md#battery-protection-and-reset-responsibilities) assigns controller-startup effects and battery protection responsibilities.

## 3. Intended use and operating envelope

PD-001 §§6–8 control the one-adult-plus-luggage private-property mission, reference range/acceleration/grades, mass and environmental exposure. RQ-001 qualifies at least 70 km using a new battery inside **10–80% actual SOC**; energy outside that window receives no qualification credit. Riding ambient is **−10…+40°C** under DEC-BAT-002; fitted/empty-bay outdoor storage remains −15…+40°C. Cold-soaked controller/electronics startup is within the ambient domain, but the owner requires the battery sufficiently warm for propulsion: Draft [BATSUP-012–015](SystemArchitecture/BatteryControl/BatterySupervision/Specification/DischargeCapability.sysml) assigns zero discharge ceiling at cell temperature ≤−5°C. Cell-surface discharge limits are −10…60°C and charge acceptance for regeneration is 0…45°C, with conservative integrated limits to be derived; cold/weather performance allowances remain subject to applicable component limits.

The 130 kg total carried mass remains the defined electrical propulsion performance/range duty input. Any payload and component-mass figures describe that assumed use case; the project does not set a vehicle mass ceiling, certify payload capacity, or require whole-platform mass acceptance. The supplied platform's mechanical suitability remains an external assumption under §2.1.

Storage duty is **168 h outdoors with the battery fitted or empty bay exposed**, and **672 h for the detached pack dry indoors at 15–30°C**. Both battery duties start at normal full charge, 80% actual SOC subject to qualified conservative tolerance; entry above 80% or below qualified normal full is outside duration qualification. Normal post-storage conditioning, energy preparation if needed, and qualification may precede use, with stored condition inspected first. No guaranteed remaining range or forced discharge is implied ([DEC-STO-001–002](DEC-001_Decisions_and_Open_Issues.md#dec-sto-001); PD §8.2).

Road grip, load, motor/battery capability and operating/safety limits constrain the rider-demand behavior below. A torque-demand accelerator does not replace vehicle performance obligations. Unspecified numerical limits, tolerances and response bounds remain open; §6 identifies the derivation work.

## 4. Operating conditions and transitions

### 4.1 Use of the existing operating-state vocabulary

These externally meaningful conditions elaborate PD-001 §9; they do not prescribe an internal state machine. Vehicle off/parked can coexist with removed-pack storage.

| State | Operational meaning |
|---|---|
| VS-001 — Service-isolated | Apply the upstream isolation definition. Zero commanded torque does not establish absence of stored energy or motor-generated voltage. |
| VS-002 — Parked/off | VD18MT power control; no motor stationary holding. |
| VS-003 — Startup/initialization | Every normal or unexpected restart runs fresh self-tests and reassesses Ready prerequisites. Both torque signs remain unavailable before Ready. |
| VS-004 — Ready | Complete entry guard below is satisfied. Readiness permits valid demand; it does not command torque. |
| VS-005 — Propelling | Valid positive demand under active profile, brake priority and current limits; forward torque may be requested during rollback after Ready. |
| VS-006 — Coasting/braking | Profile-dependent coasting/regeneration and independent mechanical braking; §5 governs their interaction. |
| VS-008 — Fault/performance-limited | Common fault inhibition (§4.4), temperature faults (§5.8), low-charge limits (§5.7) and continued operation after VD18MT communication loss have distinct conditions. |
| VS-009 — Shutdown | Accepted while moving; withdraw both torque signs and reject new torque requests. Abrupt withdrawal is permitted. |
| VS-010 — Diagnostic/development | Upstream controlled test context; no additional torque permission defined here. |
| VS-011 — Battery removal/refitting | §4.2 sequence; no commanded propulsion during handling. Fit/connection alone establishes neither isolation nor Ready. |
| VS-012 — Removed-pack storage | Detached-pack temperature, storage and residual-energy conditions remain applicable. |

**Ready entry**, after every normal or unexpected restart, requires together: successful startup self-tests; valid accelerator/brake information; valid VD18MT level and speed settings received during that startup; qualified required physical battery information; qualified required temperature information; standstill; physical accelerator rest; no currently present recognized fault or unqualified required condition; and applicable operating permissives. Actual SOC availability/quality is not a Ready prerequisite. Unknown speed is not standstill. Physical rest is fully released, not the 35% virtual neutral. Earlier pedal release while rolling or stored settings alone do not qualify. Initial interpretable speed requests of zero or above 40 km/h qualify as 40 km/h. Valid brake actuation or displaced accelerator position is not inherently a fault, although entry/torque guards still apply.

Trace: DEC-STA-001, DEC-FLT-007, DEC-TMP-002; REQ-SYS-STA-001–007. Startup qualification and measurable guards remain open.

### 4.2 Normal battery handling and power-control sequence

Refitting: **connect scooter power connector → place pack in base tray → lock with the original BMW X2City mechanism**.

Removal: **VD18MT switch-off → unlock → lift from tray → disconnect**. Subsequent switch-on uses the VD18MT power button and the full Ready guard. The same switch-off action is accepted while stationary or moving; gradual torque withdrawal is not required.

Connection before seating/locking is part of the supplied handling procedure. Electrical contact energization/isolation, residual or generated energy, contamination and abnormal energized handling remain to be resolved; mechanical lock/fit sensing and interlocking are outside project scope (DEC-BAT-001, DEC-PWR-001; REQ-SYS-BAT-001/003, REQ-SYS-PWR-001–003; WS-OI-007/011).

### 4.3 Requested and active riding levels

The scooter uses the level communicated by the VD18MT at every normal or unexpected startup, including after power loss or battery removal. No scooter-defined default or cross-boot restoration of a prior selection is required; current-startup receipt still gates Ready (DEC-LVL-003).

Changed level or speed requests apply only at **simultaneous standstill and physical accelerator rest**. Until then, the display can show the requested setting while the previous active value governs behavior. The latest valid pending request applies when the guard is met, without another selection. No pending-change or distinct Ready indication is required (DEC-HMI-007). Pending level changes cannot alter the active torque mapping or resumption profile (DEC-LVL-001–003, DEC-SPD-001; detailed setting rules in REQ-001).

### 4.4 Communication loss, common fault response and startup assessment

VD18MT communication loss alone preserves otherwise available operation using last valid settings, including normal lighting. Active/pending settings remain distinct and their application guards continue. Current valid accelerator/brake input controls torque; the last torque command is not frozen. Communication return alone requires neither restart nor a new Ready transition. Current-startup receipt of valid level/speed information remains mandatory before initial Ready; deliberate shutdown/supply loss is separate (DEC-FLT-001; REQ-SYS-FLT-001–002).

**Common fault response:** currently recognized faults, invalid accelerator/brake/speed information, recognized invalidity/loss of required physical battery or motor-output information, temperature-limit violations and required-temperature-information faults inhibit both commanded torque signs while present or while required information remains unqualified. SOC information loss alone affects SOC display/reporting only and does not cause a battery fault or inhibit otherwise-qualified operation. Actual BMS-reported errors and independent required physical-data faults retain their applicable current-condition reaction. The same response applies during startup and riding; a fault or unqualified required condition during startup prevents Ready. Abrupt withdrawal is permitted in every level.

When a fault clears, current required checks and inputs qualify, and operating guards pass, affected function recovers automatically without restart, an additional rider gesture, or past-fault latch. Normal startup self-tests and first-drive standstill/physical-accelerator-rest guards remain required on power-on or unexpected restart; a past fault alone does not invalidate completed startup admission or force another standstill. Ordinary initial qualification is not automatically a fault; missing SOC does not block Ready, while other required physical battery information gates only dependent function. Detection coverage, qualification periods and finite responses remain downstream.

While powered and supply is available, VD18MT and front/rear lighting continue wherever electrical protection and the affected functions permit, subject to the accepted loss of auxiliary power at the battery-current cutoff when qualified voltage capability reaches zero (§5.7) and qualified lighting availability. A known qualified unavailable allocation overrides all illumination, including brake indication and the startup fallback, and remains effective in the powered lighting context through unqualified, invalid, lost or expired availability until qualified available status returns. Initially unknown availability alone does not switch lighting off or replace the existing startup/fault fallback. Normal commands and brake-light rules remain effective whenever the qualified allocation permits lighting. Torque inhibition/reporting alone neither switches lights off nor forces brake brightness; continued function through a failed device/supply or after shutdown is not promised.

Trace: DEC-FLT-002–011, DEC-TMP-001–003; REQ-SYS-FLT-003–012, REQ-SYS-TMP-001–002, REQ-VEH-AUX-001. Report selection (§5.6), brake-light release (§5.5), low-SOC recovery (§5.7) and torque recovery have different conditions.

## 5. Rider-demand and braking behavior

### 5.1 Torque interpretation and riding profiles

The accelerator requests **signed motor-produced rear-wheel torque**, not travel speed or acceleration. Positive is the scooter's forward direction; actual motion also depends on grade, grip, load and mechanical braking.

| Active level | Position-to-torque behavior |
|---|---|
| 0 | Entire travel requests positive torque; physical rest coasts at zero commanded torque; no regeneration. Gentlest initial positive response and greatest upward curvature. |
| 1–4 | Below common neutral: negative regenerative demand; neutral: zero; above neutral: positive demand. Curves become progressively more linear and regenerative strength increases with level. |
| 5 | Linear positive/negative branches, strongest permitted regeneration, no intentionally added response ramp/delay. Physical response bounds and operating limits still apply. |

All levels share the same maximum permitted positive-torque endpoint at full accelerator under equivalent conditions; equal regenerative maxima are not required. The positive curve preference is exponential-like, with no selected equation/exponents. Levels 1–5 share a provisional **35% neutral**, normalized from physical rest at 0% to full application at 100%. Curve shape, time response and low-speed taper are separate properties.

Trace: DEC-TRQ-001–002, DEC-LVL-001; REQ-SYS-TRQ-001–009; WS-OI-002–003.

### 5.2 Mechanical braking, priority and resumption

Either lever inhibits positive propulsion. Levers request mechanical braking only; permitted accelerator-requested regeneration remains additive. Mechanical stopping remains independent of electrical power/regeneration.

When both valid levers are released, current valid positive accelerator demand resumes automatically under remaining permissives, without a normal brake-release pedal reset. Resumption uses the active level's ramp; **Level 0 uses Level 1's ramp only**, retaining its own full-travel mapping/no regeneration; Level 5 adds no ramp. This does not bypass Ready or fault inhibition.

Shared brake-network codes can conceal physical faults: an open contact-only bypass may appear released, while resistance/leakage faults can imitate valid codes. Complete opens/shorts differ from nominal codes, but coverage is unproven. The shared trunk/Y affects both identities; invalidity need not identify a handle. The fixed reference owns these limitations. REQ-SYS-BRK-009–011 remain deferred diagnostic proposals, not adopted sensing requirements.

Trace: DEC-BRK-001–002, DEC-REF-002; REQ-SYS-BRK-001–012; WS-OI-003, WS-OI-012.

### 5.3 Regenerative availability, stopping and restoration

Regeneration requires valid accelerator demand and all applicable permissives, including qualified battery charge capability. The 90% SOC boundary is longevity context; zero charge capability follows the existing calibrated maximum-group-voltage/charge-temperature curve at/above canonical `V_h`. Normal discharge capability follows the minimum-group-voltage/discharge-temperature curve, including zero at/below canonical `V_l`. See [BatterySupervision.voltageDeratingCalibration](SystemArchitecture/BatteryControl/BatterySupervision/Specification/CommonCurrentCapabilities.sysml), subject to product validation. The 10%/90% SOC boundaries do not create independent control comparisons or ceilings; validate voltage/SOC correspondence for the longevity intent. Recovered charge above 80% remains available for ordinary propulsion and is excluded from RQ-001 qualification. Profile selection cannot override limits.

| Condition | Behavior |
|---|---|
| Approaching standstill under regeneration | Progressively taper negative torque to zero. Levels 1–5 share a taper start speed to be established during system validation; equal taper shapes are not required. |
| Stationary scooter | No motor holding torque; deliberate positive launch remains permitted after Ready. |
| Backward rolling | Regenerative-range demand commands zero torque. Valid positive demand requests forward torque under the profile/limits, without an intermediate stop or pedal reset after Ready. |
| Hand parking after each riding stop | Manual forward/backward movement produces no commanded regeneration. Re-enable application only after actual forward travel with applied positive motor torque resumes. A blocked request, stationary torque or forward torque during rollback does not qualify. |
| Upper voltage charge endpoint | Abrupt withdrawal is permitted when the qualified charge capability reaches zero; no anticipatory comfort fade is required. Approximately 90% SOC is longevity context only. |
| Active VD18MT speed cutoff or 40 km/h | Both torque signs are withdrawn abruptly; §5.5 applies. |

For **ordinary nonfault operating restrictions**, previously lost regenerative capability cannot increase while motion continues and the accelerator continuously stays in the regenerative range. Leaving that range **or** full standstill qualifies recovery for that restriction episode, even if qualification precedes clearance. Once qualified and current limits permit, capability returns automatically without another rider action. Already being stationary qualifies; partial reductions follow the same rule. Each separate episode needs its own qualification.

Capability recovery is not a torque command. Demand, low-speed taper, limits and the powered-forward-travel condition after a stop still govern application. These standstill/range-exit and powered-forward guards apply to ordinary regenerative restrictions only; they shall not hold fault-induced withdrawal after the fault clears and current required evidence qualifies. Common/temperature fault inhibition releases automatically when its current fault is absent and required conditions qualify. The HMI has no dedicated regeneration-availability indication; underlying faults remain reportable.

Trace: DEC-REG-001–006, DEC-TRQ-003, DEC-HMI-001, DEC-HMI-006; REQ-SYS-REG-001–011, REQ-SYS-TRQ-010; WS-OI-005–006, WS-OI-013.

### 5.4 Rider-visible battery charge

Display rider-usable charge linearly over **10–80% actual SOC**, clamped to empty/full outside that window. Visible percentage uses the same scale. Displayed 0% is the 10% SOC mapping endpoint; it is not the voltage cutoff, a control SOC, or proof that remaining propulsion is usable.

Unknown/untrustworthy SOC displays empty/0% only as a fallback. Trustworthy data restores the normal mapping independently of current fault reporting and functional inhibition. SOC loss makes RQ-001 qualification data unusable but does not stop riding or inhibit otherwise-qualified control. The fallback cannot qualify Ready or control physical capability. Display resolution, rounding and selected-unit presentation remain unverified.

Trace: DEC-HMI-002, DEC-HMI-005; REQ-VEH-HMI-002–003, REQ-VEH-HMI-012; WS-OI-008–009, WS-OI-018.

### 5.5 Lighting and remaining HMI control functions

While powered and supplied, front and rear normal illumination follow the VD18MT light command together, subject to qualified lighting availability. Before the first valid powered-session command, normal lights are off; afterward, communication loss retains the last valid command. A known qualified unavailable allocation overrides both lamps and the startup fallback, persisting through availability unqualification until qualified available status returns; initially unknown availability alone preserves existing startup/fault behavior wherever power and protection permit. The §5.7 battery-current cutoff at the qualified voltage endpoint may remove supply, including to brake lighting.

The two-wire VCC/GND rear light provides dim normal illumination and full-bright brake indication. While powered, **either operated lever**, **actual active electrical braking**, or **unqualified brake-lever or actual motor-braking information** independently requires full rear brightness, including during startup (DEC-LGT-002), overriding normal off/dim whenever lighting availability is not qualified unavailable. A known qualified unavailable allocation overrides all illumination, including brake indication and startup full brightness, and persists through availability unqualification until qualified available status returns; initially unknown availability alone retains existing startup/fault behavior within power and protection limits. Lever actuation applies at standstill and without net deceleration; passive slowing or a wholly suppressed regenerative request is insufficient. The front retains its normal command. Return the rear to normal dim/off only when both levers are qualified released and active electrical braking is qualified absent, even if torque inhibition or a fault report remains. Dimming suitability/brightness/response are unverified; supply PWM was only an owner example.

Valid VD18MT speed requests are clamped to **at most 40 km/h**, including the first startup request. A decoded **0 km/h** means no limit requested and normalizes to **40 km/h** under the same application guards. A change still waits for standstill/rest: 25 km/h active plus a 50 km/h request means 40 km/h pending, then 40 km/h active at the guard. Uninterpretable speed values preserve prior active/valid pending settings and cannot satisfy initial receipt; their treatment does not reject other valid fields automatically.

At/above the active forward speed cutoff, and unconditionally at 40 km/h, **both commanded torque signs are zero with abrupt withdrawal** in every level. Gravity may still increase speed; mechanical brakes control downhill overspeed. Below the cutoff, positive demand returns automatically from current pedal position using §5.2’s resumption profile, subject to other permissives. Regenerative recovery remains separate.

Control speed uses fixed nominal **16-inch wheels**, independent of VD18MT wheel-size settings. Incorrect displayed speed caused solely by rider wheel-size misconfiguration is accepted; actual control limits remain unchanged. Loaded circumference, raw/special setting validity, speed accuracy and finite responses remain open.

Powered walk assistance is excluded; a walk command alone requests no torque. Normal valid accelerator propulsion and manual parking remain applicable.

Trace: DEC-HMI-003–004, DEC-LGT-001–002, DEC-SPD-001–002; REQ-VEH-LGT-001–010, REQ-SYS-CUR-004, REQ-SYS-LGTHW-005, REQ-SYS-SPD-001–009, REQ-VEH-WLK-001; WS-OI-008–010, WS-OI-015–016.

Battery current is provided continuously to the VD18MT through recurring messages while powered and communication is available (DEC-HMI-008; REQ-VEH-HMI-020). Report discharge or regenerative charging current as a positive magnitude clamped to 51 A; the unsigned field does not distinguish direction. Unavailable/invalid battery-current information is reported as 0 A; valid data restores the normal mapping. This reporting fallback does not establish zero physical current or valid control/protection information. Quantization, validity criteria, accuracy and update bounds remain WS-OI-009.

### 5.6 Fault indication

Fault and warning reporting follows qualified current conditions, independently of functional reaction or current torque demand. Project codes are transmitted values, not verified visible hexadecimal text; some assignments broaden the device reference's labels.

The [project code and current-condition reporting table](DEC-001_Decisions_and_Open_Issues.md#dec-flt-003) defines the assignments, including low-charge warning, input/battery/temperature faults, blocked motor and generic fallback. RidingControl maps qualified current conditions to distinct known reportable wire codes. HMIControl cycles those codes in ascending numeric order (0x01, 0x03, 0x04, 0x05, 0x06, 0x07, 0x0A, 0x0D), a display sequence and not severity priority. Each distinct code appears once per round; empty set transmits 0x00 and one-code set continuously transmits that code. Invalid brake reporting does not identify a handle.

Each code uses the same positive finite calibrated dwell. `errorCodeDwellTimeSeconds` is immutable compiled calibration on HmiInformationProcessing; changing it requires a rebuild. The value remains TBD pending validation. When the current code ceases to be present, selection advances immediately to the next remaining code. Membership changes among other codes do not restart the unchanged current code's dwell. Only currently present qualified conditions are included; clearing a condition removes its code, and no report-selection/history latch survives condition clearance, communication loss/return or restart. No fault-event chronology or time fields are used. Startup-only missing qualification is not a fault; unknown source status is neither healthy nor a known active code.

The reportable 0x01 code is the union of a current qualified disabled charge/discharge MOS condition and the independent qualified low-voltage condition. Qualified both-ON clears the MOS cause; voltage cause clears only above calibrated `V_l` with qualified group-voltage evidence. Actual SOC at/below 10% alone does not set 0x01. Unknown MOS state remains unknown and follows existing required-information policy. Actual battery faults, including BMS-reported thermal errors, use 0x07; applicable independently recognized temperature-limit faults outside the supplied-BMS battery path use 0x06. SOC information loss alone is not a battery fault.

Fault reporting and torque inhibition have separate lifetimes. Functional inhibition follows current fault presence and required-information qualification. When a fault is absent, current required checks and inputs qualify, and operating guards pass, affected function recovers automatically without restart or extra rider gesture (§4.4), regardless of which code is currently transmitted. Physical fault responses and brake-light release do not depend on display selection.

Trace: DEC-FLT-003–008, DEC-FLT-010 (superseded), DEC-HMI-006, DEC-TMP-001; REQ-SYS-HMIP-003–008, REQ-VEH-HMI-004–017; WS-OI-008–010, WS-OI-018–019.

### 5.7 Low-charge operation and recovery

| Qualified minimum group voltage | Battery discharge-current capability |
|---|---|
| Above canonical calibrated `V_l` with qualified group-voltage evidence | Under remaining battery, path and operating limits |
| At/below the qualified voltage endpoint | Zero |

Charge capability, including regeneration, independently follows qualified charge temperature and maximum-group-voltage capability and is zero at/above canonical calibrated `V_h` (see linked BatterySupervision calibration). The 90% SOC boundary is longevity context only; it is not a control ceiling.

BatteryControl/BatterySupervision owns discharge capability using qualified temperature, minimum group voltage and configured physical/path limits; normal discharge has no numerical SOC comparison. Zero applies at/below canonical calibrated `V_l` (see linked BatterySupervision calibration); recovery follows the existing curve under other qualified limits and normal profiles. Product validation checks voltage/SOC correspondence for the longevity intent, without adding an SOC controller gate. Abrupt withdrawal is permitted. The cutoff alone creates no fault/latch or restart classification and does not alter any other current fault response. The separate report-only 0x01 low-charge warning follows the same qualified lowest-group-voltage endpoint, not actual SOC 10%; it clears above `V_l` with qualified group-voltage evidence. A qualified disabled charge/discharge MOS remains a separate OR cause for 0x01.

Ordinary voltage restriction recovery while powered needs no restart; physical power loss invokes normal startup/Ready guards, including physical accelerator rest, before torque. The cutoff may remove auxiliary power, including display, lights/brake light and MCU, subject to physical realization and qualified lighting availability; continued operation or warning is not guaranteed without power. The cutoff does not guarantee physical isolation, zero parasitic/self-draw, all-fault protection or indefinite storage. RQ-001's ≥70 km qualification within the 10–80% actual-SOC window remains required; unavailable SOC makes qualification data unusable but does not functionally stop riding.

Trace: DEC-SOC-001; REQ-SYS-SOC-003/004/005/008, REQ-VEH-PWR-001 (Draft REQ/AS alignment updated; physical realization and validation remain pending); WS-OI-017–018.

### 5.8 Temperature-limit faults and common fault response

A currently recognized violation of an applicable upper **or lower** component temperature limit invokes §4.4's common response: **both torque signs inhibited, no reduced/selective operation, no Ready while the fault is present**. Once the violation clears and required temperature information and operating guards are valid, inhibition releases automatically without restart or extra rider gesture. This applies regardless of the initially affected component/function and permits abrupt withdrawal in every level.

Required temperature information must qualify before Ready. Recognized invalidity/unavailability invokes the same fault response; ordinary initial qualification alone is not a fault. Invalid information does not itself prove a hot/cold violation: use the applicable specific fault code, otherwise 0x05. Known non-battery thermal-limit violations use retained 0x06 under §5.6; BMS-reported battery thermal faults use 0x07.

DEC-TMP-003 clarifies that qualified discharge-permissible/charge-ineligible cell temperature allows otherwise eligible propulsion with regeneration ordinarily unavailable. It creates no new fault/availability indication; regeneration recovers under its normal restriction rules. Actual applicable operating-limit violations, required-temperature-information faults and recognized forbidden charge transfer retain the fault response above.

Integrated limits, reference/margins, information requirements, qualification/fault boundaries, coverage and finite responses remain open. No pre-limit derating curve, sensor, estimator or heating/cooling mechanism is selected.

Trace: DEC-TMP-001–002; REQ-SYS-STA-007, REQ-SYS-TMP-001–002; WS-OI-019.

## 6. Safety-analysis handoff and unresolved definition work

PD-001 §7 owns the broader normal-situation, fault and foreseeable-misuse register. These interactions supplement it for hazard analysis; they are not assessed hazards, safety goals or selected safeguards.

| Situation / potential malfunction | Analysis focus and trace |
|---|---|
| Torque during moving restart, held-accelerator startup or incomplete qualification | Unintended positive/negative torque; complete simultaneous Ready guard, persistent-fault rediscovery and fresh tests without retained history. DEC-STA-001, DEC-FLT-007; WS-OI-001–002, WS-OI-007, WS-OI-010, WS-OI-018–019. |
| Level/speed change applied before its guard; faulty above-40 normalization | Torque magnitude/sign changes at fixed pedal position, especially Level 0 versus regenerative levels; active/pending separation and clamp-to-40. DEC-LVL-002, DEC-SPD-001; WS-OI-003, WS-OI-009, WS-OI-015. |
| Brake override fails, valid code hides actuation, or automatic resumption is incorrect | Mechanical braking/propulsion conflict; shared-loop aliases/common dependencies and unproven detection coverage; Level 5 direct resumption. DEC-BRK-001–002, DEC-REF-002; WS-OI-003, WS-OI-012. |
| Regeneration withdraws during descent or returns unexpectedly | Independent mechanical braking duty, no dedicated availability warning, abrupt physical charge-capability/speed/fault withdrawal, partial recovery and event ordering. An owner expectation of rare cutoff is not frequency evidence. DEC-REG-001–004, DEC-SPD-001, DEC-HMI-001; WS-OI-005, WS-OI-013, WS-OI-015. |
| Braking during hand pushing, failure to resume after powered forward travel, incorrect rollback/taper/holding | Distinguish capability from application, repeated-stop behavior, deliberate launch from holding, and torque direction from travel direction. DEC-REG-002–003, DEC-REG-005–006, DEC-TRQ-003; WS-OI-001, WS-OI-003, WS-OI-005–006. |
| Torque persists above a cutoff or returns incorrectly during repeated speed crossings | Both-sign speed cutoff, zero battery discharge capability at/below canonical calibrated `V_l`, current demand/ramp/brake priority and downhill overspeed. Validate voltage/SOC correspondence for longevity intent without an SOC controller gate. DEC-SPD-001, DEC-SOC-001; WS-OI-013, WS-OI-015, WS-OI-017. |
| Charge/temperature limits exceeded, SOC display mistaken for actual charge, or false Ready/recovery | Charge acceptance and temperature/voltage capability limits; 10–80% display/range mapping and normal-full preparation remain separate SOC contexts, with no 10%/90% control gate; empty fallback, missing required physical information and temperature common fault response. DEC-REG-001, DEC-SOC-001, DEC-FLT-005–007, DEC-HMI-002, DEC-HMI-005, DEC-TMP-001–002; WS-OI-005, WS-OI-017–019. |
| Continued low-charge/auxiliary operation exceeds battery capability | Current-SOC qualification, permitted abrupt limits, residual auxiliary consumption and separate all-load/storage protection. DEC-SOC-001, DEC-FLT-009; WS-OI-017–018. |
| VD18MT communication fails/recovers or wheel size is misconfigured | Continued live rider control without usable HMI, guarded retained settings, startup receipt, trustworthy actual speed independent of accepted display mismatch. DEC-FLT-001, DEC-SPD-001–002; WS-OI-001, WS-OI-008–010, WS-OI-015. |
| A fault is undetected, its reaction fails, or restart grants operation despite a current fault | Diagnostic/self-test coverage, initial qualification versus fault recognition, current-condition inhibition and sudden loss of propulsion/electrical braking. Passing defined tests is not proof of complete coverage. DEC-FLT-002–007, DEC-TMP-001–002; WS-OI-007, WS-OI-010, WS-OI-012, WS-OI-018–019. |
| Fault indication is wrong, premature, replaced/cleared incorrectly or survives restart as stale history | Wire/display correspondence, current-condition membership, ascending numeric cycling and dwell, reporting without torque demand, and separation from physical reaction. DEC-FLT-003, DEC-HMI-006; REQ-SYS-HMIP-003; WS-OI-008–010, WS-OI-019. |
| Normal/brake lighting is missing or misleading | Overlapping brake triggers, invalid-input brightness, valid-release return despite current faults, passive-slowing exclusion, protection-limited auxiliary continuity and lamp suitability. DEC-HMI-003, DEC-LGT-001, DEC-FLT-009; WS-OI-012–013, WS-OI-016. |
| Walk command creates torque; moving shutdown removes torque | Excluded walk assistance, permitted abrupt shutdown and residual/motor-generated energy. DEC-HMI-004, DEC-PWR-001; WS-OI-007–010, WS-OI-013. |
| Connected battery is unseated/unlocked or contacts are contaminated | Intentional handling intermediates, energized misuse, retention, isolation, exposed contacts and detached-pack transition. [REQ-SYS-BAT-003](SystemArchitecture/Specification/BatteryHandling.sysml) defines accessible-interface protection without selecting sensing/interlocks. DEC-BAT-001; FM-018, FM-024; WS-OI-011. |

Battery selection adds explicit supplied-BMS/UART, temperature, generated-energy and limited-observability analysis inputs (§2.3); the earlier lifecycle review below does not qualify that integration.

DEC-001 records this workstream's unresolved thresholds, tolerances, profiles, interfaces, diagnostic coverage, timing, reporting and protection/qualification dependencies; it supplements PD-001's upstream issue register. REQ-001 retains proposed acceptance cases. No safety assessment or vehicle execution evidence is asserted here.

### Lifecycle coverage review

The table maps lifecycle coverage to its current PD and item-elaboration records. It supports item-definition/hazard-analysis input; it neither closes downstream issues nor verifies vehicle behavior.

| Area | Controlling PD coverage | Item elaboration | Remaining derivation / evidence |
|---|---|---|---|
| Riding | §§6.1–6.6, 7–9; OS-001–003, OS-006–008 | §§3–5; startup, controls, braking, limits and faults | Profiles/limits, fault coverage and performance evidence: WS-OI-001–003/005–006/010/013/015–019 |
| Shutdown | §9 VS-002/009; OBJ-005 | §§4.1–4.2/4.4; moving shutdown and fresh restart | Completion, residual/generated energy and supply behavior: WS-OI-007–008 |
| Battery handling | §§5.1, 6.7, 9, 11.8; OS-005/007, FM-003/018/024 | §§2.1/4.2/6; connection before seating, normal sequence and energized misuse | Contact/lock suitability, exposed energy and abnormal handling: WS-OI-011; OI-062 |
| Storage | §§6.6–6.7, 8.2–8.4, 9; OS-004/005, VS-002/012, FM-024/026 | §§2–4.1/5.7; vehicle/removed-pack conditions and residual consumption | Normal-full entry tolerance, exposure, protection and energy allowances: OI-056/061/063 |
| Maintenance | OBJ-009, IU-019/020, CON-027, §§9/11.8; VS-001/010, IF-EXT-006 | §§2.2/4.1/4.4; competent maintainer, isolation/test context and fresh startup | Service procedures/access, isolation, maintenance/replacements and durability acceptance: OI-045–047/050 |
| Foreseeable misuse | §7 FM-001–026; additional situations in §9; exclusions in §17 | §§2/4/6 supplement the upstream register | Assess consequences and acceptable responses in hazard analysis, then derive safeguards/verification; inclusion does not promise normal functionality during misuse |

Service return requires fresh startup and the full Ready guard. Service completion does not bypass fault clearing. The [service contract](SystemArchitecture/X2CityMCU.md#context-service-and-durability-service-acceptance-contract) distinguishes diagnostic observations from current inhibition, physical output and isolation; its information presentation is partially allocated in ARCH-001. Battery/wear-part replacement does not restart the modified-vehicle life clock.

## 7. Configuration

ID-001-R1.0 was released by Dominik on 2026-09-09 with controlled open issues. Git retains earlier drafting and release records.
