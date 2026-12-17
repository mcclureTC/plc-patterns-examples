(*
    ABOUT THIS INTERFACE
    From the page "Bridge", section "Structured Text / 1. The bridge: what
    crosses it".
    https://mccluretc.github.io/DesignPatterns/patterns/bridge/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Role in the pattern: Implementor. The bridge: one normalized signal, and
    whether it's valid.

    What crosses the bridge is the most important decision in this example. Raw
    counts would leak the terminal upward: the level sensor would have to know
    that this terminal's full scale is one number and that one's another, and
    changing the terminal would change the sensor's configuration. A fraction
    of the signal range is independent of the source. Every source turns its
    own raw data into a fraction; every device turns a fraction into its own
    unit. Neither side knows the other's numbers.

    Used here by: SimulatedAnalogInput.
*)
INTERFACE I_AnalogInput EXTENDS __SYSTEM.IQueryInterface

// The signal as a fraction of its configured range: 0.0 at the bottom,
// 1.0 at the top. Meaningful only while IsValid is TRUE.
PROPERTY Fraction : REAL   // GET

// TRUE while the signal is current and good: the source is communicating,
// and its own status reports no error or out-of-range.
PROPERTY IsValid : BOOL   // GET
