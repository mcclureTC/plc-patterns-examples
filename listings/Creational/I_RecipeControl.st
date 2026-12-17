(*
    ABOUT THIS INTERFACE
    From the page "Singleton", section "Structured Text / 1. The data and the
    interfaces".
    https://mccluretc.github.io/DesignPatterns/patterns/singleton/

    The recipe structure from the Strategy page, with a name added, and a
    result for the MES:

    Used here by: RecipeManager, RecipeScreen.
*)
INTERFACE I_RecipeControl EXTENDS __SYSTEM.IQueryInterface

// Make a recipe the active one. Returns FALSE if it isn't valid.
// Batches already running keep the recipe they started with.
METHOD Activate : BOOL
VAR_INPUT
    Recipe : ST_FillRecipe;
END_VAR
