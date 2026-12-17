(*
    NOT COMPILED. This file is text, kept for comparison.
    Another version of I_Pump, from the page "Designing and evolving
    interfaces", section "Splitting an interface without breaking anything".
    The project compiles a different version of the same name, and a PLC
    project can hold only one.

    The alarm list uses three of these members, and the maintenance screen
    uses one. Splitting it takes four steps, and the project compiles after
    each one.

    1. Create the small interfaces. One per role, each declaring its share of
      I_Pump's members, with the same names and types: I_Runnable,
      I_SpeedControlled, I_Diagnosable, I_Resettable and I_RunHoursCounter, as
      on the Interface Segregation page. Nothing uses them yet. Compile.

    2. Make the big interface extend them, and delete its own members.
*)

INTERFACE I_Pump EXTENDS I_Runnable, I_SpeedControlled, I_Diagnosable, I_Resettable, I_RunHoursCounter
// no members of its own: every member now comes from the interfaces it extends
