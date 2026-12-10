# LightPower

`LE-LIGHT-POWER` receives distributed vehicle electrical power and the qualified lighting-availability constraint, then provides the modeled lighting-power boundary to its owning LightActuation component. See [LightPower.sysml](LightPower.sysml) for the ports and model description.

The model specifies no separate converter, circuit, sensing, or control-state implementation. Its power contract is subject to ControlUnit's nominal 12 V lighting supply and the modeled lighting availability input.

There are no directly allocated LightPower requirements; its governing requirements are allocated to [LightActuation](../LightActuation.md#specification).
