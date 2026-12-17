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
