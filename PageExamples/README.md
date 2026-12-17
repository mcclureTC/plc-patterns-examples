# Page examples

The code from [The PLC Software Design Guide](https://mccluretc.github.io), as 27 PLC projects.

- **Design patterns, Collections and Testing** are grouped: one project holds several pages, because their blocks agree with each other.
- **Language, Interfaces and SOLID** have one project per page, because those pages teach by changing a block, so the same name means different code from page to page.

`REPORT.md` lists what is still open. `tools/build_page_examples.ps1` compiles every project and collects the compiler's messages.

## Projects

| Project | Pages | Objects | Libraries |
|---|---|---|---|
| [Why100Lines](Language/Why100Lines) | [Why 100 lines to turn on a light?](https://mccluretc.github.io/GettingStarted/why-100-lines/) | 13 | Tc3_PlcTestFramework |
| [RefactoringAValve](Language/RefactoringAValve) | [Refactoring: one valve, three kinds](https://mccluretc.github.io/GettingStarted/refactoring-a-valve/) | 12 | none |
| [Toolkit](Language/Toolkit) | [OOP vocabulary](https://mccluretc.github.io/GettingStarted/toolkit/) | 6 | none |
| [FbInit](Language/FbInit) | [FB_init in detail](https://mccluretc.github.io/GettingStarted/fb-init/) | 3 | none |
| [CyclicLogic](Language/CyclicLogic) | [CyclicLogic](https://mccluretc.github.io/GettingStarted/cyclic-logic/) | 1 | none |
| [Basics](Interfaces/Basics) | [Interfaces on a PLC](https://mccluretc.github.io/Interfaces/basics/) | 4 | none |
| [Combining](Interfaces/Combining) | [Combining interfaces](https://mccluretc.github.io/Interfaces/combining/) | 8 | none |
| [Designing](Interfaces/Designing) | [Designing and evolving interfaces](https://mccluretc.github.io/Interfaces/designing/) | 8 | none |
| [VsInheritance](Interfaces/VsInheritance) | [Interfaces, inheritance and composition](https://mccluretc.github.io/Interfaces/vs-inheritance/) | 4 | Tc2_Standard |
| [SingleResponsibility](SOLID/SingleResponsibility) | [Single Responsibility Principle](https://mccluretc.github.io/SOLID/single-responsibility/) | 8 | Tc2_Standard |
| [OpenClosed](SOLID/OpenClosed) | [Open/Closed Principle](https://mccluretc.github.io/SOLID/open-closed/) | 6 | none |
| [LiskovSubstitution](SOLID/LiskovSubstitution) | [Liskov Substitution Principle](https://mccluretc.github.io/SOLID/liskov-substitution/) | 2 | Tc2_Standard |
| [InterfaceSegregation](SOLID/InterfaceSegregation) | [Interface Segregation Principle](https://mccluretc.github.io/SOLID/interface-segregation/) | 9 | none |
| [DependencyInversion](SOLID/DependencyInversion) | [Dependency Inversion Principle](https://mccluretc.github.io/SOLID/dependency-inversion/) | 15 | Tc2_Standard |
| [Behavioral](Patterns/Behavioral) | [State pattern](https://mccluretc.github.io/DesignPatterns/patterns/state/), [Template Method pattern](https://mccluretc.github.io/DesignPatterns/patterns/template-method/), [Null Object pattern](https://mccluretc.github.io/DesignPatterns/patterns/null-object/), [Command pattern](https://mccluretc.github.io/DesignPatterns/patterns/command/), [Observer pattern](https://mccluretc.github.io/DesignPatterns/patterns/observer/), [Chain of Responsibility pattern](https://mccluretc.github.io/DesignPatterns/patterns/chain-of-responsibility/), [Mediator pattern](https://mccluretc.github.io/DesignPatterns/patterns/mediator/), [Visitor pattern](https://mccluretc.github.io/DesignPatterns/patterns/visitor/), [Memento pattern](https://mccluretc.github.io/DesignPatterns/patterns/memento/), [Interpreter pattern](https://mccluretc.github.io/DesignPatterns/patterns/interpreter/), [Iterator pattern](https://mccluretc.github.io/DesignPatterns/patterns/iterator/) | 117 | Tc2_Standard |
| [Strategy](Patterns/Strategy) | [Strategy pattern](https://mccluretc.github.io/DesignPatterns/patterns/strategy/) | 27 | Tc2_Standard |
| [Structural](Patterns/Structural) | [Adapter pattern](https://mccluretc.github.io/DesignPatterns/patterns/adapter/), [Bridge pattern](https://mccluretc.github.io/DesignPatterns/patterns/bridge/), [Decorator pattern](https://mccluretc.github.io/DesignPatterns/patterns/decorator/), [Composite pattern](https://mccluretc.github.io/DesignPatterns/patterns/composite/), [Proxy pattern](https://mccluretc.github.io/DesignPatterns/patterns/proxy/), [Facade pattern](https://mccluretc.github.io/DesignPatterns/patterns/facade/), [Flyweight pattern](https://mccluretc.github.io/DesignPatterns/patterns/flyweight/) | 86 | Tc2_EtherCAT, Tc2_Standard, Tc2_System |
| [Creational](Patterns/Creational) | [Singleton](https://mccluretc.github.io/DesignPatterns/patterns/singleton/), [Prototype pattern](https://mccluretc.github.io/DesignPatterns/patterns/prototype/) | 17 | Tc2_Standard |
| [BornOnThePlc](Patterns/BornOnThePlc) | [Execute / Busy / Done / Error](https://mccluretc.github.io/DesignPatterns/patterns/execute-busy-done-error/), [Composition root](https://mccluretc.github.io/DesignPatterns/patterns/composition-root/), [Simulation by interface swap](https://mccluretc.github.io/DesignPatterns/patterns/simulation-by-interface-swap/), [Command / status handshake](https://mccluretc.github.io/DesignPatterns/patterns/command-status-handshake/), [Equipment modules](https://mccluretc.github.io/DesignPatterns/patterns/equipment-modules/) | 92 | Tc2_EtherCAT, Tc2_MC2, Tc2_Standard, Tc2_System |
| [Collections](Collections/Collections) | [Collections](https://mccluretc.github.io/Collections/index/), [Lists with a count](https://mccluretc.github.io/Collections/lists/), [Queues and ring buffers](https://mccluretc.github.io/Collections/queues/), [Stacks](https://mccluretc.github.io/Collections/stacks/), [Finding by key](https://mccluretc.github.io/Collections/lookup/), [Structs, interfaces and instances](https://mccluretc.github.io/Collections/structs-and-interfaces/), [Beckhoff's library blocks](https://mccluretc.github.io/Collections/library-blocks/) | 20 | Tc2_Standard, Tc2_Utilities |
| [ReuseWithoutGenerics](Collections/ReuseWithoutGenerics) | [Reuse without generics](https://mccluretc.github.io/Collections/reuse-without-generics/) | 1 | none |
| [BestPractices](Language/BestPractices) | [Best practices](https://mccluretc.github.io/GettingStarted/best-practices/) | 4 | none |
| [NamingConventions](Language/NamingConventions) | [Naming conventions](https://mccluretc.github.io/GettingStarted/naming-conventions/) | 5 | Tc2_Standard |
| [SupportingCode](Language/SupportingCode) | [Supporting code](https://mccluretc.github.io/GettingStarted/supporting-code/) | 46 | Tc2_Standard |
| [Testing](Testing/Testing) | [Testing](https://mccluretc.github.io/Testing/index/), [Anatomy of a test](https://mccluretc.github.io/Testing/anatomy/), [Test doubles](https://mccluretc.github.io/Testing/test-doubles/), [Testing time](https://mccluretc.github.io/Testing/testing-time/), [Contract tests](https://mccluretc.github.io/Testing/contract-tests/) | 32 | Tc2_Standard |
| [TestingTf1140](Testing/TestingTf1140) | [Your first tests, part by part](https://mccluretc.github.io/Testing/first-tests/), [Intro to unit testing](https://mccluretc.github.io/Testing/intro-unit-testing/), [Running tests with TF1140](https://mccluretc.github.io/Testing/tf1140/) | 22 | Tc2_Standard, Tc3_PlcTestFramework |
| [TestHarnessCore](Testing/TestHarnessCore) | [TestHarnessCore, an add-on to TF1140](https://mccluretc.github.io/Testing/test-harness-core/) | 9 | Tc2_Standard, Tc2_System, Tc3_PlcTestFramework, TestHarnessCore |

## Pages without a project

These list no complete object: SOLID in the PLC, GettingStarted/how-to-read.md, Reading UML, Variant management, Compile checklist, Iterator, Prototype and Structs, interfaces and instances. The bottle filler page's code is the `BottleFiller` project under `MachineExamples`.
