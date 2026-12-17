(*
    ABOUT THIS INTERFACE
    From the page "Why 100 lines to turn on a light?", section "The object
    version".
    https://mccluretc.github.io/GettingStarted/why-100-lines/

    What every lamp can do, whatever it's wired to:

    Used here by: DigitalLamp, NoLamp.
*)
INTERFACE I_Lamp EXTENDS I_Cyclic

// Show this pattern from now on. Blinking starts lit.
METHOD Show
VAR_INPUT
    Pattern : E_LampPattern;
END_VAR

// The lamp should be lit, and the output reports it isn't: a burnt-out bulb or a broken wire.
PROPERTY IsBroken : BOOL   // GET
