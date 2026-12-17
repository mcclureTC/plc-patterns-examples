(*
    ABOUT THIS FUNCTION
    From the page "Reuse without generics", section "Algorithms over any
    length: ARRAY[*]".
    https://mccluretc.github.io/Collections/reuse-without-generics/

    A function or method can take an array of any length of one element type,
    as a VAR_IN_OUT declared ARRAY[*] OF .... LOWER_BOUND and UPPER_BOUND give
    the bounds of the array actually passed:

    Nothing else in this project uses it.
*)
FUNCTION IndexOfDint : DINT
VAR_IN_OUT
    Values : ARRAY[*] OF DINT;
END_VAR
VAR_INPUT
    Wanted : DINT;
END_VAR
VAR
    i : DINT;
END_VAR

FOR i := LOWER_BOUND(Values, 1) TO UPPER_BOUND(Values, 1) DO
    IF Values[i] = Wanted THEN
        IndexOfDint := i;
        RETURN;
    END_IF
END_FOR
IndexOfDint := -1;
