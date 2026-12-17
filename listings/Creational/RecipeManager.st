(*
    ABOUT THIS BLOCK
    From the page "Singleton", section "Structured Text / 3. The one recipe
    manager".
    https://mccluretc.github.io/DesignPatterns/patterns/singleton/

    Used here by: FillStationTest, SingletonMain.
*)
FUNCTION_BLOCK RecipeManager IMPLEMENTS I_RecipeSource, I_RecipeControl
VAR
    _Active    : ST_FillRecipe;
    _HasActive : BOOL;
END_VAR
(*
    RecipeManager

    Holds the machine's one active recipe. Stations read it through
    I_RecipeSource; only the HMI changes it, through I_RecipeControl.
*)

METHOD PUBLIC Activate : BOOL
VAR_INPUT
    Recipe : ST_FillRecipe;
END_VAR
IF Recipe.FillMethod = E_FillMethod.Undefined OR Recipe.Target <= 0.0 THEN
    Activate := FALSE;
    RETURN;
END_IF
_Active := Recipe;
_HasActive := TRUE;
Activate := TRUE;

PROPERTY PUBLIC ActiveRecipe : ST_FillRecipe
GET: ActiveRecipe := _Active;

PROPERTY PUBLIC HasActiveRecipe : BOOL
GET: HasActiveRecipe := _HasActive;
