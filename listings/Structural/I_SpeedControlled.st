(*
    ABOUT THIS INTERFACE
    From the page "I: Interface Segregation", section "Applying it".
    https://mccluretc.github.io/SOLID/interface-segregation/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Look at who calls the interface, and give each of them their own small
    interface:

    - Fill sequence: Open/close, or start/stop, and the confirmed state
    - HMI faceplate and alarm list: A name, whether there is a fault, and the
      fault text
    - Fault reset button: A way to reset
    - Maintenance screen: Operating hours
    - Speed control: Set and read the speed

    Used here by: I_SpeedDrive.
*)
INTERFACE I_SpeedControlled EXTENDS __SYSTEM.IQueryInterface

METHOD SetSpeed
VAR_INPUT
    Speed : REAL;                // percent
END_VAR

PROPERTY ActualSpeed : REAL   // GET
