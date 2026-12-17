(*
    ABOUT THIS BLOCK
    From the page "Observer", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/observer/

    The subject is tested with stub devices it can watch and a spy listener
    that records what it was told. The listeners are tested on their own, by
    calling OnAlarm() directly: they need no watcher at all.

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK AlarmWatcherReportsChangesOnlyTest EXTENDS TestBase
VAR
    _Clock    : FakeClock;
    _Valve    : DiagnosableStub(Name := 'Tank valve');   // from the Supporting code page
    _Spy      : AlarmListenerSpy;
    _Watcher  : AlarmWatcher(Clock := _Clock);
    _Last     : ST_AlarmEvent;
END_VAR
(*
    AlarmWatcherReportsChangesOnlyTest

    One event when a fault is raised, none while it stays, one when it
    clears.
*)

METHOD PUBLIC Run
// Arrange
Check(_Watcher.Subscribe(Listener := _Spy), 'the listener is subscribed');
Check(NOT _Watcher.Subscribe(Listener := _Spy), 'the same listener is refused a second time');
Check(_Watcher.Watch(Device := _Valve, Severity := E_Severity.Error), 'the valve is watched');
_Watcher.CyclicLogic();
Check(_Spy.Calls = 0, 'no event while nothing is faulted');

// Act and assert: raised
_Valve.SetFault(FaultText := 'No feedback');
_Watcher.CyclicLogic();
_Last := _Spy.Last;
Check(_Spy.Calls = 1, 'one event when the fault is raised');
Check(_Last.Change = E_AlarmChange.Raised AND _Last.Source = 'Tank valve', 'it names the device and says raised');

// Still faulted: nothing new
_Watcher.CyclicLogic();
_Watcher.CyclicLogic();
Check(_Spy.Calls = 1, 'no repeat while the fault stays');

// Cleared
_Valve.ClearFault();
_Watcher.CyclicLogic();
_Last := _Spy.Last;
Check(_Spy.Calls = 2 AND _Last.Change = E_AlarmChange.Cleared, 'one event when it clears');
