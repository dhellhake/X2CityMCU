# DEC-001 — Decisions and Open Issues

**Draft revision 2.0 — 2026-10-06**, based on approved **DEC-001-R1.0**. This unreleased successor records the owner scope decision and surviving electrical/electronic integration decisions. It does not revise historical released snapshots or claim physical verification.

[PD-001 Draft1.6](../../README.md) owns current project scope, missions, performance and constraints; [ID-001](ID-001_Item_Definition.md) owns item context; [REQ-001](REQ-001_Requirements.md) owns historical records and current Draft obligations/planned verification. [Index](README.md) defines source/status conventions. PD-001-R1.1 and REQ-001-R2.0 are the historical releases; current PD/ID/DEC changes are Draft and do not revise those snapshots. [Git history](README.md#release-and-history) retains their records.

## Current owner decisions

These entries consolidate owner decisions recorded 2026-09-06–10 and the scope correction of 2026-10-06; later explicit corrections supersede earlier choices. REQ-001 carries current requirement traceability; the issue register below retains unresolved electrical/electronic definition and evidence. No numerical tolerance, sensing/control realization, formal safety classification or successful test is implied.

Unless stated otherwise, torque means commanded motor-produced rear-wheel torque: positive points forward, negative provides regeneration during forward travel. Every torque permission remains subject to Ready, valid demand, brake priority and applicable operating/safety limits. Zero commanded torque does not promise zero passive drag or generated voltage. “Abrupt permitted” allows but does not mandate that response; “abrupt required” excludes deliberately added comfort ramps. Finite physical response and measurement bounds remain to be derived.

<a id="dec-arch-002"></a>
### DEC-ARCH-002 — Operational and reporting interfaces

Owner, 2026-10-28: adopt [AG-001](SystemArchitecture/X2CityMCU.md#ag-001-operational-and-reporting-interfaces) as the governing interface guideline for future architecture and requirements work.

<a id="dec-arch-003"></a>
### DEC-ARCH-003 — BatteryStatus and current battery fault effect

Owner, 2026-10-28: apply the BatterySupervision refinements in [REQ-SYS-BATSUP-017, 019–021 and 023–027](SystemArchitecture/BatteryControl/BatterySupervision/Specification/FaultHandling.sysml) and the reporting allocation in [REQ-SYS-BMS-010](SystemArchitecture/BatteryControl/Specification/Reporting.sysml) under AG-001. Qualified battery limits/operating qualification govern battery functional behavior; reporting-only `BatteryStatus` exposes concurrent recognized battery-fault and live MOS-disabled warning conditions, plus the independent low-discharge-voltage status, with unknown states distinguishable. Under [REQ-SYS-BATSUP-019](SystemArchitecture/BatteryControl/BatterySupervision/Specification/FaultHandling.sysml), faults recognized under BATSUP-017 (accepted actual BMS-reported fault or startup version/group-count mismatch), BATSUP-022 (required startup checks/data still unavailable or unqualified 1 s after polling begins), or BATSUP-023 (expiry of a previously qualified required cyclic field) withhold dependent battery branches with zero effective limits only while the fault is current or required evidence remains unqualified; current evidence recovery releases the affected branch automatically, subject to its current operating guards. Ordinary restrictions, qualified zero limits and initial missing qualification are not by themselves faults; other valid measurements retain independent validity. RidingControl maps qualified current conditions to distinct report codes; HMIControl owns display cycling. BatterySupervision publishes qualified recognized-fault status without HMI code mapping or local display priority. `lowDischargeVoltageWarning` remains a separate status condition and not a fault event or functional input. HMI report encoding/selection follows current-condition cycling under DEC-FLT-003. Recognition/publication/delivery timing, probe mapping, coverage and physical response remain controlled engineering derivation. BATSUP-018 is retired: physical battery thermal protection is allocated to BMSDEV-005, physical current protection to BMSDEV-004, and configuration acceptance remains BMSDEV-002. BatterySupervision retains recognition/publication of BMS-reported faults under BATSUP-017/020; sensor and protection acceptance remain qualification gates.

<a id="dec-arch-004"></a>
### DEC-ARCH-004 — Software realization and unit requirements pending

Owner, 2026-10-28: withdraw the project software-realization architecture, detailed-design documents and Unit Requirements from the active workspace to focus current work on the System Architecture and retained System-level Abstract Software Requirements. The prior design remains available in Git history at `d31fb8e`; this note does not reproduce or archive that design. Future software realization, detailed design and Unit Requirements remain pending. The current System/Abstract Software/Abstract Hardware catalogue and its logical responsibility targets remain active; no System-level Abstract Software obligation is withdrawn.

<a id="dec-cu-001"></a>
### DEC-CU-001 — ControlUnit allocation and supply constraints

Owner decision, 2026-11-04: allocate one `ControlUnit` composite under EPCS, containing exactly ComputePlatform, MotorDriver and AuxiliaryPowerSupply. BatteryControl supplies battery power to ControlUnit; ControlUnit supplies MotorDriver for bidirectional traction energy and AuxiliaryPowerSupply. AuxiliaryPowerSupply provides nominal 5 V controller supply to ComputePlatform and nominal 12 V lighting supply outward to LightControl. BatteryControl supplies the VD18MT directly from the BMS-protected pack output; its voltage class and compatibility remain acceptance gates. TractionControl references the same MotorDriver contribution; this does not duplicate board ownership. MotorPositionEstimation retains logical Hall/phase observation ownership even where MotorDriver contributes physical circuitry.

The nominal 5 V and 12 V rails are fixed architecture constraints; input range, tolerance, capacity, thermal performance, and wake/sleep/load margins remain open qualification gates. No numeric values or rail design are selected. The shared housing is a fixed packaging constraint, not project mechanical design. The selected EVM still lacks the required independent traction inhibit; this allocation does not claim that gap is resolved. Hall 5 V supply allocation and load acceptance remain open. See [ControlUnit overview](SystemArchitecture/ControlUnit/ControlUnit.md#power-interfaces-and-acceptance-gates) and [AuxiliaryPowerSupply](SystemArchitecture/ControlUnit/AuxiliaryPowerSupply/AuxiliaryPowerSupply.md).

<a id="dec-arch-005"></a>
### DEC-ARCH-005 — Riding current-budget ownership

Owner, 2026-10-28: represent RidingControl as a System composite of `LE-RIDING-POLICY` and `LE-CURRENT-CONSUMPTION-COORDINATION`. The coordinator is the sole shared traction-current budget authority and uses a validated fixed worst-case auxiliary reserve. It consumes qualified signed pack current only for central sustained-excess supervision; loss of that observation alone changes its qualifier and does not invalidate other BatterySupervision outputs or otherwise qualified reserve-based budgets. MotorControl enforces allocated discharge and regenerative-charge budgets with its own qualified average inverter DC-current estimate, not BMS pack current. If auxiliary demand alone exceeds discharge capability, zero traction cannot resolve the excess; existing all-load protection and auxiliary-continuity obligations remain applicable, subject to the 2026-10-31 clarification below. Reserve evidence, accuracy, timing and physical protection acceptance remain open; this decision adds no numeric limit or new fault code.

Owner, 2026-10-31: normal battery-current coordination remains with BatteryControl and RidingControl, including MotorControl enforcement and budget-derived lighting availability. ControlUnit distributes physical power and has no numerical current-ceiling enforcement allocation. The supplied BMS protects unavoidable controller, display and residual loads against over-discharge through its undervoltage cutoff under accepted settings. This supersedes the earlier physical-distribution numerical-ceiling assumption; the BMS protective threshold remains to be derived independently of the normal operating cutoff, and residual current need not immediately become zero. Existing energy, protection and auxiliary-continuity obligations remain applicable.

<a id="dec-scope-001"></a>
### DEC-SCOPE-001 — Electrical/electronic retrofit on supplied BMW platform

Owner decision, 2026-10-06: the project covers electrical/electronic retrofit and integration on the supplied BMW X2City platform. Mechanical platform functions and fitness are external assumptions defined at [ID-001 §2.1](ID-001_Item_Definition.md#external-mechanical-platform-assumption), with no project mechanical design or qualification. Project scope includes motor electrical/control integration, removable-pack cells/BMS and electrical handling safety, brake electrical input and propulsion priority, HMI/lights, wiring, connectors, electrical/thermal/energy protection and E/E service/durability. The fixed 16-inch wheel basis, 130 kg total-mass duty case and speed/grade/range profiles remain supplied inputs for EPCS sizing/qualification. This narrows project scope; prior releases and reviews do not approve the changed scope.

<a id="dec-bat-001"></a>
### DEC-BAT-001 — Battery removal and refitting

Refit: connect the scooter power connector → place the battery in the base tray → engage the original BMW mechanical lock → switch on through VD18MT. Remove: switch off through VD18MT → unlock → lift from tray → disconnect. No commanded propulsion during normal handling (PD VS-011). Connection outside the tray is possible and alone establishes neither readiness nor safe touch conditions; no lock sensor/interlock is selected. Source: owner sequence; PD §§5.1, 6.7, 9, 11.8 / OI-062.

<a id="dec-bat-002"></a>
### DEC-BAT-002 — Built pack, selected BMS and riding temperature

Owner, 2026-09-10: the already fabricated, working battery fits the bay and comprises **14S5P / 70 Samsung INR18650-35E cells** (exact model explicitly confirmed). Use the selected **JBD SP14S004P14S50A BMS through UART**; this designation records selection/provenance for the 14S50A variant. The owner subsequently confirms the installed BMS is JBD SP14S004 hardware V1.0 with firmware 3.2, connected but not fully configured, and expects its configuration to be derived by this engineering. Effective settings and physical integration acceptance remain to be qualified through commissioning/integration; firmware 3.2 is the installed version, not a protocol revision. Dedicated runtime startup checks are specified separately in BatterySupervision; they do not replace ordinary UART/schema qualification. Draft `REQ-SYS-BATSUP-007..011` and `012..015` use a shared BMS-reported nominal pack-capacity reference captured once at normal/unexpected controller startup and held for that entire controller cycle to assess regenerative and discharge capability. Later live capacity updates and ordinary source expiry/reinitialization do not change the cycle reference. The selected source is the V12 Basic (`0x03`) base nominal-capacity field; the separate optional full-charge-capacity extension is not selected. Installed-unit field encoding, scale and semantics remain qualification evidence. This nominal configuration/source reference is not proof of measured or aged pack capacity. [REQ-SYS-BATSUP-012..015](SystemArchitecture/BatteryControl/BatterySupervision/Specification/DischargeCapability.sysml) define the accepted discharge-current ceiling and qualification rules. Independent SOC, protection and fault rules remain applicable. Reported operation does not establish mass, range, environmental or protection qualification.

Owner, 2026-10-27: the existing voltage taper endpoints are parameterized through the canonical [BatterySupervision.voltageDeratingCalibration](SystemArchitecture/BatteryControl/BatterySupervision/BatterySupervision.sysml), retaining their current assigned values. Product validation shall establish accepted values within the pack/cell envelope, with each pair independently qualified under REQ-SYS-BATSUP-016. These compiled parameters are immutable at runtime; changes require rebuild, deployment and restart.

Owner, 2026-10-27; temperature mapping clarification, 2026-10-28: capability tapers use qualified BMS readings directly, without numerical uncertainty compensation. For voltage, use the maximum and minimum of all fourteen qualified group readings as the high and low inputs; for temperature, use qualified T2 (the owner-confirmed centre-pack probe) directly as `Tcell` for both current curves. Selected Basic (`0x03`) temperature order is MOS/T1/T2 with exactly three values; BMSIF-008 owns decoding and qualification. Product validation shall check measurement adequacy and cutoff behavior. Accuracy, coverage, lag, calibration, applicable thermal-trip thresholds, installed wire/schema acceptance, response timing and protection qualification remain open.

Owner, 2026-10-28: accept the BatterySupervision polling and timing targets as defined by the existing [BMSIF/BATSUP requirements](SystemArchitecture/BatteryControl/BatterySupervision/BatterySupervision.md#specification). They are engineering targets requiring installed-unit validation; source sample age, energy/protection margins and downstream physical response remain open evidence gates.
Owner, 2026-10-29: narrow routine BMS UART reads to Basic information (`0x03`) and group voltages (`0x04`); no runtime identity-string read is required. The existing startup firmware-version and series-group checks both remain on the same accepted Basic (`0x03`) response. Physical BMS hardware identity, effective configuration and commissioning acceptance remain in force.

After review of the 35E cell limits, the owner changed the minimum **riding ambient from −15°C to −10°C**. Riding maximum remains +40°C; outdoor storage separately retains −15…+40°C. The owner confirms the battery shall be sufficiently warm for propulsion: per [REQ-SYS-BATSUP-012–015](SystemArchitecture/BatteryControl/BatterySupervision/Specification/DischargeCapability.sysml), cells at or below −5°C have zero discharge ceiling. Cold-soaked controller/electronics startup remains in the ambient qualification; propulsion is permitted only when qualified cell temperature and the other discharge conditions yield nonzero capability. No heating/cooling design is selected. Regeneration remains subject to the separate charging envelope.

<a id="dec-bat-003"></a>
### DEC-BAT-003 — Battery operating curves and physical current protection

Owner, 2026-10-28: select the BatterySupervision curves conservatively within actual cell, BMS and assembly capabilities. It publishes the existing temperature/voltage curve minimum under its specified path, qualification and current-fault rules; normal vehicle control enforces communicated budgets, while physical current protection is allocated to the configured supplied BMS. Ideal 40 A discharge/10 A charge cell-bank references are not host clamps, and the BMS 50 A designation does not establish a regenerative allowance. Commissioning and physical validation remain open. See [REQ-SYS-BMSDEV-004](SystemArchitecture/BatteryControl/BatteryAssembly/Bms/Specification/BmsIdentityAndConfiguration.sysml), [REQ-SYS-BMSPOL-001](SystemArchitecture/BatteryControl/BatterySupervision/Specification/CommonCurrentCapabilities.sysml), [BATSUP-007–011](SystemArchitecture/BatteryControl/BatterySupervision/Specification/RegenerativeChargeCapability.sysml) and [BATSUP-012–015](SystemArchitecture/BatteryControl/BatterySupervision/Specification/DischargeCapability.sysml).

[BAT-001](SystemArchitecture/BatteryControl/BatteryAssembly/BatteryAssembly.md#fixed-inputs-and-provenance) records manufacturer evidence and derived voltage, capacity, current, mass, storage and electrical-interface consequences. Its JBD documents are family/protocol references, not verified actual-unit settings. Preserve the applicable SOC, range, speed, regenerative charge-acceptance and fault policies. Electrical integration and acceptance remain open; supplied battery fit and handling procedures are platform context. This 2026-10-06 Draft narrows project scope; prior requirement approvals do not approve the changed scope.

<a id="dec-pwr-001"></a>
### DEC-PWR-001 — Power control and shutdown

The VD18MT power button switches operation on/off. The same switch-off action works while moving and at standstill; movement need not delay shutdown. Both commanded torque signs cease; abrupt withdrawal is permitted. Supplied mechanical braking remains external. Shutdown completion, residual/generated energy and electrical handling conditions remain WS-OI-007 / WS-OI-011.

Owner correction, 2026-10-02: the VD18MT on action asserts its switched pin-5 wire; vehicle hardware scales/conditions that voltage to an MCU-safe level to wake the selected STM32H723VGT6 from a selected deep-sleep mode. This confirms the on/wake path only. Mode, eligible wake input, circuit and electrical bounds remain open for derivation; wake does not establish Ready or drive permission. The established switch-off requirements remain in force; clarification of pin-5 deassertion response and the MCU sleep-entry mechanism is pending and is not inferred from this correction.

<a id="dec-sta-001"></a>
### DEC-STA-001 — Common Ready-entry guard

After every normal start or unexpected restart, Ready requires all of these together:

- Valid accelerator and brake information.
- Valid VD18MT level and speed-setting information received during that startup.
- Trustworthy actual SOC and qualified information needed to establish operation within temperature limits.
- Successful startup self-tests, standstill and fully released physical accelerator rest.
- No current fault inhibition; all other operating permissives satisfied.

Neither torque sign is allowed before Ready. Ready permits demand; it does not command torque. Standstill/rest are simultaneous entry conditions, not continuing riding conditions. Releasing while rolling and reapplying before stopping does not qualify. Physical rest is not the virtual neutral; unknown speed is not standstill. Absence of a detected fault or a stored/displayed value does not establish valid current-startup information.

Initial qualification alone is not automatically a fault; failed SOC initialization follows DEC-FLT-007. An interpretable initial speed request of zero or above 40 km/h qualifies as 40 under DEC-SPD-001. Missing initial settings still block Ready. Sources: owner startup clarifications; PD OBJ-003 / VS-003–004 / FM-001.

<a id="dec-lvl-001"></a>
### DEC-LVL-001 — Six riding profiles

| Level | Behavior |
|---|---|
| 0 | Positive propulsion over full accelerator travel; rest gives zero torque/coasting; no regeneration. It is not assistance-off. |
| 1–4 | Progressively more linear positive/negative mappings and stronger permitted regeneration; level-dependent response ramps. |
| 5 | Linear mapping within each torque branch; strongest permitted regeneration and no deliberately added smoothing, delay or time ramp. |

Operating limits and low-speed taper still apply; curve/response definitions are DEC-TRQ-001–002.

<a id="dec-lvl-002"></a>
### DEC-LVL-002 — Requested and active levels

The VD18MT may display and retain a new selection immediately. The previous active profile remains until standstill and physical accelerator rest coincide, then the current requested level applies without another selection. Requested and active levels can therefore differ temporarily; no storage/state-machine realization is selected.

<a id="dec-lvl-003"></a>
### DEC-LVL-003 — VD18MT authority across restarts

At every normal or unexpected startup, including after power loss or battery removal, the scooter takes the level communicated by the VD18MT. No scooter-defined default, cross-boot level restoration or requirement that the VD18MT preserve a prior selection remains. A parser's initial Level 0 is not a received selection. Current-startup receipt and all Ready guards remain mandatory; subsequent changes retain DEC-LVL-002's standstill/rest guard. This supersedes the earlier last-selected-level retention requirement. Source: owner functional-ambiguity answers 3–4, 2026-09-09.

<a id="dec-trq-001"></a>
### DEC-TRQ-001 — Signed wheel-torque request and profiles

Accelerator position requests wheel torque, not speed or closed-loop vehicle acceleration/deceleration. At full accelerator, all six levels request the same maximum available permitted positive torque under equivalent conditions; that maximum can vary with speed, SOC, temperature and other limits.

Lower-level positive mappings start gently and rise more sharply later, becoming linear at Level 5. An exponential-like shape is an owner preference, not a selected equation. Negative mappings in Levels 1–5 also become more linear with level, with increasing maximum regenerative strength; their negative endpoints need not be equal. Level 5 is proportional within each branch without deliberate delay/ramp. Level-dependent regenerative time gradients in Levels 1–4 become more direct with level; static curve and time response are separate.

Low-speed taper and event-specific withdrawal/recovery in DEC-REG-002–004 / DEC-SPD-001 / DEC-SOC-001 override ordinary profile shaping where specified. Sources: owner torque/profile clarifications; PD OBJ-003 / OBJ-012 / PERF-001–004.

<a id="dec-trq-002"></a>
### DEC-TRQ-002 — Accelerator travel and provisional neutral

Travel is 0% at fully released physical rest and 100% at maximum. In Levels 1–5, a common **35% provisional virtual neutral** separates negative demand below, zero at neutral and positive demand above. System validation may change it; measurement, tolerance and deadband remain open. Level 0 uses its entire travel for positive torque, with zero at rest.

<a id="dec-trq-003"></a>
### DEC-TRQ-003 — Positive demand during rollback

After Ready, positive accelerator demand while moving backwards applies forward torque using the active positive profile in any Level 0–5. Backward motion alone requires neither an extra stop nor a pedal reset. Brake priority and normal permissives apply; valid demand may continue through zero into forward travel. This is deliberate propulsion, not automatic holding/rollback arrest. It does not establish a rollback stopping time/distance or qualify return to regeneration until forward motion with applied positive torque occurs. Source: owner, 2026-09-07; PD PERF-004 / WS-OI-006.

<a id="dec-brk-001"></a>
### DEC-BRK-001 — Mechanical braking and accelerator priority

Either lever inhibits positive accelerator propulsion. Levers operate the supplied mechanical brakes and never request regeneration. Otherwise permitted accelerator-requested regeneration may act alongside those external brakes. The project assumes supplied mechanical braking is available and adequate; lever priority does not cancel permitted negative accelerator demand. Sources: owner; PD OBJ-004 / OS-006 / FM-002 / CON-010.

<a id="dec-brk-002"></a>
### DEC-BRK-002 — Positive-torque resumption profile

When both valid levers are released, act on current valid positive accelerator demand without a pedal reset, subject to other permissives. Levels 1–4 use their active resumption ramp, Level 0 uses Level 1’s ramp while retaining its own static mapping/no regeneration, and Level 5 has no deliberately added ramp. The same response governs positive return below a VD speed cutoff and after ordinary battery voltage restriction recovery (DEC-SPD-001 / DEC-SOC-001).

<a id="dec-reg-001"></a>
### DEC-REG-001 — Regeneration permissives and charge capability

Regeneration is supplemental accelerator-requested braking, permitted only when all operating/safety conditions allow it and qualified charge capability remains. The 90% SOC value expresses battery-longevity intent; qualified charging-temperature and maximum-group-voltage capability curves satisfy that intent, with zero charge capability at/above canonical calibrated `V_h` (see linked BatterySupervision calibration, subject to product validation). There is no independent SOC comparison or ceiling in the control reaction. SOC below 90% alone does not guarantee charge acceptance or braking.

Recovered energy above 80% remains available for normal propulsion, not reserved. PD RQ-001 still requires at least 70 km for a new battery on level ground at +20 °C and 130 kg within **10–80% actual SOC**; energy outside this window is excluded and preliminary sizing takes no regeneration credit. The 80% normal-full preparation and RQ-001 boundaries remain actual-SOC contexts, separate from current capability control. The owner updated the lower qualification boundary to 10% on 2026-10-27.

DEC-SOC-001 replaces the former protected 20% floor; DEC-SPD-001 imposes both-sign speed cutoffs. Sources: owner inclusion/90% decision and 2026-09-06 recovered-energy confirmation; PD OBJ-014 / CON-048 / RQ-001 / OI-048 / OI-061; release status WS-OI-004.

<a id="dec-reg-002"></a>
### DEC-REG-002 — Low-speed taper and no holding

During regeneration toward standstill, negative torque progressively decreases to zero. The taper starts at the same forward speed in Levels 1–5; its value is to be determined during system validation. Common onset does not require equal torque or taper shape across levels, and another operating limit may act earlier. At standstill, regenerative torque is zero and the motor never holds the stationary scooter. Deliberate positive launch remains permitted, including PD PERF-004. Source: owner, including common-onset confirmation 2026-09-07.

<a id="dec-reg-003"></a>
### DEC-REG-003 — Recovery of regenerative capability after operating restrictions

For each normal restriction episode eligible for recovery without restart:

1. Required reductions can take effect as needed. While moving continuously within the regenerative accelerator range, restriction clearance/relaxation alone must not restore or increase available braking capability.
2. Leaving that range **or being at standstill** qualifies recovery. Qualification may occur before clearance, including exit then re-entry before clearance or an episode beginning while already stationary.
3. Once qualified, capability returns automatically only as remaining conditions permit, with no repeated rider action. A prior separate episode's event does not qualify a new episode.

The same rules govern full inhibition and partial reduction/relaxation. Reduced capability may remain usable; actual torque follows demand/profile/taper within the remaining envelope rather than freezing. Capability restoration itself commands no torque. DEC-REG-006 separately governs application after a stop. Fault/temperature inhibition follows current conditions and automatic recovery under DEC-FLT-007, not ordinary restriction-recovery events.

<a id="dec-reg-004"></a>
### DEC-REG-004 — Withdrawal at the upper voltage charge endpoint

Abrupt regenerative withdrawal at zero qualified charge capability at/above calibrated `V_h` is permitted in Levels 1–5; no anticipatory comfort fade is required. A gradual response is also allowed if binding limits are met. This withdraws regeneration, not vehicle power. The approximately 90% SOC longevity context is not a guaranteed control threshold. The owner's 2026-09-07 expectation of rare occurrence is not measured evidence or completed safety assessment. Voltage calibration, uncertainty/margins, finite response and descent implications remain WS-OI-005 / WS-OI-013 / OI-048 / OI-054.

<a id="dec-reg-005"></a>
### DEC-REG-005 — Regenerative demand during rollback

While moving backwards with Level 1–5 accelerator demand in the regenerative range, command zero torque: no backward propulsion, regeneration or automatic motor rollback arrest. The rider uses mechanical brakes. Capability recovery does not override this condition. Positive demand follows DEC-TRQ-003; deliberate launch is preserved. Source: owner, 2026-09-07.

<a id="dec-reg-006"></a>
### DEC-REG-006 — Hand parking and return to riding regeneration

After each stop from riding, the scooter can be pushed forward or backward without commanded regenerative resistance, including while powered on with the accelerator at rest/in its regenerative range. No switch-off or change to Level 0 is required. The rider controls rolling with mechanical brakes; passive drag is not excluded.

Regeneration can act again only after **actual forward motion with positive motor torque applied** resumes, then under the active profile and all remaining permissives/recovery rules. Manual motion, a blocked positive request, positive torque at standstill or forward torque while still rolling backwards does not qualify. The condition repeats after every riding stop whether or not hand pushing occurs, and never inhibits deliberate positive launch/rollback demand. Source: owner and return-condition confirmations, 2026-09-07; PD OS-007 / FM-003.

<a id="dec-soc-001"></a>
### DEC-SOC-001 — Low-charge battery discharge capability and recovery

Source: owner SOC/longevity clarification, 2026-10-28, superseding the earlier SOC-dependent discharge and regeneration interpretations. The 10%/90% SOC boundaries are longevity contexts satisfied by the qualified temperature and voltage capability equations; there is no normal SOC-dependent control reaction. Canonical calibrated `V_l` and `V_h` assignments (linked BatterySupervision calibration) remain subject to product validation. Verify actual voltage/SOC correspondence against the longevity intent, without adding an SOC comparison or independent ceiling. PD OBJ-014 / CON-048–050 / OI-061 / OI-063.

| Qualified physical input / event | Behavior |
|---|---|
| Discharge temperature/minimum-group-voltage capability | Normal battery discharge-current capability follows the qualified capability equations; it is zero at/below canonical calibrated `V_l`. |
| Charge temperature/maximum-group-voltage capability | Charge-current capability, including regeneration, follows the qualified capability equations; it is zero at/above canonical calibrated `V_h`. |

BatteryControl/BatterySupervision owns normal charge/discharge capability from independently qualified physical inputs and configured path limits; SOC does not qualify or inhibit an otherwise eligible capability. Capability follows the existing voltage/temperature equations, including zero discharge at/below `V_l` and zero charge at/above `V_h`; recovery follows those equations and remaining qualified limits. Abrupt withdrawal is permitted. This electrical-transfer limit does not set wheel-torque sign. Ordinary restriction recovery while powered requires no extra restart; physical power loss invokes normal startup/Ready guards, including physical accelerator rest, before torque.

RQ-001's 10–80% range qualification, 80% normal-full preparation and 10–80% display mapping remain in force as separate actual-SOC contexts. They do not add a current capability gate.

Low-charge warning **0x01** follows the qualified lowest-group-voltage discharge cutoff: it applies at/below calibrated `V_l` and clears only above that endpoint when qualified group-voltage evidence is available, while powered and communication is available. It does not add a capability control and is not activated by actual SOC at/below 10% alone. A qualified disabled charge/discharge MOS remains a separate OR cause for 0x01; current-code cycling includes 0x01 under DEC-FLT-003; current recognized faults still independently invoke both-sign inhibition under DEC-FLT-007. SOC invalidity/unavailability affects SOC display/reporting only and cannot by itself inhibit an otherwise-qualified capability or cause a battery fault. Actual BMS-reported errors and independent required physical-data faults retain their existing fault reactions.

The cutoff may remove auxiliary supply, including VD18MT/display, front/rear lights (including brake light) and MCU, subject to physical realization and the lighting-availability gate; continued operation or HMI warning is not guaranteed without power. It does not guarantee physical isolation, zero parasitic/self-draw current, all-fault protection or indefinite storage. RQ-001's 70 km qualification within 10–80% remains required and is not waived by voltage cutoff behavior. Trace: Draft REQ/AS alignment updated; physical realization and validation remain pending. WS-OI-017–018.

<a id="dec-hmi-001"></a>
### DEC-HMI-001 — No dedicated regeneration-availability indication

No dedicated indication of reduced/unavailable regeneration is provided. This does not suppress underlying fault reports under DEC-HMI-006 or low-charge 0x01. Ordinary operating restriction alone acquires no fault code.

<a id="dec-hmi-007"></a>
### DEC-HMI-007 — Ready and pending-setting feedback

No distinct Ready/drive-state indication or indication of a pending level/speed-setting change is required. Requested and active settings may differ under their existing guards without additional rider feedback; pending-feedback behavior during communication loss is therefore not applicable. This supersedes the earlier additional-feedback requirement. Source: owner functional-ambiguity answers 1–2, 2026-09-09.

<a id="dec-hmi-008"></a>
### DEC-HMI-008 — Continuous battery-current reporting

While powered and communicating, report battery-current magnitude in every VD18MT controller frame: byte 4 is unsigned 0–51 A in 0.2 A increments, so transmit `min(abs(current), 51 A)` for both directions and raw zero when current is unavailable/invalid. The display value has no direction and is not control/protection evidence. Validity, accuracy, rounding and update bounds remain `WS-OI-009`; no sensing realization or reporting period is selected.

<a id="dec-hmi-006"></a>
### DEC-HMI-006 — Fault visibility independent of reaction

Every currently present qualified reportable fault or warning condition contributes its assigned wire code, regardless of current demand or observable functional effect. Zero requested/applied torque does not suppress a report. RidingControl maps current conditions to distinct known codes; HMIControl cycles the resulting set as defined in DEC-FLT-003, including 0x01. Selection and display membership do not govern physical response. Fault recognition invokes DEC-FLT-007's both-sign inhibition only while current fault conditions or required unqualified information remain. The earlier regeneration-only temperature example established visibility; DEC-TMP-001 subsequently requires both-sign inhibition for actual limit violations. Source: owner confirmation, 2026-09-09; cycling clarification, 2026-10-31.

<a id="dec-hmi-002"></a>
### DEC-HMI-002 — Normal usable-charge indication

Display the normal **10–80% actual-SOC window** as empty/0% to full/100%, hiding actual-SOC limits. For actual SOC s in percentage points, displayed usable percentage is **u = min(100, max(0, 100 × (s − 10) / 70))**, to the selected display's supported resolution. The owner updated the lower display boundary to 10% on 2026-10-27.

Examples: actual 10% → 0%, 27.5% → 25%, 45% → 50%, 62.5% → 75%, 90% → 100%. Empty marks the 10% display-mapping endpoint, not the qualified voltage discharge-current cutoff. Clamping is presentation, not SOC estimation or a control/protection input. Discrete thresholds, rounding, accuracy and timing require selected-unit evidence (WS-OI-009).

<a id="dec-hmi-005"></a>
### DEC-HMI-005 — Unknown-SOC display fallback

While actual SOC is unknown/untrustworthy, including startup, show empty/0%. This is display-only: it cannot qualify SOC, assert actual 0%, falsely set/clear charge thresholds or release a reached cutoff. No “unknown” label or disclosure of actual limits is required. **Derived return:** restore normal usable-charge presentation when SOC becomes trustworthy, independently of current fault reporting and functional inhibition. SOC unavailability alone is not a control inhibit or battery fault; report it only as required by the selected display/reporting interface. Existing actual BMS-reported errors and independent required physical-data faults retain their fault reactions. Source: owner, 2026-10-28 clarification of 2026-09-09 display decision.

<a id="dec-hmi-003"></a>
### DEC-HMI-003 — Normal light command

VD18MT switches normal front/rear illumination together. Before the first valid light command in the powered session, normal lights are off; afterward communication loss retains the last valid command (DEC-FLT-001). No cross-boot light-retention requirement is selected. Rear brake indication overrides dim/off; front light always follows current/retained normal demand. Source: owner, 2026-09-07–08.

<a id="dec-lgt-001"></a>
### DEC-LGT-001 — Rear running and brake light

The owner reports two rear-light wires, VCC/GND, without a separate brake-light connection. The retained light provides dim normal illumination and full-bright brake indication; supply PWM is only an example, not selected implementation or verified suitability.

While powered, full rear brightness is required whenever **either lever is operated, actual active electrical braking occurs, or brake-actuation information is invalid**, regardless of motion, normal light command or which fault code is selected, whenever lighting availability is not qualified unavailable. Passive coasting/drag/uphill slowing alone is excluded. With valid information showing both levers released and no active electrical braking, return to normal dim/off even if fault torque inhibition/reporting persists. Invalidity does not prove a press or handle identity. A known qualified unavailable lighting allocation overrides all illumination, including brake indication and startup full brightness, and remains effective in the powered lighting context through availability unqualification until qualified available status returns. Initially unknown availability alone retains the existing startup/fault fallback wherever power and protection permit. This qualified-availability condition is the owner-accepted 2026-10-28 lighting-allocation proposal, elaborated by [REQ-VEH-LGT-010](SystemArchitecture/LightControl/Specification/LightingBehavior.sysml), [REQ-SYS-CUR-004](SystemArchitecture/RidingControl/CurrentConsumptionCoordination/Specification/SharedCurrentBudget.sysml) and [REQ-SYS-LGTHW-005](SystemArchitecture/LightControl/LightActuation/Specification/Requirements.sysml).

| Normal command | Brake indication required | Front | Rear |
|---|---|---|---|
| On | No | On | Dim |
| Off / no initial command | No | Off | Off |
| On | Yes | On | Full |
| Off / no initial command | Yes | Off | Full |

**Derived electrical-trigger interpretation:** applied motor braking opposing travel counts even at constant downhill speed or when forward torque retards rollback; torque sign or net speed decrease alone is insufficient. Unavailable/suppressed requests alone are not braking; reduced but applied braking is. No post-shutdown/battery-removal operation is required. Initial qualification/fault boundaries, timing, brightness, electrical pinout/voltage/polarity and dimming suitability remain WS-OI-012 / WS-OI-016. Source: owner, 2026-09-08; PD CON-009 / OI-038–039.

<a id="dec-lgt-002"></a>
### DEC-LGT-002 — Brake indication while information is unqualified

Owner-confirmed 2026-09-10: while powered, rear brake indication remains **full bright whenever brake-lever state or actual motor-braking state is unqualified**, including initial startup, unavailable, invalid or stale information, subject to the qualified-unavailable override defined in DEC-LGT-001. That known unavailable restriction inhibits all illumination and persists in the powered lighting context through availability unqualification until qualified available status returns; initially unknown availability alone retains the existing startup/fault fallback. Return to current normal dim/off only after both levers are qualified released and actual electrical braking is qualified absent, when qualified lighting availability permits output. Front normal illumination is unchanged under the same availability condition. This light response does not itself classify initial qualification as a fault; recognized faults retain their separate response/reporting rules. Information recovery may release the light trigger; torque inhibition follows its current fault and information-qualification state. Powered/protection boundaries follow DEC-FLT-009. Trace: [REQ-VEH-LGT-009](SystemArchitecture/LightControl/Specification/LightingBehavior.sysml); WS-OI-012/016.

<a id="dec-spd-001"></a>
### DEC-SPD-001 — Speed requests, cutoff and recovery

An interpretable VD18MT request strictly between 0 and 40 km/h sets that lower limit. A decoded **0 km/h** means **no limit requested** and sets **40 km/h**, as does a request of 40 or more, including the first request after normal/unexpected startup. Active/pending limits never exceed 40. This supersedes ignoring above-40 requests. Missing/uninterpretable initial settings still block Ready; clamping is not a default.

Changed limits apply only when standstill and physical accelerator rest coincide; until then the old active limit remains. Apply the latest valid request automatically at that guard. Example: 25 active + 50 requested → 40 pending → 40 active at standstill/rest. A later above-40 request replaces an earlier pending lower request. **Derived unrecognized-value interaction:** after qualification, an unrecognized value neither replaces nor cancels valid active/pending settings or unrelated valid commands; exceeding 40 alone is not unrecognized. Decoded zero follows the same normalization, pending replacement and application guards as above-40 requests; other special encodings remain open.

At/above the active lower limit, and unconditionally at/above 40 km/h forward travel, command zero torque of **both signs**. Withdrawal on reaching either cutoff is **abrupt required** in every level and accelerator/brake state, overriding comfort ramps. This is not automatic braking or a gravity-proof speed guarantee; the rider uses mechanical brakes for downhill overspeed.

Below the cutoff, current valid positive demand returns automatically through DEC-BRK-002 ramps, without pedal reset or another stop. Regenerative capability instead follows DEC-REG-003 and application follows DEC-REG-006. Lower operating limits remain applicable. Source: owner speed decisions 2026-09-07–09, latest clamp correction 2026-09-09; PD PERF-001 / WS-OI-015.

<a id="dec-spd-002"></a>
### DEC-SPD-002 — Fixed vehicle wheel basis

Control motion/speed uses the retained BMW nominal **16-inch wheel basis**, independently of the VD18MT wheel-size setting. Rider wheel-size misconfiguration may give an incorrect displayed speed; compensation is not required, and this alone is not a speed-input fault. It must not change actual-speed limits, direction/standstill or regeneration logic.

Nominal diameter is not measured loaded rolling circumference. PD §11.3 measurement/calibration and actual-speed accuracy/tolerances remain required; no sensor, conversion or calibration allocation is selected. Source: owner, 2026-09-08.

<a id="dec-hmi-004"></a>
### DEC-HMI-004 — No powered walk assistance

No motor-powered walk assistance. Any emitted VD18MT walk request does not itself command torque; normal accelerator propulsion and manual parking remain available under their rules. Historical parser rejection is not vehicle verification or proof the device cannot emit such requests. Selected-unit/combined-value handling remains WS-OI-008–010. Source: owner, 2026-09-07.

<a id="dec-flt-001"></a>
### DEC-FLT-001 — VD18MT communication-loss continuity

After valid settings are received, communication loss alone preserves otherwise permitted propulsion, regeneration, lighting and vehicle functions using last valid settings and **current valid rider inputs**, not a frozen torque command. Supply loss and deliberate switch-off are separate.

**Derived setting interaction:** retain active and valid pending level/speed requests; apply pending changes only under their standstill/rest guards. New requests after reconnection follow the same rules, including speed clamping. An already Ready vehicle need not restart or stop solely on reconnection. Initial missing level/speed information still prevents Ready; no cross-boot light/speed persistence is imposed. Normal lights retain their last command and brake priority continues. Detection/freshness and power-lock/supply interaction require evidence; the historical 20 ms partial-frame timeout is not a vehicle communication deadline. Source: owner, 2026-09-08.

<a id="dec-flt-002"></a>
### DEC-FLT-002 — Invalid accelerator/brake input and restart

Detected invalid accelerator input inhibits both torque signs. **Derived brake entry:** the same applies to detected invalid shared brake-actuation information, elaborating the owner's common loss/recovery instruction. Both use DEC-FLT-007's current-condition inhibition and automatic recovery; VD18MT off/on is not required to clear a fault, and no additional deliberate cycle is required after an unexpected restart.

A valid displaced accelerator or operated lever is not itself a fault. Initial unqualified input blocks Ready without automatically becoming a fault. Invalid brake information leaves actuation/handle identity unknown; valid release and current qualification permit automatic recovery when applicable operating guards pass. DEC-LGT-001 independently governs brake-light release. Aliased physical brake faults are not proven detectable merely from their cause (DEC-REF-002). Source: owner, 2026-09-08; speed/SOC extensions DEC-FLT-004–005.

<a id="dec-flt-003"></a>
### DEC-FLT-003 — Project fault codes and current-condition reporting

Project assignments to VD18MT controller-to-display **byte 5**:

| Qualified current condition | Code | Reporting rule |
|---|---|---|
| Invalid accelerator | 0x0A | Current recognized fault condition |
| Invalid shared brake-actuation information | 0x0D | Current recognized fault condition; no handle identity claimed |
| Unreliable vehicle-speed information | 0x03 | Current recognized fault condition |
| Actual battery fault, including BMS-reported errors (including BMS-reported thermal errors) | 0x07 | Current recognized fault condition |
| Independently recognized applicable upper/lower temperature-limit fault outside the supplied-BMS battery fault path | 0x06 | Current recognized fault condition |
| Blocked-motor fault | 0x04 | Current recognized fault condition |
| Fault without a specific project assignment | 0x05 | Current recognized fault condition |
| Current qualified indication that charge or discharge MOS is disabled | 0x01 | Current warning condition; clears when both MOS states are qualified ON; invalid/stale MOS evidence is unknown, not healthy |
| Qualified minimum-group-voltage at/below calibrated `V_l` | 0x01 | Current low-charge warning; clears only above `V_l` with qualified group-voltage evidence |

The MOS-disabled and low-voltage causes combine independently into one distinct 0x01 code. Actual SOC at/below 10% alone does not set this warning. Unknown or stale MOS state is not disabled-state evidence and follows existing required-information fault policy. The VD18MT under/overvoltage wording does not prove physical cell overvoltage or undervoltage.

RidingControl maps qualified currently present fault and warning conditions to the distinct known reportable wire-code set. HMIControl selects the transmitted byte-5 value by cycling the currently present distinct codes in ascending numerical order: 0x01, 0x03, 0x04, 0x05, 0x06, 0x07, 0x0A, 0x0D. This is display sequence only, not a severity or functional priority. Each distinct code appears once per round. An empty set transmits 0x00; a single-code set continuously transmits that code. Selection contains no fault-event chronology or time history.

Use the same positive finite calibrated dwell for each code. `errorCodeDwellTimeSeconds` is an immutable compiled calibration on HmiInformationProcessing; changing it requires rebuilding. Its numeric value remains TBD pending validation. Current-condition membership changes apply immediately: removing the current code advances to the next remaining code without waiting for its former dwell to expire; adding/removing unrelated codes does not restart an unchanged current code's dwell. Startup missing qualification is not a recognized fault. Unknown/unqualified source status is neither healthy evidence nor a known active code.

Only currently present conditions are eligible for reporting; clearing a condition removes its code and no report-selection or report-history latch persists through clearance, communication loss/return, or restart. Codes are wire values, not proven literal display text. Specific project extensions are 0x0D (reference: cadence sensor), 0x07 (battery overcurrent) and 0x06 (overtemperature, extended to undertemperature). Manual/selected-unit correlation remains OI-026 / WS-OI-008. Source: owner decisions 2026-09-08–09 and cycling clarification 2026-10-31; extensions DEC-FLT-006 / DEC-FLT-008.

<a id="dec-flt-004"></a>
### DEC-FLT-004 — Loss of vehicle-speed information

Recognized inability to determine vehicle speed reliably invokes common both-sign inhibition while required speed information remains unqualified (DEC-FLT-007), reported as 0x03; recovery is automatic after current qualification and applicable operating guards. Unknown speed cannot establish standstill. Ordinary startup qualification, VD18MT communication loss, unrecognized speed settings and display-only wheel misconfiguration are distinct. Initial validity, coverage and finite response remain WS-OI-001 / WS-OI-010 / WS-OI-015. Source: owner, 2026-09-08.

<a id="dec-flt-005"></a>
### DEC-FLT-005 — SOC qualification and information loss

Actual SOC is not a Ready prerequisite or a control input to normal charge/discharge capability. SOC unavailability affects SOC display/reporting only; it cannot by itself block otherwise-qualified capability, inhibit startup/Ready, or cause a battery fault. Loss/invalidity of other required BMS physical data, actual BMS-reported errors, and independently recognized physical faults retain their applicable current-condition reactions; inhibition ends automatically when the fault is absent and required information qualifies. Unknown display follows DEC-HMI-005; auxiliary continuity follows DEC-FLT-009. Source: owner clarification, 2026-10-28.

<a id="dec-flt-006"></a>
### DEC-FLT-006 — Battery category and current report indication

Actual battery faults use 0x07, including all BMS-reported errors and independently recognized required physical battery-data faults. SOC-field invalidity/unavailability alone is report/display-only and is not a battery fault. Independently recognized applicable temperature-limit faults outside the supplied-BMS battery fault path use 0x06. Ordinary low charge/operating restriction is not automatically a battery fault. Fault-reaction inhibition applies while recognized problems are current under DEC-FLT-007; current report membership and specific/generic mapping are DEC-FLT-003/008. Classification of overlapping physical faults and additional protection, isolation and regenerative-energy actions remain WS-OI-018. Source: owner, 2026-09-09; current mapping clarification 2026-10-26/28; SOC-field clarification 2026-10-28.

<a id="dec-flt-007"></a>
### DEC-FLT-007 — Common current-fault reaction and automatic recovery

Recognition of any fault requiring fixing invokes **zero commanded torque of both signs** at startup or during operation, in every level and demand state, irrespective of displayed code. Abrupt withdrawal is permitted. Inhibition applies only while a recognized fault is currently present or required information remains unqualified. Once the fault is absent, current required checks and input qualification pass, and ordinary operating guards permit function, the affected capability recovers automatically. No restart, additional rider gesture or past-fault latch is required. Standstill, pedal/brake release and reconnection are not general fault-reset gestures.

Recovery requires the fault to be absent, current required inputs and checks to be qualified, and applicable operating guards to pass. Any fault still present continues its assigned inhibition; clearing it does not repeat startup admission or require a past-fault latch reset. Normal startup self-tests and first-drive standstill/physical-accelerator-rest guards remain required on power-on or unexpected restart. A past fault alone does not invalidate completed startup admission or force another standstill. Current report membership is derived from currently qualified conditions; no historical fault state grants or withholds capability.

**SOC initialization:** SOC qualification is not a startup prerequisite and its loss/invalidity alone is report/display-only. Failure to qualify other required BMS physical data, an actual BMS-reported error, or another independently recognized fault retains the same inhibition and reporting rules regardless of SOC availability. Periods for other startup qualification, self-test scope, diagnostic coverage and finite response remain open.

DEC-TMP-001–002 explicitly use this response for temperature-limit/information faults. Normal charge/recovery restrictions and communication continuity retain their own rules. The current SOC condition is not past-failure history. No complete detection guarantee is claimed. Source: owner, 2026-09-09; current-fault recovery clarification, 2026-10-31.

<a id="dec-tmp-001"></a>
### DEC-TMP-001 — Temperature-limit faults

A currently recognized violation of an applicable upper or lower temperature limit uses DEC-FLT-007's common both-sign inhibition, including at startup. No reduced operation, preserved torque direction or Ready entry is permitted while the violation remains. Once the violation clears and required temperature information and operating guards are valid, inhibition releases automatically; no past-fault latch or restart is required. Abrupt withdrawal is permitted.

Retain 0x06 for independently recognized hot/cold faults outside the supplied-BMS battery fault path; a BMS-reported battery thermal fault uses 0x07 under DEC-FLT-006. DEC-FLT-003 includes 0x06 among currently reportable codes; HMIControl cycles it with other distinct current codes. The within-limit cold/weather allowance in PD does not authorize operation after a recognized limit violation or introduce a pre-limit derating curve. Applicable component limits/margins, recognition and finite response remain WS-OI-019. Source: owner's final thermal-reaction clarification, 2026-09-09; battery allocation clarification 2026-10-28.

<a id="dec-flt-008"></a>
### DEC-FLT-008 — Additional reporting and indistinguishable order

Owner answers 1–4 on 2026-09-09 established the project assignments: 0x06 for applicable non-BMS temperature faults, generic **0x05** when no specific project code applies, and **0x04** for a recognized blocked motor. DEC-FLT-003 is the active code and cycling rule.

**Superseded:** the former consistent tie rule and its first-detected group selection were retired by the 2026-10-31 current-condition cycling decision. Fault classification must establish a specific assignment; otherwise use 0x05. Standstill, applied mechanical brakes or inability to move alone is not a defined blocked-motor diagnosis. Invalid temperature information alone does not prove a hot/cold limit violation. Recognition, specific/generic overlap and selected-display evidence remain WS-OI-009 / WS-OI-010 / WS-OI-019.

<a id="dec-tmp-002"></a>
### DEC-TMP-002 — Required temperature information

Before Ready after every normal/unexpected startup, qualify the information needed to establish operation within temperature limits. Recognized invalidity/unavailability uses DEC-FLT-007's common fault response; information recovery alone cannot restore torque. Ordinary initial qualification is not automatically a fault.

Required information, validity/freshness/plausibility, startup qualification/fault boundary, coverage and finite response remain downstream. Missing/invalid readings do not themselves prove a temperature-limit violation; reporting follows specific/generic classification in DEC-FLT-008. Source: owner answer 5, 2026-09-09.

<a id="dec-tmp-003"></a>
### DEC-TMP-003 — Discharge-permissible, charge-ineligible cell temperature

Allow propulsion but restrict regeneration when valid cell temperature is in the qualified discharge envelope but outside the charging envelope: for the 35E source limits, −10°C ≤ T < 0°C or 45°C < T ≤ 60°C. This is an ordinary restriction, with no new indication and recovery under DEC-REG-003; it neither relaxes charging limits nor replaces faults for invalid information, operating-limit violations or actual impermissible charge transfer. Conservative integrated limits and coverage remain `WS-OI-005/019`.

<a id="dec-flt-010"></a>
### DEC-FLT-010 — Superseded deterministic report tie selection

**Superseded 2026-10-31.** The former rule selected the numerically lowest code among indistinguishably ordered first fault events, with 0x01 masked. It no longer governs report selection. DEC-FLT-003 now defines ascending numerical cycling over distinct codes for currently present qualified conditions, including 0x01, with equal calibrated dwell. The order is presentation sequence only. No event chronology or fault-selection latch is retained. Physical responses remain independent of display selection; torque inhibition follows current conditions under DEC-FLT-007. The active HMIControl obligation is REQ-SYS-HMIP-003.

<a id="dec-flt-011"></a>
### DEC-FLT-011 — Loss of actual motor-output information

Loss or invalidity of previously qualified actual-output information requires both-sign torque inhibition while the required information remains unqualified. Use `0x05` unless a specific code applies; restoration and successful current qualification release fault-induced inhibition automatically, subject to normal operating guards. Initial qualification remains a startup/self-test matter. Neither unqualified output nor zero request proves absent electrical braking; DEC-LGT-002 controls the independent light response. Observation method, coverage and response bounds remain `WS-OI-001/006/007/010/016`.

<a id="dec-flt-009"></a>
### DEC-FLT-009 — Auxiliary continuity during faults

During powered-on battery, temperature or other fault operation, continue VD18MT and front/rear lighting wherever electrical protection and those functions permit. Current/retained normal light commands and DEC-LGT-001's brake triggers, priority and release remain effective. Torque inhibition or a current fault indication alone neither switches lights off nor forces full rear brightness.

Protection may require supply withdrawal; continued function through a failed display, lamp or supply is not promised. DEC-SOC-001 separately accepts loss of auxiliary power when the qualified lowest-group-voltage cutoff makes normal battery discharge capability zero; auxiliary continuity at that cutoff is not guaranteed. Normal switch-off remains DEC-PWR-001. Protection/supply boundaries, isolation and regenerative-energy actions remain downstream; no power architecture is selected. Source: owner answer 6, 2026-09-09; its low-SOC continuity example is superseded by DEC-SOC-001, while recognized physical-source faults retain their existing fault continuity.

<a id="dec-ref-001"></a>
### DEC-REF-001 — Independent VD18MT reference and implementation evidence

The owner identifies commit **30fcc91f2066eb2d2e554e1c2776fe32549a0752**, path **src/vd18mt**, as tested/proven in use (PD OBJ-008 / §10.4). Reuse supported interface mappings while keeping the [device reference](SystemArchitecture/DriverInteraction/HMIControl/HMIControl.md#vd18mt-device-reference-vd18mt-tongsheng-uart-interface) project-independent and [historical implementation/evidence](SystemArchitecture/DriverInteraction/HMIControl/HMIControl.md) separate. Parser/numeric/scheduling choices and qualified HIL counters are not new vehicle requirements or final qualification. Manual displayed-code versus raw-wire correlation remains OI-026.

<a id="dec-ref-002"></a>
### DEC-REF-002 — Fixed two-wire brake interface; sensing open

The owner adopted only the shared two-terminal resistance-coded brake interface from commit **9dd60546a82fee2378cfa95ee90f783e7083c84a**, **.devenv/specification/application/brake-input.md**, on 2026-09-08. [Brake interface evidence](SystemArchitecture/DriverInteraction/MechanicalBrakeDetection/BrakeSignalMeasurement/BrakeSignalMeasurement.md) is canonical for topology, nominal/effective values, one-harness terminal measurements and inherent limitations.

A passive Y connects two polarity-independent coded branches to one shared trunk. Each normally open contact parallels a release-state resistor after a permanent series resistor. Both states are finite; unequal branches encode neither/left/right/both pressed. This is not two independent electrical channels. The supplied left lever operates the front mechanical brake; the right operates the rear. Measured values are not production tolerance or sensing qualification.

Derive sensing, excitation, protection, acquisition/classification, filtering, timing, validity and diagnostic coverage downstream; no historical sensing realization, proof-test rider action or implementation test evidence is adopted. REQ-SYS-BRK-006–008/012 are approved functional requirements; **REQ-SYS-BRK-009–011 are Deferred**, not detection obligations.

Switch-only bypass opens can hide actuation; resistance/leakage or resistor failures can alias valid codes, and shared trunk/Y faults affect both handles. Do not infer universal detection or handle identity from invalidity. **Derived initialization distinction:** ordinary unqualified startup blocks Ready; recognized failure invokes DEC-FLT-002/007, not historical local recovery. Sources: PD CON-010 / §§10.6, 11.6 / OI-037; WS-OI-012.

<a id="dec-perf-001"></a>
### DEC-PERF-001 — Propulsion-performance qualification in Level 5

The owner confirms that the PD's flat-speed, 0–20 km/h acceleration, hill-launch and climbing targets (PERF-001–004) are expected and verified only in the highest assist level, **active Level 5**, using full accelerator demand under their respective reference conditions. REQ-VEH-PERF-001–004 incorporate this qualification condition; those numerical performance targets are not required in Levels 0–4.

Existing torque-profile, maximum-positive-torque, brake-priority, speed-limit and protection requirements retain their applicability across levels. The EPCS descent duty retains the supplied profile and electrical regeneration/withdrawal checks; mechanical-braking adequacy and performance are external assumptions. RQ-001's separate fixed-profile selection is unchanged. EPCS response/rollback tolerances, hill SOC coverage and measurement criteria remain under WS-OI-013. Source: owner answer, 2026-09-09: “these performance targets are only expected and to be verified at the highest assist level.”

<a id="dec-rng-001"></a>
### DEC-RNG-001 — Range qualification in Level 5

RQ-001's 70 km range qualification shall use the highest assist level, **active Level 5 throughout the qualifying run**. The owner selected this level separately from DEC-PERF-001's full-accelerator propulsion tests. Accelerator and mechanical-brake use follow the fixed RQ-001 riding sequence, with the nominal stop/cruise sequence subsequently fixed by DEC-RNG-002; the underlying PD traffic estimates remain provisional. Full accelerator throughout is not a range-test condition.

Otherwise eligible regeneration within actual 10–80% SOC may contribute, while preliminary capacity sizing retains zero regeneration credit. The remaining riding sequence, tolerances and acceptance evidence stay under OI-053 / OI-059 / WS-OI-013. Source: owner answer, 2026-09-09, to the fixed RQ-001 level question: “It should use the highest level as well.”


<a id="dec-env-001"></a>
### DEC-ENV-001 — Outdoor-storage configurations and provisional snow depth

The owner confirms that the required **at least 168 h unattended outdoor-storage duty applies both with the battery fitted and with it removed, leaving the empty battery bay exposed**, under the PD's −15 °C to +40 °C sun/rain/snow domain. This resolves only the parking-configuration assumption in PD §8.2 / ASM-031; DEC-STO-002 subsequently fixes normal-full entry; exposure profiles, entry tolerance and acceptance remain OI-056/063 work. The detached pack retains separately defined storage conditions.

The owner retains **20 mm loose snow without underlying ice as a provisional qualification interpretation** of light snow under PD §8.1 / ASM-030, rather than adopting it as a fixed depth requirement. OI-055 still derives/validates the snow/traction boundary and usable reduced performance. Existing cold/weather allowances and temperature-fault responses remain controlling; no full winter reference performance or new HMI indication is selected.

Source: owner environment/storage answers, 2026-09-09. Elaborated by [REQ-VEH-ENV-001–003](SystemArchitecture/X2CityMCU.md#context-environment-and-storage-riding-and-outdoor-storage) and [REQ-SYS-STO-001](SystemArchitecture/Specification/EnvironmentAndStorage.sysml).

<a id="dec-rng-002"></a>
### DEC-RNG-002 — Nominal reproducible range profile

Owner-confirmed 2026-09-10: use the nominal RQ-001 profile of **70 km in Level 5, 140 intermediate full stops evenly spaced, 30 s dwell at each, 30 km/h cruise, and target acceleration/deceleration of 0.5/1.0 m/s²**. Departure and arrival are additional separate events, giving 141 equal travel segments. During deceleration, use physical rest when its permitted regeneration does not exceed the target; otherwise move the pedal toward virtual neutral to reduce regeneration and follow the 1.0 m/s² target. The supplied mechanical brakes are external context for any shortfall; no mechanical stopping-performance verification is assigned. The owner confirmed this pedal-modulation clarification on 2026-09-10. Modulate positive torque during acceleration/cruise to follow the trace; no special test-only torque profile or change to normal Level 5 behavior is introduced.

This fixes the nominal qualification profile, not measured traffic facts or a constant-acceleration product guarantee. RQ-001's actual-SOC window and other conditions remain controlling; in-window regeneration may count but is not guaranteed or credited in preliminary sizing. Environmental/measurement tolerances, physical trace-following acceptance and feasibility still require derivation. The [qualification trace](SystemArchitecture/X2CityMCU.md#context-vehicle-qualification-nominal-reproducible-rq-001-trace) records the exact events and model arithmetic.

<a id="dec-sto-001"></a>
### DEC-STO-001 — Detached-battery storage duty

Owner-confirmed 2026-09-10: the removed battery shall support **at least 672 h (28 days) unattended storage, dry indoors at 15–30 °C**. This is separate from the vehicle's 168 h outdoor-storage duty, which includes an exposed empty bay. DEC-STO-002 now fixes normal-full entry/preparation; residual loads/self-discharge, uncertainty and post-storage acceptance remain OI-056/061/063; no arbitrary-entry-SOC or guaranteed post-storage range is selected. See [REQ-SYS-STO-002](SystemArchitecture/Specification/EnvironmentAndStorage.sysml).

<a id="dec-sto-002"></a>
### DEC-STO-002 — Storage preparation and qualification entry

Owner-confirmed 2026-09-10: both the **168 h fitted outdoor** and **672 h detached indoor** storage duties require entry at **normal full charge, 80% actual SOC**, subject to the qualified conservative preparation/control tolerance. Entry below that normal-full condition or above 80% is outside these duration qualifications; entry up to 90% after regeneration is not included. No automatic forced-discharge function is selected. These conditions govern the two unattended storage duties, while ordinary parking/handling retains its normal protection requirements.

Normal temperature conditioning and, if needed, energy preparation may precede post-storage riding/function qualification; establish stored condition first. No immediate Ready, fixed remaining range or restored energy without replenishment is promised. Storage limits, load/self-discharge budget, SOC uncertainty and environmental exposure still require engineering qualification. This closes the entry/preparation choice, not physical storage acceptance; trace STO-001/002, ENV-003 and OI-056/061/063.

<a id="dec-life-001"></a>
### DEC-LIFE-001 — Service-life origin and permitted replacement

Owner-confirmed 2026-09-10: DUR-001's **50,000 km or five years, whichever comes first**, is measured from commissioning of the completed modified scooter. Battery and normal wear-part replacement is permitted. Retained donor parts' existing age/wear must still be assessed; commissioning does not renew them physically. Required maintenance, replacement criteria, accumulated duty and durability acceptance remain OI-050 work; no aged-battery 70 km guarantee is introduced. See [REQ-VEH-DUR-001](SystemArchitecture/Specification/ServiceAndDurability.sysml).

<a id="dec-motor-001"></a>
### DEC-MOTOR-001 — Hall-required FOC control contribution

Owner decision: the traction-control contribution uses Hall-required field-oriented control. Sensorless fallback and forced startup alignment/rotation are not selected. This records the control-method decision only; motor-control obligations remain in the active System requirements and realization is pending under [DEC-ARCH-004](#dec-arch-004). The separate independent external gate inhibit remains required.

The owner-selected **DRV8300DRGE-EVM** remains the HC-TRACTION-POWER hardware baseline and WeAct STM32H723VGT6 V1.2 remains the selected vehicle controller hardware. Their [EVM integration record](SystemArchitecture/ControlUnit/MotorDriver/MotorDriver.md#drv8300drge-evm-integration-and-requirements-fit), [allocated traction HSI](SystemArchitecture/ControlUnit/MotorDriver/MotorDriver.md#drv8300drge-evm--weact-stm32h723vgt6-traction-hsi), [System MotorControl requirements](SystemArchitecture/Traction/TractionControl/MotorControl/MotorControl.md) and [MOT-001](../Motor/MOT-001_Motor_Interface_Evidence.md) retain applicable hardware, interface and motor evidence. Hall mapping, current/power direction, physical output, protection and 40-km/h voltage headroom remain qualification gates. No realization or physical acceptance is implied.

<a id="dec-runtime-001"></a>
### DEC-RUNTIME-001 — Historical runtime realization withdrawn

The earlier component/unit runtime allocation is withdrawn from the active workspace under [DEC-ARCH-004](#dec-arch-004). Current obligations for caller-supplied monotonic execution time, private timeout semantics, fast-epoch identity and bounded output update remain in the System-level Abstract Software requirements; software realization and Unit Requirements are pending.

## Open issues and dependencies

These 20 workstream records (19 open, WS-OI-004 closed) supplement, without renumbering or closing, PD-001's issue register. The project owner is responsible. “Define/verify” identifies needed downstream work, not an executed test. Settled behavior is referenced rather than repeated.

| ID | Open matter / trace | Required resolution and evidence |
|---|---|---|
| `WS-OI-001` | Standstill, direction, motion latency; DEC-SPD-002 / OI-049 / OI-054 | Measure fixed-wheel loaded circumference and speed accuracy; define near-zero/direction tolerances and latency. Verify forward-to-rollback and requested-forward-torque reversal, readiness, setting changes and regeneration events. |
| `WS-OI-002` | Accelerator travel/rest/neutral; OI-034–035 | Characterize selected accelerator, return behavior, calibrated endpoints and uncertainty; define physical rest and provisional-neutral/deadband acceptance. |
| `WS-OI-003` | Torque profiles, ramps and permitted envelopes | [Released profile acceptance](SystemArchitecture/RidingControl/RidingPolicy/RidingPolicy.md#context-rider-control-torque-profile-calibration-acceptance) defines branch normalization, endpoint/linearity checks, separate dynamic response and common-onset/per-level taper. System validation still selects curves, negative endpoints, gradients, torque envelopes, distinguishability and physical tolerances; preserve event-specific limits/withdrawal and Level 0/1 positive-resumption equivalence. |
| `WS-OI-004` | **CLOSED — PD Rev1.1 review/release** | Owner confirmed review and instructed release on 2026-09-09. [release authority and history](README.md#release-and-history) establishes the new upstream baseline. The later item/requirements approval is recorded in the index; quantitative, hazard and qualification evidence remains outstanding and technical issues stay open. |
| `WS-OI-005` | Actual SOC, charge acceptance and regeneration permissives; OI-041 / OI-048 / OI-061 | Use BAT-001 selected-cell/BMS limits; define SOC reference/uncertainty, conservative margins, actual cutoff and finite withdrawal bounds, charge acceptance and other limiting-condition evidence. Assess overlapping restrictions and remaining entry transitions; no hysteresis or protection mechanism selected. |
| `WS-OI-006` | Low-speed taper, rollback and hand parking; OI-048 / OI-054 | Determine common taper-onset speed during system validation; define taper shape, direction/applied-torque criteria, response and repeated-stop transitions, including deliberate launch and powered return after hand pushing. |
| `WS-OI-007` | Startup/shutdown, Ready and energy state; VS-003 / VS-009 | BMS-006 now defines battery qualification content. Complete remaining self-test scope, numeric completion/duration, controller-reset observability and residual/generated-energy/handling criteria. Verify simultaneous guards, moving restart and initial speed clamping; correlate reset/brownout coverage with WS-OI-010. |
| `WS-OI-008` | Selected VD18MT and electrical evidence; OI-026–031 | Record hardware/firmware/manual identity and actual wire/display correspondence. Characterize continuous supply/brownout, active/off current, pin-5 power-lock voltage/drop/current/leakage/timing/abnormal states, UART thresholds/loading/unpowered behavior, connector pinout/contact/sealing integrity. Supplied connector mating/retention is interface context. Historical HIL or device-family ratings do not close selected-unit qualification. |
| `WS-OI-009` | HMI/settings integration; OI-032 | Qualify charge display/current encoding, setting interpretation, visible faults and current-condition code cycling. Verify valid/special requests, current fallback/recovery and accuracy/update bounds. DEC-LVL-003/DEC-HMI-007 fix no cross-boot, Ready or pending indication. |
| `WS-OI-010` | Fault/communication/reset behavior; OI-049 | Complete detectable-fault coverage, self-tests, reset/brownout behavior, finite response/reporting bounds and protective realization. Verify startup/late qualification, persistent/new faults after restart, communication/pending settings and physical outcome; parser timing is not a vehicle deadline. |
| `WS-OI-011` | Battery electrical handling; OI-062 | REQ-SYS-BAT-003 makes accessible-contact protection explicit throughout the supplied removal/refitting procedure and exposed-bay states. Derive electrical touch/exposure and stored/generated-energy limits, abnormal electrical-handling cases, and inspection/recovery criteria before interface acceptance. The supplied tray and lock are context; no connection/lock sensor or interlock is assumed. |
| `WS-OI-012` | Fixed brake interface and downstream sensing; CON-010 / OI-037 | Characterize BOM/contact/harness/environmental tolerances, permitted loading, final identification and verification of left/front and right/rear association. Derive sensing, valid-state/unknown information, necessary diagnostics/protection/fault envelope and response; address bypass-open/resistive aliases/shared dependencies. Preserve Deferred BRK-009–011 and separate initial qualification from recognized failure. Verify current torque/report/light behavior with WS-OI-010/016. |
| `WS-OI-013` | Performance/range qualification; PERF-001–005 / RQ-001 / OI-053–059 / OI-063 | DEC-PERF-001, DEC-RNG-001 and DEC-RNG-002 fix level and nominal trace. Qualify supplied duty inputs, trace tolerance, EPCS launch/rollback, adverse electrical operating conditions, storage margins, just-below-40 acceptance, 10–80% endpoint and electrical descent/regeneration response; calculations are not test evidence. Mechanical brake performance remains external. |
| `WS-OI-014` | Release evidence and process alignment | Frozen Rev1.0 was restored with the release-record hash. Rev0.7 archive, promotion patch and checksum manifest remain absent; earlier promotion/review content cannot be independently reconstructed from them. Align future HSI revision with PD's tailored process; its ASIL/FTTI assumptions are not adopted here. Details below. |
| `WS-OI-015` | Speed-setting/cutoff evidence; PERF-001 / OI-032 / OI-049 | SPD-002/004/005/008 are allocated unchanged to LE-RIDING. Define remaining encodings/special meanings and fixed-wheel error/age bounds; the [cutoff budget](SystemArchitecture/X2CityMCU.md#context-interface-qualification-speed-cutoff-uncertainty-and-response-budget) requires numeric motion/response evidence, including compatibility with sustained-speed acceptance. Verify clamped startup/pending requests, standstill/rest guards, communication transitions, control/display separation and repeated cutoff crossings with separate regenerative recovery. |
| `WS-OI-016` | Lighting suitability and response; CON-009 / OI-038–039 | DEC-LGT-002 settles full-bright output for unqualified lever/braking states, and LGTPOL-001 allocates mode policy. Characterize rear VCC/GND dimming compatibility, powered-start/reset output and lamp visibility/environmental suitability; define trigger/release and response tolerances. Verify lever/invalid-input/actual-braking overlaps, normal dim/off return during current fault inhibition, no-command/startup/communication cases and fault auxiliary protection boundaries. |
| `WS-OI-017` | Voltage capability transitions and energy; OBJ-014 / CON-048–050 / OI-041 / OI-053 / OI-061 / OI-063 | Qualify canonical voltage/temperature capability curves and transition/ramp bounds against the 10%/90% longevity intent; derive all-load/post-cutoff energy and RQ-001 compatibility. Qualify DEC-STO-001/002 80%-entry storage duty, BMS/poll loads, self-discharge and post-storage condition. [Current-capability feedback during product evaluation](#ws-oi-017-current-capability-feedback). |
| `WS-OI-018` | Required physical battery information and SOC reporting; VS-003–004 / OI-032 / OI-041 / OI-049 / OI-061 | Validate accepted BatterySupervision polling/startup/field-age/publication targets; qualify installed-unit source sample age, required BMS data trust, diagnosis and finite fault response, including temperature overlap and auxiliary boundaries. SOC-field trust/age/calibration affects display/reporting and RQ qualification only; it cannot block Ready or cause a fault alone. Assess BMS RSOC/current/group/probe/protection data; estimator and power allocation remain open. |
| `WS-OI-019` | Temperature limits/information; PERF-007 / OI-023 / OI-025 / OI-041 / OI-049 | BAT-001 cell source limits are discharge −10…60°C and charge acceptance 0…45°C. Validate the selected BMS polling/age/publication targets against actual temperature-source sample age, integrated limits, coverage, validity, fault boundary, physical response and supply/isolation/regenerative-energy protection. DEC-TMP-003 covers discharge-only conditions; known violations use 0x06 and invalid data alone do not establish one. |
| `WS-OI-020` | System-requirements completion points and allocation | Prior requirements releases retain their scope in [Git history](README.md#release-and-history). **B remains OPEN:** [ARCH-001/002/003](SystemArchitecture/X2CityMCU.md) provide the initial vehicle logical/HW/SW decomposition, component interfaces and host roles. Complete parent coverage, numerical contracts, protection/measurement mechanisms and component/host acceptance; physical feasibility, diagnostic/protection and verification gates remain. Review the source parent references and project type hierarchy before formalizing these six links: `REQ-SYS-CTL-005` → `REQ-SYS-CTL-006`; `REQ-SYS-CTL-006` → `REQ-SYS-TRQACT-003`; `REQ-SYS-PLT-003` → `REQ-SYS-CTL-007`; `REQ-SYS-PLT-005` → `REQ-SYS-CTL-006`; `REQ-SYS-TRQACT-003` → `REQ-SYS-CTL-006`; and `REQ-SYS-TRQHW-004` → `REQ-SYS-TRQACT-003`. The `REQ-SYS-CTL-006` and `REQ-SYS-TRQACT-003` references are mutual. Their original parent fields remain in the requirement records. |

<a id="ws-oi-017-current-capability-feedback"></a>
### WS-OI-017 — Current-capability feedback during product evaluation

Owner deferral, 2026-10-29: defer this question to product evaluation. Assess whether current-dependent cell-group voltage sag and recovery, combined with BatterySupervision's voltage-dependent charge/discharge ceilings and the vehicle's current-budget/control response, can cause sustained oscillation or chatter in discharge or regeneration. Use actual BMS measurement, update and transport delays; cover relevant temperature, aging and load steps, voltage tapers/cutoffs, cutoff/rebound, and auxiliary or lighting load cycling, including braking effects. Consider existing regenerative-recovery guards. The [canonical capability definitions](SystemArchitecture/BatteryControl/BatterySupervision/BatterySupervision.md#specification) are BATSUP-010/011 and BATSUP-014/015; relevant interfaces and coordination are BMSIF-013/020, CUR-003 and REG-005–007.

Closure requires evaluation evidence and a justified decision on whether mitigation is needed; if needed, select and validate an approach and settings and update affected requirements. Filtering, hysteresis, asymmetric response shaping or model-based regulation may be considered. No damping mechanism or parameter is selected; current requirements remain unchanged.

### WS-OI-014 — Missing release artifacts

The available Rev1.0/1.1 archives and release records are preserved in [Git history](README.md#release-and-history). The older PD-001_Project_Definition_Rev0.7.md, PD-001_Rev0.7_to_Rev1.0.patch and PD-001_Rev1.0_SHA256SUMS.txt were already unavailable; cleanup does not reconstruct them. Their absence still limits independent reconstruction of the original promotion.

## Maintenance

Keep owner intent here, verifiable requirements in REQ-001 and actual observations in the evidence references. Close an issue only with its required definition/evidence; editorial consistency fixes and compaction do not supply technical verification or release approval.
