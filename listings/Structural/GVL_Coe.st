(*
    ABOUT THIS VARIABLE LIST
    Not listed on a page. The pages use these names without declaring them, so
    this project declares them here to be able to compile. On a machine they
    would be the I/O image, the HMI variables and the devices of the real
    project.

    Used here by: FacadeMain.
*)
// Written for this project; not listed on a page. The types come from how the pages use each variable.
{attribute 'qualified_only'}
VAR_GLOBAL
    Slave14Parameters : ARRAY[0..7] OF ST_CoeParameter := [
        (Index := 16#8000, SubIndex := 16#06, Expected := 1, Description := 'Ch1 filter enabled'),
        (Index := 16#8000, SubIndex := 16#15, Expected := 2, Description := 'Ch1 filter setting'),
        (Index := 16#8010, SubIndex := 16#06, Expected := 1, Description := 'Ch2 filter enabled'),
        (Index := 16#8010, SubIndex := 16#15, Expected := 2, Description := 'Ch2 filter setting')
    ];
END_VAR
