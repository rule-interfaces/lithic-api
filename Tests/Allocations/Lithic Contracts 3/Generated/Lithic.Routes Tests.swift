#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Lithic_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("LithicContracts3.V1.ExternalPayments.List.route", expected: 3) { Benchmark.consume(LithicContracts3.V1.ExternalPayments.List.route) }
            Self.record("LithicContracts3.V1.ExternalPayments.Create.route", expected: 3) { Benchmark.consume(LithicContracts3.V1.ExternalPayments.Create.route) }
            Self.record("LithicContracts3.V1.ExternalPayments.Get.route", expected: 3) { Benchmark.consume(LithicContracts3.V1.ExternalPayments.Get.route) }
            Self.record("LithicContracts3.V1.ExternalPayments.Settle.route", expected: 4) { Benchmark.consume(LithicContracts3.V1.ExternalPayments.Settle.route) }
            Self.record("LithicContracts3.V1.ExternalPayments.Release.route", expected: 4) { Benchmark.consume(LithicContracts3.V1.ExternalPayments.Release.route) }
            Self.record("LithicContracts3.V1.ExternalPayments.Cancel.route", expected: 4) { Benchmark.consume(LithicContracts3.V1.ExternalPayments.Cancel.route) }
            Self.record("LithicContracts3.V1.ExternalPayments.Reverse.route", expected: 4) { Benchmark.consume(LithicContracts3.V1.ExternalPayments.Reverse.route) }
            Self.record("LithicContracts3.V1.ManagementOperations.List.route", expected: 3) { Benchmark.consume(LithicContracts3.V1.ManagementOperations.List.route) }
            Self.record("LithicContracts3.V1.ManagementOperations.Create.route", expected: 3) { Benchmark.consume(LithicContracts3.V1.ManagementOperations.Create.route) }
            Self.record("LithicContracts3.V1.ManagementOperations.Get.route", expected: 3) { Benchmark.consume(LithicContracts3.V1.ManagementOperations.Get.route) }
            Self.record("LithicContracts3.V1.ManagementOperations.Reverse.route", expected: 4) { Benchmark.consume(LithicContracts3.V1.ManagementOperations.Reverse.route) }
            Self.record("LithicContracts3.V1.NetworkPrograms.List.route", expected: 3) { Benchmark.consume(LithicContracts3.V1.NetworkPrograms.List.route) }
            Self.record("LithicContracts3.V1.NetworkPrograms.Get.route", expected: 3) { Benchmark.consume(LithicContracts3.V1.NetworkPrograms.Get.route) }
            Self.record("LithicContracts3.V1.FundingEvents.Details.Get.route", expected: 3) { Benchmark.consume(LithicContracts3.V1.FundingEvents.Details.Get.route) }
            Self.record("LithicContracts3.V1.FundingEvents.List.route", expected: 2) { Benchmark.consume(LithicContracts3.V1.FundingEvents.List.route) }
            Self.record("LithicContracts3.V1.FundingEvents.Get.route", expected: 2) { Benchmark.consume(LithicContracts3.V1.FundingEvents.Get.route) }
        }
    }
#endif
