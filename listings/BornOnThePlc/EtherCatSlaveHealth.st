(*
    ABOUT THIS BLOCK
    From the page "Facade", section "Structured Text / 2. One part:
    communication health".
    https://mccluretc.github.io/DesignPatterns/patterns/facade/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Role in the pattern: Subsystem classes. Do the real work. They don't know
    the Facade exists.

    This block is the part of the subsystem that knows EtherCAT. It reads two
    diagnostic variables the EtherCAT master provides for every slave:
    WcState, where 0 means the working counter was valid in the last cycle and
    1 means it wasn't; and InfoData.State, whose low four bits hold the
    slave's EtherCAT state, with 8 meaning OP. Both are linked to the block
    through FB_init, like any other I/O.

    Used here by: GVL_Devices.
*)
FUNCTION_BLOCK EtherCatSlaveHealth IMPLEMENTS I_SlaveHealth
VAR
    _Name         : STRING;
    _WcState      : REFERENCE TO BOOL;
    _InfoState    : REFERENCE TO UINT;
    _IsConfigured : BOOL;
END_VAR
(*
    EtherCatSlaveHealth

    Communication health of one EtherCAT slave, from its working counter
    state and its InfoData.State. Holds no state between scans.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Name         : STRING;
    WcState      : REFERENCE TO BOOL;   // linked to the slave's WcState
    InfoState    : REFERENCE TO UINT;   // linked to the slave's InfoData.State
END_VAR
_Name := Name;
_WcState REF= WcState;
_InfoState REF= InfoState;
_IsConfigured := __ISVALIDREF(WcState) AND __ISVALIDREF(InfoState);

PROPERTY PUBLIC IsCommunicating : BOOL
GET:
IsCommunicating := _IsConfigured
                   AND_THEN NOT _WcState
                   AND_THEN (_InfoState AND 16#000F) = 16#0008
                   AND_THEN (_InfoState AND 16#FFF0) = 0;

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := NOT IsCommunicating;

PROPERTY PUBLIC FaultText : STRING
GET:
IF NOT _IsConfigured THEN
    FaultText := 'Diagnostic variables not linked';
ELSIF (_InfoState AND 16#000F) <> 16#0008 THEN
    FaultText := 'Not in OP';
ELSIF (_InfoState AND 16#FFF0) <> 0 THEN
    FaultText := 'Slave reports an error or link problem';
ELSIF _WcState THEN
    FaultText := 'No valid process data';
ELSE
    FaultText := '';
END_IF

PROPERTY PUBLIC Name : STRING
GET: Name := _Name;
