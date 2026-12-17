(*
    ABOUT THIS BLOCK
    From the page "Singleton", section "Structured Text / 4. A station that
    uses both".
    https://mccluretc.github.io/DesignPatterns/patterns/singleton/

    Only the parts of FillStation that touch the recipe and the MES are shown.
    The fill itself is the sequence from the Strategy page.

    Used here by: FillStationTest, SingletonMain.
*)
FUNCTION_BLOCK FillStation
VAR
    _Name             : STRING(32);
    _Recipes          : I_RecipeSource;
    _Reporter         : I_ProductionReporter;
    _Recipe           : ST_FillRecipe;     // this batch's copy
    _IsBatchRunning   : BOOL;
    _HasReportBacklog : BOOL;
    _IsConfigured     : BOOL;
END_VAR
(*
    FillStation

    One filling station. Reads the active recipe at the start of each batch,
    keeps its own copy to the end, and reports the result to the MES.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Name         : STRING(32);
    Recipes      : I_RecipeSource;
    Reporter     : I_ProductionReporter;
END_VAR
_Name := Name;
_Recipes := Recipes;
_Reporter := Reporter;
_IsConfigured := Recipes <> 0 AND Reporter <> 0;

METHOD PUBLIC StartBatch : BOOL
IF NOT _IsConfigured OR_ELSE _IsBatchRunning OR_ELSE NOT _Recipes.HasActiveRecipe THEN
    StartBatch := FALSE;
    RETURN;
END_IF
_Recipe := _Recipes.ActiveRecipe;          // the batch keeps this copy to the end
_IsBatchRunning := TRUE;
StartBatch := TRUE;
// ... select the fill strategy from _Recipe.FillMethod and start the fill

METHOD PUBLIC CompleteBatch                // called by the fill sequence when it finishes
VAR_INPUT
    FinalValue : REAL;
    IsOk       : BOOL;
END_VAR
VAR
    Result : ST_FillResult;
END_VAR
Result.StationName := _Name;
Result.RecipeName := _Recipe.Name;
Result.Target := _Recipe.Target;
Result.FinalValue := FinalValue;
Result.IsOk := IsOk;
IF NOT _Reporter.ReportResult(Result := Result) THEN
    _HasReportBacklog := TRUE;             // raise an alarm: the MES isn't keeping up
END_IF
_IsBatchRunning := FALSE;

METHOD PUBLIC CyclicLogic
// ... run the fill sequence, and call CompleteBatch() when it finishes

PROPERTY PUBLIC HasReportBacklog : BOOL
GET: HasReportBacklog := _HasReportBacklog;
