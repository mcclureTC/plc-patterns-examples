(*
    ABOUT THIS INTERFACE
    From the page "Composite", section "When the tree also runs the machine /
    A group that runs its children".
    https://mccluretc.github.io/DesignPatterns/patterns/composite/
    This copy is the complete version, from the BottleFiller machine example.

    Running is one more operation that travels down the tree, so, as Adding an
    operation says, it costs the group one interface:

    Used here by: ActuatorBase, FillValveRouter, LevelSensorRouter,
    ModuleGroup, SimulatedValve, SolenoidValve, TankModel.
*)
INTERFACE I_Cyclic EXTENDS __SYSTEM.IQueryInterface

// Called once per scan, by whoever owns this block's place in the call order.
METHOD CyclicLogic
