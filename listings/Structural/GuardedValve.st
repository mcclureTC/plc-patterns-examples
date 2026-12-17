(*
    ABOUT THIS BLOCK
    From the page "Proxy", section "Structured Text / 3. The proxy".
    https://mccluretc.github.io/DesignPatterns/patterns/proxy/

    Role in the pattern: Proxy. Implements the Subject, holds the RealSubject,
    and controls access to it.

    - Close() is never refused. A protection proxy that blocked closing would
      turn "you may not command this valve" into "you may not make this valve
      safe". The guard is on Open() only, and the comment says so.
    - A refused Open() is the same as a slow one. The contract already says
      Open() may take many cycles. A caller that waits for IsOpen, as the fill
      sequence does, simply keeps waiting while it has no authority, and its
      own timeout handles the rest. Nothing about the interface had to change.
    - The status is the real valve's. Both callers see the true position,
      whoever commanded it. An operator in manual watching IsOpen sees the
      valve the sequence left open.
    - An unconfigured proxy reports a fault instead of pretending to be a
      closed valve.

    Used here by: GuardedValveRefusesOpenButNeverCloseTest, ProxyMain.
*)
FUNCTION_BLOCK GuardedValve IMPLEMENTS I_FillValve
VAR
    _Valve        : I_FillValve;
    _Authority    : I_CommandAuthority;
    _Source       : E_CommandSource;
    _RefusedCount : UDINT;
    _IsConfigured : BOOL;
END_VAR
(*
    GuardedValve

    Protection proxy for I_FillValve. Passes Open() on only while its
    caller has authority. Passes Close() on always, as the contract
    requires. Everything else is the real valve's, unchanged.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Valve        : I_FillValve;
    Authority    : I_CommandAuthority;
    Source       : E_CommandSource;    // the caller this proxy belongs to
END_VAR
_Valve := Valve;
_Authority := Authority;
_Source := Source;
_IsConfigured := Valve <> 0 AND Authority <> 0 AND Source <> E_CommandSource.Undefined;

METHOD PUBLIC Open
IF NOT _IsConfigured THEN
    RETURN;
END_IF
IF _Authority.HasAuthority(Requester := _Source) THEN
    _Valve.Open();
ELSE
    _RefusedCount := _RefusedCount + 1;
END_IF

METHOD PUBLIC Close
IF _IsConfigured THEN
    _Valve.Close();                    // always: closing is never refused
END_IF

PROPERTY PUBLIC IsOpen : BOOL
GET: IsOpen := _IsConfigured AND_THEN _Valve.IsOpen;

PROPERTY PUBLIC IsClosed : BOOL
GET: IsClosed := _IsConfigured AND_THEN _Valve.IsClosed;

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := NOT _IsConfigured OR_ELSE _Valve.HasFault;

PROPERTY PUBLIC Name : STRING
GET:
IF _IsConfigured THEN
    Name := _Valve.Name;
ELSE
    Name := 'Guarded valve (not configured)';
END_IF

PROPERTY PUBLIC FaultText : STRING
GET:
IF _IsConfigured THEN
    FaultText := _Valve.FaultText;
ELSE
    FaultText := 'Valve or authority missing';
END_IF

PROPERTY PUBLIC RefusedCount : UDINT  // not part of I_FillValve: for diagnostics
GET: RefusedCount := _RefusedCount;
