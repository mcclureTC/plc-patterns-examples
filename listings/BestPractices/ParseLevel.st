(*
    ABOUT THIS FUNCTION
    From the page "Best practices", section "Function block structure / 4.
    Methods and functions return one value, never VAR_OUTPUT".
    https://mccluretc.github.io/GettingStarted/best-practices/

    Why: outputs bind with => and are never positional. Positional arguments
    fill inputs only, in declaration order. A call that passes a variable
    positionally, meaning to receive an output, hands it to an input instead.

    Here is a function that parses a level typed in on the HMI. It returns the
    value, and reports through an output whether the text was a number:

    Nothing else in this project uses it.
*)
FUNCTION ParseLevel : ST_ParsedLevel
VAR_INPUT
    Text         : STRING(80);
    ClampToRange : BOOL := TRUE;
END_VAR
