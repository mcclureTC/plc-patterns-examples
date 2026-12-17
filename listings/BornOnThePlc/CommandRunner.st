(*
    ABOUT THIS BLOCK
    From the page "Command", section "Structured Text / 3. The invoker".
    https://mccluretc.github.io/DesignPatterns/patterns/command/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Role in the pattern: Invoker. Asks commands to run, one at a time, and
    knows nothing about what they do.

    Read it without thinking about tanks, because it doesn't. Nothing in
    CommandRunner would change for a robot cell or a packaging line.

    Record() keeps only the last result, which is enough for a status line on
    the HMI. A real machine would also raise an event for each command that
    ends, which is exactly what the Observer pattern is for.

    Used here by: HandshakeMain.
*)
FUNCTION_BLOCK CommandRunner
VAR CONSTANT
    Capacity : DINT := 4;
END_VAR
VAR
    _Queue        : ARRAY[0..Capacity - 1] OF I_Command;
    _Head         : DINT;              // index of the next command to start
    _Count        : DINT;              // commands waiting
    _Current      : I_Command;         // the running command, or 0
    _LastName     : STRING;
    _LastOutcome  : E_OperationState;
    _LastText     : STRING;
    _Completed    : UDINT;
END_VAR
(*
    CommandRunner

    Runs I_Command objects one at a time, in the order they were queued.
    Refuses a command that is already queued or running, and refuses when
    full. Records how the last command ended. Call CyclicLogic() once per
    scan; it is the only caller of a command's CyclicLogic().
*)

METHOD PUBLIC Enqueue : BOOL
VAR_INPUT
    Command : I_Command;
END_VAR
VAR
    i : DINT;
END_VAR
IF Command = 0 OR _Count >= Capacity OR Command = _Current THEN
    Enqueue := FALSE;
    RETURN;
END_IF
FOR i := 0 TO _Count - 1 DO          // the same instance can't be queued twice
    IF _Queue[(_Head + i) MOD Capacity] = Command THEN
        Enqueue := FALSE;
        RETURN;
    END_IF
END_FOR
_Queue[(_Head + _Count) MOD Capacity] := Command;
_Count := _Count + 1;
Enqueue := TRUE;

METHOD PUBLIC AbortAll
IF _Current <> 0 THEN
    _Current.Abort();
    Record(Command := _Current);
    _Current := 0;
END_IF
_Count := 0;                          // waiting commands are discarded, not started

METHOD PUBLIC CyclicLogic
IF _Current = 0 AND _Count > 0 THEN
    _Current := _Queue[_Head];
    _Queue[_Head] := 0;
    _Head := (_Head + 1) MOD Capacity;
    _Count := _Count - 1;
    _Current.Start();
END_IF

IF _Current = 0 THEN
    RETURN;
END_IF

_Current.CyclicLogic();
IF _Current.State = E_OperationState.Done OR _Current.State = E_OperationState.Error THEN
    Record(Command := _Current);
    _Current := 0;
END_IF

METHOD PRIVATE Record
VAR_INPUT
    Command : I_Command;
END_VAR
_LastName := Command.Name;
_LastOutcome := Command.State;
_LastText := Command.FaultText;
_Completed := _Completed + 1;

PROPERTY PUBLIC IsBusy : BOOL
GET: IsBusy := _Current <> 0;

PROPERTY PUBLIC CurrentName : STRING
GET:
IF _Current <> 0 THEN
    CurrentName := _Current.Name;
ELSE
    CurrentName := '';
END_IF

PROPERTY PUBLIC WaitingCount : DINT
GET: WaitingCount := _Count;

PROPERTY PUBLIC LastName : STRING
GET: LastName := _LastName;

PROPERTY PUBLIC LastOutcome : E_OperationState
GET: LastOutcome := _LastOutcome;

PROPERTY PUBLIC LastText : STRING
GET: LastText := _LastText;
