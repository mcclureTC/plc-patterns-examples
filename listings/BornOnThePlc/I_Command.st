(*
    ABOUT THIS INTERFACE
    From the page "Command", section "Structured Text / 1. The command
    interface".
    https://mccluretc.github.io/DesignPatterns/patterns/command/
    This copy is the complete version, from the BottleFiller machine example.

    Role in the pattern: Command. The interface for running an operation:
    start, abort, run one scan, report the state.

    Abort() is part of the contract, not an extra. A command that moves
    anything must be stoppable at any scan, and stopping must leave the
    equipment safe. That's the one thing every command author has to get
    right, so the interface makes it impossible to forget.

    Used here by: CommandRunner, CommandSpy, DrainTankCommand, FillingModule,
    FlushLineCommand, RequestPort.
*)
INTERFACE I_Command EXTENDS __SYSTEM.IQueryInterface

PROPERTY Name : STRING   // GET

METHOD Start                        // begin; ignored while Busy

METHOD CyclicLogic                  // one scan of work; called by the invoker while Busy

METHOD Abort                        // stop now and leave everything safe; ends in Error

PROPERTY State : E_OperationState   // GET

PROPERTY FaultText : STRING   // GET
