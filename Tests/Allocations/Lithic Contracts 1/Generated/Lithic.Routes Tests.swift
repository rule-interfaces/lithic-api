#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Lithic_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("LithicContracts1.V1.AccountHolders.Documents.GetAccountHolderToken.route", expected: 3) {
                Benchmark.consume(LithicContracts1.V1.AccountHolders.Documents.GetAccountHolderToken.route)
            }
            Self.record("LithicContracts1.V1.AccountHolders.Documents.Create.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.AccountHolders.Documents.Create.route) }
            Self.record("LithicContracts1.V1.AccountHolders.Documents.GetAccountHolderTokenDocumentToken.route", expected: 3) {
                Benchmark.consume(LithicContracts1.V1.AccountHolders.Documents.GetAccountHolderTokenDocumentToken.route)
            }
            Self.record("LithicContracts1.V1.AccountHolders.Entities.Create.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.AccountHolders.Entities.Create.route) }
            Self.record("LithicContracts1.V1.AccountHolders.Entities.Delete.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.AccountHolders.Entities.Delete.route) }
            Self.record("LithicContracts1.V1.AccountHolders.List.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.AccountHolders.List.route) }
            Self.record("LithicContracts1.V1.AccountHolders.Create.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.AccountHolders.Create.route) }
            Self.record("LithicContracts1.V1.AccountHolders.Get.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.AccountHolders.Get.route) }
            Self.record("LithicContracts1.V1.AccountHolders.Update.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.AccountHolders.Update.route) }
            Self.record("LithicContracts1.V1.Accounts.SpendLimits.Get.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Accounts.SpendLimits.Get.route) }
            Self.record("LithicContracts1.V1.Accounts.Signals.Get.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Accounts.Signals.Get.route) }
            Self.record("LithicContracts1.V1.Accounts.List.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Accounts.List.route) }
            Self.record("LithicContracts1.V1.Accounts.Get.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Accounts.Get.route) }
            Self.record("LithicContracts1.V1.Accounts.Update.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Accounts.Update.route) }
            Self.record("LithicContracts1.V1.Cards.Signals.Get.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Cards.Signals.Get.route) }
            Self.record("LithicContracts1.V1.Cards.WithPan.Create.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Cards.WithPan.Create.route) }
            Self.record("LithicContracts1.V1.Cards.WithPan.Get.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Cards.WithPan.Get.route) }
            Self.record("LithicContracts1.V1.Cards.SearchByPan.Create.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Cards.SearchByPan.Create.route) }
            Self.record("LithicContracts1.V1.Cards.Balances.List.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Cards.Balances.List.route) }
            Self.record("LithicContracts1.V1.Cards.FinancialTransactions.List.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Cards.FinancialTransactions.List.route) }
            Self.record("LithicContracts1.V1.Cards.FinancialTransactions.Get.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Cards.FinancialTransactions.Get.route) }
            Self.record("LithicContracts1.V1.Cards.SpendLimits.Get.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Cards.SpendLimits.Get.route) }
            Self.record("LithicContracts1.V1.Cards.List.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Cards.List.route) }
            Self.record("LithicContracts1.V1.Cards.Create.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Cards.Create.route) }
            Self.record("LithicContracts1.V1.Cards.Get.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Cards.Get.route) }
            Self.record("LithicContracts1.V1.Cards.Update.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Cards.Update.route) }
            Self.record("LithicContracts1.V1.Cards.Provision.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Cards.Provision.route) }
            Self.record("LithicContracts1.V1.Cards.WebProvision.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Cards.WebProvision.route) }
            Self.record("LithicContracts1.V1.Cards.Reissue.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Cards.Reissue.route) }
            Self.record("LithicContracts1.V1.Cards.Renew.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Cards.Renew.route) }
            Self.record("LithicContracts1.V1.Cards.ReassignAccount.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Cards.ReassignAccount.route) }
            Self.record("LithicContracts1.V1.Cards.ConvertPhysical.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Cards.ConvertPhysical.route) }
            Self.record("LithicContracts1.V1.Cards.EmbedValue.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Cards.EmbedValue.route) }
            Self.record("LithicContracts1.V1.Cards.Tokenizations.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Cards.Tokenizations.route) }
            Self.record("LithicContracts1.V1.AuthStream.Secret.Rotate.Create.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.AuthStream.Secret.Rotate.Create.route) }
            Self.record("LithicContracts1.V1.AuthStream.Secret.Get.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.AuthStream.Secret.Get.route) }
            Self.record("LithicContracts1.V1.Balances.List.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Balances.List.route) }
            Self.record("LithicContracts1.V1.CardPrograms.List.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.CardPrograms.List.route) }
            Self.record("LithicContracts1.V1.CardPrograms.Get.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.CardPrograms.Get.route) }
            Self.record("LithicContracts1.V1.CardAuthorizations.ChallengeResponse.route", expected: 4) { Benchmark.consume(LithicContracts1.V1.CardAuthorizations.ChallengeResponse.route) }
            Self.record("LithicContracts1.V1.CardBulkOrders.List.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.CardBulkOrders.List.route) }
            Self.record("LithicContracts1.V1.CardBulkOrders.Create.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.CardBulkOrders.Create.route) }
            Self.record("LithicContracts1.V1.CardBulkOrders.Get.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.CardBulkOrders.Get.route) }
            Self.record("LithicContracts1.V1.CardBulkOrders.Update.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.CardBulkOrders.Update.route) }
            Self.record("LithicContracts1.V1.DigitalCardArt.List.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.DigitalCardArt.List.route) }
            Self.record("LithicContracts1.V1.DigitalCardArt.Get.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.DigitalCardArt.Get.route) }
            Self.record("LithicContracts1.V1.Disputes.Evidences.List.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Disputes.Evidences.List.route) }
            Self.record("LithicContracts1.V1.Disputes.Evidences.Create.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Disputes.Evidences.Create.route) }
            Self.record("LithicContracts1.V1.Disputes.Evidences.Get.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Disputes.Evidences.Get.route) }
            Self.record("LithicContracts1.V1.Disputes.Evidences.Delete.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Disputes.Evidences.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("LithicContracts1.V1.Disputes.List.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Disputes.List.route) }
            Self.record("LithicContracts1.V1.Disputes.Create.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Disputes.Create.route) }
            Self.record("LithicContracts1.V1.Disputes.Get.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Disputes.Get.route) }
            Self.record("LithicContracts1.V1.Disputes.Update.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Disputes.Update.route) }
            Self.record("LithicContracts1.V1.Disputes.Delete.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Disputes.Delete.route) }
            Self.record("LithicContracts1.V1.EmbedValue.Card.Get.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.EmbedValue.Card.Get.route) }
            Self.record("LithicContracts1.V1.EmbedValue.Get.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.EmbedValue.Get.route) }
            Self.record("LithicContracts1.V1.Fraud.Transactions.Get.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Fraud.Transactions.Get.route) }
            Self.record("LithicContracts1.V1.Fraud.Transactions.Update.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Fraud.Transactions.Update.route) }
            Self.record("LithicContracts1.V1.Transactions.EnhancedCommercialData.Get.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Transactions.EnhancedCommercialData.Get.route) }
            Self.record("LithicContracts1.V1.Transactions.Events.EnhancedCommercialData.Get.route", expected: 3) {
                Benchmark.consume(LithicContracts1.V1.Transactions.Events.EnhancedCommercialData.Get.route)
            }
            Self.record("LithicContracts1.V1.Transactions.ExpireAuthorization.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Transactions.ExpireAuthorization.route) }
            Self.record("LithicContracts1.V1.Transactions.Route.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Transactions.Route.route) }
            Self.record("LithicContracts1.V1.Transactions.List.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Transactions.List.route) }
            Self.record("LithicContracts1.V1.Transactions.Get.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Transactions.Get.route) }
            Self.record("LithicContracts1.V1.EventSubscriptions.Attempts.List.route", expected: 4) { Benchmark.consume(LithicContracts1.V1.EventSubscriptions.Attempts.List.route) }
            Self.record("LithicContracts1.V1.EventSubscriptions.Secret.Rotate.Create.route", expected: 4) { Benchmark.consume(LithicContracts1.V1.EventSubscriptions.Secret.Rotate.Create.route) }
            Self.record("LithicContracts1.V1.EventSubscriptions.Secret.Get.route", expected: 4) { Benchmark.consume(LithicContracts1.V1.EventSubscriptions.Secret.Get.route) }
            Self.record("LithicContracts1.V1.EventSubscriptions.List.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.EventSubscriptions.List.route) }
            Self.record("LithicContracts1.V1.EventSubscriptions.Create.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.EventSubscriptions.Create.route) }
            Self.record("LithicContracts1.V1.EventSubscriptions.Get.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.EventSubscriptions.Get.route) }
            Self.record("LithicContracts1.V1.EventSubscriptions.Update.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.EventSubscriptions.Update.route) }
            Self.record("LithicContracts1.V1.EventSubscriptions.Delete.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.EventSubscriptions.Delete.route) }
            Self.record("LithicContracts1.V1.EventSubscriptions.Recover.route", expected: 4) { Benchmark.consume(LithicContracts1.V1.EventSubscriptions.Recover.route) }
            Self.record("LithicContracts1.V1.EventSubscriptions.ReplayMissing.route", expected: 4) { Benchmark.consume(LithicContracts1.V1.EventSubscriptions.ReplayMissing.route) }
            Self.record("LithicContracts1.V1.Events.Attempts.List.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.Events.Attempts.List.route) }
            Self.record("LithicContracts1.V1.Events.EventSubscriptions.Resend.route", expected: 4) { Benchmark.consume(LithicContracts1.V1.Events.EventSubscriptions.Resend.route) }
            Self.record("LithicContracts1.V1.Events.List.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Events.List.route) }
            Self.record("LithicContracts1.V1.Events.Get.route", expected: 2) { Benchmark.consume(LithicContracts1.V1.Events.Get.route) }
            Self.record("LithicContracts1.V1.BlockchainRecipients.Create.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.BlockchainRecipients.Create.route) }
            Self.record("LithicContracts1.V1.BlockchainRecipients.Get.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.BlockchainRecipients.Get.route) }
            Self.record("LithicContracts1.V1.ExternalBankAccounts.List.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.ExternalBankAccounts.List.route) }
            Self.record("LithicContracts1.V1.ExternalBankAccounts.Create.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.ExternalBankAccounts.Create.route) }
            Self.record("LithicContracts1.V1.ExternalBankAccounts.Get.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.ExternalBankAccounts.Get.route) }
            Self.record("LithicContracts1.V1.ExternalBankAccounts.Update.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.ExternalBankAccounts.Update.route) }
            Self.record("LithicContracts1.V1.ExternalBankAccounts.MicroDeposits.route", expected: 4) { Benchmark.consume(LithicContracts1.V1.ExternalBankAccounts.MicroDeposits.route) }
            Self.record("LithicContracts1.V1.ExternalBankAccounts.Pause.route", expected: 4) { Benchmark.consume(LithicContracts1.V1.ExternalBankAccounts.Pause.route) }
            Self.record("LithicContracts1.V1.ExternalBankAccounts.RetryMicroDeposits.route", expected: 4) { Benchmark.consume(LithicContracts1.V1.ExternalBankAccounts.RetryMicroDeposits.route) }
            Self.record("LithicContracts1.V1.ExternalBankAccounts.RetryPrenote.route", expected: 4) { Benchmark.consume(LithicContracts1.V1.ExternalBankAccounts.RetryPrenote.route) }
            Self.record("LithicContracts1.V1.ExternalBankAccounts.SetVerificationMethod.route", expected: 4) {
                Benchmark.consume(LithicContracts1.V1.ExternalBankAccounts.SetVerificationMethod.route)
            }
            Self.record("LithicContracts1.V1.ExternalBankAccounts.Unpause.route", expected: 4) { Benchmark.consume(LithicContracts1.V1.ExternalBankAccounts.Unpause.route) }
            Self.record("LithicContracts1.V1.CreditProducts.ExtendedCredit.Get.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.CreditProducts.ExtendedCredit.Get.route) }
            Self.record("LithicContracts1.V1.CreditProducts.PrimeRates.List.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.CreditProducts.PrimeRates.List.route) }
            Self.record("LithicContracts1.V1.CreditProducts.PrimeRates.Create.route", expected: 3) { Benchmark.consume(LithicContracts1.V1.CreditProducts.PrimeRates.Create.route) }
        }
    }
#endif
