(*
    ABOUT THIS TYPE
    From the page "Supporting code", section "Vendor stand-ins / ST_VDrvIo".
    https://mccluretc.github.io/GettingStarted/supporting-code/

    The Adapter page's vendor drive library defines the process image its
    block expects. To compile the example without that library, use this
    stand-in:

    Nothing else in this project uses it.
*)
TYPE ST_VDrvIo :                     // stand-in for the vendor library's type
STRUCT
    wControl    : WORD;              // to the drive
    nSetpoint   : INT;               // to the drive: rpm
    wStatus     : WORD;              // from the drive
    nActual     : INT;               // from the drive: rpm
END_STRUCT
END_TYPE
