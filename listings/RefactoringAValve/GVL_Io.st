(*
    ABOUT THIS VARIABLE LIST
    Not listed on a page. The pages use these names without declaring them, so
    this project declares them here to be able to compile. On a machine they
    would be the I/O image, the HMI variables and the devices of the real
    project.

    Used here by: MAIN.
*)
// Written for this project; not listed on a page. The types come from how the pages use each variable.
{attribute 'qualified_only'}
VAR_GLOBAL
    DrainValveCoil AT %Q* : BOOL;
    RinseValveClosed : BOOL;
    RinseValveCoil : BOOL;
    RinseValveOpen : BOOL;
    TankValveCoil  AT %Q* : BOOL;
    TankValveOpen  AT %I* : BOOL;
END_VAR
