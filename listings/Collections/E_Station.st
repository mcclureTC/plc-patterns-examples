(*
    ABOUT THIS TYPE
    From the page "Finding by key", section "An array indexed by an
    enumeration".
    https://mccluretc.github.io/Collections/lookup/

    The best dictionary a PLC has. When the keys are a fixed set, such as the
    stations of a line, make them an enumeration with consecutive values, and
    use the value as the index:

    Nothing else in this project uses it.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_Station :
(
    Infeed  := 0,
    Filler  := 1,
    Capper  := 2,
    Outfeed := 3
);
END_TYPE
