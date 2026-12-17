(*
    ABOUT THIS TYPE
    From the page "Template Method", section "Structured Text / 1. The
    interface".
    https://mccluretc.github.io/DesignPatterns/patterns/template-method/
    This copy is the complete version, from the BottleFiller machine example.

    Code that uses an actuator depends on this, and on nothing else. It reuses
    I_Diagnosable and I_Resettable from the Interface Segregation page, so
    HasFault, FaultText, Name and Reset() are declared once.

    Used here by: ActuatorBase, DoubleSolenoidCylinder,
    SingleSolenoidCylinder.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_ActuatorTarget :
(
    None      := 0,     // no move commanded yet; what the outputs do is up to the actuator
    Extended  := 10,
    Retracted := 20
);
END_TYPE
