(*
    ABOUT THIS BLOCK
    From the page "S: Single Responsibility", section "The usual version".
    https://mccluretc.github.io/SOLID/single-responsibility/

    Here is the filling station as it is often first written: one function
    block, everything inside.

    It works, and it's only 50 lines. Now count who might ask for a change:

    - New analog card with a different raw range: Electrical; Scaling
    - Add a slow-fill stage near the target: Process; Sequence
    - Log fill time as well as level: Quality; Logging, sequence
    - Valve alarm delay should be 5 s on the big tank: Maintenance; Alarm
    - HMI in two languages: Operations; Status text, which reads the
      sequence's step numbers

    Five groups, one function block. Each change risks breaking the other
    four. The HMI text even depends on the sequence's step numbers, so
    renumbering a step silently breaks the HMI.

    Nothing else in this project uses it: it is the version the page starts
    from, kept so it can be compared with what replaces it.
*)
FUNCTION_BLOCK FillStation
VAR_INPUT
    LevelRaw          : INT;        // analog card raw value
    ValveOpenFeedback : BOOL;       // valve feedback switch
    StartCommand      : BOOL;
    TargetLevel       : REAL;       // percent
END_VAR
VAR_OUTPUT
    ValveCommand : BOOL;
    HasAlarm     : BOOL;
    StatusText   : STRING;
END_VAR
VAR
    _Level         : REAL;
    _Filtered      : REAL;
    _CurrentStep   : INT;
    _StartEdge     : R_TRIG;
    _FeedbackTimer : TON;
    _Log           : ARRAY[0..99] OF REAL;
    _LogIndex      : INT;
END_VAR

// --- scale and filter the level ---
_Level    := INT_TO_REAL(LevelRaw) / 27648.0 * 100.0;
_Filtered := _Filtered + 0.1 * (_Level - _Filtered);

// --- fill sequence ---
_StartEdge(CLK := StartCommand);
CASE _CurrentStep OF
    0:  IF _StartEdge.Q THEN
            _CurrentStep := 10;
        END_IF
    10: ValveCommand := TRUE;
        IF _Filtered >= TargetLevel THEN
            ValveCommand := FALSE;
            _CurrentStep := 20;
        END_IF
    20: // --- log the result ---
        _Log[_LogIndex] := _Filtered;
        _LogIndex := (_LogIndex + 1) MOD 100;
        _CurrentStep := 0;
END_CASE

// --- valve feedback alarm ---
_FeedbackTimer(IN := ValveCommand XOR ValveOpenFeedback, PT := T#2S);
HasAlarm := _FeedbackTimer.Q;

// --- HMI text ---
IF HasAlarm THEN
    StatusText := 'Valve feedback error';
ELSIF _CurrentStep = 10 THEN
    StatusText := 'Filling';
ELSE
    StatusText := 'Ready';
END_IF
