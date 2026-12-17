(*
    ABOUT THIS BLOCK
    From the page "Adapter", section "Structured Text / 2. The client".
    https://mccluretc.github.io/DesignPatterns/patterns/adapter/

    Role in the pattern: Client. Uses the Target, and never sees an Adaptee.

    The pump, written against the target and nothing else:

    Used here by: AdapterMain.
*)
FUNCTION_BLOCK FeedPumpControl
VAR
    _Drive        : I_SpeedDrive;
    _Demand       : REAL;            // percent
    _IsConfigured : BOOL;
END_VAR
(*
    FeedPumpControl

    Runs the feed pump at the speed the process demands. Knows nothing about
    which drive is fitted.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Drive        : I_SpeedDrive;
END_VAR
_Drive := Drive;
_IsConfigured := Drive <> 0;

METHOD PUBLIC SetDemand
VAR_INPUT
    Demand : REAL;                   // percent
END_VAR
_Demand := LIMIT(0.0, Demand, 100.0);

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    RETURN;
END_IF

IF _Demand > 0.0 AND NOT _Drive.HasFault THEN
    _Drive.SetSpeed(Speed := _Demand);
    _Drive.Start();
ELSE
    _Drive.Stop();
END_IF

PROPERTY PUBLIC IsPumping : BOOL
GET: IsPumping := _IsConfigured AND_THEN _Drive.IsRunning;
