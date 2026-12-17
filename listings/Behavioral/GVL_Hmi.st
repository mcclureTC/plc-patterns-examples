(*
    ABOUT THIS VARIABLE LIST
    Not listed on a page. The pages use these names without declaring them, so
    this project declares them here to be able to compile. On a machine they
    would be the I/O image, the HMI variables and the devices of the real
    project.

    Used here by: CommandMain, IndexTableMain, MementoMain,
    PermissiveChainMain, VisitorMain.
*)
// Written for this project; not listed on a page. The types come from how the pages use each variable.
{attribute 'qualified_only'}
VAR_GLOBAL
    AbortPressed : BOOL;
    ApplyEdit : BOOL;
    Approve : BOOL;
    ChangedSinceApproval : STRING(32);
    DrainPressed : BOOL;
    EditedSettings : ST_FillSettings;
    FaultListOpen : BOOL;
    FillBlockedReason : STRING(80);
    FlushPressed : BOOL;
    RefillPressed : BOOL;
    RefreshMaintenance : BOOL;
    RevertToApproved : BOOL;
    StartFillPressed : BOOL;
    TableWaitingFor : STRING;
    Undo : BOOL;
    WasQueued : BOOL;    // type assumed
END_VAR
