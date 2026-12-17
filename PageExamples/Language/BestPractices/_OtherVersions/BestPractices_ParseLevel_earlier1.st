(*
    NOT COMPILED. This file is text, kept for comparison.
    Another version of ParseLevel, from the page "Best practices", section
    "Function block structure / 4. Methods and functions return one value,
    never VAR_OUTPUT". The project compiles a different version of the same
    name, and a PLC project can hold only one.

    Why: outputs bind with => and are never positional. Positional arguments
    fill inputs only, in declaration order. A call that passes a variable
    positionally, meaning to receive an output, hands it to an input instead.

    Here is a function that parses a level typed in on the HMI. It returns the
    value, and reports through an output whether the text was a number:
*)

FUNCTION ParseLevel : REAL
VAR_INPUT
    Text          : STRING(80);
    ClampToRange  : BOOL := TRUE;    // limit the result to 0..100 %
END_VAR
VAR_OUTPUT
    IsNumeric     : BOOL;
END_VAR
