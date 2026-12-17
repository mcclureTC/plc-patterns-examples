(*
    ABOUT THIS INTERFACE
    From the page "I: Interface Segregation", section "Applying it".
    https://mccluretc.github.io/SOLID/interface-segregation/

    Look at who calls the interface, and give each of them their own small
    interface:

    - Fill sequence: Open/close, or start/stop, and the confirmed state
    - HMI faceplate and alarm list: A name, whether there is a fault, and the
      fault text
    - Fault reset button: A way to reset
    - Maintenance screen: Operating hours
    - Speed control: Set and read the speed

    Used here by: AlarmSummary, I_Device, I_FillValve.
*)
INTERFACE I_Diagnosable EXTENDS __SYSTEM.IQueryInterface

PROPERTY Name      : STRING   // GET

PROPERTY HasFault  : BOOL   // GET

PROPERTY FaultText : STRING   // GET
