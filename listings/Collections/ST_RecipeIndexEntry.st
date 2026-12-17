(*
    ABOUT THIS TYPE
    From the page "Finding by key", section "A sorted array and binary
    search".
    https://mccluretc.github.io/Collections/lookup/

    A recipe table of 500 products, looked up by product code each time a new
    batch starts. Keep the entries sorted by key, and halve the range each
    step:

    Used here by: RecipeIndex, RecipeIndexFindsWhatWasAddedTest.
*)
TYPE ST_RecipeIndexEntry :
STRUCT
    ProductCode : DINT;
    RecipeSlot  : DINT;        // where the recipe itself is stored
END_STRUCT
END_TYPE
