import Standard_Library_Extensions_Test_Support
import Testing

@testable import CPU

@Suite
struct `CPU.Timestamp Tests` {
    @Suite struct Unit {}
    @Suite struct `Edge Case` {}
    @Suite struct Integration {}

    @Test
    func `read returns a value`() {
        let value = CPU.Timestamp.read()

        #expect(value.rawValue > 0)
    }

    @Test
    func `read can be called repeatedly`() {
        for _ in 0..<1000 {
            let _ = CPU.Timestamp.read()
        }
    }

    @Test
    func `successive reads generally increase`() {

        let first = CPU.Timestamp.read()

        var sum: UInt64 = 0
        for i in UInt64(0)..<10000 {
            sum &+= i
        }
        _ = sum

        let second = CPU.Timestamp.read()

        if second.rawValue < first.rawValue {

            Issue.record("Timestamp decreased: \(first) -> \(second)")
        }
    }

    @Test(.hang)
    func `read from concurrent tasks`() async {
        let taskCount = 4
        let iterations = 100

        await withTaskGroup(of: CPU.Timestamp.self) { group in
            for _ in 0..<taskCount {
                group.addTask {
                    var lastValue: CPU.Timestamp = 0
                    for _ in 0..<iterations {
                        lastValue = CPU.Timestamp.read()
                    }
                    return lastValue
                }
            }

            for await value in group {

                #expect(value.rawValue > 0)
            }
        }
    }
}
