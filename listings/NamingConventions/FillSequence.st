(*
    ABOUT THIS BLOCK
    From the page "Naming conventions", section "Modern: PascalCase, no type
    prefixes".
    https://mccluretc.github.io/GettingStarted/naming-conventions/

    The modern convention borrows from C# naming, adjusted for a language that
    ignores case.

    - Function block, program, function: PascalCase, no prefix; FillSequence,
      MachineMain, ScaleAnalogValue
    - Interface: I_ + PascalCase; I_FillValve
    - Enum: E_ + PascalCase; E_FillStep
    - Struct / union: ST_ / U_ + PascalCase; ST_Recipe
    - Global variable list: GVL_ + PascalCase; GVL_Site
    - Method: PascalCase verb; Open, RequestTransition
    - Property: PascalCase noun or adjective; IsOpen, Level
    - Method parameters, locals, program variables: PascalCase; TargetLevel,
      TankValve
    - Private or protected field: _ + PascalCase; _Valve, _CurrentStep,
      _TimeoutTimer
    - Enum member: PascalCase; E_FillStep.Filling

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK FillSequence
VAR
    _FillValve        : I_FillValve;
    _CurrentStep      : E_FillStep;
    _IsStartRequested : BOOL;
    _TargetLevel      : REAL := 80.0;
    _TimeoutTimer     : TON;
END_VAR
