#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Binary
    import Cardinal
    import Lithic_Types_1
    import Lithic_Types_2
    import Testing

    extension Allocations {
        @Test
        func `Lithic AccountHolderBusinessResponse customMirror`() {
            let value1: Swift::String = "a"
            let value17: Lithic.Address = Lithic.Address(address1: value1, city: value1, country: value1)
            let value7: [Swift.String] = ["a", "b"]
            let value2: Coder::Coder.Text<IETF.RFC.`9562`.UUID> = Coder::Coder.Text<IETF.RFC.`9562`.UUID>(text: value1)
            let value291: Lithic.AccountHolderBusinessResponse = Lithic.AccountHolderBusinessResponse(
                address: value17,
                dbaBusinessName: value1,
                governmentId: value1,
                legalBusinessName: value1,
                phoneNumbers: value7,
                entityToken: value2
            )
            Self.record("Lithic.AccountHolderBusinessResponse.customMirror", expected: 6) { Benchmark.consume(value291.customMirror) }
        }

        @Test
        func `Lithic BankVerifiedCreateBankAccountApiRequest customMirror`() {
            let value80: Lithic.BankVerifiedCreateBankAccountApiRequest.VerificationMethod = Lithic.BankVerifiedCreateBankAccountApiRequest.VerificationMethod.microDeposit
            let value81: Lithic.BankVerifiedCreateBankAccountApiRequest.OwnerType = Lithic.BankVerifiedCreateBankAccountApiRequest.OwnerType.individual
            let value1: Swift::String = "a"
            let value82: Lithic.BankVerifiedCreateBankAccountApiRequest.TypeValue = Lithic.BankVerifiedCreateBankAccountApiRequest.TypeValue.checking
            let value2: Coder::Coder.Text<IETF.RFC.`9562`.UUID> = Coder::Coder.Text<IETF.RFC.`9562`.UUID>(text: value1)
            let value83: Lithic.BankVerifiedCreateBankAccountApiRequest = Lithic.BankVerifiedCreateBankAccountApiRequest(
                verificationMethod: value80,
                ownerType: value81,
                owner: value1,
                type: value82,
                routingNumber: value1,
                accountNumber: value1,
                country: value1,
                currency: value1,
                financialAccountToken: value2
            )
            Self.record("Lithic.BankVerifiedCreateBankAccountApiRequest.customMirror", expected: 8) { Benchmark.consume(value83.customMirror) }
        }

        @Test
        func `Lithic BusinessEntity customMirror`() {
            let value1: Swift::String = "a"
            let value17: Lithic.Address = Lithic.Address(address1: value1, city: value1, country: value1)
            let value7: [Swift.String] = ["a", "b"]
            let value20: Lithic.BusinessEntity = Lithic.BusinessEntity(address: value17, governmentId: value1, legalBusinessName: value1, phoneNumbers: value7)
            Self.record("Lithic.BusinessEntity.customMirror", expected: 5) { Benchmark.consume(value20.customMirror) }
        }

        @Test
        func `Lithic EntityIndividual customMirror`() {
            let value299: Lithic.EntityIndividual = Lithic.EntityIndividual()
            Self.record("Lithic.EntityIndividual.customMirror", expected: 5) { Benchmark.consume(value299.customMirror) }
        }

        @Test
        func `Lithic ExternallyVerifiedCreateBankAccountApiRequest customMirror`() {
            let value84: Lithic.ExternallyVerifiedCreateBankAccountApiRequest.OwnerType = Lithic.ExternallyVerifiedCreateBankAccountApiRequest.OwnerType.individual
            let value1: Swift::String = "a"
            let value85: Lithic.ExternallyVerifiedCreateBankAccountApiRequest.TypeValue = Lithic.ExternallyVerifiedCreateBankAccountApiRequest.TypeValue.checking
            let value87: Lithic.ExternallyVerifiedCreateBankAccountApiRequest = Lithic.ExternallyVerifiedCreateBankAccountApiRequest(
                ownerType: value84,
                owner: value1,
                type: value85,
                routingNumber: value1,
                accountNumber: value1,
                country: value1,
                currency: value1
            )
            Self.record("Lithic.ExternallyVerifiedCreateBankAccountApiRequest.customMirror", expected: 7) { Benchmark.consume(value87.customMirror) }
        }

        @Test
        func `Lithic FinancialAccountResponse customMirror`() {
            let value1: Swift::String = "a"
            let value2: Coder::Coder.Text<IETF.RFC.`9562`.UUID> = Coder::Coder.Text<IETF.RFC.`9562`.UUID>(text: value1)
            let value3: Coder::Coder.Text<IETF.RFC.`3339`.DateTime> = Coder::Coder.Text<IETF.RFC.`3339`.DateTime>(text: value1)
            let value142: Lithic.FinancialAccountResponse.TypeValue.InstanceFinancialAccountType = Lithic.FinancialAccountResponse.TypeValue.InstanceFinancialAccountType.issuing
            let value143: Lithic.FinancialAccountResponse.TypeValue = Lithic.FinancialAccountResponse.TypeValue.instanceFinancialAccountType(value142)
            let value144: Lithic.FinancialAccountResponse.Status = Lithic.FinancialAccountResponse.Status.open
            let value79: Swift.Bool = true
            let value145: Lithic.FinancialAccountResponse = Lithic.FinancialAccountResponse(token: value2, created: value3, updated: value3, type: value143, status: value144, isForBenefitOf: value79)
            Self.record("Lithic.FinancialAccountResponse.customMirror", expected: 10) { Benchmark.consume(value145.customMirror) }
        }

        @Test
        func `Lithic KybBusinessEntity customMirror`() {
            let value1: Swift::String = "a"
            let value12: Lithic.EntityAddress = Lithic.EntityAddress(address1: value1, city: value1, country: value1)
            let value7: [Swift.String] = ["a", "b"]
            let value300: Lithic.KybBusinessEntity = Lithic.KybBusinessEntity(address: value12, governmentId: value1, legalBusinessName: value1, phoneNumbers: value7)
            Self.record("Lithic.KybBusinessEntity.customMirror", expected: 5) { Benchmark.consume(value300.customMirror) }
        }

        @Test
        func `Lithic KybBusinessEntityPatch customMirror`() {
            let value1: Swift::String = "a"
            let value2: Coder::Coder.Text<IETF.RFC.`9562`.UUID> = Coder::Coder.Text<IETF.RFC.`9562`.UUID>(text: value1)
            let value294: Lithic.KybBusinessEntityPatch = Lithic.KybBusinessEntityPatch(entityToken: value2)
            Self.record("Lithic.KybBusinessEntityPatch.customMirror", expected: 6) { Benchmark.consume(value294.customMirror) }
        }

        @Test
        func `Lithic KybDelegatedBusinessEntity customMirror`() {
            let value1: Swift::String = "a"
            let value17: Lithic.Address = Lithic.Address(address1: value1, city: value1, country: value1)
            let value22: Lithic.KybDelegatedBusinessEntity = Lithic.KybDelegatedBusinessEntity(address: value17, legalBusinessName: value1)
            Self.record("Lithic.KybDelegatedBusinessEntity.customMirror", expected: 5) { Benchmark.consume(value22.customMirror) }
        }

        @Test
        func `Lithic KybDelegatedIndividual customMirror`() {
            let value1: Swift::String = "a"
            let value292: Lithic.KybDelegatedIndividual = Lithic.KybDelegatedIndividual(firstName: value1, lastName: value1)
            Self.record("Lithic.KybDelegatedIndividual.customMirror", expected: 5) { Benchmark.consume(value292.customMirror) }
        }

        @Test
        func `Lithic KybIndividual customMirror`() {
            let value1: Swift::String = "a"
            let value17: Lithic.Address = Lithic.Address(address1: value1, city: value1, country: value1)
            let value18: Lithic.KybIndividual = Lithic.KybIndividual(address: value17, dob: value1, email: value1, firstName: value1, governmentId: value1, lastName: value1)
            Self.record("Lithic.KybIndividual.customMirror", expected: 5) { Benchmark.consume(value18.customMirror) }
        }

        @Test
        func `Lithic KybIndividualPatch customMirror`() {
            let value1: Swift::String = "a"
            let value2: Coder::Coder.Text<IETF.RFC.`9562`.UUID> = Coder::Coder.Text<IETF.RFC.`9562`.UUID>(text: value1)
            let value293: Lithic.KybIndividualPatch = Lithic.KybIndividualPatch(entityToken: value2)
            Self.record("Lithic.KybIndividualPatch.customMirror", expected: 6) { Benchmark.consume(value293.customMirror) }
        }

        @Test
        func `Lithic KycIndividual customMirror`() {
            let value1: Swift::String = "a"
            let value17: Lithic.Address = Lithic.Address(address1: value1, city: value1, country: value1)
            let value23: Lithic.KycIndividual = Lithic.KycIndividual(address: value17, dob: value1, email: value1, firstName: value1, governmentId: value1, lastName: value1, phoneNumber: value1)
            Self.record("Lithic.KycIndividual.customMirror", expected: 5) { Benchmark.consume(value23.customMirror) }
        }

        @Test
        func `Lithic KycIndividualPatch customMirror`() {
            let value1: Swift::String = "a"
            let value2: Coder::Coder.Text<IETF.RFC.`9562`.UUID> = Coder::Coder.Text<IETF.RFC.`9562`.UUID>(text: value1)
            let value295: Lithic.KycIndividualPatch = Lithic.KycIndividualPatch(entityToken: value2)
            Self.record("Lithic.KycIndividualPatch.customMirror", expected: 6) { Benchmark.consume(value295.customMirror) }
        }

        @Test
        func `Lithic PciCardResponse customMirror`() {
            let value1: Swift::String = "a"
            let value3: Coder::Coder.Text<IETF.RFC.`3339`.DateTime> = Coder::Coder.Text<IETF.RFC.`3339`.DateTime>(text: value1)
            let value31: Lithic.PciCardResponse.PinStatus = Lithic.PciCardResponse.PinStatus.ok
            let value32: Swift.Int64 = 1
            let value33: Lithic.PciCardResponse.SpendLimitDuration = Lithic.PciCardResponse.SpendLimitDuration.annually
            let value34: Lithic.PciCardResponse.State = Lithic.PciCardResponse.State.closed
            let value35: [Swift::String: Swift::String] = [value1: value1]
            let value36: Lithic.PciCardResponse.TypeValue = Lithic.PciCardResponse.TypeValue.merchantLocked
            let value38: Lithic.PciCardResponse = Lithic.PciCardResponse(
                accountToken: value1,
                cardProgramToken: value1,
                created: value3,
                lastFour: value1,
                pinStatus: value31,
                spendLimit: value32,
                spendLimitDuration: value33,
                state: value34,
                tags: value35,
                token: value1,
                type: value36
            )
            Self.record("Lithic.PciCardResponse.customMirror", expected: 7) { Benchmark.consume(value38.customMirror) }
        }

        @Test
        func `Lithic UnverifiedCreateBankAccountApiRequest customMirror`() {
            let value88: Lithic.UnverifiedCreateBankAccountApiRequest.OwnerType = Lithic.UnverifiedCreateBankAccountApiRequest.OwnerType.individual
            let value1: Swift::String = "a"
            let value89: Lithic.UnverifiedCreateBankAccountApiRequest.TypeValue = Lithic.UnverifiedCreateBankAccountApiRequest.TypeValue.checking
            let value91: Lithic.UnverifiedCreateBankAccountApiRequest = Lithic.UnverifiedCreateBankAccountApiRequest(
                ownerType: value88,
                owner: value1,
                type: value89,
                routingNumber: value1,
                accountNumber: value1,
                country: value1,
                currency: value1
            )
            Self.record("Lithic.UnverifiedCreateBankAccountApiRequest.customMirror", expected: 7) { Benchmark.consume(value91.customMirror) }
        }

        @Test
        func `Lithic FundingEventResponses init data hasMore`() {
            Self.record("Lithic.FundingEventResponses.init(data:hasMore:)", expected: 0) { Benchmark.consume(Lithic.FundingEventResponses(data: [], hasMore: false)) }
        }

        @Test
        func `Lithic FundingEventResponse init token collectionTokens previousHighWatermark highWatermark collectionResourceType networkSettlementSummary created updated`() {
            let value1: Swift::String = "a"
            let value2: Coder::Coder.Text<IETF.RFC.`9562`.UUID> = Coder::Coder.Text<IETF.RFC.`9562`.UUID>(text: value1)
            let value3: Coder::Coder.Text<IETF.RFC.`3339`.DateTime> = Coder::Coder.Text<IETF.RFC.`3339`.DateTime>(text: value1)
            let value241: Lithic.FundingEventResponse.CollectionResourceType = Lithic.FundingEventResponse.CollectionResourceType.bookTransfer
            Self.record("Lithic.FundingEventResponse.init(token:collectionTokens:previousHighWatermark:highWatermark:collectionResourceType:networkSettlementSummary:created:updated:)", expected: 0) {
                Benchmark.consume(
                    Lithic.FundingEventResponse(
                        token: value2,
                        collectionTokens: [],
                        previousHighWatermark: value3,
                        highWatermark: value3,
                        collectionResourceType: value241,
                        networkSettlementSummary: [],
                        created: value3,
                        updated: value3
                    )
                )
            }
        }

        @Test
        func
            `Lithic AuthRule init token state programLevel cardTokens accountTokens businessAccountTokens entities type eventStream lithicManaged excludedCardTokens excludedAccountTokens excludedBusinessAccountTokens currentVersion draftVersion name`()
        {
            let value1: Swift::String = "a"
            let value2: Coder::Coder.Text<IETF.RFC.`9562`.UUID> = Coder::Coder.Text<IETF.RFC.`9562`.UUID>(text: value1)
            let value242: Lithic.AuthRule.State = Lithic.AuthRule.State.active
            let value243: Lithic.AuthRule.TypeValue = Lithic.AuthRule.TypeValue.velocityLimit
            let value245: Lithic.AuthRule.EventStream = Lithic.AuthRule.EventStream.authorization
            Self.record(
                "Lithic.AuthRule.init(token:state:programLevel:cardTokens:accountTokens:businessAccountTokens:entities:type:eventStream:lithicManaged:excludedCardTokens:excludedAccountTokens:excludedBusinessAccountTokens:currentVersion:draftVersion:name:)",
                expected: 0
            ) {
                Benchmark.consume(
                    Lithic.AuthRule(
                        token: value2,
                        state: value242,
                        programLevel: false,
                        cardTokens: [],
                        accountTokens: [],
                        businessAccountTokens: [],
                        entities: Lithic.AuthRuleEntitiesResponse(include: [], exclude: []),
                        type: value243,
                        eventStream: value245,
                        lithicManaged: false
                    )
                )
            }
        }

        @Test
        func `Lithic PerformanceReportV2 init authRuleToken begin end dailyStatistics`() {
            let value1: Swift::String = "a"
            let value2: Coder::Coder.Text<IETF.RFC.`9562`.UUID> = Coder::Coder.Text<IETF.RFC.`9562`.UUID>(text: value1)
            let value92: Coder::Coder.Text<IETF.RFC.`3339`.FullDate> = Coder::Coder.Text<IETF.RFC.`3339`.FullDate>(text: value1)
            Self.record("Lithic.PerformanceReportV2.init(authRuleToken:begin:end:dailyStatistics:)", expected: 0) {
                Benchmark.consume(Lithic.PerformanceReportV2(authRuleToken: value2, begin: value92, end: value92, dailyStatistics: []))
            }
        }

        @Test
        func `Lithic CreateAuthRuleRequest CardLevelRule init cardTokens type parameters name eventStream`() {
            let value274: Lithic.CreateAuthRuleRequest.CardLevelRule.TypeValue = Lithic.CreateAuthRuleRequest.CardLevelRule.TypeValue.velocityLimit
            let value246: Lithic.VelocityLimitParameters.Scope = Lithic.VelocityLimitParameters.Scope.card
            let value32: Swift.Int64 = 1
            let value247: Lithic.VelocityLimitPeriod.TrailingWindowObject = Lithic.VelocityLimitPeriod.TrailingWindowObject(duration: value32)
            let value248: Lithic.VelocityLimitPeriod = Lithic.VelocityLimitPeriod.trailingWindowObject(value247)
            let value249: Lithic.VelocityLimitParameters = Lithic.VelocityLimitParameters(scope: value246, period: value248)
            let value250: Lithic.AuthRuleParameters = Lithic.AuthRuleParameters.velocityLimitParameters(value249)
            Self.record("Lithic.CreateAuthRuleRequest.CardLevelRule.init(cardTokens:type:parameters:name:eventStream:)", expected: 0) {
                Benchmark.consume(Lithic.CreateAuthRuleRequest.CardLevelRule(cardTokens: [], type: value274, parameters: value250))
            }
        }
    }
#endif
