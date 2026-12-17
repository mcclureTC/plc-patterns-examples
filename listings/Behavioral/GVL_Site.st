(*
    ABOUT THIS VARIABLE LIST
    From the page "Null Object", section "Structured Text / 4. One program for
    both variants".
    https://mccluretc.github.io/DesignPatterns/patterns/null-object/

    If one program must run on both variants, chosen by a setting on site, the
    choice can't go in a declaration, because a declaration can't contain an
    IF. A small selector makes the choice injectable: it implements
    I_Actuator, chooses once in FB_init, and forwards every call to the one it
    chose.

    Nothing else in this project uses it.
*)
VAR_GLOBAL CONSTANT                    // GVL_Site: edited per machine, never overwritten by a release
    HasHoldDownClamp : BOOL := FALSE;
END_VAR
