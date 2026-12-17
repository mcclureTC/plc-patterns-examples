(*
    ABOUT THIS BLOCK
    From the page "Strategy", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/strategy/

    Each strategy is tested on its own against a simulated sensor. For
    FillByWeight, the interesting cases are the tare and the preact.
    SimulatedScale is listed on the Supporting code page:

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK FillByWeightTest EXTENDS TestBase
VAR
    _Scale       : SimulatedScale;
    _ByWeight    : FillByWeight(Scale := _Scale, Preact := 1.5);
END_VAR
(*
    FillByWeightTest

    Checks that FillByWeight ignores what was already in the tank and closes
    early by the preact.
*)

METHOD PUBLIC Run
_Scale.SetWeight(Value := 40.0);               // left over from the last batch
_ByWeight.Start(Target := 100.0);              // tare: 40 kg

_Scale.SetWeight(Value := 137.0);              // 97 kg added
Check(NOT _ByWeight.IsComplete, '97 kg added is not enough');

_Scale.SetWeight(Value := 139.0);              // 99 kg added, 1.5 kg still falling
Check(_ByWeight.IsComplete, 'complete at target minus preact');
