(*
    ABOUT THIS BLOCK
    From the page "Supporting code", section "Devices / RecipeScreen".
    https://mccluretc.github.io/GettingStarted/supporting-code/
    This project's pages use it without listing it, so it is copied here from
    that page.

    The HMI's recipe editor in the Singleton page's wiring. It holds
    I_RecipeControl, so it's the one block that can change the recipe.

    Used here by: SingletonMain.
*)
FUNCTION_BLOCK RecipeScreen
VAR
    _Control         : I_RecipeControl;
    _Edited          : REFERENCE TO ST_FillRecipe;
    _ActivatePressed : REFERENCE TO BOOL;
    _WasRefused      : BOOL;
    _IsConfigured    : BOOL;
END_VAR
(*
    RecipeScreen

    The HMI's recipe editor. When the operator presses Activate, the
    edited recipe is offered to the recipe manager, and WasRefused tells
    the HMI whether it was taken.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains    : BOOL;
    bInCopyCode     : BOOL;
    Control         : I_RecipeControl;
    Edited          : REFERENCE TO ST_FillRecipe;
    ActivatePressed : REFERENCE TO BOOL;
END_VAR
_Control := Control;
_Edited REF= Edited;
_ActivatePressed REF= ActivatePressed;
_IsConfigured := Control <> 0 AND __ISVALIDREF(Edited) AND __ISVALIDREF(ActivatePressed);

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    RETURN;
END_IF
IF _ActivatePressed THEN
    _ActivatePressed := FALSE;
    _WasRefused := NOT _Control.Activate(Recipe := _Edited);
END_IF

PROPERTY PUBLIC WasRefused : BOOL
GET: WasRefused := _WasRefused;
