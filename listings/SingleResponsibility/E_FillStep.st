(*
    ABOUT THIS TYPE
    From the page "S: Single Responsibility", section "Applying it".
    https://mccluretc.github.io/SOLID/single-responsibility/

    Split along the lines of who asks for changes. Each piece gets a name that
    describes its job without the word "and". Each follows the best practices:
    I/O arrives as references through FB_init, commands are methods, results
    are properties, and cyclic work happens in CyclicLogic().

    Used here by: FillSequence.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_FillStep :
(
    Undefined := 0,
    Idle      := 10,
    Filling   := 20,
    Done      := 30
);
END_TYPE
