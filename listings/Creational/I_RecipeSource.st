(*
    ABOUT THIS INTERFACE
    From the page "Singleton", section "Structured Text / 1. The data and the
    interfaces".
    https://mccluretc.github.io/DesignPatterns/patterns/singleton/

    The recipe structure from the Strategy page, with a name added, and a
    result for the MES:

    Used here by: FillStation, RecipeManager.
*)
INTERFACE I_RecipeSource EXTENDS __SYSTEM.IQueryInterface

PROPERTY ActiveRecipe : ST_FillRecipe     // GET: a copy of the active recipe   // GET

PROPERTY HasActiveRecipe : BOOL   // GET
