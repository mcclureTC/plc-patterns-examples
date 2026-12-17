(*
    ABOUT THIS TYPE
    From the page "Proxy", section "Structured Text / 2. Who may command".
    https://mccluretc.github.io/DesignPatterns/patterns/proxy/

    Used here by: AuthorityStub, GuardedValve,
    GuardedValveRefusesOpenButNeverCloseTest, I_CommandAuthority,
    ModeAuthority, ProxyMain.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_CommandSource :
(
    Undefined := 0,
    Sequence  := 1,
    Manual    := 2
);
END_TYPE
