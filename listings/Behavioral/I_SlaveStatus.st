(*
    ABOUT THIS INTERFACE
    From the page "Facade", section "Structured Text / 3. The facade's
    interface".
    https://mccluretc.github.io/DesignPatterns/patterns/facade/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Role in the pattern: Facade. Knows which subsystem block answers what, and
    combines their answers.

    Exactly what the three callers need, and nothing else:

    Used here by: SlaveStatus.
*)
INTERFACE I_SlaveStatus EXTENDS I_Diagnosable

PROPERTY IsReady : BOOL                     // GET: communicating, verified, no channel faults   // GET

PROPERTY Condition : E_SlaveCondition       // GET: the first layer that isn't ready   // GET

METHOD Reverify                             // check the CoE parameters again, e.g. after a terminal swap
