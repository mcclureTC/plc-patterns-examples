(*
    ABOUT THIS TYPE
    From the page "Singleton", section "Structured Text / 1. The data and the
    interfaces".
    https://mccluretc.github.io/DesignPatterns/patterns/singleton/

    The recipe structure from the Strategy page, with a name added, and a
    result for the MES:

    Used here by: FillStation, FillStationTest, GVL_Hmi, GVL_Recipe,
    I_RecipeControl, I_RecipeSource, RecipeManager, RecipeScreen.
*)
TYPE ST_FillRecipe :
STRUCT
    Name   : STRING(32);
    FillMethod : E_FillMethod;
    Target : REAL;
END_STRUCT
END_TYPE
