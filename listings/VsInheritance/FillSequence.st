(*
    ABOUT THIS BLOCK
    From the page "Interfaces, inheritance and composition", section
    "Composition and aggregation".
    https://mccluretc.github.io/Interfaces/vs-inheritance/

    Both mean that one block holds another and calls it to do part of the
    work. The Reading UML page draws the difference; in code it comes down to
    who declared the part:

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK FillSequence
VAR
    _FillValve : I_FillValve;    // aggregation: given through FB_init, declared by the composition root
    _Settle    : TON;            // composition: declared here, lives and dies with the sequence
END_VAR
