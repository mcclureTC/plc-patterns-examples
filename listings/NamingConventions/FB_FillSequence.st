(*
    ABOUT THIS BLOCK
    From the page "Naming conventions", section "Traditional: type prefixes".
    https://mccluretc.github.io/GettingStarted/naming-conventions/

    The traditional convention puts the data type into the name, in the style
    of Hungarian notation. Prefixes appear on variables and on types.

    - BOOL: b (or x); bStart, xRunning
    - Integer types: n, i, di, ui; nCount, iIndex
    - REAL / LREAL: f, r, lr; fLevel, rSpeed
    - STRING: s; sStatusText
    - TIME: t; tTimeout
    - Enum variable: e; eStep
    - Struct variable: st; stConfig
    - Array: a, arr; aLog
    - Pointer / reference: p / ref; pBuffer, refAxis
    - Interface variable: itf, ip, i; itfLogger, ipValve
    - Function block instance: fb (or a type-specific prefix); fbTimer,
      tonDelay, rtStart
    - Function block type: FB_; FB_Conveyor
    - Function / program type: F_ / PRG_; F_Scale, PRG_Main
    - Interface / enum / struct type: I_ / E_ / ST_; I_Valve, E_FillStep,
      ST_Recipe

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK FB_FillSequence
VAR
    itfValve        : I_FillValve;
    eStep           : E_FillStep;
    bStartRequested : BOOL;
    fTargetLevel    : REAL := 80.0;
    fbTimeout       : TON;
END_VAR
