(*
    ABOUT THIS BLOCK
    From the page "Beckhoff's library blocks", section "A typed block in
    front".
    https://mccluretc.github.io/Collections/library-blocks/

    When you do use a library block, put a small block of your own in front of
    it, with typed methods. Nothing else in the program ever sees an address,
    a byte count or an action. This is an Adapter, from the library's
    interface to the one your program wants:

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK EventFifo
VAR
    _Memory : ARRAY[0..4095] OF BYTE;          // the buffer FB_MemRingBuffer uses
    _Fifo   : FB_MemRingBuffer;
END_VAR
(*
    EventFifo

    A first-in, first-out queue of alarm events, on Tc2_Utilities'
    FB_MemRingBuffer. Typed methods in front; addresses and sizes stay
    inside. Refuses an event when the buffer is full.
*)

METHOD PUBLIC Enqueue : BOOL
VAR_INPUT
    Event : ST_AlarmEvent;
END_VAR
VAR
    Ok : BOOL;
END_VAR
_Fifo.A_AddTail(pWrite := ADR(Event), cbWrite := SIZEOF(Event),
                pBuffer := ADR(_Memory), cbBuffer := SIZEOF(_Memory),
                bOk => Ok);
Enqueue := Ok;

METHOD PUBLIC Dequeue : ST_AlarmEvent
VAR
    Event : ST_AlarmEvent;
    Ok    : BOOL;
END_VAR
_Fifo.A_RemoveHead(pRead := ADR(Event), cbRead := SIZEOF(Event),
                   pBuffer := ADR(_Memory), cbBuffer := SIZEOF(_Memory),
                   bOk => Ok);
IF Ok THEN
    Dequeue := Event;
END_IF                                         // empty: an all-zero event

PROPERTY PUBLIC Count : DINT
GET: Count := UDINT_TO_DINT(_Fifo.nCount);
