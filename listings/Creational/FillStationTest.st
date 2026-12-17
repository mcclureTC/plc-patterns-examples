(*
    ABOUT THIS BLOCK
    From the page "Singleton", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/singleton/

    The recipe side needs no fake: a real RecipeManager is just data, and the
    test can activate recipes on it directly.

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK FillStationTest EXTENDS TestBase
VAR
    _Recipes     : RecipeManager;
    _Reporter    : FakeReporter;
    _Station     : FillStation(Name := 'Test', Recipes := _Recipes, Reporter := _Reporter);
    _RecipeA     : ST_FillRecipe := (Name := 'A', FillMethod := E_FillMethod.ByLevel, Target := 80.0);
    _RecipeB     : ST_FillRecipe := (Name := 'B', FillMethod := E_FillMethod.ByWeight, Target := 120.0);
    _Report      : ST_FillResult;
END_VAR
(*
    FillStationTest

    Checks that a batch keeps the recipe it started with, and that a result
    the MES can't accept raises a backlog instead of disappearing.
*)

METHOD PUBLIC Run
// A recipe change mid-batch doesn't reach the running batch
_Recipes.Activate(Recipe := _RecipeA);
Check(_Station.StartBatch(), 'batch starts with a recipe active');
_Recipes.Activate(Recipe := _RecipeB);           // operator changes the recipe
_Station.CompleteBatch(FinalValue := 80.2, IsOk := TRUE);
_Report := _Reporter.LastResult;
Check(_Report.RecipeName = 'A', 'result names the recipe the batch used');
Check(_Report.Target = 80.0, 'result carries that recipe$'s target');

// A full MES queue raises a backlog
_Reporter.SimulateFull(Value := TRUE);
Check(_Station.StartBatch(), 'next batch starts');
_Station.CompleteBatch(FinalValue := 119.0, IsOk := TRUE);
Check(_Station.HasReportBacklog, 'refused result raises a backlog');
