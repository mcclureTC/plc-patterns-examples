FUNCTION_BLOCK ABSTRACT TestBase
VAR
    _CheckCount  : INT;
    _FailedCount : INT;
    _LastFailure : STRING(255);
END_VAR
(*
    TestBase

    Shared bookkeeping for framework-free tests. A derived test implements
    Run() and calls Check() for everything it wants to verify.

    Why it exists: these examples build with nothing but the standard
    libraries, so their tests can't depend on a test framework. TestBase is
    the least a test needs: a place to count checks and keep the last
    failure. A program declares each test, calls Run() once, and reads
    HasPassed, FailedCount and LastFailure.

    On a real project, use a test framework instead, for example TF1140.
    A test then extends the framework's base block, and Check() becomes
    the framework's assertion.
*)

METHOD PUBLIC ABSTRACT Run

METHOD PROTECTED Check
VAR_INPUT
    Condition : BOOL;
    Message   : STRING(255);    // what should be true, not what went wrong
END_VAR
_CheckCount := _CheckCount + 1;
IF NOT Condition THEN
    _FailedCount := _FailedCount + 1;
    _LastFailure := Message;
END_IF

PROPERTY PUBLIC HasPassed : BOOL
GET: HasPassed := _CheckCount > 0 AND _FailedCount = 0;

PROPERTY PUBLIC FailedCount : INT
GET: FailedCount := _FailedCount;

PROPERTY PUBLIC LastFailure : STRING(255)
GET: LastFailure := _LastFailure;
