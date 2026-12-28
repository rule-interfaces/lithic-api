#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Lithic
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("LithicContracts.API.V2.AuthRules.Entities.Update.route", expected: 3) { Benchmark.consume(LithicContracts.API.V2.AuthRules.Entities.Update.route) }
            Self.record("LithicContracts.API.V2.AuthRules.Features.Get.route", expected: 3) { Benchmark.consume(LithicContracts.API.V2.AuthRules.Features.Get.route) }
            Self.record("LithicContracts.API.V2.AuthRules.Versions.Get.route", expected: 3) { Benchmark.consume(LithicContracts.API.V2.AuthRules.Versions.Get.route) }
            Self.record("LithicContracts.API.V2.AuthRules.Report.Get.route", expected: 3) { Benchmark.consume(LithicContracts.API.V2.AuthRules.Report.Get.route) }
            Self.record("LithicContracts.API.V2.AuthRules.Backtests.List.route", expected: 3) { Benchmark.consume(LithicContracts.API.V2.AuthRules.Backtests.List.route) }
            Self.record("LithicContracts.API.V2.AuthRules.Backtests.Create.route", expected: 3) { Benchmark.consume(LithicContracts.API.V2.AuthRules.Backtests.Create.route) }
            Self.record("LithicContracts.API.V2.AuthRules.Backtests.Get.route", expected: 3) { Benchmark.consume(LithicContracts.API.V2.AuthRules.Backtests.Get.route) }
            Self.record("LithicContracts.API.V2.AuthRules.Results.List.route", expected: 2) { Benchmark.consume(LithicContracts.API.V2.AuthRules.Results.List.route) }
            Self.record("LithicContracts.API.V2.AuthRules.List.route", expected: 2) { Benchmark.consume(LithicContracts.API.V2.AuthRules.List.route) }
            Self.record("LithicContracts.API.V2.AuthRules.Create.route", expected: 2) { Benchmark.consume(LithicContracts.API.V2.AuthRules.Create.route) }
            Self.record("LithicContracts.API.V2.AuthRules.Get.route", expected: 3) { Benchmark.consume(LithicContracts.API.V2.AuthRules.Get.route) }
            Self.record("LithicContracts.API.V2.AuthRules.Update.route", expected: 2) { Benchmark.consume(LithicContracts.API.V2.AuthRules.Update.route) }
            Self.record("LithicContracts.API.V2.AuthRules.Delete.route", expected: 2) { Benchmark.consume(LithicContracts.API.V2.AuthRules.Delete.route) }
            Self.record("LithicContracts.API.V2.AuthRules.Draft.route", expected: 3) { Benchmark.consume(LithicContracts.API.V2.AuthRules.Draft.route) }
            Self.record("LithicContracts.API.V2.AuthRules.Promote.route", expected: 3) { Benchmark.consume(LithicContracts.API.V2.AuthRules.Promote.route) }
            Self.record("LithicContracts.API.V2.Disputes.List.route", expected: 2) { Benchmark.consume(LithicContracts.API.V2.Disputes.List.route) }
            Self.record("LithicContracts.API.V2.Disputes.Get.route", expected: 2) { Benchmark.consume(LithicContracts.API.V2.Disputes.Get.route) }
        }
    }
#endif
