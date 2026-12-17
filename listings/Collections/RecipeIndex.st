(*
    ABOUT THIS BLOCK
    From the page "Finding by key", section "A sorted array and binary
    search".
    https://mccluretc.github.io/Collections/lookup/

    A recipe table of 500 products, looked up by product code each time a new
    batch starts. Keep the entries sorted by key, and halve the range each
    step:

    Used here by: RecipeIndexFindsWhatWasAddedTest.
*)
FUNCTION_BLOCK RecipeIndex
VAR CONSTANT
    Capacity : DINT := 512;
END_VAR
VAR
    _Entries : ARRAY[0..Capacity - 1] OF ST_RecipeIndexEntry;
    _Count   : DINT;
END_VAR
(*
    RecipeIndex

    Product codes, kept sorted, each with the slot of its recipe. Find()
    is a binary search. AddEntry() keeps the order by moving larger codes up
    one place, so adding is the slow operation, and finding is the fast
    one.
*)

METHOD PUBLIC Find : DINT
VAR_INPUT
    ProductCode : DINT;
END_VAR
VAR
    Low, High, Middle, Halving : DINT;
END_VAR
Low := 0;
High := _Count - 1;
Find := -1;                                    // not found
FOR Halving := 1 TO 32 DO                      // a bound, not a guess: 32 halvings cover any DINT count
    IF Low > High THEN
        RETURN;
    END_IF
    Middle := Low + (High - Low) / 2;
    IF _Entries[Middle].ProductCode = ProductCode THEN
        Find := _Entries[Middle].RecipeSlot;
        RETURN;
    ELSIF _Entries[Middle].ProductCode < ProductCode THEN
        Low := Middle + 1;
    ELSE
        High := Middle - 1;
    END_IF
END_FOR

METHOD PUBLIC AddEntry : BOOL
VAR_INPUT
    Entry : ST_RecipeIndexEntry;
END_VAR
VAR
    Position : DINT;
    i        : DINT;
END_VAR
IF _Count >= Capacity THEN
    AddEntry := FALSE;
    RETURN;
END_IF
Position := _Count;                            // at the end, unless a larger code is found
FOR i := 0 TO _Count - 1 DO
    IF _Entries[i].ProductCode = Entry.ProductCode THEN
        AddEntry := FALSE;                          // already there: refuse, don't duplicate
        RETURN;
    ELSIF _Entries[i].ProductCode > Entry.ProductCode THEN
        Position := i;
        EXIT;
    END_IF
END_FOR
FOR i := _Count - 1 TO Position BY -1 DO       // move the larger codes up one place
    _Entries[i + 1] := _Entries[i];
END_FOR
_Entries[Position] := Entry;
_Count := _Count + 1;
AddEntry := TRUE;

PROPERTY PUBLIC Count : DINT
GET: Count := _Count;
