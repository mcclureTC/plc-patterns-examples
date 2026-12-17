(*
    ABOUT THIS VARIABLE LIST
    From the page "Singleton", section "The usual version".
    https://mccluretc.github.io/DesignPatterns/patterns/singleton/

    One reporter and one recipe, in global variable lists, used directly
    wherever they're needed:

    Nothing else in this project uses it: it is the version the page starts
    from, kept so it can be compared with what replaces it.
*)
VAR_GLOBAL                       // GVL_Recipe
    Active : ST_FillRecipe;
END_VAR
