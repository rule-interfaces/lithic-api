#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Binary
    import Cardinal
    import Lithic_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `LithicContracts1 V1 AccountHolders Entities Request Create customMirror`() {
            let value2: Swift::String = "a"
            let value4: Lithic.EntityAddress = Lithic.EntityAddress(address1: value2, city: value2, country: value2)
            let value5: LithicContracts1.V1.AccountHolders.Entities.Request.Create.TypeValue = LithicContracts1.V1.AccountHolders.Entities.Request.Create.TypeValue.beneficialOwnerIndividual
            let value6: LithicContracts1.V1.AccountHolders.Entities.Request.Create = LithicContracts1.V1.AccountHolders.Entities.Request.Create(
                address: value4,
                dob: value2,
                email: value2,
                firstName: value2,
                lastName: value2,
                phoneNumber: value2,
                governmentId: value2,
                type: value5
            )
            Self.record("LithicContracts1.V1.AccountHolders.Entities.Request.Create.customMirror", expected: 5) { Benchmark.consume(value6.customMirror) }
        }

        @Test
        func `LithicContracts1 V1 Cards Request Create customMirror`() {
            let value45: LithicContracts1.V1.Cards.Request.Create.TypeValue = LithicContracts1.V1.Cards.Request.Create.TypeValue.merchantLocked
            let value62: LithicContracts1.V1.Cards.Request.Create = LithicContracts1.V1.Cards.Request.Create(type: value45)
            Self.record("LithicContracts1.V1.Cards.Request.Create.customMirror", expected: 11) { Benchmark.consume(value62.customMirror) }
        }

        @Test
        func `LithicContracts1 V1 Cards Request Update customMirror`() {
            let value66: LithicContracts1.V1.Cards.Request.Update = LithicContracts1.V1.Cards.Request.Update()
            Self.record("LithicContracts1.V1.Cards.Request.Update.customMirror", expected: 6) { Benchmark.consume(value66.customMirror) }
        }

        @Test
        func `LithicContracts1 V1 Cards WithPan Request Create customMirror`() {
            let value21: LithicContracts1.V1.Cards.WithPan.Request.Create.TypeValue = LithicContracts1.V1.Cards.WithPan.Request.Create.TypeValue.merchantLocked
            let value30: LithicContracts1.V1.Cards.WithPan.Request.Create = LithicContracts1.V1.Cards.WithPan.Request.Create(type: value21)
            Self.record("LithicContracts1.V1.Cards.WithPan.Request.Create.customMirror", expected: 11) { Benchmark.consume(value30.customMirror) }
        }

        @Test
        func `LithicContracts1 V1 CardBulkOrders Reply List init data hasMore`() {
            Self.record("LithicContracts1.V1.CardBulkOrders.Reply.List.init(data:hasMore:)", expected: 0) { Benchmark.consume(LithicContracts1.V1.CardBulkOrders.Reply.List(data: [], hasMore: false)) }
        }
    }
#endif
