(*
    ABOUT THIS PROGRAM
    From the page "Singleton", section "Structured Text / 5. One of each, in
    one place".
    https://mccluretc.github.io/DesignPatterns/patterns/singleton/

    What this example shows: Some things exist exactly once on a machine: the
    MES connection, the active recipe. On a PLC, having only one is easy. The
    design question is how the rest of the program reaches it.

    RecipeScreen is the HMI's side. It holds I_RecipeControl, so it's the one
    block that can change the recipe; the stations hold only I_RecipeSource.
    It's listed on the Supporting code page.

    Recipes is passed to the stations as an I_RecipeSource and to the HMI
    screen as an I_RecipeControl. It's the same instance, but each caller sees
    only its own role. That's Interface Segregation doing real work.
*)
PROGRAM SingletonMain
VAR
    // Exactly one of each, declared here and nowhere else
    Mes       : MesReporter;
    Recipes   : RecipeManager;

    StationA  : FillStation(Name := 'Station A', Recipes := Recipes, Reporter := Mes);
    StationB  : FillStation(Name := 'Station B', Recipes := Recipes, Reporter := Mes);
    RecipeHmi : RecipeScreen(Control := Recipes,     // the only block that can change the recipe
                             Edited := GVL_Hmi.EditedRecipe,
                             ActivatePressed := GVL_Hmi.ActivateRecipePressed);
END_VAR

StationA.CyclicLogic();
StationB.CyclicLogic();
RecipeHmi.CyclicLogic();
Mes.CyclicLogic();
