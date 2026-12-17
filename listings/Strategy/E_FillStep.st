(*
    ABOUT THIS TYPE
    From the page "Best practices", section "Types and expressions / 13. CASE
    selectors are enumerations".
    https://mccluretc.github.io/GettingStarted/best-practices/
    This copy is the complete version, from the BottleFiller machine example.

    - qualified_only forces E_FillStep.Idle at the call site.
    - strict rejects arithmetic on the enum, assigning an integer variable,
      and assigning a number that isn't one of the values. It still accepts a
      literal that matches a value, so Step := 10; compiles; write
      E_FillStep.Filling anyway.
    - to_string turns "step 20" into "Filling" in diagnostics.
    - A zero member that means "not set" makes an uninitialized variable
      visibly invalid instead of silently looking like a real state.
    - Gaps of 10 leave room to insert steps without renumbering.

    Used here by: FillSequence, FillSequenceStrategyTest.
*)
(*
    E_FillStep

    The steps of FillSequence, in the order they run. Steps are numbered in
    tens so one can be added between two others without renumbering. Zero is
    Undefined, so a variable that was never set isn't mistaken for a real
    step. Error is 900 in every step list of this project.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_FillStep :
(
    Undefined := 0,
    Idle      := 10,
    Opening   := 20,
    Filling   := 30,
    Closing   := 40,
    Done      := 50,
    Error     := 900
);
END_TYPE
