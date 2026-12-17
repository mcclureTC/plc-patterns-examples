(*
    ABOUT THIS BLOCK
    From the page "Chain of Responsibility", section "A list instead of
    links".
    https://mccluretc.github.io/DesignPatterns/patterns/chain-of-responsibility/

    In the classic form, each link holds the next. A PLC often does better
    holding the chain in one place: a list that asks its permissives in order,
    and stops at the first refusal. The links are the same blocks, each given
    Next := 0.

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK PermissiveList IMPLEMENTS I_Permissive
VAR CONSTANT
    MaxLinks : DINT := 16;
END_VAR
VAR
    _Links : ARRAY[0..MaxLinks - 1] OF I_Permissive;
    _Count : DINT;
END_VAR
(*
    PermissiveList

    Asks its permissives in the order they were appended, and stops at the
    first refusal. An empty list refuses: a list nobody filled is a
    wiring mistake, not a permission.
*)

METHOD PUBLIC Append : BOOL
VAR_INPUT
    Link : I_Permissive;
END_VAR
IF Link = 0 OR _Count >= MaxLinks THEN
    Append := FALSE;
    RETURN;
END_IF
_Links[_Count] := Link;
_Count := _Count + 1;
Append := TRUE;

METHOD PUBLIC Evaluate : ST_Permission
VAR
    Answer : ST_Permission;
    i      : DINT;
END_VAR
IF _Count = 0 THEN
    Answer.Reason := 'No permissives configured';
    Evaluate := Answer;
    RETURN;
END_IF
Answer.IsAllowed := TRUE;
FOR i := 0 TO _Count - 1 DO
    Answer := _Links[i].Evaluate();
    IF NOT Answer.IsAllowed THEN
        EXIT;                         // the first refusal answers
    END_IF
END_FOR
Evaluate := Answer;
