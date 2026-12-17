(*
    ABOUT THIS BLOCK
    From the page "Finding by key", section "Testing it".
    https://mccluretc.github.io/Collections/lookup/

    Companion tests: a full index refuses the next add; and an index of a few
    hundred codes, added in reverse order, finds every one of them, which
    exercises the moves in AddEntry().

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK RecipeIndexFindsWhatWasAddedTest EXTENDS TestBase
VAR
    _Index : RecipeIndex;
    _Entry : ST_RecipeIndexEntry;
END_VAR
(*
    RecipeIndexFindsWhatWasAddedTest

    Codes added in any order are found, a missing code is not, and a
    duplicate code is refused.
*)

METHOD PUBLIC Run
Check(_Index.Find(ProductCode := 100) = -1, 'an empty index finds nothing');

_Entry.ProductCode := 300; _Entry.RecipeSlot := 3;
Check(_Index.AddEntry(Entry := _Entry), 'a code is added');
_Entry.ProductCode := 100; _Entry.RecipeSlot := 1;
Check(_Index.AddEntry(Entry := _Entry), 'a smaller code is added before it');
_Entry.ProductCode := 200; _Entry.RecipeSlot := 2;
Check(_Index.AddEntry(Entry := _Entry), 'a code in between is added');

Check(_Index.Find(ProductCode := 100) = 1, 'the smallest is found');
Check(_Index.Find(ProductCode := 200) = 2, 'the middle one is found');
Check(_Index.Find(ProductCode := 300) = 3, 'the largest is found');
Check(_Index.Find(ProductCode := 250) = -1, 'a code between two others is not found');

_Entry.ProductCode := 200; _Entry.RecipeSlot := 9;
Check(NOT _Index.AddEntry(Entry := _Entry), 'a duplicate code is refused');
