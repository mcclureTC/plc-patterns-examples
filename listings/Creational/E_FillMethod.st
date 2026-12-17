(*
    ABOUT THIS TYPE
    From the page "Strategy", section "Structured Text / 5. Choosing a
    strategy".
    https://mccluretc.github.io/DesignPatterns/patterns/strategy/
    This project's pages use it without listing it, so it is copied here from
    that page.

    The choice has to be made somewhere. Like the sensor choice on the
    Open/Closed page, it happens in one place: the program that owns the
    station. The recipe arrives as data:

    Used here by: FillStationTest, RecipeManager, ST_FillRecipe.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_FillMethod :
(
    Undefined := 0,
    ByLevel   := 10,
    ByWeight  := 20,
    ByVolume  := 30
);
END_TYPE
