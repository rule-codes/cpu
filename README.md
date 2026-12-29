# cpu

Use this package when you need the processor itself rather than an abstraction over it: an acquire or release load or store on memory you hold by pointer (CPU.Atomic), a one-way ready signal between threads (CPU.Atomic.Flag), a fence (CPU.Barrier), a spin-loop hint (CPU.Spin), a cache prefetch or a value isolated on its own cache line...

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/cpu", branch: "main")`
- `.product(name: "CPU", package: "cpu")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `CPU` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### CPU

- `CPU` (enum)
- `CPU.Atomic` (enum)
- `CPU.Atomic.Flag` (class)
- `CPU.Atomic.Load` (enum)
- `CPU.Atomic.Load.Ordering` (enum)
- `CPU.Atomic.Store` (enum)
- `CPU.Atomic.Store.Ordering` (enum)
- `CPU.Atomic.Update` (enum)
- `CPU.Atomic.Update.Ordering` (enum)
- `CPU.Atomic.Update.Strength` (enum)
- `CPU.Barrier` (enum)
- `CPU.Barrier.Compiler` (struct)
- `CPU.Barrier.Hardware` (struct)
- `CPU.Cache` (enum)
- `CPU.Cache.Padded` (struct)
- `CPU.Cache.Prefetch` (struct)
- `CPU.Core` (enum)
- `CPU.Core.Count` (typealias)
- `CPU.Crypto` (enum)
- `CPU.Integrity` (enum)
- `CPU.Integrity.Cyclic` (enum)
- `CPU.Integrity.Cyclic.Castagnoli` (enum)
- `CPU.Integrity.Cyclic.Checksum` (struct)
- `CPU.Logical` (enum)
- `CPU.Logical.Count` (typealias)
- `CPU.Logical.ID` (typealias)
- `CPU.NUMA` (enum)
- `CPU.NUMA.Node` (struct)
- `CPU.NUMA.Node.ID` (typealias)
- `CPU.NUMA.State` (enum)
- `CPU.Secret` (enum)
- `CPU.Secret.Buffer` (class)
- `CPU.Secret.Held` (class)
- `CPU.Spin` (enum)
- `CPU.Timestamp` (struct)
- `CPU.Timestamp.Read` (struct)
- `CPU.Vector` (enum)
- `CPU.Wait` (enum)
