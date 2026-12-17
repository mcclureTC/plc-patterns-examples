(*
    ABOUT THIS BLOCK
    From the page "Template Method", section "Structured Text / 3. The
    actuators".
    https://mccluretc.github.io/DesignPatterns/patterns/template-method/
    This copy is the complete version, from the BottleFiller machine example.

    Role in the pattern: ConcreteClass. Implements the steps that differ.

    The two IsAtPosition implementations happen to match. They stay separate
    because the next actuator, with a single sensor or an analog position
    transducer, will do it differently.

    The gripper is a single-solenoid cylinder with one difference, so it
    extends that block and overrides only the hook:

    Used here by: CompositeMain, MAIN.
*)
FUNCTION_BLOCK Gripper EXTENDS SingleSolenoidCylinder
(*
    Gripper

    A single-solenoid gripper: Extend closes, Retract opens. After the closed
    sensor confirms, the jaws need a moment to build full grip pressure.
*)

PROPERTY PROTECTED SettleTime : TIME
GET: SettleTime := T#150MS;
