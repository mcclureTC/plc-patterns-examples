(*
    ABOUT THIS TYPE
    From the page "Facade", section "Structured Text / 3. The facade's
    interface".
    https://mccluretc.github.io/DesignPatterns/patterns/facade/

    Exactly what the three callers need, and nothing else:

    Used here by: I_SlaveStatus, SlaveStatus, SlaveStatusReportsTheCauseTest.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_SlaveCondition :
(
    Unknown          := 0,    // the facade isn't wired
    NotCommunicating := 1,
    Verifying        := 2,
    NotConfigured    := 3,
    ChannelFault     := 4,
    Ready            := 5
);
END_TYPE
