(*
    NOT COMPILED. This file is text, kept for comparison.
    Another version of SolenoidValve, from the page "Combining interfaces",
    section "The same block, two ways". The project compiles a different
    version of the same name, and a PLC project can hold only one.

    A valve on a station is driven by the station's sequence, shown on the
    HMI, reset by the reset button, and run once per scan. Its block can
    declare that with three separate interfaces:
*)

FUNCTION_BLOCK SolenoidValve IMPLEMENTS I_FillValve, I_Resettable, I_Cyclic
