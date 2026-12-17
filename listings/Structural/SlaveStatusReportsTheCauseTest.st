(*
    ABOUT THIS BLOCK
    From the page "Facade", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/facade/

    ConfigurationSpy works the same way for I_SlaveConfiguration, with
    SetVerified(), SetBusy() and a StartCalls counter, and DiagnosableStub
    reports a channel fault with a name and a text. Both are listed on the
    Supporting code page. With those:

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK SlaveStatusReportsTheCauseTest EXTENDS TestBase
VAR
    _Health  : SlaveHealthStub;
    _Config  : ConfigurationSpy;
    _Level   : DiagnosableStub(Name := 'Tank level');
    _Status  : SlaveStatus(Name := 'Slave 14', Health := _Health, Configuration := _Config,
                           Channel1 := _Level, Channel2 := 0);
END_VAR
(*
    SlaveStatusReportsTheCauseTest

    When a slave stops communicating, the facade reports the communication
    fault, not the channel faults it causes, and doesn't try to verify.
*)

METHOD PUBLIC Run
// Arrange: a ready terminal
_Config.SetVerified(IsVerified := TRUE);
_Status.CyclicLogic();
Check(_Status.IsReady, 'a communicating, verified terminal with healthy channels is ready');

// Act: the cable is pulled; the channel goes bad as a consequence
_Health.SetCommunicating(IsCommunicating := FALSE);
_Level.SetFault(FaultText := 'Underrange');
_Status.CyclicLogic();
_Status.Reverify();

// Assert
Check(_Status.Condition = E_SlaveCondition.NotCommunicating, 'reports NotCommunicating, not ChannelFault');
Check(_Status.FaultText = 'Not in OP', 'shows the health block$'s text');
Check(_Config.StartCalls = 0, 'does not start a verification while not communicating');
