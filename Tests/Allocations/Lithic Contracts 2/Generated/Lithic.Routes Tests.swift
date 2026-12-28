#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Lithic_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("LithicContracts2.V1.FinancialAccounts.Balances.List.route", expected: 4) { Benchmark.consume(LithicContracts2.V1.FinancialAccounts.Balances.List.route) }
            Self.record("LithicContracts2.V1.FinancialAccounts.OpenToBuy.Get.route", expected: 4) { Benchmark.consume(LithicContracts2.V1.FinancialAccounts.OpenToBuy.Get.route) }
            Self.record("LithicContracts2.V1.FinancialAccounts.CreditConfiguration.Get.route", expected: 4) { Benchmark.consume(LithicContracts2.V1.FinancialAccounts.CreditConfiguration.Get.route) }
            Self.record("LithicContracts2.V1.FinancialAccounts.CreditConfiguration.Update.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.FinancialAccounts.CreditConfiguration.Update.route)
            }
            Self.record("LithicContracts2.V1.FinancialAccounts.FinancialTransactions.List.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.FinancialAccounts.FinancialTransactions.List.route)
            }
            Self.record("LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Get.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Get.route)
            }
            Self.record("LithicContracts2.V1.FinancialAccounts.Holds.List.route", expected: 4) { Benchmark.consume(LithicContracts2.V1.FinancialAccounts.Holds.List.route) }
            Self.record("LithicContracts2.V1.FinancialAccounts.Holds.Create.route", expected: 4) { Benchmark.consume(LithicContracts2.V1.FinancialAccounts.Holds.Create.route) }
            Self.record("LithicContracts2.V1.FinancialAccounts.Statements.LineItems.List.route", expected: 5) {
                Benchmark.consume(LithicContracts2.V1.FinancialAccounts.Statements.LineItems.List.route)
            }
            Self.record("LithicContracts2.V1.FinancialAccounts.Statements.List.route", expected: 4) { Benchmark.consume(LithicContracts2.V1.FinancialAccounts.Statements.List.route) }
            Self.record("LithicContracts2.V1.FinancialAccounts.Statements.Get.route", expected: 4) { Benchmark.consume(LithicContracts2.V1.FinancialAccounts.Statements.Get.route) }
            Self.record("LithicContracts2.V1.FinancialAccounts.LoanTapes.List.route", expected: 4) { Benchmark.consume(LithicContracts2.V1.FinancialAccounts.LoanTapes.List.route) }
            Self.record("LithicContracts2.V1.FinancialAccounts.LoanTapes.Get.route", expected: 4) { Benchmark.consume(LithicContracts2.V1.FinancialAccounts.LoanTapes.Get.route) }
            Self.record("LithicContracts2.V1.FinancialAccounts.LoanTapeConfiguration.Get.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.FinancialAccounts.LoanTapeConfiguration.Get.route)
            }
            Self.record("LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements.List.route", expected: 5) {
                Benchmark.consume(LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements.List.route)
            }
            Self.record("LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements.Get.route", expected: 5) {
                Benchmark.consume(LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements.Get.route)
            }
            Self.record("LithicContracts2.V1.FinancialAccounts.InstallmentPlans.List.route", expected: 4) { Benchmark.consume(LithicContracts2.V1.FinancialAccounts.InstallmentPlans.List.route) }
            Self.record("LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Get.route", expected: 4) { Benchmark.consume(LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Get.route) }
            Self.record("LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.List.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.List.route)
            }
            Self.record("LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Create.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Create.route)
            }
            Self.record("LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Get.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Get.route)
            }
            Self.record("LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Replace.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Replace.route)
            }
            Self.record("LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Delete.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Delete.route)
            }
            Self.record("LithicContracts2.V1.FinancialAccounts.List.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.FinancialAccounts.List.route) }
            Self.record("LithicContracts2.V1.FinancialAccounts.Create.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.FinancialAccounts.Create.route) }
            Self.record("LithicContracts2.V1.FinancialAccounts.Get.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.FinancialAccounts.Get.route) }
            Self.record("LithicContracts2.V1.FinancialAccounts.Update.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.FinancialAccounts.Update.route) }
            Self.record("LithicContracts2.V1.FinancialAccounts.RegisterAccountNumber.route", expected: 4) { Benchmark.consume(LithicContracts2.V1.FinancialAccounts.RegisterAccountNumber.route) }
            Self.record("LithicContracts2.V1.FinancialAccounts.UpdateStatus.route", expected: 4) { Benchmark.consume(LithicContracts2.V1.FinancialAccounts.UpdateStatus.route) }
            Self.record("LithicContracts2.V1.Holds.Get.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Holds.Get.route) }
            Self.record("LithicContracts2.V1.Holds.Void.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.Holds.Void.route) }
            Self.record("LithicContracts2.V1.AccountActivity.List.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.AccountActivity.List.route) }
            Self.record("LithicContracts2.V1.AccountActivity.Get.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.AccountActivity.Get.route) }
            Self.record("LithicContracts2.V1.Payments.Stablecoin.Create.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Payments.Stablecoin.Create.route) }
            Self.record("LithicContracts2.V1.Payments.List.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Payments.List.route) }
            Self.record("LithicContracts2.V1.Payments.Create.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Payments.Create.route) }
            Self.record("LithicContracts2.V1.Payments.Get.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Payments.Get.route) }
            Self.record("LithicContracts2.V1.Payments.Retry.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.Payments.Retry.route) }
            Self.record("LithicContracts2.V1.Payments.Return.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.Payments.Return.route) }
            Self.record("LithicContracts2.V1.Reports.Settlement.Details.List.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Reports.Settlement.Details.List.route) }
            Self.record("LithicContracts2.V1.Reports.Settlement.Summary.Get.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Reports.Settlement.Summary.Get.route) }
            Self.record("LithicContracts2.V1.Reports.Settlement.NetworkTotals.List.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Reports.Settlement.NetworkTotals.List.route) }
            Self.record("LithicContracts2.V1.Reports.Settlement.NetworkTotals.Get.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Reports.Settlement.NetworkTotals.Get.route) }
            Self.record("LithicContracts2.V1.ResponderEndpoints.Get.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.ResponderEndpoints.Get.route) }
            Self.record("LithicContracts2.V1.ResponderEndpoints.Create.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.ResponderEndpoints.Create.route) }
            Self.record("LithicContracts2.V1.ResponderEndpoints.Delete.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.ResponderEndpoints.Delete.route) }
            Self.record("LithicContracts2.V1.IpRanges.Get.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.IpRanges.Get.route) }
            Self.record("LithicContracts2.V1.Simulate.AuthorizationAdvice.Create.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.Simulate.AuthorizationAdvice.Create.route) }
            Self.record("LithicContracts2.V1.Simulate.Authorize.Create.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Simulate.Authorize.Create.route) }
            Self.record("LithicContracts2.V1.Simulate.Clearing.Create.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Simulate.Clearing.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("LithicContracts2.V1.Simulate.CreditAuthorizationAdvice.Create.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.Simulate.CreditAuthorizationAdvice.Create.route) }
            Self.record("LithicContracts2.V1.Simulate.EventSubscriptions.SendExample.route", expected: 4) { Benchmark.consume(LithicContracts2.V1.Simulate.EventSubscriptions.SendExample.route) }
            Self.record("LithicContracts2.V1.Simulate.Payments.Receipt.Create.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Simulate.Payments.Receipt.Create.route) }
            Self.record("LithicContracts2.V1.Simulate.Payments.Release.Create.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Simulate.Payments.Release.Create.route) }
            Self.record("LithicContracts2.V1.Simulate.Payments.Return.Create.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Simulate.Payments.Return.Create.route) }
            Self.record("LithicContracts2.V1.Simulate.Payments.Action.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.Simulate.Payments.Action.route) }
            Self.record("LithicContracts2.V1.Simulate.Return.Create.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Simulate.Return.Create.route) }
            Self.record("LithicContracts2.V1.Simulate.ReturnReversal.Create.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Simulate.ReturnReversal.Create.route) }
            Self.record("LithicContracts2.V1.Simulate.Tokenizations.Create.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Simulate.Tokenizations.Create.route) }
            Self.record("LithicContracts2.V1.Simulate.Void.Create.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Simulate.Void.Create.route) }
            Self.record("LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Create.route", expected: 3) {
                Benchmark.consume(LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Create.route)
            }
            Self.record("LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Create.route", expected: 3) {
                Benchmark.consume(LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Create.route)
            }
            Self.record("LithicContracts2.V1.Status.Get.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Status.Get.route) }
            Self.record("LithicContracts2.V1.ThreeDsAuthentication.Simulate.Create.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.ThreeDsAuthentication.Simulate.Create.route) }
            Self.record("LithicContracts2.V1.ThreeDsAuthentication.Get.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.ThreeDsAuthentication.Get.route) }
            Self.record("LithicContracts2.V1.ThreeDsDecisioning.Simulate.EnterOtp.Create.route", expected: 3) {
                Benchmark.consume(LithicContracts2.V1.ThreeDsDecisioning.Simulate.EnterOtp.Create.route)
            }
            Self.record("LithicContracts2.V1.ThreeDsDecisioning.Secret.Rotate.Create.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.ThreeDsDecisioning.Secret.Rotate.Create.route) }
            Self.record("LithicContracts2.V1.ThreeDsDecisioning.Secret.Get.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.ThreeDsDecisioning.Secret.Get.route) }
            Self.record("LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse.Create.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse.Create.route)
            }
            Self.record("LithicContracts2.V1.TokenizationDecisioning.Secret.Rotate.Create.route", expected: 3) {
                Benchmark.consume(LithicContracts2.V1.TokenizationDecisioning.Secret.Rotate.Create.route)
            }
            Self.record("LithicContracts2.V1.TokenizationDecisioning.Secret.Get.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.TokenizationDecisioning.Secret.Get.route) }
            Self.record("LithicContracts2.V1.Tokenizations.SelectTfaMethod.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.Tokenizations.SelectTfaMethod.route) }
            Self.record("LithicContracts2.V1.Tokenizations.SubmitTfa.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.Tokenizations.SubmitTfa.route) }
            Self.record("LithicContracts2.V1.Tokenizations.PaymentCredentials.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.Tokenizations.PaymentCredentials.route) }
            Self.record("LithicContracts2.V1.Tokenizations.List.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Tokenizations.List.route) }
            Self.record("LithicContracts2.V1.Tokenizations.Get.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Tokenizations.Get.route) }
            Self.record("LithicContracts2.V1.Tokenizations.Pause.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.Tokenizations.Pause.route) }
            Self.record("LithicContracts2.V1.Tokenizations.Unpause.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.Tokenizations.Unpause.route) }
            Self.record("LithicContracts2.V1.Tokenizations.Deactivate.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.Tokenizations.Deactivate.route) }
            Self.record("LithicContracts2.V1.Tokenizations.Activate.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.Tokenizations.Activate.route) }
            Self.record("LithicContracts2.V1.Tokenizations.ResendActivationCode.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.Tokenizations.ResendActivationCode.route) }
            Self.record("LithicContracts2.V1.Tokenizations.UpdateDigitalCardArt.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.Tokenizations.UpdateDigitalCardArt.route) }
            Self.record("LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity.List.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity.List.route)
            }
            Self.record("LithicContracts2.V1.TransactionMonitoring.CasesValue.Transactions.List.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.TransactionMonitoring.CasesValue.Transactions.List.route)
            }
            Self.record("LithicContracts2.V1.TransactionMonitoring.CasesValue.Cards.List.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.TransactionMonitoring.CasesValue.Cards.List.route)
            }
            Self.record("LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Create.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Create.route)
            }
            Self.record("LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Update.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Update.route)
            }
            Self.record("LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Delete.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Delete.route)
            }
            Self.record("LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.List.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.List.route)
            }
            Self.record("LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Create.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Create.route)
            }
            Self.record("LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Get.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Get.route)
            }
            Self.record("LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Delete.route", expected: 4) {
                Benchmark.consume(LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Delete.route)
            }
            Self.record("LithicContracts2.V1.TransactionMonitoring.CasesValue.List.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.TransactionMonitoring.CasesValue.List.route) }
            Self.record("LithicContracts2.V1.TransactionMonitoring.CasesValue.Get.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.TransactionMonitoring.CasesValue.Get.route) }
            Self.record("LithicContracts2.V1.TransactionMonitoring.CasesValue.Update.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.TransactionMonitoring.CasesValue.Update.route) }
            Self.record("LithicContracts2.V1.TransactionMonitoring.Queues.List.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.TransactionMonitoring.Queues.List.route) }
            Self.record("LithicContracts2.V1.TransactionMonitoring.Queues.Create.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.TransactionMonitoring.Queues.Create.route) }
            Self.record("LithicContracts2.V1.TransactionMonitoring.Queues.Get.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.TransactionMonitoring.Queues.Get.route) }
            Self.record("LithicContracts2.V1.TransactionMonitoring.Queues.Update.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.TransactionMonitoring.Queues.Update.route) }
            Self.record("LithicContracts2.V1.TransactionMonitoring.Queues.Delete.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.TransactionMonitoring.Queues.Delete.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("LithicContracts2.V1.Transfer.Create.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.Transfer.Create.route) }
            Self.record("LithicContracts2.V1.TransferLimits.List.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.TransferLimits.List.route) }
            Self.record("LithicContracts2.V1.BookTransfers.List.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.BookTransfers.List.route) }
            Self.record("LithicContracts2.V1.BookTransfers.Create.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.BookTransfers.Create.route) }
            Self.record("LithicContracts2.V1.BookTransfers.Get.route", expected: 2) { Benchmark.consume(LithicContracts2.V1.BookTransfers.Get.route) }
            Self.record("LithicContracts2.V1.BookTransfers.Retry.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.BookTransfers.Retry.route) }
            Self.record("LithicContracts2.V1.BookTransfers.Reverse.route", expected: 3) { Benchmark.consume(LithicContracts2.V1.BookTransfers.Reverse.route) }
        }
    }
#endif
