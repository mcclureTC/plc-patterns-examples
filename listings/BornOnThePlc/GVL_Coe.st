(*
    ABOUT THIS VARIABLE LIST
    From the page "Execute / Busy / Done / Error", section "Structured Text /
    4. Wiring it up".
    https://mccluretc.github.io/DesignPatterns/patterns/execute-busy-done-error/

    Used here by: TerminalReadMain.
*)
VAR_GLOBAL
    Slave14Parameters : ARRAY[0..7] OF ST_CoeParameter := [
        (Index := 16#8000, SubIndex := 16#06, Expected := 1, Description := 'Ch1 filter enabled'),
        (Index := 16#8000, SubIndex := 16#15, Expected := 2, Description := 'Ch1 filter setting'),
        (Index := 16#8010, SubIndex := 16#06, Expected := 1, Description := 'Ch2 filter enabled'),
        (Index := 16#8010, SubIndex := 16#15, Expected := 2, Description := 'Ch2 filter setting')
    ];
END_VAR
