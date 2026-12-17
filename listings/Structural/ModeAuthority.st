(*
    ABOUT THIS BLOCK
    From the page "Proxy", section "Structured Text / 2. Who may command".
    https://mccluretc.github.io/DesignPatterns/patterns/proxy/

    The rule lives in one place. A machine where maintenance has a third key
    switch changes this block, and nothing else.

    Used here by: ProxyMain.
*)
FUNCTION_BLOCK ModeAuthority IMPLEMENTS I_CommandAuthority
VAR
    _IsManualMode : BOOL;
END_VAR
(*
    ModeAuthority

    Gives the sequence authority in auto and the operator authority in
    manual. Nobody else has authority.
*)

METHOD PUBLIC HasAuthority : BOOL
VAR_INPUT
    Requester : E_CommandSource;
END_VAR
CASE Requester OF
    E_CommandSource.Sequence:
        HasAuthority := NOT _IsManualMode;
    E_CommandSource.Manual:
        HasAuthority := _IsManualMode;
ELSE
    HasAuthority := FALSE;
END_CASE

PROPERTY PUBLIC IsManualMode : BOOL
GET: IsManualMode := _IsManualMode;
SET: _IsManualMode := IsManualMode;
