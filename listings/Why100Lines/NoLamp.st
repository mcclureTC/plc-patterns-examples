(*
    ABOUT THIS BLOCK
    From the page "Why 100 lines to turn on a light?", section "The object
    version".
    https://mccluretc.github.io/GettingStarted/why-100-lines/

    A machine without a stack light gets a lamp that does nothing, so the
    machine's code never has to ask (this is the Null Object pattern):

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK NoLamp IMPLEMENTS I_Lamp
(*
    NoLamp

    For a machine without this lamp. Accepts every request and does nothing.
*)

METHOD PUBLIC Show
VAR_INPUT
    Pattern : E_LampPattern;
END_VAR

METHOD PUBLIC CyclicLogic

PROPERTY PUBLIC IsBroken : BOOL
GET: IsBroken := FALSE;
