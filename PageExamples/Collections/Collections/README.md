# Collections

The code from these pages, as one PLC project:

- **[Collections](https://mccluretc.github.io/Collections/index/)**: Collections in IEC 61131-3 Structured Text: lists, queues, ring buffers, stacks and lookup tables built on fixed-size arrays, without dynamic memory or generics. How to choose one, and the rules every collection on this site follows.
- **[Lists with a count](https://mccluretc.github.io/Collections/lists/)**: A fixed array, a capacity, and a count of the entries in use. Entries 0 to Count - 1 are the list; everything after is unused.
- **[Queues and ring buffers](https://mccluretc.github.io/Collections/queues/)**: First in, first out, on a fixed array. Entries never move: a head index says where the oldest is, a count says how many follow it, and both wrap around the end of the array.
- **[Stacks](https://mccluretc.github.io/Collections/stacks/)**: Last in, first out. The newest entry is the only one you can take, and taking it uncovers the one before.
- **[Finding by key](https://mccluretc.github.io/Collections/lookup/)**: A PC language has a dictionary. A PLC has an array, and four ways to find something in it, depending on what the key is and how many entries there are.
- **[Structs, interfaces and instances](https://mccluretc.github.io/Collections/structs-and-interfaces/)**: What a collection holds in IEC 61131-3 Structured Text: structs that are copied, interfaces that are links to blocks declared elsewhere, or function block instances it owns. What each means for reading, changing, snapshots and lifetime.
- **[Beckhoff's library blocks](https://mccluretc.github.io/Collections/library-blocks/)**: The collection blocks in Beckhoff's Tc2_Utilities library: FB_MemRingBuffer, FB_StringRingBuffer, FB_HashTableCtrl and FB_LinkedListCtrl. How they differ from this site's style, when to use them, and how to put a typed interface in front of them.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- A folder per page holds the objects that page lists.
- `Shared` holds objects a page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**Lists:** `DeviceList`, `DeviceListKeepsOrderOnRemoveTest`

**Queues:** `ST_PartRecord`, `PartQueue`, `PartQueueIsFirstInFirstOutTest`

**Stacks:** `E_CleanStep`, `ReturnStack`, `ReturnStackReturnsInReverseOrderTest`

**Lookup:** `E_Station`, `ST_RecipeIndexEntry`, `RecipeIndex`, `RecipeIndexFindsWhatWasAddedTest`

**LibraryBlocks:** `EventFifo`

**Shared:** `I_Diagnosable`, `DeviceStub`, `TestBase`, `ST_AlarmEvent`, `I_Resettable`, `E_AlarmChange`, `E_Severity`

## Libraries

`Tc2_Standard`, `Tc2_Utilities`, `Tc3_Module`
