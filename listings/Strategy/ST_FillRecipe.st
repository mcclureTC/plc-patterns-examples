(*
    ABOUT THIS TYPE
    From the page "Strategy", section "Structured Text / 5. Choosing a
    strategy".
    https://mccluretc.github.io/DesignPatterns/patterns/strategy/

    The choice has to be made somewhere. Like the sensor choice on the
    Open/Closed page, it happens in one place: the program that owns the
    station. The recipe arrives as data:

    Used here by: StrategyMain.
*)
TYPE ST_FillRecipe :
STRUCT
    FillMethod : E_FillMethod;
    Target : REAL;               // %, kg or L, depending on Method
END_STRUCT
END_TYPE
