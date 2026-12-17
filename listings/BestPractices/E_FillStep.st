(*
    ABOUT THIS TYPE
    From the page "Best practices", section "Types and expressions / 13. CASE
    selectors are enumerations".
    https://mccluretc.github.io/GettingStarted/best-practices/

    - qualified_only forces E_FillStep.Idle at the call site.
    - strict rejects arithmetic on the enum, assigning an integer variable,
      and assigning a number that isn't one of the values. It still accepts a
      literal that matches a value, so Step := 10; compiles; write
      E_FillStep.Filling anyway.
    - to_string turns "step 20" into "Filling" in diagnostics.
    - A zero member that means "not set" makes an uninitialized variable
      visibly invalid instead of silently looking like a real state.
    - Gaps of 10 leave room to insert steps without renumbering.

    Nothing else in this project uses it.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_FillStep :
(
    Undefined := 0,
    Idle      := 10,
    Filling   := 20,
    Done      := 30,
    Error     := 900
);
END_TYPE
