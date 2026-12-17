(*
    ABOUT THIS INTERFACE
    From the page "Designing and evolving interfaces", section "Renaming or
    removing a member".
    https://mccluretc.github.io/Interfaces/designing/

    - Inside one project, rename with the editor's refactoring command, so
      every implementation and every call changes together.
    - In a library, keep the old interface working for a release, add the new
      one beside it, and mark the old one with {attribute 'obsolete' :=
      '...'}. TwinCAT then warns every project that still uses it, with your
      text, so users can move on their own schedule before it's removed.
      Beckhoff documents the attribute for data types such as structures and
      function blocks, and it works on an interface too: TwinCAT warns POU
      'I_Pump' has been marked as obsolete: followed by your text, at every
      block that implements it and every variable declared with it.

    Nothing else in this project uses it.
*)
{attribute 'obsolete' := 'Use I_Diagnosable and I_Runnable instead. I_Pump will be removed in version 3.'}
INTERFACE I_Pump EXTENDS I_Runnable, I_SpeedControlled, I_Diagnosable, I_Resettable, I_RunHoursCounter
