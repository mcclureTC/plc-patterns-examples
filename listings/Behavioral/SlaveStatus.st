(*
    ABOUT THIS BLOCK
    From the page "Facade", section "Structured Text / 4. The facade".
    https://mccluretc.github.io/DesignPatterns/patterns/facade/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Role in the pattern: Facade. Knows which subsystem block answers what, and
    combines their answers.

    - It decides the order once. Communication, then configuration, then
      channels. Every caller gets the same answer, with the cause rather than
      the symptom.
    - It passes the parts' own words through. The fault text comes from the
      block that knows what's wrong. The facade chooses which text to show; it
      doesn't invent its own.
    - It guards the one operation that needs guarding. Reverify() does nothing
      while the terminal isn't communicating, because reading parameters from
      a slave that isn't in OP can only fail.
    - It doesn't touch the channels' values. Measurements still flow from the
      channels to the fill sequence directly.

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK SlaveStatus IMPLEMENTS I_SlaveStatus, I_Visitable
VAR
    _Name          : STRING;
    _Health        : I_SlaveHealth;
    _Configuration : I_SlaveConfiguration;
    _Channel1      : I_Diagnosable;
    _Channel2      : I_Diagnosable;
    _Condition     : E_SlaveCondition;
    _FaultText     : STRING;
    _IsConfigured  : BOOL;
END_VAR
(*
    SlaveStatus

    Facade over one terminal's communication health, CoE configuration and
    up to two channels. Answers "is it ready, and if not, which layer is
    the cause?" in one place. The parts are unchanged and still usable
    directly. Call CyclicLogic() once per scan, after the parts.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains  : BOOL;
    bInCopyCode   : BOOL;
    Name          : STRING;
    Health        : I_SlaveHealth;
    Configuration : I_SlaveConfiguration;
    Channel1      : I_Diagnosable;      // 0 if not used
    Channel2      : I_Diagnosable;      // 0 if not used
END_VAR
_Name := Name;
_Health := Health;
_Configuration := Configuration;
_Channel1 := Channel1;
_Channel2 := Channel2;
_IsConfigured := Health <> 0 AND Configuration <> 0;

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    _Condition := E_SlaveCondition.Unknown;
    _FaultText := 'Health or configuration not wired';
    RETURN;
END_IF

IF NOT _Health.IsCommunicating THEN
    _Condition := E_SlaveCondition.NotCommunicating;
    _FaultText := _Health.FaultText;
ELSIF _Configuration.IsBusy THEN
    _Condition := E_SlaveCondition.Verifying;
    _FaultText := '';
ELSIF NOT _Configuration.IsVerified THEN
    _Condition := E_SlaveCondition.NotConfigured;
    _FaultText := _Configuration.FaultText;
ELSIF HasChannelFault(Channel := _Channel1) THEN
    _Condition := E_SlaveCondition.ChannelFault;
    _FaultText := ChannelFaultText(Channel := _Channel1);
ELSIF HasChannelFault(Channel := _Channel2) THEN
    _Condition := E_SlaveCondition.ChannelFault;
    _FaultText := ChannelFaultText(Channel := _Channel2);
ELSE
    _Condition := E_SlaveCondition.Ready;
    _FaultText := '';
END_IF

METHOD PUBLIC Reverify
IF _IsConfigured AND_THEN _Health.IsCommunicating THEN
    _Configuration.StartVerification();
END_IF

METHOD PRIVATE HasChannelFault : BOOL
VAR_INPUT
    Channel : I_Diagnosable;
END_VAR
HasChannelFault := Channel <> 0 AND_THEN Channel.HasFault;

METHOD PRIVATE ChannelFaultText : STRING
VAR_INPUT
    Channel : I_Diagnosable;
END_VAR
ChannelFaultText := CONCAT(CONCAT(Channel.Name, ': '), Channel.FaultText);

PROPERTY PUBLIC IsReady : BOOL
GET: IsReady := _Condition = E_SlaveCondition.Ready;

PROPERTY PUBLIC Condition : E_SlaveCondition
GET: Condition := _Condition;

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := _Condition <> E_SlaveCondition.Ready AND _Condition <> E_SlaveCondition.Verifying;

PROPERTY PUBLIC FaultText : STRING
GET: FaultText := _FaultText;

PROPERTY PUBLIC Name : STRING
GET: Name := _Name;

METHOD PUBLIC Accept
VAR_INPUT
    Visitor : I_EquipmentVisitor;
    Path    : STRING(255);
END_VAR
VAR
    MyPath : STRING(255);
END_VAR
IF Visitor = 0 THEN
    RETURN;
END_IF
IF Path = '' THEN
    MyPath := _Name;
ELSE
    MyPath := CONCAT(CONCAT(Path, ' / '), _Name);
END_IF
IF _Health <> 0 THEN
    Visitor.Visit(Device := _Health, Path := MyPath);
END_IF
IF _Configuration <> 0 THEN
    Visitor.Visit(Device := _Configuration, Path := MyPath);
END_IF
IF _Channel1 <> 0 THEN
    Visitor.Visit(Device := _Channel1, Path := MyPath);
END_IF
IF _Channel2 <> 0 THEN
    Visitor.Visit(Device := _Channel2, Path := MyPath);
END_IF
