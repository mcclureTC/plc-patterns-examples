(*
    ABOUT THIS BLOCK
    From the page "Chain of Responsibility", section "Structured Text / 3.
    Four links".
    https://mccluretc.github.io/DesignPatterns/patterns/chain-of-responsibility/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Role in the pattern: ConcreteHandler. Handles the request if it can (here,
    by refusing), and otherwise passes it to its successor.

    Each link's FB_init repeats the base's Next parameter and adds its own,
    because a derived block's FB_init must declare the same parameters as its
    base. The FB_init page explains why.

    Used here by: CompositionRootMain.
*)
FUNCTION_BLOCK LevelBelowPermissive EXTENDS PermissiveLink
VAR
    _Level        : I_LevelSensor;
    _MaxLevel     : REAL;
    _Name         : STRING(32);
    _IsConfigured : BOOL;
END_VAR
(*
    LevelBelowPermissive

    Allows while a level reading is valid and below a limit, in percent.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Next         : I_Permissive;      // for PermissiveLink
    Level        : I_LevelSensor;
    MaxLevel     : REAL;
    Name         : STRING(32);
END_VAR
_Level := Level;
_MaxLevel := MaxLevel;
_Name := Name;
_IsConfigured := Level <> 0;

METHOD PROTECTED Check : ST_Permission
IF NOT _IsConfigured THEN
    Check := Refuse(Reason := 'Permissive not configured');
ELSIF NOT _Level.IsValid THEN
    Check := Refuse(Reason := CONCAT(_Name, ' level is not valid'));
ELSIF _Level.Level >= _MaxLevel THEN
    Check := Refuse(Reason := CONCAT(_Name, ' is full'));
ELSE
    Check := Allow();
END_IF
