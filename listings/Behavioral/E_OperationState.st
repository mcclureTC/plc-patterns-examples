(*
    ABOUT THIS TYPE
    From the page "Execute / Busy / Done / Error", section "The contract".
    https://mccluretc.github.io/DesignPatterns/patterns/execute-busy-done-error/
    This copy is the complete version, from the BottleFiller machine example.

    The fix is to agree, once, on how every long-running operation behaves,
    and to build every one of them the same way. PLCopen motion function
    blocks made this convention familiar with Execute, Busy, Done and Error
    outputs. On this site, function blocks don't have inputs and outputs, so
    the same contract is expressed as a method and a state:

    - Start: Rising edge on Execute; Call Start…() once
    - Running: Busy is TRUE; State = Busy
    - Finished well: Done is TRUE; State = Done
    - Finished badly: Error is TRUE, with an error ID; State = Error, with a
      fault text
    - Result held until: Execute goes FALSE; The next Start…()

    Used here by: CommandRunner, CommandSpy, DrainTankCommand,
    FlushLineCommand, I_Command, RefillCommand.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_OperationState :
(
    Idle  := 0,     // never started
    Busy  := 1,
    Done  := 2,
    Error := 3
);
END_TYPE
