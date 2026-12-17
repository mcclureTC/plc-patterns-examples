(*
    ABOUT THIS INTERFACE
    From the page "Proxy", section "Structured Text / 2. Who may command".
    https://mccluretc.github.io/DesignPatterns/patterns/proxy/

    Used here by: AuthorityStub, GuardedValve, ModeAuthority.
*)
INTERFACE I_CommandAuthority EXTENDS __SYSTEM.IQueryInterface

// TRUE if commands from Requester may reach the equipment now.
METHOD HasAuthority : BOOL
VAR_INPUT
    Requester : E_CommandSource;
END_VAR
