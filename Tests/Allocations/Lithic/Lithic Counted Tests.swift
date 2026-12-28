#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Binary
    import Byte
    import Lithic_Contracts_1
    import Lithic_Contracts_2
    import Lithic_Contracts_3
    import Lithic_Types
    import Lithic
    import Testing

    extension Allocations {
        @Test
        func `LithicContracts API V2 AuthRules Reply List init data hasMore`() {
            Self.record("LithicContracts.API.V2.AuthRules.Reply.List.init(data:hasMore:)", expected: 0) { Benchmark.consume(LithicContracts.API.V2.AuthRules.Reply.List(data: [], hasMore: false)) }
        }
    }
#endif
