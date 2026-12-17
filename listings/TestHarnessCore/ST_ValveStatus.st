(*
    ABOUT THIS TYPE
    From the page "TestHarnessCore, an add-on to TF1140", section "Comparing
    values".
    https://mccluretc.github.io/Testing/test-harness-core/

    It follows TF1140's own rules, so moving a check between TestValueCompare
    and AssertEqual never changes whether it passes:

    - Different types: Never equal: an INT 5 and a DINT 5 differ
    - Strings: By content; the declared length is ignored
    - REAL and LREAL: Exact, bit for bit. For a tolerance, use TF1140's
      AssertAbsEqual or AssertRelEqual
    - Integers: By value
    - Structures, arrays, enumerations and times: By size, then byte by byte;
      the message names the first byte that differs

    The gain is the message. This test checks two facts about a valve in one
    comparison, and a failure shows both structures:

    Used here by: TEST_ValveOpensWithFeedback.
*)
TYPE ST_ValveStatus :
STRUCT
    IsOpen   : BOOL;
    HasFault : BOOL;
END_STRUCT
END_TYPE
