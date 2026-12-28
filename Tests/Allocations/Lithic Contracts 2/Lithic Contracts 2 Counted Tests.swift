#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Binary
    import Cardinal
    import Lithic_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `LithicContracts2 V1 ThreeDsAuthentication Simulate Request Create customMirror`() {
            let value2: Swift::String = "a"
            let value85: LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create.Merchant = LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create.Merchant(
                country: value2,
                id: value2,
                mcc: value2,
                name: value2
            )
            let value1: Swift.Int64 = 1
            let value86: LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create.Transaction = LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create.Transaction(
                amount: value1,
                currency: value2
            )
            let value88: LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create = LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create(
                merchant: value85,
                pan: value2,
                transaction: value86
            )
            Self.record("LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create.customMirror", expected: 5) { Benchmark.consume(value88.customMirror) }
        }
    }
#endif
