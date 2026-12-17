(*
    ABOUT THIS TYPE
    From the page "Supporting code", section "Vendor stand-ins / ST_VDrvIo".
    https://mccluretc.github.io/GettingStarted/supporting-code/
    This project's pages use it without listing it, so it is copied here from
    that page.

    The Adapter page's vendor drive library defines the process image its
    block expects. To compile the example without that library, use this
    stand-in:

    Used here by: FB_VDrvSpeed, LegacyDriveAdapter.
*)
TYPE ST_VDrvIo :                     // stand-in for the vendor library's type
STRUCT
    wControl    : WORD;              // to the drive
    nSetpoint   : INT;               // to the drive: rpm
    wStatus     : WORD;              // from the drive
    nActual     : INT;               // from the drive: rpm
END_STRUCT
END_TYPE
