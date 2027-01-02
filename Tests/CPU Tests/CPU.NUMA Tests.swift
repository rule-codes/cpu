import CPU
import Testing

@Suite struct `CPU.NUMA Tests` {
    @Test func `node keeps its processors`() {
        let processors: Set<CPU.Logical.ID> = [
            CPU.Logical.ID(_unchecked: Ordinal(0)),
            CPU.Logical.ID(_unchecked: Ordinal(1)),
        ]
        let node = CPU.NUMA.Node(id: CPU.NUMA.Node.ID(_unchecked: Ordinal(0)), processors: processors)
        #expect(node.processors.count == 2)
        #expect(CPU.NUMA.State.nonUniform(nodes: [node]) != .uniform)
    }
}
