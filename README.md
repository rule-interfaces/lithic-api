# lithic-api

An unofficial interface for the Lithic API. Not affiliated with or endorsed by Lithic.

Unofficial Swift interface to the Lithic API, generated from Lithic's OpenAPI description.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/lithic-api", branch: "main")`
- `.product(name: "Lithic", package: "lithic-api")`
- `.product(name: "Lithic HTTP Client", package: "lithic-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Lithic Test Support", package: "lithic-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Lithic` (library)
- `Lithic HTTP Client` (library)
- `Lithic Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Lithic

- `Lithic.API` (typealias)
- `Lithic.Key` (struct)
- `Lithic.Path` (struct)
- `Lithic.Path.V1` (struct)
- `Lithic.Path.V1.Account` (struct)
- `Lithic.Path.V1.Account.Signals` (struct)
- `Lithic.Path.V1.Account.SpendLimits` (struct)
- `Lithic.Path.V1.AccountActivity` (struct)
- `Lithic.Path.V1.AccountActivityStep` (struct)
- `Lithic.Path.V1.AccountHolder` (struct)
- `Lithic.Path.V1.AccountHolder.Document` (struct)
- `Lithic.Path.V1.AccountHolder.Documents` (struct)
- `Lithic.Path.V1.AccountHolder.Entities` (struct)
- `Lithic.Path.V1.AccountHolder.Entity` (struct)
- `Lithic.Path.V1.AccountHolders` (struct)
- `Lithic.Path.V1.Accounts` (struct)
- `Lithic.Path.V1.AuthStream` (struct)
- `Lithic.Path.V1.AuthStream.Secret` (struct)
- `Lithic.Path.V1.AuthStream.Secret.Rotate` (struct)
- `Lithic.Path.V1.Balances` (struct)
- `Lithic.Path.V1.BlockchainRecipient` (struct)
- `Lithic.Path.V1.BlockchainRecipients` (struct)
- `Lithic.Path.V1.BookTransfer` (struct)
- `Lithic.Path.V1.BookTransfers` (struct)
- `Lithic.Path.V1.Card` (struct)
- `Lithic.Path.V1.Card.Balances` (struct)
- `Lithic.Path.V1.Card.FinancialTransaction` (struct)
- `Lithic.Path.V1.Card.FinancialTransactions` (struct)
- `Lithic.Path.V1.Card.Signals` (struct)
- `Lithic.Path.V1.Card.SpendLimits` (struct)
- `Lithic.Path.V1.Card.WithPan` (struct)
- `Lithic.Path.V1.CardAuthorization` (struct)
- `Lithic.Path.V1.CardAuthorizations` (struct)
- `Lithic.Path.V1.CardBulkOrder` (struct)
- `Lithic.Path.V1.CardBulkOrders` (struct)
- `Lithic.Path.V1.CardProgram` (struct)
- `Lithic.Path.V1.CardPrograms` (struct)
- `Lithic.Path.V1.Cards` (struct)
- `Lithic.Path.V1.Cards.SearchByPan` (struct)
- `Lithic.Path.V1.Cards.WithPan` (struct)
- `Lithic.Path.V1.CreditProduct` (struct)
- `Lithic.Path.V1.CreditProduct.ExtendedCredit` (struct)
- `Lithic.Path.V1.CreditProduct.PrimeRates` (struct)
- `Lithic.Path.V1.CreditProducts` (struct)
- `Lithic.Path.V1.DigitalCardArt` (struct)
- `Lithic.Path.V1.DigitalCardArtStep` (struct)
- `Lithic.Path.V1.Dispute` (struct)
- `Lithic.Path.V1.Dispute.Evidence` (struct)
- `Lithic.Path.V1.Dispute.Evidences` (struct)
- `Lithic.Path.V1.Disputes` (struct)
- `Lithic.Path.V1.Embed` (struct)
- `Lithic.Path.V1.Embed.Card` (struct)
- `Lithic.Path.V1.Event` (struct)
- `Lithic.Path.V1.Event.Attempts` (struct)
- `Lithic.Path.V1.Event.EventSubscription` (struct)
- `Lithic.Path.V1.Event.EventSubscriptions` (struct)
- `Lithic.Path.V1.EventSubscription` (struct)
- `Lithic.Path.V1.EventSubscription.Attempts` (struct)
- `Lithic.Path.V1.EventSubscription.Secret` (struct)
- `Lithic.Path.V1.EventSubscription.Secret.Rotate` (struct)
- `Lithic.Path.V1.EventSubscriptions` (struct)
- `Lithic.Path.V1.Events` (struct)
- `Lithic.Path.V1.ExternalBankAccount` (struct)
- `Lithic.Path.V1.ExternalBankAccounts` (struct)
- `Lithic.Path.V1.ExternalPayment` (struct)
- `Lithic.Path.V1.ExternalPayments` (struct)
- `Lithic.Path.V1.FinancialAccount` (struct)
- `Lithic.Path.V1.FinancialAccount.Balances` (struct)
- `Lithic.Path.V1.FinancialAccount.CreditConfiguration` (struct)
- `Lithic.Path.V1.FinancialAccount.FinancialTransaction` (struct)
- `Lithic.Path.V1.FinancialAccount.FinancialTransactions` (struct)
- `Lithic.Path.V1.FinancialAccount.Holds` (struct)
- `Lithic.Path.V1.FinancialAccount.InstallmentPlan` (struct)
- `Lithic.Path.V1.FinancialAccount.InstallmentPlan.Statement` (struct)
- `Lithic.Path.V1.FinancialAccount.InstallmentPlan.Statements` (struct)
- `Lithic.Path.V1.FinancialAccount.InstallmentPlans` (struct)
- `Lithic.Path.V1.FinancialAccount.InterestTierSchedule` (struct)
- `Lithic.Path.V1.FinancialAccount.InterestTierScheduleStep` (struct)
- `Lithic.Path.V1.FinancialAccount.LoanTape` (struct)
- `Lithic.Path.V1.FinancialAccount.LoanTapeConfiguration` (struct)
- `Lithic.Path.V1.FinancialAccount.LoanTapes` (struct)
- `Lithic.Path.V1.FinancialAccount.OpenToBuy` (struct)
- `Lithic.Path.V1.FinancialAccount.Statement` (struct)
- `Lithic.Path.V1.FinancialAccount.Statement.LineItems` (struct)
- `Lithic.Path.V1.FinancialAccount.Statements` (struct)
- `Lithic.Path.V1.FinancialAccounts` (struct)
- `Lithic.Path.V1.Fraud` (struct)
- `Lithic.Path.V1.Fraud.Transaction` (struct)
- `Lithic.Path.V1.Fraud.Transactions` (struct)
- `Lithic.Path.V1.FundingEvent` (struct)
- `Lithic.Path.V1.FundingEvent.Details` (struct)
- `Lithic.Path.V1.FundingEvents` (struct)
- `Lithic.Path.V1.Hold` (struct)
- `Lithic.Path.V1.Holds` (struct)
- `Lithic.Path.V1.IpRanges` (struct)
- `Lithic.Path.V1.ManagementOperation` (struct)
- `Lithic.Path.V1.ManagementOperations` (struct)
- `Lithic.Path.V1.NetworkProgram` (struct)
- `Lithic.Path.V1.NetworkPrograms` (struct)
- `Lithic.Path.V1.Payment` (struct)
- `Lithic.Path.V1.Payments` (struct)
- `Lithic.Path.V1.Payments.Stablecoin` (struct)
- `Lithic.Path.V1.Reports` (struct)
- `Lithic.Path.V1.Reports.Settlement` (struct)
- `Lithic.Path.V1.Reports.Settlement.Details` (struct)
- `Lithic.Path.V1.Reports.Settlement.DetailsStep` (struct)
- `Lithic.Path.V1.Reports.Settlement.NetworkTotal` (struct)
- `Lithic.Path.V1.Reports.Settlement.NetworkTotals` (struct)
- `Lithic.Path.V1.Reports.Settlement.Summary` (struct)
- `Lithic.Path.V1.Reports.Settlement.SummaryStep` (struct)
- `Lithic.Path.V1.ResponderEndpoints` (struct)
- `Lithic.Path.V1.Simulate` (struct)
- `Lithic.Path.V1.Simulate.AccountHolders` (struct)
- `Lithic.Path.V1.Simulate.AccountHolders.EnrollmentDocumentReview` (struct)
- `Lithic.Path.V1.Simulate.AccountHolders.EnrollmentReview` (struct)
- `Lithic.Path.V1.Simulate.AuthorizationAdvice` (struct)
- `Lithic.Path.V1.Simulate.Authorize` (struct)
- `Lithic.Path.V1.Simulate.Clearing` (struct)
- `Lithic.Path.V1.Simulate.CreditAuthorizationAdvice` (struct)
- `Lithic.Path.V1.Simulate.EventSubscription` (struct)
- `Lithic.Path.V1.Simulate.EventSubscriptions` (struct)
- `Lithic.Path.V1.Simulate.Payment` (struct)
- `Lithic.Path.V1.Simulate.Payments` (struct)
- `Lithic.Path.V1.Simulate.Payments.Receipt` (struct)
- `Lithic.Path.V1.Simulate.Payments.Release` (struct)
- `Lithic.Path.V1.Simulate.Payments.Return` (struct)
- `Lithic.Path.V1.Simulate.Return` (struct)
- `Lithic.Path.V1.Simulate.ReturnReversal` (struct)
- `Lithic.Path.V1.Simulate.Tokenizations` (struct)
- `Lithic.Path.V1.Simulate.Void` (struct)
- `Lithic.Path.V1.Status` (struct)
- `Lithic.Path.V1.ThreeDsAuthentication` (struct)
- `Lithic.Path.V1.ThreeDsAuthentication.Simulate` (struct)
- `Lithic.Path.V1.ThreeDsAuthenticationStep` (struct)
- `Lithic.Path.V1.ThreeDsDecisioning` (struct)
- `Lithic.Path.V1.ThreeDsDecisioning.ChallengeResponse` (struct)
- `Lithic.Path.V1.ThreeDsDecisioning.Secret` (struct)
- `Lithic.Path.V1.ThreeDsDecisioning.Secret.Rotate` (struct)
- `Lithic.Path.V1.ThreeDsDecisioning.Simulate` (struct)
- `Lithic.Path.V1.ThreeDsDecisioning.Simulate.EnterOtp` (struct)
- `Lithic.Path.V1.Tokenization` (struct)
- `Lithic.Path.V1.TokenizationDecisioning` (struct)
- `Lithic.Path.V1.TokenizationDecisioning.Secret` (struct)
- `Lithic.Path.V1.TokenizationDecisioning.Secret.Rotate` (struct)
- `Lithic.Path.V1.Tokenizations` (struct)
- `Lithic.Path.V1.Transaction` (struct)
- `Lithic.Path.V1.Transaction.EnhancedCommercialData` (struct)
- `Lithic.Path.V1.TransactionMonitoring` (struct)
- `Lithic.Path.V1.TransactionMonitoring.Case` (struct)
- `Lithic.Path.V1.TransactionMonitoring.Case.Activity` (struct)
- `Lithic.Path.V1.TransactionMonitoring.Case.Cards` (struct)
- `Lithic.Path.V1.TransactionMonitoring.Case.Comment` (struct)
- `Lithic.Path.V1.TransactionMonitoring.Case.Comments` (struct)
- `Lithic.Path.V1.TransactionMonitoring.Case.File` (struct)
- `Lithic.Path.V1.TransactionMonitoring.Case.Files` (struct)
- `Lithic.Path.V1.TransactionMonitoring.Case.Transactions` (struct)
- `Lithic.Path.V1.TransactionMonitoring.Cases` (struct)
- `Lithic.Path.V1.TransactionMonitoring.Queue` (struct)
- `Lithic.Path.V1.TransactionMonitoring.Queues` (struct)
- `Lithic.Path.V1.Transactions` (struct)
- `Lithic.Path.V1.Transactions.Event` (struct)
- `Lithic.Path.V1.Transactions.Event.EnhancedCommercialData` (struct)
- `Lithic.Path.V1.Transactions.Events` (struct)
- `Lithic.Path.V1.Transfer` (struct)
- `Lithic.Path.V1.TransferLimits` (struct)
- `Lithic.Path.V2` (struct)
- `Lithic.Path.V2.AuthRule` (struct)
- `Lithic.Path.V2.AuthRule.Backtest` (struct)
- `Lithic.Path.V2.AuthRule.Backtests` (struct)
- `Lithic.Path.V2.AuthRule.Entities` (struct)
- `Lithic.Path.V2.AuthRule.Features` (struct)
- `Lithic.Path.V2.AuthRule.Report` (struct)
- `Lithic.Path.V2.AuthRule.Versions` (struct)
- `Lithic.Path.V2.AuthRules` (struct)
- `Lithic.Path.V2.AuthRules.Results` (struct)
- `Lithic.Path.V2.Dispute` (struct)
- `Lithic.Path.V2.Disputes` (struct)
- `LithicContracts` (enum)
- `LithicContracts.API` (struct)
- `LithicContracts.API.Interface` (protocol)
- `LithicContracts.API.V1` (struct)
- `LithicContracts.API.V1.AccountActivity` (typealias)
- `LithicContracts.API.V1.AccountHolders` (typealias)
- `LithicContracts.API.V1.Accounts` (typealias)
- `LithicContracts.API.V1.AuthStream` (typealias)
- `LithicContracts.API.V1.Balances` (typealias)
- `LithicContracts.API.V1.BlockchainRecipients` (typealias)
- `LithicContracts.API.V1.BookTransfers` (typealias)
- `LithicContracts.API.V1.CardAuthorizations` (typealias)
- `LithicContracts.API.V1.CardBulkOrders` (typealias)
- `LithicContracts.API.V1.CardPrograms` (typealias)
- `LithicContracts.API.V1.Cards` (typealias)
- `LithicContracts.API.V1.CreditProducts` (typealias)
- `LithicContracts.API.V1.DigitalCardArt` (typealias)
- `LithicContracts.API.V1.Disputes` (typealias)
- `LithicContracts.API.V1.EmbedValue` (typealias)
- `LithicContracts.API.V1.EventSubscriptions` (typealias)
- `LithicContracts.API.V1.Events` (typealias)
- `LithicContracts.API.V1.ExternalBankAccounts` (typealias)
- `LithicContracts.API.V1.ExternalPayments` (typealias)
- `LithicContracts.API.V1.FinancialAccounts` (typealias)
- `LithicContracts.API.V1.Fraud` (typealias)
- `LithicContracts.API.V1.FundingEvents` (typealias)
- `LithicContracts.API.V1.Holds` (typealias)
- `LithicContracts.API.V1.Interface` (protocol)
- `LithicContracts.API.V1.IpRanges` (typealias)
- `LithicContracts.API.V1.ManagementOperations` (typealias)
- `LithicContracts.API.V1.NetworkPrograms` (typealias)
- `LithicContracts.API.V1.Payments` (typealias)
- `LithicContracts.API.V1.Reports` (typealias)
- `LithicContracts.API.V1.ResponderEndpoints` (typealias)
- `LithicContracts.API.V1.Simulate` (typealias)
- `LithicContracts.API.V1.Status` (typealias)
- `LithicContracts.API.V1.ThreeDsAuthentication` (typealias)
- `LithicContracts.API.V1.ThreeDsDecisioning` (typealias)
- `LithicContracts.API.V1.TokenizationDecisioning` (typealias)
- `LithicContracts.API.V1.Tokenizations` (typealias)
- `LithicContracts.API.V1.TransactionMonitoring` (typealias)
- `LithicContracts.API.V1.Transactions` (typealias)
- `LithicContracts.API.V1.Transfer` (typealias)
- `LithicContracts.API.V1.TransferLimits` (typealias)
- `LithicContracts.API.V2` (struct)
- `LithicContracts.API.V2.AuthRules` (struct)
- `LithicContracts.API.V2.AuthRules.Backtests` (struct)
- `LithicContracts.API.V2.AuthRules.Backtests.Interface` (protocol)
- `LithicContracts.API.V2.AuthRules.Backtests.Reply` (enum)
- `LithicContracts.API.V2.AuthRules.Backtests.Reply.Create` (struct)
- `LithicContracts.API.V2.AuthRules.Backtests.Reply.List` (struct)
- `LithicContracts.API.V2.AuthRules.Backtests.Request` (enum)
- `LithicContracts.API.V2.AuthRules.Backtests.Request.Create` (struct)
- `LithicContracts.API.V2.AuthRules.Backtests.Request.ListQuery` (struct)
- `LithicContracts.API.V2.AuthRules.Entities` (struct)
- `LithicContracts.API.V2.AuthRules.Entities.Interface` (protocol)
- `LithicContracts.API.V2.AuthRules.Entities.Request` (enum)
- `LithicContracts.API.V2.AuthRules.Entities.Request.Update` (struct)
- `LithicContracts.API.V2.AuthRules.Features` (struct)
- `LithicContracts.API.V2.AuthRules.Features.Interface` (protocol)
- `LithicContracts.API.V2.AuthRules.Features.Request` (enum)
- `LithicContracts.API.V2.AuthRules.Features.Request.GetQuery` (struct)
- `LithicContracts.API.V2.AuthRules.Interface` (protocol)
- `LithicContracts.API.V2.AuthRules.Reply` (enum)
- `LithicContracts.API.V2.AuthRules.Reply.List` (struct)
- `LithicContracts.API.V2.AuthRules.Report` (struct)
- `LithicContracts.API.V2.AuthRules.Report.Interface` (protocol)
- `LithicContracts.API.V2.AuthRules.Report.Request` (enum)
- `LithicContracts.API.V2.AuthRules.Report.Request.GetQuery` (struct)
- `LithicContracts.API.V2.AuthRules.Request` (enum)
- `LithicContracts.API.V2.AuthRules.Request.Draft` (struct)
- `LithicContracts.API.V2.AuthRules.Request.ListQuery` (struct)
- `LithicContracts.API.V2.AuthRules.Request.ListQuery.EventStream` (enum)
- `LithicContracts.API.V2.AuthRules.Request.ListQuery.EventStreams` (enum)
- `LithicContracts.API.V2.AuthRules.Request.ListQuery.Scope` (enum)
- `LithicContracts.API.V2.AuthRules.Request.Update` (struct)
- `LithicContracts.API.V2.AuthRules.Results` (struct)
- `LithicContracts.API.V2.AuthRules.Results.Interface` (protocol)
- `LithicContracts.API.V2.AuthRules.Results.Reply` (enum)
- `LithicContracts.API.V2.AuthRules.Results.Reply.List` (struct)
- `LithicContracts.API.V2.AuthRules.Results.Request` (enum)
- `LithicContracts.API.V2.AuthRules.Results.Request.ListQuery` (struct)
- `LithicContracts.API.V2.AuthRules.Versions` (struct)
- `LithicContracts.API.V2.AuthRules.Versions.Interface` (protocol)
- `LithicContracts.API.V2.AuthRules.Versions.Reply` (enum)
- `LithicContracts.API.V2.AuthRules.Versions.Reply.Get` (struct)
- `LithicContracts.API.V2.Disputes` (struct)
- `LithicContracts.API.V2.Disputes.Interface` (protocol)
- `LithicContracts.API.V2.Disputes.Request` (enum)
- `LithicContracts.API.V2.Disputes.Request.ListQuery` (struct)
- `LithicContracts.API.V2.Interface` (protocol)

### Lithic_Contracts_1

- `LithicContracts1` (enum)
- `LithicContracts1.V1` (enum)
- `LithicContracts1.V1.AccountHolders` (struct)
- `LithicContracts1.V1.AccountHolders.Documents` (struct)
- `LithicContracts1.V1.AccountHolders.Documents.Interface` (protocol)
- `LithicContracts1.V1.AccountHolders.Documents.Reply` (enum)
- `LithicContracts1.V1.AccountHolders.Documents.Reply.GetAccountHolderToken` (struct)
- `LithicContracts1.V1.AccountHolders.Documents.Request` (enum)
- `LithicContracts1.V1.AccountHolders.Documents.Request.Create` (struct)
- `LithicContracts1.V1.AccountHolders.Documents.Request.Create.DocumentType` (enum)
- `LithicContracts1.V1.AccountHolders.Entities` (struct)
- `LithicContracts1.V1.AccountHolders.Entities.Interface` (protocol)
- `LithicContracts1.V1.AccountHolders.Entities.Request` (enum)
- `LithicContracts1.V1.AccountHolders.Entities.Request.Create` (struct)
- `LithicContracts1.V1.AccountHolders.Entities.Request.Create.TypeValue` (enum)
- `LithicContracts1.V1.AccountHolders.Interface` (protocol)
- `LithicContracts1.V1.AccountHolders.Reply` (enum)
- `LithicContracts1.V1.AccountHolders.Reply.Create` (struct)
- `LithicContracts1.V1.AccountHolders.Reply.Create.Status` (enum)
- `LithicContracts1.V1.AccountHolders.Reply.Create.StatusReasons` (enum)
- `LithicContracts1.V1.AccountHolders.Reply.List` (struct)
- `LithicContracts1.V1.AccountHolders.Reply.Update` (enum)
- `LithicContracts1.V1.AccountHolders.Request` (enum)
- `LithicContracts1.V1.AccountHolders.Request.CreateBody` (enum)
- `LithicContracts1.V1.AccountHolders.Request.ListQuery` (struct)
- `LithicContracts1.V1.AccountHolders.Request.UpdateBody` (enum)
- `LithicContracts1.V1.Accounts` (struct)
- `LithicContracts1.V1.Accounts.Interface` (protocol)
- `LithicContracts1.V1.Accounts.Reply` (enum)
- `LithicContracts1.V1.Accounts.Reply.List` (struct)
- `LithicContracts1.V1.Accounts.Request` (enum)
- `LithicContracts1.V1.Accounts.Request.ListQuery` (struct)
- `LithicContracts1.V1.Accounts.Request.Update` (struct)
- `LithicContracts1.V1.Accounts.Request.Update.State` (enum)
- `LithicContracts1.V1.Accounts.Request.Update.Substatus` (enum)
- `LithicContracts1.V1.Accounts.Signals` (struct)
- `LithicContracts1.V1.Accounts.Signals.Interface` (protocol)
- `LithicContracts1.V1.Accounts.SpendLimits` (struct)
- `LithicContracts1.V1.Accounts.SpendLimits.Interface` (protocol)
- `LithicContracts1.V1.AuthStream` (struct)
- `LithicContracts1.V1.AuthStream.Interface` (protocol)
- `LithicContracts1.V1.AuthStream.Secret` (struct)
- `LithicContracts1.V1.AuthStream.Secret.Interface` (protocol)
- `LithicContracts1.V1.AuthStream.Secret.Reply` (enum)
- `LithicContracts1.V1.AuthStream.Secret.Reply.Get` (struct)
- `LithicContracts1.V1.AuthStream.Secret.Rotate` (struct)
- `LithicContracts1.V1.AuthStream.Secret.Rotate.Interface` (protocol)
- `LithicContracts1.V1.Balances` (struct)
- `LithicContracts1.V1.Balances.Interface` (protocol)
- `LithicContracts1.V1.Balances.Reply` (enum)
- `LithicContracts1.V1.Balances.Reply.List` (struct)
- `LithicContracts1.V1.Balances.Request` (enum)
- `LithicContracts1.V1.Balances.Request.ListQuery` (struct)
- `LithicContracts1.V1.Balances.Request.ListQuery.FinancialAccountType` (enum)
- `LithicContracts1.V1.BlockchainRecipients` (struct)
- `LithicContracts1.V1.BlockchainRecipients.Interface` (protocol)
- `LithicContracts1.V1.BlockchainRecipients.Request` (enum)
- `LithicContracts1.V1.BlockchainRecipients.Request.Create` (struct)
- `LithicContracts1.V1.BlockchainRecipients.Request.Create.OwnerType` (enum)
- `LithicContracts1.V1.CardAuthorizations` (struct)
- `LithicContracts1.V1.CardAuthorizations.Interface` (protocol)
- `LithicContracts1.V1.CardAuthorizations.Request` (enum)
- `LithicContracts1.V1.CardAuthorizations.Request.ChallengeResponse` (struct)
- `LithicContracts1.V1.CardAuthorizations.Request.ChallengeResponse.Response` (enum)
- `LithicContracts1.V1.CardBulkOrders` (struct)
- `LithicContracts1.V1.CardBulkOrders.Interface` (protocol)
- `LithicContracts1.V1.CardBulkOrders.Reply` (enum)
- `LithicContracts1.V1.CardBulkOrders.Reply.List` (struct)
- `LithicContracts1.V1.CardBulkOrders.Request` (enum)
- `LithicContracts1.V1.CardBulkOrders.Request.Create` (struct)
- `LithicContracts1.V1.CardBulkOrders.Request.Create.ShippingMethod` (enum)
- `LithicContracts1.V1.CardBulkOrders.Request.ListQuery` (struct)
- `LithicContracts1.V1.CardBulkOrders.Request.Update` (struct)
- `LithicContracts1.V1.CardBulkOrders.Request.Update.Status` (enum)
- `LithicContracts1.V1.CardPrograms` (struct)
- `LithicContracts1.V1.CardPrograms.Interface` (protocol)
- `LithicContracts1.V1.CardPrograms.Reply` (enum)
- `LithicContracts1.V1.CardPrograms.Reply.List` (struct)
- `LithicContracts1.V1.CardPrograms.Request` (enum)
- `LithicContracts1.V1.CardPrograms.Request.ListQuery` (struct)
- `LithicContracts1.V1.Cards` (struct)
- `LithicContracts1.V1.Cards.Balances` (struct)
- `LithicContracts1.V1.Cards.Balances.Interface` (protocol)
- `LithicContracts1.V1.Cards.Balances.Reply` (enum)
- `LithicContracts1.V1.Cards.Balances.Reply.List` (struct)
- `LithicContracts1.V1.Cards.Balances.Request` (enum)
- `LithicContracts1.V1.Cards.Balances.Request.ListQuery` (struct)
- `LithicContracts1.V1.Cards.FinancialTransactions` (struct)
- `LithicContracts1.V1.Cards.FinancialTransactions.Interface` (protocol)
- `LithicContracts1.V1.Cards.FinancialTransactions.Reply` (enum)
- `LithicContracts1.V1.Cards.FinancialTransactions.Reply.List` (struct)
- `LithicContracts1.V1.Cards.FinancialTransactions.Request` (enum)
- `LithicContracts1.V1.Cards.FinancialTransactions.Request.ListQuery` (struct)
- `LithicContracts1.V1.Cards.FinancialTransactions.Request.ListQuery.Category` (enum)
- `LithicContracts1.V1.Cards.FinancialTransactions.Request.ListQuery.Result` (enum)
- `LithicContracts1.V1.Cards.FinancialTransactions.Request.ListQuery.Status` (enum)
- `LithicContracts1.V1.Cards.Interface` (protocol)
- `LithicContracts1.V1.Cards.Reply` (enum)
- `LithicContracts1.V1.Cards.Reply.List` (struct)
- `LithicContracts1.V1.Cards.Reply.Provision` (struct)
- `LithicContracts1.V1.Cards.Reply.Provision.ProvisioningPayload` (enum)
- `LithicContracts1.V1.Cards.Reply.Provision.ProvisioningPayload.Object` (struct)
- `LithicContracts1.V1.Cards.Request` (enum)
- `LithicContracts1.V1.Cards.Request.ConvertPhysical` (struct)
- `LithicContracts1.V1.Cards.Request.ConvertPhysical.ShippingMethod` (enum)
- `LithicContracts1.V1.Cards.Request.Create` (struct)
- `LithicContracts1.V1.Cards.Request.Create.ReplacementSubstatus` (enum)
- `LithicContracts1.V1.Cards.Request.Create.ShippingMethod` (enum)
- `LithicContracts1.V1.Cards.Request.Create.SpendLimitDuration` (enum)
- `LithicContracts1.V1.Cards.Request.Create.State` (enum)
- `LithicContracts1.V1.Cards.Request.Create.TypeValue` (enum)
- `LithicContracts1.V1.Cards.Request.CreateHeaders` (struct)
- `LithicContracts1.V1.Cards.Request.CreateHeaders.Values` (struct)
- `LithicContracts1.V1.Cards.Request.EmbedValue` (struct)
- `LithicContracts1.V1.Cards.Request.EmbedValue.TypeValue` (enum)
- `LithicContracts1.V1.Cards.Request.ListQuery` (struct)
- `LithicContracts1.V1.Cards.Request.ListQuery.State` (enum)
- `LithicContracts1.V1.Cards.Request.Provision` (struct)
- `LithicContracts1.V1.Cards.Request.Provision.DigitalWallet` (enum)
- `LithicContracts1.V1.Cards.Request.ReassignAccount` (struct)
- `LithicContracts1.V1.Cards.Request.Reissue` (struct)
- `LithicContracts1.V1.Cards.Request.Reissue.ShippingMethod` (enum)
- `LithicContracts1.V1.Cards.Request.Renew` (struct)
- `LithicContracts1.V1.Cards.Request.Renew.ShippingMethod` (enum)
- `LithicContracts1.V1.Cards.Request.Tokenizations` (struct)
- `LithicContracts1.V1.Cards.Request.Tokenizations.TypeValue` (enum)
- `LithicContracts1.V1.Cards.Request.Update` (struct)
- `LithicContracts1.V1.Cards.Request.Update.SpendLimitDuration` (enum)
- `LithicContracts1.V1.Cards.Request.Update.State` (enum)
- `LithicContracts1.V1.Cards.Request.Update.Substatus` (enum)
- `LithicContracts1.V1.Cards.Request.WebProvision` (struct)
- `LithicContracts1.V1.Cards.Request.WebProvision.DigitalWallet` (enum)
- `LithicContracts1.V1.Cards.SearchByPan` (struct)
- `LithicContracts1.V1.Cards.SearchByPan.Interface` (protocol)
- `LithicContracts1.V1.Cards.SearchByPan.Request` (enum)
- `LithicContracts1.V1.Cards.SearchByPan.Request.Create` (struct)
- `LithicContracts1.V1.Cards.Signals` (struct)
- `LithicContracts1.V1.Cards.Signals.Interface` (protocol)
- `LithicContracts1.V1.Cards.SpendLimits` (struct)
- `LithicContracts1.V1.Cards.SpendLimits.Interface` (protocol)
- `LithicContracts1.V1.Cards.WithPan` (struct)
- `LithicContracts1.V1.Cards.WithPan.Interface` (protocol)
- `LithicContracts1.V1.Cards.WithPan.Request` (enum)
- `LithicContracts1.V1.Cards.WithPan.Request.Create` (struct)
- `LithicContracts1.V1.Cards.WithPan.Request.Create.ReplacementSubstatus` (enum)
- `LithicContracts1.V1.Cards.WithPan.Request.Create.ShippingMethod` (enum)
- `LithicContracts1.V1.Cards.WithPan.Request.Create.SpendLimitDuration` (enum)
- `LithicContracts1.V1.Cards.WithPan.Request.Create.State` (enum)
- `LithicContracts1.V1.Cards.WithPan.Request.Create.TypeValue` (enum)
- `LithicContracts1.V1.Cards.WithPan.Request.CreateHeaders` (struct)
- `LithicContracts1.V1.Cards.WithPan.Request.CreateHeaders.Values` (struct)
- `LithicContracts1.V1.Cards.WithPan.Request.CreateQuery` (struct)
- `LithicContracts1.V1.Cards.WithPan.Request.GetQuery` (struct)
- `LithicContracts1.V1.CreditProducts` (struct)
- `LithicContracts1.V1.CreditProducts.ExtendedCredit` (struct)
- `LithicContracts1.V1.CreditProducts.ExtendedCredit.Interface` (protocol)
- `LithicContracts1.V1.CreditProducts.Interface` (protocol)
- `LithicContracts1.V1.CreditProducts.PrimeRates` (struct)
- `LithicContracts1.V1.CreditProducts.PrimeRates.Interface` (protocol)
- `LithicContracts1.V1.CreditProducts.PrimeRates.Request` (enum)
- `LithicContracts1.V1.CreditProducts.PrimeRates.Request.Create` (struct)
- `LithicContracts1.V1.CreditProducts.PrimeRates.Request.ListQuery` (struct)
- `LithicContracts1.V1.DigitalCardArt` (struct)
- `LithicContracts1.V1.DigitalCardArt.Interface` (protocol)
- `LithicContracts1.V1.DigitalCardArt.Reply` (enum)
- `LithicContracts1.V1.DigitalCardArt.Reply.List` (struct)
- `LithicContracts1.V1.DigitalCardArt.Request` (enum)
- `LithicContracts1.V1.DigitalCardArt.Request.ListQuery` (struct)
- `LithicContracts1.V1.Disputes` (struct)
- `LithicContracts1.V1.Disputes.Evidences` (struct)
- `LithicContracts1.V1.Disputes.Evidences.Interface` (protocol)
- `LithicContracts1.V1.Disputes.Evidences.Reply` (enum)
- `LithicContracts1.V1.Disputes.Evidences.Reply.List` (struct)
- `LithicContracts1.V1.Disputes.Evidences.Request` (enum)
- `LithicContracts1.V1.Disputes.Evidences.Request.Create` (struct)
- `LithicContracts1.V1.Disputes.Evidences.Request.ListQuery` (struct)
- `LithicContracts1.V1.Disputes.Interface` (protocol)
- `LithicContracts1.V1.Disputes.Reply` (enum)
- `LithicContracts1.V1.Disputes.Reply.List` (struct)
- `LithicContracts1.V1.Disputes.Request` (enum)
- `LithicContracts1.V1.Disputes.Request.Create` (struct)
- `LithicContracts1.V1.Disputes.Request.Create.Reason` (enum)
- `LithicContracts1.V1.Disputes.Request.ListQuery` (struct)
- `LithicContracts1.V1.Disputes.Request.ListQuery.Status` (enum)
- `LithicContracts1.V1.Disputes.Request.Update` (struct)
- `LithicContracts1.V1.Disputes.Request.Update.Reason` (enum)
- `LithicContracts1.V1.EmbedValue` (struct)
- `LithicContracts1.V1.EmbedValue.Card` (struct)
- `LithicContracts1.V1.EmbedValue.Card.Interface` (protocol)
- `LithicContracts1.V1.EmbedValue.Card.Request` (enum)
- `LithicContracts1.V1.EmbedValue.Card.Request.GetQuery` (struct)
- `LithicContracts1.V1.EmbedValue.Interface` (protocol)
- `LithicContracts1.V1.EmbedValue.Request` (enum)
- `LithicContracts1.V1.EmbedValue.Request.GetQuery` (struct)
- `LithicContracts1.V1.EmbedValue.Request.GetQuery.TypeValue` (enum)
- `LithicContracts1.V1.EventSubscriptions` (struct)
- `LithicContracts1.V1.EventSubscriptions.Attempts` (struct)
- `LithicContracts1.V1.EventSubscriptions.Attempts.Interface` (protocol)
- `LithicContracts1.V1.EventSubscriptions.Attempts.Reply` (enum)
- `LithicContracts1.V1.EventSubscriptions.Attempts.Reply.List` (struct)
- `LithicContracts1.V1.EventSubscriptions.Attempts.Request` (enum)
- `LithicContracts1.V1.EventSubscriptions.Attempts.Request.ListQuery` (struct)
- `LithicContracts1.V1.EventSubscriptions.Attempts.Request.ListQuery.Status` (enum)
- `LithicContracts1.V1.EventSubscriptions.Interface` (protocol)
- `LithicContracts1.V1.EventSubscriptions.Reply` (enum)
- `LithicContracts1.V1.EventSubscriptions.Reply.List` (struct)
- `LithicContracts1.V1.EventSubscriptions.Request` (enum)
- `LithicContracts1.V1.EventSubscriptions.Request.Create` (struct)
- `LithicContracts1.V1.EventSubscriptions.Request.Create.EventTypes` (enum)
- `LithicContracts1.V1.EventSubscriptions.Request.ListQuery` (struct)
- `LithicContracts1.V1.EventSubscriptions.Request.RecoverQuery` (struct)
- `LithicContracts1.V1.EventSubscriptions.Request.ReplayMissingQuery` (struct)
- `LithicContracts1.V1.EventSubscriptions.Request.Update` (struct)
- `LithicContracts1.V1.EventSubscriptions.Request.Update.EventTypes` (enum)
- `LithicContracts1.V1.EventSubscriptions.Secret` (struct)
- `LithicContracts1.V1.EventSubscriptions.Secret.Interface` (protocol)
- `LithicContracts1.V1.EventSubscriptions.Secret.Reply` (enum)
- `LithicContracts1.V1.EventSubscriptions.Secret.Reply.Get` (struct)
- `LithicContracts1.V1.EventSubscriptions.Secret.Rotate` (struct)
- `LithicContracts1.V1.EventSubscriptions.Secret.Rotate.Interface` (protocol)
- `LithicContracts1.V1.Events` (struct)
- `LithicContracts1.V1.Events.Attempts` (struct)
- `LithicContracts1.V1.Events.Attempts.Interface` (protocol)
- `LithicContracts1.V1.Events.Attempts.Reply` (enum)
- `LithicContracts1.V1.Events.Attempts.Reply.List` (struct)
- `LithicContracts1.V1.Events.Attempts.Request` (enum)
- `LithicContracts1.V1.Events.Attempts.Request.ListQuery` (struct)
- `LithicContracts1.V1.Events.Attempts.Request.ListQuery.Status` (enum)
- `LithicContracts1.V1.Events.EventSubscriptions` (struct)
- `LithicContracts1.V1.Events.EventSubscriptions.Interface` (protocol)
- `LithicContracts1.V1.Events.Interface` (protocol)
- `LithicContracts1.V1.Events.Reply` (enum)
- `LithicContracts1.V1.Events.Reply.List` (struct)
- `LithicContracts1.V1.Events.Request` (enum)
- `LithicContracts1.V1.Events.Request.ListQuery` (struct)
- `LithicContracts1.V1.Events.Request.ListQuery.EventTypes` (enum)
- `LithicContracts1.V1.ExternalBankAccounts` (struct)
- `LithicContracts1.V1.ExternalBankAccounts.Interface` (protocol)
- `LithicContracts1.V1.ExternalBankAccounts.Request` (enum)
- `LithicContracts1.V1.ExternalBankAccounts.Request.CreateBody` (enum)
- `LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery` (struct)
- `LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.AccountTypes` (enum)
- `LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.OwnerTypes` (enum)
- `LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.States` (enum)
- `LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.VerificationStates` (enum)
- `LithicContracts1.V1.ExternalBankAccounts.Request.MicroDeposits` (struct)
- `LithicContracts1.V1.ExternalBankAccounts.Request.RetryMicroDeposits` (struct)
- `LithicContracts1.V1.ExternalBankAccounts.Request.RetryPrenote` (struct)
- `LithicContracts1.V1.ExternalBankAccounts.Request.SetVerificationMethod` (struct)
- `LithicContracts1.V1.ExternalBankAccounts.Request.SetVerificationMethod.VerificationMethod` (enum)
- `LithicContracts1.V1.ExternalBankAccounts.Request.Update` (struct)
- `LithicContracts1.V1.ExternalBankAccounts.Request.Update.OwnerType` (enum)
- `LithicContracts1.V1.ExternalBankAccounts.Request.Update.TypeValue` (enum)
- `LithicContracts1.V1.Fraud` (struct)
- `LithicContracts1.V1.Fraud.Interface` (protocol)
- `LithicContracts1.V1.Fraud.Transactions` (struct)
- `LithicContracts1.V1.Fraud.Transactions.Interface` (protocol)
- `LithicContracts1.V1.Fraud.Transactions.Request` (enum)
- `LithicContracts1.V1.Fraud.Transactions.Request.Update` (struct)
- `LithicContracts1.V1.Fraud.Transactions.Request.Update.FraudStatus` (enum)
- `LithicContracts1.V1.Fraud.Transactions.Request.Update.FraudType` (enum)
- `LithicContracts1.V1.Transactions` (struct)
- `LithicContracts1.V1.Transactions.EnhancedCommercialData` (struct)
- `LithicContracts1.V1.Transactions.EnhancedCommercialData.Interface` (protocol)
- `LithicContracts1.V1.Transactions.Events` (struct)
- `LithicContracts1.V1.Transactions.Events.EnhancedCommercialData` (struct)
- `LithicContracts1.V1.Transactions.Events.EnhancedCommercialData.Interface` (protocol)
- `LithicContracts1.V1.Transactions.Events.Interface` (protocol)
- `LithicContracts1.V1.Transactions.Interface` (protocol)
- `LithicContracts1.V1.Transactions.Request` (enum)
- `LithicContracts1.V1.Transactions.Request.ListQuery` (struct)
- `LithicContracts1.V1.Transactions.Request.ListQuery.Result` (enum)
- `LithicContracts1.V1.Transactions.Request.ListQuery.Status` (enum)
- `LithicContracts1.V1.Transactions.Request.Route` (struct)

### Lithic_Contracts_2

- `LithicContracts2` (enum)
- `LithicContracts2.V1` (enum)
- `LithicContracts2.V1.AccountActivity` (struct)
- `LithicContracts2.V1.AccountActivity.Interface` (protocol)
- `LithicContracts2.V1.AccountActivity.Request` (enum)
- `LithicContracts2.V1.AccountActivity.Request.ListQuery` (struct)
- `LithicContracts2.V1.AccountActivity.Request.ListQuery.Category` (enum)
- `LithicContracts2.V1.AccountActivity.Request.ListQuery.Result` (enum)
- `LithicContracts2.V1.AccountActivity.Request.ListQuery.Status` (enum)
- `LithicContracts2.V1.BookTransfers` (struct)
- `LithicContracts2.V1.BookTransfers.Interface` (protocol)
- `LithicContracts2.V1.BookTransfers.Reply` (enum)
- `LithicContracts2.V1.BookTransfers.Reply.List` (struct)
- `LithicContracts2.V1.BookTransfers.Request` (enum)
- `LithicContracts2.V1.BookTransfers.Request.Create` (struct)
- `LithicContracts2.V1.BookTransfers.Request.Create.Category` (enum)
- `LithicContracts2.V1.BookTransfers.Request.Create.OnClosedAccount` (enum)
- `LithicContracts2.V1.BookTransfers.Request.Create.TypeValue` (enum)
- `LithicContracts2.V1.BookTransfers.Request.ListQuery` (struct)
- `LithicContracts2.V1.BookTransfers.Request.ListQuery.Category` (enum)
- `LithicContracts2.V1.BookTransfers.Request.ListQuery.Result` (enum)
- `LithicContracts2.V1.BookTransfers.Request.ListQuery.Status` (enum)
- `LithicContracts2.V1.BookTransfers.Request.Retry` (struct)
- `LithicContracts2.V1.BookTransfers.Request.Reverse` (struct)
- `LithicContracts2.V1.FinancialAccounts` (struct)
- `LithicContracts2.V1.FinancialAccounts.Balances` (struct)
- `LithicContracts2.V1.FinancialAccounts.Balances.Interface` (protocol)
- `LithicContracts2.V1.FinancialAccounts.Balances.Reply` (enum)
- `LithicContracts2.V1.FinancialAccounts.Balances.Reply.List` (struct)
- `LithicContracts2.V1.FinancialAccounts.Balances.Request` (enum)
- `LithicContracts2.V1.FinancialAccounts.Balances.Request.ListQuery` (struct)
- `LithicContracts2.V1.FinancialAccounts.CreditConfiguration` (struct)
- `LithicContracts2.V1.FinancialAccounts.CreditConfiguration.Interface` (protocol)
- `LithicContracts2.V1.FinancialAccounts.CreditConfiguration.Request` (enum)
- `LithicContracts2.V1.FinancialAccounts.CreditConfiguration.Request.Update` (struct)
- `LithicContracts2.V1.FinancialAccounts.FinancialTransactions` (struct)
- `LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Interface` (protocol)
- `LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Reply` (enum)
- `LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Reply.List` (struct)
- `LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request` (enum)
- `LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery` (struct)
- `LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery.Category` (enum)
- `LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery.Result` (enum)
- `LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery.Status` (enum)
- `LithicContracts2.V1.FinancialAccounts.Holds` (struct)
- `LithicContracts2.V1.FinancialAccounts.Holds.Interface` (protocol)
- `LithicContracts2.V1.FinancialAccounts.Holds.Request` (enum)
- `LithicContracts2.V1.FinancialAccounts.Holds.Request.Create` (struct)
- `LithicContracts2.V1.FinancialAccounts.Holds.Request.ListQuery` (struct)
- `LithicContracts2.V1.FinancialAccounts.Holds.Request.ListQuery.Status` (enum)
- `LithicContracts2.V1.FinancialAccounts.InstallmentPlans` (struct)
- `LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Interface` (protocol)
- `LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Request` (enum)
- `LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Request.ListQuery` (struct)
- `LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Request.ListQuery.State` (enum)
- `LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements` (struct)
- `LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements.Interface` (protocol)
- `LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements.Request` (enum)
- `LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements.Request.ListQuery` (struct)
- `LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements.Request.ListQuery.State` (enum)
- `LithicContracts2.V1.FinancialAccounts.InterestTierSchedule` (struct)
- `LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Interface` (protocol)
- `LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Request` (enum)
- `LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Request.Create` (struct)
- `LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Request.ListQuery` (struct)
- `LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Request.Replace` (struct)
- `LithicContracts2.V1.FinancialAccounts.Interface` (protocol)
- `LithicContracts2.V1.FinancialAccounts.LoanTapeConfiguration` (struct)
- `LithicContracts2.V1.FinancialAccounts.LoanTapeConfiguration.Interface` (protocol)
- `LithicContracts2.V1.FinancialAccounts.LoanTapes` (struct)
- `LithicContracts2.V1.FinancialAccounts.LoanTapes.Interface` (protocol)
- `LithicContracts2.V1.FinancialAccounts.LoanTapes.Request` (enum)
- `LithicContracts2.V1.FinancialAccounts.LoanTapes.Request.ListQuery` (struct)
- `LithicContracts2.V1.FinancialAccounts.OpenToBuy` (struct)
- `LithicContracts2.V1.FinancialAccounts.OpenToBuy.Interface` (protocol)
- `LithicContracts2.V1.FinancialAccounts.Request` (enum)
- `LithicContracts2.V1.FinancialAccounts.Request.Create` (struct)
- `LithicContracts2.V1.FinancialAccounts.Request.Create.TypeValue` (enum)
- `LithicContracts2.V1.FinancialAccounts.Request.CreateHeaders` (struct)
- `LithicContracts2.V1.FinancialAccounts.Request.CreateHeaders.Values` (struct)
- `LithicContracts2.V1.FinancialAccounts.Request.ListQuery` (struct)
- `LithicContracts2.V1.FinancialAccounts.Request.ListQuery.TypeValue` (enum)
- `LithicContracts2.V1.FinancialAccounts.Request.RegisterAccountNumber` (struct)
- `LithicContracts2.V1.FinancialAccounts.Request.Update` (struct)
- `LithicContracts2.V1.FinancialAccounts.Request.UpdateStatus` (struct)
- `LithicContracts2.V1.FinancialAccounts.Request.UpdateStatus.Status` (enum)
- `LithicContracts2.V1.FinancialAccounts.Request.UpdateStatus.Substatus` (enum)
- `LithicContracts2.V1.FinancialAccounts.Statements` (struct)
- `LithicContracts2.V1.FinancialAccounts.Statements.Interface` (protocol)
- `LithicContracts2.V1.FinancialAccounts.Statements.LineItems` (struct)
- `LithicContracts2.V1.FinancialAccounts.Statements.LineItems.Interface` (protocol)
- `LithicContracts2.V1.FinancialAccounts.Statements.LineItems.Request` (enum)
- `LithicContracts2.V1.FinancialAccounts.Statements.LineItems.Request.ListQuery` (struct)
- `LithicContracts2.V1.FinancialAccounts.Statements.Request` (enum)
- `LithicContracts2.V1.FinancialAccounts.Statements.Request.ListQuery` (struct)
- `LithicContracts2.V1.Holds` (struct)
- `LithicContracts2.V1.Holds.Interface` (protocol)
- `LithicContracts2.V1.Holds.Request` (enum)
- `LithicContracts2.V1.Holds.Request.Void` (struct)
- `LithicContracts2.V1.IpRanges` (struct)
- `LithicContracts2.V1.IpRanges.Interface` (protocol)
- `LithicContracts2.V1.IpRanges.Reply` (enum)
- `LithicContracts2.V1.IpRanges.Reply.Get` (struct)
- `LithicContracts2.V1.Payments` (struct)
- `LithicContracts2.V1.Payments.Interface` (protocol)
- `LithicContracts2.V1.Payments.Reply` (enum)
- `LithicContracts2.V1.Payments.Reply.List` (struct)
- `LithicContracts2.V1.Payments.Request` (enum)
- `LithicContracts2.V1.Payments.Request.Create` (struct)
- `LithicContracts2.V1.Payments.Request.Create.Hold` (struct)
- `LithicContracts2.V1.Payments.Request.Create.Method` (enum)
- `LithicContracts2.V1.Payments.Request.Create.TypeValue` (enum)
- `LithicContracts2.V1.Payments.Request.ListQuery` (struct)
- `LithicContracts2.V1.Payments.Request.ListQuery.Category` (enum)
- `LithicContracts2.V1.Payments.Request.ListQuery.Result` (enum)
- `LithicContracts2.V1.Payments.Request.ListQuery.Status` (enum)
- `LithicContracts2.V1.Payments.Request.Retry` (struct)
- `LithicContracts2.V1.Payments.Request.Retry.Method` (enum)
- `LithicContracts2.V1.Payments.Request.Return` (struct)
- `LithicContracts2.V1.Payments.Stablecoin` (struct)
- `LithicContracts2.V1.Payments.Stablecoin.Interface` (protocol)
- `LithicContracts2.V1.Payments.Stablecoin.Request` (enum)
- `LithicContracts2.V1.Payments.Stablecoin.Request.Create` (struct)
- `LithicContracts2.V1.Payments.Stablecoin.Request.Create.Hold` (struct)
- `LithicContracts2.V1.Payments.Stablecoin.Request.Create.TypeValue` (enum)
- `LithicContracts2.V1.Reports` (struct)
- `LithicContracts2.V1.Reports.Interface` (protocol)
- `LithicContracts2.V1.Reports.Settlement` (struct)
- `LithicContracts2.V1.Reports.Settlement.Details` (struct)
- `LithicContracts2.V1.Reports.Settlement.Details.Interface` (protocol)
- `LithicContracts2.V1.Reports.Settlement.Details.Reply` (enum)
- `LithicContracts2.V1.Reports.Settlement.Details.Reply.List` (struct)
- `LithicContracts2.V1.Reports.Settlement.Details.Request` (enum)
- `LithicContracts2.V1.Reports.Settlement.Details.Request.ListQuery` (struct)
- `LithicContracts2.V1.Reports.Settlement.Interface` (protocol)
- `LithicContracts2.V1.Reports.Settlement.NetworkTotals` (struct)
- `LithicContracts2.V1.Reports.Settlement.NetworkTotals.Interface` (protocol)
- `LithicContracts2.V1.Reports.Settlement.NetworkTotals.Request` (enum)
- `LithicContracts2.V1.Reports.Settlement.NetworkTotals.Request.ListQuery` (struct)
- `LithicContracts2.V1.Reports.Settlement.NetworkTotals.Request.ListQuery.Network` (enum)
- `LithicContracts2.V1.Reports.Settlement.Summary` (struct)
- `LithicContracts2.V1.Reports.Settlement.Summary.Interface` (protocol)
- `LithicContracts2.V1.ResponderEndpoints` (struct)
- `LithicContracts2.V1.ResponderEndpoints.Interface` (protocol)
- `LithicContracts2.V1.ResponderEndpoints.Reply` (enum)
- `LithicContracts2.V1.ResponderEndpoints.Reply.Create` (struct)
- `LithicContracts2.V1.ResponderEndpoints.Reply.Get` (struct)
- `LithicContracts2.V1.ResponderEndpoints.Request` (enum)
- `LithicContracts2.V1.ResponderEndpoints.Request.Create` (struct)
- `LithicContracts2.V1.ResponderEndpoints.Request.Create.TypeValue` (enum)
- `LithicContracts2.V1.ResponderEndpoints.Request.DeleteQuery` (struct)
- `LithicContracts2.V1.ResponderEndpoints.Request.DeleteQuery.TypeValue` (enum)
- `LithicContracts2.V1.ResponderEndpoints.Request.GetQuery` (struct)
- `LithicContracts2.V1.ResponderEndpoints.Request.GetQuery.TypeValue` (enum)
- `LithicContracts2.V1.Simulate` (struct)
- `LithicContracts2.V1.Simulate.AccountHolders` (struct)
- `LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview` (struct)
- `LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Interface` (protocol)
- `LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Request` (enum)
- `LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Request.Create` (struct)
- `LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Request.Create.Status` (enum)
- `LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Request.Create.StatusReason` (enum)
- `LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview` (struct)
- `LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Interface` (protocol)
- `LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Request` (enum)
- `LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Request.Create` (struct)
- `LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Request.Create.Status` (enum)
- `LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Request.Create.StatusReasons` (enum)
- `LithicContracts2.V1.Simulate.AccountHolders.Interface` (protocol)
- `LithicContracts2.V1.Simulate.AuthorizationAdvice` (struct)
- `LithicContracts2.V1.Simulate.AuthorizationAdvice.Interface` (protocol)
- `LithicContracts2.V1.Simulate.AuthorizationAdvice.Reply` (enum)
- `LithicContracts2.V1.Simulate.AuthorizationAdvice.Reply.Create` (struct)
- `LithicContracts2.V1.Simulate.AuthorizationAdvice.Request` (enum)
- `LithicContracts2.V1.Simulate.AuthorizationAdvice.Request.Create` (struct)
- `LithicContracts2.V1.Simulate.Authorize` (struct)
- `LithicContracts2.V1.Simulate.Authorize.Interface` (protocol)
- `LithicContracts2.V1.Simulate.Authorize.Reply` (enum)
- `LithicContracts2.V1.Simulate.Authorize.Reply.Create` (struct)
- `LithicContracts2.V1.Simulate.Authorize.Request` (enum)
- `LithicContracts2.V1.Simulate.Authorize.Request.Create` (struct)
- `LithicContracts2.V1.Simulate.Authorize.Request.Create.Status` (enum)
- `LithicContracts2.V1.Simulate.Clearing` (struct)
- `LithicContracts2.V1.Simulate.Clearing.Interface` (protocol)
- `LithicContracts2.V1.Simulate.Clearing.Reply` (enum)
- `LithicContracts2.V1.Simulate.Clearing.Reply.Create` (struct)
- `LithicContracts2.V1.Simulate.Clearing.Request` (enum)
- `LithicContracts2.V1.Simulate.Clearing.Request.Create` (struct)
- `LithicContracts2.V1.Simulate.CreditAuthorizationAdvice` (struct)
- `LithicContracts2.V1.Simulate.CreditAuthorizationAdvice.Interface` (protocol)
- `LithicContracts2.V1.Simulate.CreditAuthorizationAdvice.Reply` (enum)
- `LithicContracts2.V1.Simulate.CreditAuthorizationAdvice.Reply.Create` (struct)
- `LithicContracts2.V1.Simulate.CreditAuthorizationAdvice.Request` (enum)
- `LithicContracts2.V1.Simulate.CreditAuthorizationAdvice.Request.Create` (struct)
- `LithicContracts2.V1.Simulate.EventSubscriptions` (struct)
- `LithicContracts2.V1.Simulate.EventSubscriptions.Interface` (protocol)
- `LithicContracts2.V1.Simulate.EventSubscriptions.Request` (enum)
- `LithicContracts2.V1.Simulate.EventSubscriptions.Request.SendExample` (struct)
- `LithicContracts2.V1.Simulate.EventSubscriptions.Request.SendExample.EventType` (enum)
- `LithicContracts2.V1.Simulate.Interface` (protocol)
- `LithicContracts2.V1.Simulate.Payments` (struct)
- `LithicContracts2.V1.Simulate.Payments.Interface` (protocol)
- `LithicContracts2.V1.Simulate.Payments.Receipt` (struct)
- `LithicContracts2.V1.Simulate.Payments.Receipt.Interface` (protocol)
- `LithicContracts2.V1.Simulate.Payments.Receipt.Request` (enum)
- `LithicContracts2.V1.Simulate.Payments.Receipt.Request.Create` (struct)
- `LithicContracts2.V1.Simulate.Payments.Receipt.Request.Create.ReceiptType` (enum)
- `LithicContracts2.V1.Simulate.Payments.Release` (struct)
- `LithicContracts2.V1.Simulate.Payments.Release.Interface` (protocol)
- `LithicContracts2.V1.Simulate.Payments.Release.Request` (enum)
- `LithicContracts2.V1.Simulate.Payments.Release.Request.Create` (struct)
- `LithicContracts2.V1.Simulate.Payments.Request` (enum)
- `LithicContracts2.V1.Simulate.Payments.Request.Action` (struct)
- `LithicContracts2.V1.Simulate.Payments.Request.Action.DeclineReason` (enum)
- `LithicContracts2.V1.Simulate.Payments.Request.Action.EventType` (enum)
- `LithicContracts2.V1.Simulate.Payments.Return` (struct)
- `LithicContracts2.V1.Simulate.Payments.Return.Interface` (protocol)
- `LithicContracts2.V1.Simulate.Payments.Return.Request` (enum)
- `LithicContracts2.V1.Simulate.Payments.Return.Request.Create` (struct)
- `LithicContracts2.V1.Simulate.Return` (struct)
- `LithicContracts2.V1.Simulate.Return.Interface` (protocol)
- `LithicContracts2.V1.Simulate.Return.Reply` (enum)
- `LithicContracts2.V1.Simulate.Return.Reply.Create` (struct)
- `LithicContracts2.V1.Simulate.Return.Request` (enum)
- `LithicContracts2.V1.Simulate.Return.Request.Create` (struct)
- `LithicContracts2.V1.Simulate.ReturnReversal` (struct)
- `LithicContracts2.V1.Simulate.ReturnReversal.Interface` (protocol)
- `LithicContracts2.V1.Simulate.ReturnReversal.Reply` (enum)
- `LithicContracts2.V1.Simulate.ReturnReversal.Reply.Create` (struct)
- `LithicContracts2.V1.Simulate.ReturnReversal.Request` (enum)
- `LithicContracts2.V1.Simulate.ReturnReversal.Request.Create` (struct)
- `LithicContracts2.V1.Simulate.Tokenizations` (struct)
- `LithicContracts2.V1.Simulate.Tokenizations.Interface` (protocol)
- `LithicContracts2.V1.Simulate.Tokenizations.Request` (enum)
- `LithicContracts2.V1.Simulate.Tokenizations.Request.Create` (struct)
- `LithicContracts2.V1.Simulate.Tokenizations.Request.Create.TokenizationSource` (enum)
- `LithicContracts2.V1.Simulate.Tokenizations.Request.Create.WalletRecommendedDecision` (enum)
- `LithicContracts2.V1.Simulate.Void` (struct)
- `LithicContracts2.V1.Simulate.Void.Interface` (protocol)
- `LithicContracts2.V1.Simulate.Void.Reply` (enum)
- `LithicContracts2.V1.Simulate.Void.Reply.Create` (struct)
- `LithicContracts2.V1.Simulate.Void.Request` (enum)
- `LithicContracts2.V1.Simulate.Void.Request.Create` (struct)
- `LithicContracts2.V1.Simulate.Void.Request.Create.TypeValue` (enum)
- `LithicContracts2.V1.Status` (struct)
- `LithicContracts2.V1.Status.Interface` (protocol)
- `LithicContracts2.V1.Status.Reply` (enum)
- `LithicContracts2.V1.Status.Reply.Get` (struct)
- `LithicContracts2.V1.ThreeDsAuthentication` (struct)
- `LithicContracts2.V1.ThreeDsAuthentication.Interface` (protocol)
- `LithicContracts2.V1.ThreeDsAuthentication.Simulate` (struct)
- `LithicContracts2.V1.ThreeDsAuthentication.Simulate.Interface` (protocol)
- `LithicContracts2.V1.ThreeDsAuthentication.Simulate.Reply` (enum)
- `LithicContracts2.V1.ThreeDsAuthentication.Simulate.Reply.Create` (struct)
- `LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request` (enum)
- `LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create` (struct)
- `LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create.CardExpiryCheck` (enum)
- `LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create.Merchant` (struct)
- `LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create.Transaction` (struct)
- `LithicContracts2.V1.ThreeDsDecisioning` (struct)
- `LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse` (struct)
- `LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse.Interface` (protocol)
- `LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse.Request` (enum)
- `LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse.Request.Create` (struct)
- `LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse.Request.Create.ChallengeResponse` (enum)
- `LithicContracts2.V1.ThreeDsDecisioning.Interface` (protocol)
- `LithicContracts2.V1.ThreeDsDecisioning.Secret` (struct)
- `LithicContracts2.V1.ThreeDsDecisioning.Secret.Interface` (protocol)
- `LithicContracts2.V1.ThreeDsDecisioning.Secret.Reply` (enum)
- `LithicContracts2.V1.ThreeDsDecisioning.Secret.Reply.Get` (struct)
- `LithicContracts2.V1.ThreeDsDecisioning.Secret.Rotate` (struct)
- `LithicContracts2.V1.ThreeDsDecisioning.Secret.Rotate.Interface` (protocol)
- `LithicContracts2.V1.ThreeDsDecisioning.Simulate` (struct)
- `LithicContracts2.V1.ThreeDsDecisioning.Simulate.EnterOtp` (struct)
- `LithicContracts2.V1.ThreeDsDecisioning.Simulate.EnterOtp.Interface` (protocol)
- `LithicContracts2.V1.ThreeDsDecisioning.Simulate.EnterOtp.Request` (enum)
- `LithicContracts2.V1.ThreeDsDecisioning.Simulate.EnterOtp.Request.Create` (struct)
- `LithicContracts2.V1.ThreeDsDecisioning.Simulate.Interface` (protocol)
- `LithicContracts2.V1.TokenizationDecisioning` (struct)
- `LithicContracts2.V1.TokenizationDecisioning.Interface` (protocol)
- `LithicContracts2.V1.TokenizationDecisioning.Secret` (struct)
- `LithicContracts2.V1.TokenizationDecisioning.Secret.Interface` (protocol)
- `LithicContracts2.V1.TokenizationDecisioning.Secret.Reply` (enum)
- `LithicContracts2.V1.TokenizationDecisioning.Secret.Reply.Get` (struct)
- `LithicContracts2.V1.TokenizationDecisioning.Secret.Rotate` (struct)
- `LithicContracts2.V1.TokenizationDecisioning.Secret.Rotate.Interface` (protocol)
- `LithicContracts2.V1.TokenizationDecisioning.Secret.Rotate.Reply` (enum)
- `LithicContracts2.V1.TokenizationDecisioning.Secret.Rotate.Reply.Create` (struct)
- `LithicContracts2.V1.Tokenizations` (struct)
- `LithicContracts2.V1.Tokenizations.Interface` (protocol)
- `LithicContracts2.V1.Tokenizations.Reply` (enum)
- `LithicContracts2.V1.Tokenizations.Reply.List` (struct)
- `LithicContracts2.V1.Tokenizations.Request` (enum)
- `LithicContracts2.V1.Tokenizations.Request.ListQuery` (struct)
- `LithicContracts2.V1.Tokenizations.Request.ListQuery.TokenizationChannel` (enum)
- `LithicContracts2.V1.Tokenizations.Request.PaymentCredentials` (struct)
- `LithicContracts2.V1.Tokenizations.Request.PaymentCredentials.TypeValue` (enum)
- `LithicContracts2.V1.Tokenizations.Request.ResendActivationCode` (struct)
- `LithicContracts2.V1.Tokenizations.Request.ResendActivationCode.ActivationMethodType` (enum)
- `LithicContracts2.V1.Tokenizations.Request.SelectTfaMethod` (struct)
- `LithicContracts2.V1.Tokenizations.Request.SelectTfaMethod.Method` (enum)
- `LithicContracts2.V1.Tokenizations.Request.SubmitTfa` (struct)
- `LithicContracts2.V1.Tokenizations.Request.UpdateDigitalCardArt` (struct)
- `LithicContracts2.V1.TransactionMonitoring` (struct)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue` (struct)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity` (struct)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity.Interface` (protocol)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity.Reply` (enum)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity.Reply.List` (struct)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity.Request` (enum)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity.Request.ListQuery` (struct)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Cards` (struct)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Cards.Interface` (protocol)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments` (struct)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Interface` (protocol)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Request` (enum)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Request.Create` (struct)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Request.Update` (struct)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Files` (struct)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Interface` (protocol)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Reply` (enum)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Reply.List` (struct)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Request` (enum)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Request.Create` (struct)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Request.ListQuery` (struct)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Interface` (protocol)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Reply` (enum)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Reply.List` (struct)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Request` (enum)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.ListQuery` (struct)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.ListQuery.SortBy` (enum)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.ListQuery.Status` (enum)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.Update` (struct)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.Update.Priority` (enum)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.Update.Status` (enum)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Transactions` (struct)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Transactions.Interface` (protocol)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Transactions.Reply` (enum)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Transactions.Reply.List` (struct)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Transactions.Request` (enum)
- `LithicContracts2.V1.TransactionMonitoring.CasesValue.Transactions.Request.ListQuery` (struct)
- `LithicContracts2.V1.TransactionMonitoring.Interface` (protocol)
- `LithicContracts2.V1.TransactionMonitoring.Queues` (struct)
- `LithicContracts2.V1.TransactionMonitoring.Queues.Interface` (protocol)
- `LithicContracts2.V1.TransactionMonitoring.Queues.Reply` (enum)
- `LithicContracts2.V1.TransactionMonitoring.Queues.Reply.List` (struct)
- `LithicContracts2.V1.TransactionMonitoring.Queues.Request` (enum)
- `LithicContracts2.V1.TransactionMonitoring.Queues.Request.Create` (struct)
- `LithicContracts2.V1.TransactionMonitoring.Queues.Request.ListQuery` (struct)
- `LithicContracts2.V1.TransactionMonitoring.Queues.Request.Update` (struct)
- `LithicContracts2.V1.Transfer` (struct)
- `LithicContracts2.V1.Transfer.Interface` (protocol)
- `LithicContracts2.V1.Transfer.Request` (enum)
- `LithicContracts2.V1.Transfer.Request.Create` (struct)
- `LithicContracts2.V1.TransferLimits` (struct)
- `LithicContracts2.V1.TransferLimits.Interface` (protocol)
- `LithicContracts2.V1.TransferLimits.Request` (enum)
- `LithicContracts2.V1.TransferLimits.Request.ListQuery` (struct)

### Lithic_Contracts_3

- `LithicContracts3` (enum)
- `LithicContracts3.V1` (enum)
- `LithicContracts3.V1.ExternalPayments` (struct)
- `LithicContracts3.V1.ExternalPayments.Interface` (protocol)
- `LithicContracts3.V1.ExternalPayments.Request` (enum)
- `LithicContracts3.V1.ExternalPayments.Request.Cancel` (struct)
- `LithicContracts3.V1.ExternalPayments.Request.Create` (struct)
- `LithicContracts3.V1.ExternalPayments.Request.Create.Category` (enum)
- `LithicContracts3.V1.ExternalPayments.Request.Create.PaymentType` (enum)
- `LithicContracts3.V1.ExternalPayments.Request.Create.ProgressTo` (enum)
- `LithicContracts3.V1.ExternalPayments.Request.ListQuery` (struct)
- `LithicContracts3.V1.ExternalPayments.Request.ListQuery.Category` (enum)
- `LithicContracts3.V1.ExternalPayments.Request.ListQuery.Result` (enum)
- `LithicContracts3.V1.ExternalPayments.Request.ListQuery.Status` (enum)
- `LithicContracts3.V1.ExternalPayments.Request.Release` (struct)
- `LithicContracts3.V1.ExternalPayments.Request.Reverse` (struct)
- `LithicContracts3.V1.ExternalPayments.Request.Settle` (struct)
- `LithicContracts3.V1.ExternalPayments.Request.Settle.ProgressTo` (enum)
- `LithicContracts3.V1.FundingEvents` (struct)
- `LithicContracts3.V1.FundingEvents.Details` (struct)
- `LithicContracts3.V1.FundingEvents.Details.Interface` (protocol)
- `LithicContracts3.V1.FundingEvents.Interface` (protocol)
- `LithicContracts3.V1.FundingEvents.Request` (enum)
- `LithicContracts3.V1.FundingEvents.Request.ListQuery` (struct)
- `LithicContracts3.V1.ManagementOperations` (struct)
- `LithicContracts3.V1.ManagementOperations.Interface` (protocol)
- `LithicContracts3.V1.ManagementOperations.Request` (enum)
- `LithicContracts3.V1.ManagementOperations.Request.Create` (struct)
- `LithicContracts3.V1.ManagementOperations.Request.Create.Category` (enum)
- `LithicContracts3.V1.ManagementOperations.Request.Create.Direction` (enum)
- `LithicContracts3.V1.ManagementOperations.Request.Create.EventType` (enum)
- `LithicContracts3.V1.ManagementOperations.Request.Create.OnClosedAccount` (enum)
- `LithicContracts3.V1.ManagementOperations.Request.ListQuery` (struct)
- `LithicContracts3.V1.ManagementOperations.Request.ListQuery.Category` (enum)
- `LithicContracts3.V1.ManagementOperations.Request.ListQuery.Status` (enum)
- `LithicContracts3.V1.ManagementOperations.Request.Reverse` (struct)
- `LithicContracts3.V1.NetworkPrograms` (struct)
- `LithicContracts3.V1.NetworkPrograms.Interface` (protocol)
- `LithicContracts3.V1.NetworkPrograms.Reply` (enum)
- `LithicContracts3.V1.NetworkPrograms.Reply.List` (struct)
- `LithicContracts3.V1.NetworkPrograms.Request` (enum)
- `LithicContracts3.V1.NetworkPrograms.Request.ListQuery` (struct)

### Lithic_Test_Support

- `LithicContracts.API.Laws` (enum)

### Lithic_Types

- `Lithic.Failure` (enum)
- `Lithic.Failure.Explanation` (struct)
- `Lithic.Failure.Refusal` (struct)
- `Lithic.Failure.Refusal.Body` (typealias)
- `Lithic.Failure.Refusal.Buffer` (typealias)
- `Lithic.Failure.Refusal.Failure` (typealias)
- `Lithic.Failure.Refusal.Input` (typealias)
- `Lithic.Failure.Refusal.Output` (typealias)
- `Lithic.InstallmentPlansResponse` (struct)

### Lithic_Types_1

- `Lithic` (enum)
- `Lithic.AccountConfiguration` (struct)
- `Lithic.AccountConfiguration.AccountHolder` (struct)
- `Lithic.AccountConfiguration.SpendLimit` (struct)
- `Lithic.AccountConfiguration.State` (enum)
- `Lithic.AccountConfiguration.Substatus` (enum)
- `Lithic.AccountHolderVerificationApplication` (struct)
- `Lithic.AccountHolderVerificationApplication.Status` (enum)
- `Lithic.AccountHolderVerificationApplication.StatusReasons` (enum)
- `Lithic.AccountSpendLimits` (struct)
- `Lithic.AccountSpendLimits.AvailableSpendLimit` (struct)
- `Lithic.AccountSpendLimits.SpendLimit` (struct)
- `Lithic.AccountSpendLimits.SpendVelocity` (struct)
- `Lithic.AchAction` (enum)
- `Lithic.AchAction.ApproveActionAch` (struct)
- `Lithic.AchAction.ApproveActionAch.TypeValue` (enum)
- `Lithic.AchAction.ReturnAction` (struct)
- `Lithic.AchAction.ReturnAction.Code` (enum)
- `Lithic.AchAction.ReturnAction.TypeValue` (enum)
- `Lithic.AchMethodAttributes` (struct)
- `Lithic.AchMethodAttributes.SecCode` (enum)
- `Lithic.AchPaymentUpdateAction` (enum)
- `Lithic.AchPaymentUpdateAction.CreateCaseAction` (struct)
- `Lithic.AchPaymentUpdateAction.CreateCaseAction.Scope` (enum)
- `Lithic.AchPaymentUpdateAction.CreateCaseAction.TypeValue` (enum)
- `Lithic.AchPaymentUpdateAction.TagAction` (struct)
- `Lithic.AchPaymentUpdateAction.TagAction.TypeValue` (enum)
- `Lithic.Address` (struct)
- `Lithic.AddressPatch` (struct)
- `Lithic.Alternatives` (struct)
- `Lithic.Alternatives.Buffer` (typealias)
- `Lithic.Alternatives.Failure` (typealias)
- `Lithic.Alternatives.Input` (typealias)
- `Lithic.AmountDue` (struct)
- `Lithic.AmountTotals` (struct)
- `Lithic.AuthRuleAccountEntity` (struct)
- `Lithic.AuthRuleAccountEntity.TypeValue` (enum)
- `Lithic.AuthRuleBusinessAccountEntity` (struct)
- `Lithic.AuthRuleBusinessAccountEntity.TypeValue` (enum)
- `Lithic.AuthRuleCardEntity` (struct)
- `Lithic.AuthRuleCardEntity.TypeValue` (enum)
- `Lithic.AuthRuleCardTagEntity` (struct)
- `Lithic.AuthRuleCardTagEntity.TypeValue` (enum)
- `Lithic.AuthRuleProgramEntity` (struct)
- `Lithic.AuthRuleProgramEntity.TypeValue` (enum)
- `Lithic.AuthRuleResult` (struct)
- `Lithic.AuthRuleResult.Actions` (enum)
- `Lithic.AuthRuleResult.Actions.AchActionList` (struct)
- `Lithic.AuthRuleResult.Actions.AchActionList.Code` (enum)
- `Lithic.AuthRuleResult.Actions.AchActionList.TypeValue` (enum)
- `Lithic.AuthRuleResult.Actions.AchPaymentUpdateActionList` (struct)
- `Lithic.AuthRuleResult.Actions.AchPaymentUpdateActionList.Scope` (enum)
- `Lithic.AuthRuleResult.Actions.AchPaymentUpdateActionList.TypeValue` (enum)
- `Lithic.AuthRuleResult.Actions.CardTransactionUpdateActionList` (struct)
- `Lithic.AuthRuleResult.Actions.CardTransactionUpdateActionList.Scope` (enum)
- `Lithic.AuthRuleResult.Actions.CardTransactionUpdateActionList.TypeValue` (enum)
- `Lithic.AuthRuleResult.Actions.ResultAsaFallbackAuthorizationActionList` (struct)
- `Lithic.AuthRuleResult.Actions.ResultAsaFallbackAuthorizationActionList.Code` (enum)
- `Lithic.AuthRuleResult.Actions.ResultAsaFallbackAuthorizationActionList.TypeValue` (enum)
- `Lithic.AuthRuleResult.Actions.ResultAuthentication3DsActionList` (struct)
- `Lithic.AuthRuleResult.Actions.ResultAuthentication3DsActionList.TypeValue` (enum)
- `Lithic.AuthRuleResult.Actions.ResultAuthorizationActionList` (struct)
- `Lithic.AuthRuleResult.Actions.ResultAuthorizationActionList.Code` (enum)
- `Lithic.AuthRuleResult.Actions.ResultAuthorizationActionList.TypeValue` (enum)
- `Lithic.AuthRuleResult.Actions.TokenizationActionList` (struct)
- `Lithic.AuthRuleResult.Actions.TokenizationActionList.Reason` (enum)
- `Lithic.AuthRuleResult.Actions.TokenizationActionList.TypeValue` (enum)
- `Lithic.AuthRuleResult.EventStream` (enum)
- `Lithic.AuthRuleResult.Mode` (enum)
- `Lithic.Authentication` (struct)
- `Lithic.Authentication.AccountType` (enum)
- `Lithic.Authentication.AdditionalData` (struct)
- `Lithic.Authentication.AdditionalData.NetworkDecision` (enum)
- `Lithic.Authentication.App` (struct)
- `Lithic.Authentication.AuthenticationRequestType` (enum)
- `Lithic.Authentication.AuthenticationResult` (enum)
- `Lithic.Authentication.Browser` (struct)
- `Lithic.Authentication.Browser.Ip` (enum)
- `Lithic.Authentication.CardExpiryCheck` (enum)
- `Lithic.Authentication.Cardholder` (struct)
- `Lithic.Authentication.Cardholder.AddressOnFileMatch` (enum)
- `Lithic.Authentication.Cardholder.BillingAddress` (struct)
- `Lithic.Authentication.Cardholder.ShippingAddress` (struct)
- `Lithic.Authentication.ChallengeMetadata` (struct)
- `Lithic.Authentication.ChallengeMetadata.MethodType` (enum)
- `Lithic.Authentication.ChallengeMetadata.Status` (enum)
- `Lithic.Authentication.ChallengeOrchestratedBy` (enum)
- `Lithic.Authentication.Channel` (enum)
- `Lithic.Authentication.DecisionMadeBy` (enum)
- `Lithic.Authentication.Merchant` (struct)
- `Lithic.Authentication.Merchant.RiskIndicator` (struct)
- `Lithic.Authentication.Merchant.RiskIndicator.DeliveryTimeFrame` (enum)
- `Lithic.Authentication.Merchant.RiskIndicator.OrderAvailability` (enum)
- `Lithic.Authentication.Merchant.RiskIndicator.ReorderItems` (enum)
- `Lithic.Authentication.Merchant.RiskIndicator.ShippingMethod` (enum)
- `Lithic.Authentication.MessageCategory` (enum)
- `Lithic.Authentication.Psd2Context` (struct)
- `Lithic.Authentication.Psd2Context.AcquirerExemption` (enum)
- `Lithic.Authentication.Psd2Context.LithicExemptionValidation` (enum)
- `Lithic.Authentication.ThreeDsRequestorChallengeIndicator` (enum)
- `Lithic.Authentication.ThreeRiRequestType` (enum)
- `Lithic.Authentication.Transaction` (struct)
- `Lithic.Authentication.Transaction.TypeValue` (enum)
- `Lithic.AutoCollectionConfigurationRequest` (struct)
- `Lithic.AutoCollectionConfigurationResponse` (struct)
- `Lithic.Avs` (struct)
- `Lithic.BacktestSimulationParameters` (struct)
- `Lithic.BacktestStats` (struct)
- `Lithic.BacktestStats.Examples` (struct)
- `Lithic.BacktestStats.Examples.Decision` (enum)
- `Lithic.Balance` (struct)
- `Lithic.Balance.FinancialAccountType` (enum)
- `Lithic.BalanceDetails` (struct)
- `Lithic.BlockchainRecipient` (struct)
- `Lithic.BlockchainRecipient.OwnerType` (enum)
- `Lithic.BlockchainRecipient.State` (enum)
- `Lithic.BlockchainRecipient.VerificationState` (enum)
- `Lithic.BookTransferEvent` (struct)
- `Lithic.BookTransferEvent.DetailedResults` (enum)
- `Lithic.BookTransferEvent.Result` (enum)
- `Lithic.BookTransferEvent.TypeValue` (enum)
- `Lithic.BulkOrderResponse` (struct)
- `Lithic.BulkOrderResponse.ShippingMethod` (enum)
- `Lithic.BulkOrderResponse.Status` (enum)
- `Lithic.CardCaseTransaction` (struct)
- `Lithic.CardCaseTransaction.Category` (enum)
- `Lithic.CardProgram` (struct)
- `Lithic.CardSpendLimits` (struct)
- `Lithic.CardSpendLimits.AvailableSpendLimit` (struct)
- `Lithic.CardSpendLimits.SpendLimit` (struct)
- `Lithic.CardSpendLimits.SpendVelocity` (struct)
- `Lithic.CardTransactionUpdateAction` (enum)
- `Lithic.CardTransactionUpdateAction.CreateCaseAction` (struct)
- `Lithic.CardTransactionUpdateAction.CreateCaseAction.Scope` (enum)
- `Lithic.CardTransactionUpdateAction.CreateCaseAction.TypeValue` (enum)
- `Lithic.CardTransactionUpdateAction.TagAction` (struct)
- `Lithic.CardTransactionUpdateAction.TagAction.TypeValue` (enum)
- `Lithic.CardholderAuthentication` (struct)
- `Lithic.CardholderAuthentication.AuthenticationMethod` (enum)
- `Lithic.CardholderAuthentication.AuthenticationResult` (enum)
- `Lithic.CardholderAuthentication.DecisionMadeBy` (enum)
- `Lithic.CardholderAuthentication.LiabilityShift` (enum)
- `Lithic.CardholderLiabilityEventData` (struct)
- `Lithic.CardholderLiabilityEventData.Action` (enum)
- `Lithic.Carrier` (struct)
- `Lithic.CaseActivity` (struct)
- `Lithic.CaseActivity.EntryType` (enum)
- `Lithic.CaseCard` (struct)
- `Lithic.CaseEntity` (struct)
- `Lithic.CaseEntity.EntityType` (enum)
- `Lithic.CategoryBalances` (struct)
- `Lithic.CategoryDetails` (struct)
- `Lithic.ConditionalValue` (enum)
- `Lithic.ConditionalValue.Any` (enum)
- `Lithic.DigitalCardArt` (struct)
- `Lithic.DigitalCardArt.Network` (enum)
- `Lithic.DisputeEvidence` (struct)
- `Lithic.DisputeEvidence.UploadStatus` (enum)
- `Lithic.DisputeTransactionSeries` (struct)
- `Lithic.DisputeTransactionSeries.TypeValue` (enum)
- `Lithic.DisputeV1` (struct)
- `Lithic.DisputeV1.Reason` (enum)
- `Lithic.DisputeV1.ResolutionReason` (enum)
- `Lithic.DisputeV1.Status` (enum)
- `Lithic.Document` (struct)
- `Lithic.Document.DocumentType` (enum)
- `Lithic.Document.RequiredDocumentUploads` (struct)
- `Lithic.Document.RequiredDocumentUploads.ImageType` (enum)
- `Lithic.Document.RequiredDocumentUploads.Status` (enum)
- `Lithic.Document.RequiredDocumentUploads.StatusReasons` (enum)
- `Lithic.EmbedSessionResponse` (struct)
- `Lithic.EntityAddress` (struct)
- `Lithic.Event` (struct)
- `Lithic.Event.EventType` (enum)
- `Lithic.EventSubscription` (struct)
- `Lithic.EventSubscription.EventTypes` (enum)
- `Lithic.ExtendedCredit` (struct)
- `Lithic.ExternalBankAccountAddress` (struct)
- `Lithic.ExternalPaymentEvent` (struct)
- `Lithic.ExternalPaymentEvent.DetailedResults` (enum)
- `Lithic.ExternalPaymentEvent.Result` (enum)
- `Lithic.ExternalPaymentEvent.TypeValue` (enum)
- `Lithic.ExternalResource` (struct)
- `Lithic.ExternalResource.ExternalResourceType` (enum)
- `Lithic.FinancialAccountBalance` (struct)
- `Lithic.FinancialAccountBalance.TypeValue` (enum)
- `Lithic.FinancialAccountState` (struct)
- `Lithic.FinancialAccountState.Status` (enum)
- `Lithic.FinancialAccountState.Substatus` (enum)
- `Lithic.FinancialEvent` (struct)
- `Lithic.FinancialEvent.Result` (enum)
- `Lithic.FinancialEvent.TypeValue` (enum)
- `Lithic.FinancialEventData` (struct)
- `Lithic.FinancialEventData.Polarity` (enum)
- `Lithic.FinancialEventData.Stage` (enum)
- `Lithic.FraudReportResponse` (struct)
- `Lithic.FraudReportResponse.FraudStatus` (enum)
- `Lithic.FraudReportResponse.FraudType` (enum)
- `Lithic.FuelData` (struct)
- `Lithic.FuelData.TypeValue` (enum)
- `Lithic.FuelData.UnitOfMeasure` (enum)
- `Lithic.FundingAccount` (struct)
- `Lithic.FundingAccount.State` (enum)
- `Lithic.FundingAccount.TypeValue` (enum)
- `Lithic.FundingEventDetailsResponse` (struct)
- `Lithic.FundingEventSettlement` (struct)
- `Lithic.GoogleWebPushProvisioningResponse` (struct)
- `Lithic.HoldAdjustmentAction` (struct)
- `Lithic.HoldAdjustmentAction.Mode` (enum)
- `Lithic.HoldAdjustmentAction.TypeValue` (enum)
- `Lithic.HoldEvent` (struct)
- `Lithic.HoldEvent.DetailedResults` (enum)
- `Lithic.HoldEvent.Result` (enum)
- `Lithic.HoldEvent.TypeValue` (enum)
- `Lithic.InterestRate` (struct)
- `Lithic.Joined` (struct)
- `Lithic.Joined.Fields` (struct)
- `Lithic.Joined.Fields.Buffer` (typealias)
- `Lithic.Joined.Fields.Failure` (typealias)
- `Lithic.Joined.Fields.Input` (typealias)
- `Lithic.Joined.Fields.Output` (typealias)
- `Lithic.LiabilityAllocation` (struct)
- `Lithic.LimitWithProgress` (struct)
- `Lithic.LineItem` (struct)
- `Lithic.LoanTapeRebuildConfiguration` (struct)
- `Lithic.ManagementOperationEvent` (struct)
- `Lithic.ManagementOperationEvent.DetailedResults` (enum)
- `Lithic.ManagementOperationEvent.Result` (enum)
- `Lithic.ManagementOperationEvent.TypeValue` (enum)
- `Lithic.MastercardNetworkSpecificData` (struct)
- `Lithic.MastercardNetworkSpecificData.OnBehalfServiceResult` (struct)
- `Lithic.Merchant` (struct)
- `Lithic.MerchantLockParameters` (struct)
- `Lithic.MerchantLockParameters.Merchants` (struct)
- `Lithic.MessageAttempt` (struct)
- `Lithic.MessageAttempt.Status` (enum)
- `Lithic.NetworkInfo` (struct)
- `Lithic.NetworkInfo.Acquirer` (struct)
- `Lithic.NetworkInfo.Amex` (struct)
- `Lithic.NetworkInfo.Mastercard` (struct)
- `Lithic.NetworkInfo.Visa` (struct)
- `Lithic.NetworkProgram` (struct)
- `Lithic.NetworkTotal` (struct)
- `Lithic.NetworkTotal.Amounts` (struct)
- `Lithic.NetworkTotal.Network` (enum)
- `Lithic.OpenToBuySummary` (struct)
- `Lithic.PaymentCaseTransaction` (struct)
- `Lithic.PaymentCaseTransaction.Category` (enum)
- `Lithic.PaymentCredentials` (struct)
- `Lithic.PaymentCredentialsDevice` (struct)
- `Lithic.PaymentCredentialsMandate` (struct)
- `Lithic.PaymentCredentialsMandate.Frequency` (enum)
- `Lithic.PaymentCredentialsMandate.Merchant` (struct)
- `Lithic.PaymentCredentialsMandateResponse` (struct)
- `Lithic.PaymentCredentialsMandateResponse.Frequency` (enum)
- `Lithic.PaymentCredentialsMandateResponse.Merchant` (struct)
- `Lithic.PaymentCredentialsMandateResponse.Status` (enum)
- `Lithic.PaymentEvent` (struct)
- `Lithic.PaymentEvent.DetailedResults` (enum)
- `Lithic.PaymentEvent.Result` (enum)
- `Lithic.PaymentEvent.TypeValue` (enum)
- `Lithic.PaymentMethodRequestAttributes` (struct)
- `Lithic.PaymentMethodRequestAttributes.SecCode` (enum)
- `Lithic.PaymentVelocityFilters` (struct)
- `Lithic.PaymentVelocityFilters.IncludePaymentTypes` (enum)
- `Lithic.PaymentVelocityFilters.IncludePolarities` (enum)
- `Lithic.PaymentVelocityFilters.IncludeStatuses` (enum)
- `Lithic.PaymentVelocityFilters.Result` (enum)
- `Lithic.PayoffDetails` (struct)
- `Lithic.PosEntryMode` (struct)
- `Lithic.PosEntryMode.Card` (enum)
- `Lithic.PosEntryMode.Cardholder` (enum)
- `Lithic.PosEntryMode.Pan` (enum)
- `Lithic.PosTerminal` (struct)
- `Lithic.PosTerminal.Operator` (enum)
- `Lithic.PosTerminal.PinCapability` (enum)
- `Lithic.PosTerminal.TypeValue` (enum)
- `Lithic.Queue` (struct)
- `Lithic.Queue.CaseCounts` (struct)
- `Lithic.RelatedAccountTokens` (struct)
- `Lithic.RequiredDocument` (struct)
- `Lithic.ResultAuthentication3DsAction` (struct)
- `Lithic.ResultAuthentication3DsAction.TypeValue` (enum)
- `Lithic.ResultAuthorizationAction` (enum)
- `Lithic.ResultAuthorizationAction.ChallengeActionAuthorization` (struct)
- `Lithic.ResultAuthorizationAction.ChallengeActionAuthorization.TypeValue` (enum)
- `Lithic.ResultAuthorizationAction.DeclineActionAuthorization` (struct)
- `Lithic.ResultAuthorizationAction.DeclineActionAuthorization.Code` (enum)
- `Lithic.ResultAuthorizationAction.DeclineActionAuthorization.TypeValue` (enum)
- `Lithic.RuleResult` (struct)
- `Lithic.RuleResult.Result` (enum)
- `Lithic.RuleResult.Result.Choice` (enum)
- `Lithic.RuleResult.Result.DetailedResult` (enum)
- `Lithic.SelectTfaMethodResponse` (struct)
- `Lithic.ServiceLocation` (struct)
- `Lithic.SettlementDetail` (struct)
- `Lithic.SettlementDetail.Network` (enum)
- `Lithic.SettlementDetail.OtherFeesDetails` (struct)
- `Lithic.SettlementDetail.TypeValue` (enum)
- `Lithic.SettlementSummaryDetails` (struct)
- `Lithic.SettlementSummaryDetails.Network` (enum)
- `Lithic.ShippingAddress` (struct)
- `Lithic.SignalsResponse` (struct)
- `Lithic.SimulatePaymentResponse` (struct)
- `Lithic.SimulatePaymentResponse.Result` (enum)
- `Lithic.SpendVelocityFilters` (struct)
- `Lithic.SpendVelocityFilters.IncludePanEntryModes` (enum)
- `Lithic.StablecoinMethodAttributes` (struct)
- `Lithic.StatementLineItemResponse` (struct)
- `Lithic.StatementLineItemResponse.Category` (enum)
- `Lithic.StatementLineItemResponse.EventType` (enum)
- `Lithic.StatementTotals` (struct)
- `Lithic.SubmitTfaResponse` (struct)
- `Lithic.TaxData` (struct)
- `Lithic.TaxData.Exempt` (enum)
- `Lithic.TfaMethod` (struct)
- `Lithic.TfaMethod.Method` (enum)
- `Lithic.TierScheduleEntry` (struct)
- `Lithic.TokenInfo` (struct)
- `Lithic.TokenInfo.WalletType` (enum)
- `Lithic.TokenizationAction` (enum)
- `Lithic.TokenizationAction.DeclineActionTokenization` (struct)
- `Lithic.TokenizationAction.DeclineActionTokenization.Reason` (enum)
- `Lithic.TokenizationAction.DeclineActionTokenization.TypeValue` (enum)
- `Lithic.TokenizationAction.RequireTfaAction` (struct)
- `Lithic.TokenizationAction.RequireTfaAction.Reason` (enum)
- `Lithic.TokenizationAction.RequireTfaAction.TypeValue` (enum)
- `Lithic.TokenizationRuleResult` (struct)
- `Lithic.TokenizationRuleResult.Result` (enum)
- `Lithic.TransactionAmounts` (struct)
- `Lithic.TransactionAmounts.Cardholder` (struct)
- `Lithic.TransactionAmounts.Hold` (struct)
- `Lithic.TransactionAmounts.Merchant` (struct)
- `Lithic.TransactionAmounts.Settlement` (struct)
- `Lithic.TransactionEventAmounts` (struct)
- `Lithic.TransactionEventAmounts.Cardholder` (struct)
- `Lithic.TransactionEventAmounts.Merchant` (struct)
- `Lithic.TransactionEventAmounts.Settlement` (struct)
- `Lithic.TransactionMerchant` (struct)
- `Lithic.TransactionSeries` (struct)
- `Lithic.UploadConstraints` (struct)
- `Lithic.VelocityLimitFilters` (struct)
- `Lithic.VelocityLimitFilters.IncludePanEntryModes` (enum)
- `Lithic.VelocityLimitPeriod` (enum)
- `Lithic.VelocityLimitPeriod.FixedWindowDay` (struct)
- `Lithic.VelocityLimitPeriod.FixedWindowDay.TypeValue` (enum)
- `Lithic.VelocityLimitPeriod.FixedWindowMonth` (struct)
- `Lithic.VelocityLimitPeriod.FixedWindowMonth.TypeValue` (enum)
- `Lithic.VelocityLimitPeriod.FixedWindowWeek` (struct)
- `Lithic.VelocityLimitPeriod.FixedWindowWeek.TypeValue` (enum)
- `Lithic.VelocityLimitPeriod.FixedWindowYear` (struct)
- `Lithic.VelocityLimitPeriod.FixedWindowYear.TypeValue` (enum)
- `Lithic.VelocityLimitPeriod.TrailingWindowObject` (struct)
- `Lithic.VelocityLimitPeriod.TrailingWindowObject.TypeValue` (enum)

### Lithic_Types_2

- `Lithic.AccountHolder` (struct)
- `Lithic.AccountHolder.ExemptionType` (enum)
- `Lithic.AccountHolder.Status` (enum)
- `Lithic.AccountHolder.StatusReasons` (enum)
- `Lithic.AccountHolder.UserType` (enum)
- `Lithic.AccountHolderBusinessResponse` (struct)
- `Lithic.AccountHolderIndividualResponse` (struct)
- `Lithic.AccountHolderResponse` (struct)
- `Lithic.AccountHolderResponse.ExemptionType` (enum)
- `Lithic.AccountHolderResponse.Status` (enum)
- `Lithic.AccountHolderResponse.StatusReasons` (enum)
- `Lithic.AccountHolderResponse.UserType` (enum)
- `Lithic.AccountStanding` (struct)
- `Lithic.AccountStanding.PeriodState` (enum)
- `Lithic.AppleWebPushProvisioningResponse` (struct)
- `Lithic.AuthRule` (struct)
- `Lithic.AuthRule.CurrentVersion` (struct)
- `Lithic.AuthRule.DraftVersion` (struct)
- `Lithic.AuthRule.DraftVersion.State` (enum)
- `Lithic.AuthRule.EventStream` (enum)
- `Lithic.AuthRule.State` (enum)
- `Lithic.AuthRule.TypeValue` (enum)
- `Lithic.AuthRuleEntities` (struct)
- `Lithic.AuthRuleEntitiesResponse` (struct)
- `Lithic.AuthRuleEntity` (enum)
- `Lithic.AuthRuleFeatureState` (struct)
- `Lithic.AuthRuleParameters` (enum)
- `Lithic.AuthRuleVersion` (struct)
- `Lithic.AuthRuleVersion.State` (enum)
- `Lithic.BacktestListItem` (struct)
- `Lithic.BacktestListItem.Status` (enum)
- `Lithic.BacktestResults` (struct)
- `Lithic.BacktestResults.Results` (struct)
- `Lithic.Balances` (struct)
- `Lithic.BankAccountApiResponse` (struct)
- `Lithic.BankAccountApiResponse.OwnerType` (enum)
- `Lithic.BankAccountApiResponse.State` (enum)
- `Lithic.BankAccountApiResponse.TypeValue` (enum)
- `Lithic.BankAccountApiResponse.VerificationMethod` (enum)
- `Lithic.BankAccountApiResponse.VerificationState` (enum)
- `Lithic.BankAccountsApiResponse` (struct)
- `Lithic.BankVerifiedCreateBankAccountApiRequest` (struct)
- `Lithic.BankVerifiedCreateBankAccountApiRequest.OwnerType` (enum)
- `Lithic.BankVerifiedCreateBankAccountApiRequest.TypeValue` (enum)
- `Lithic.BankVerifiedCreateBankAccountApiRequest.VerificationMethod` (enum)
- `Lithic.BaseCardTransaction` (struct)
- `Lithic.BaseCardTransaction.Family` (enum)
- `Lithic.BaseCardTransaction.Network` (enum)
- `Lithic.BaseCardTransaction.Result` (enum)
- `Lithic.BaseCardTransaction.Status` (enum)
- `Lithic.BaseTransactionResponse` (enum)
- `Lithic.BaseTransactionsResponse` (struct)
- `Lithic.BookTransferTransaction` (struct)
- `Lithic.BookTransferTransaction.Category` (enum)
- `Lithic.BookTransferTransaction.Family` (enum)
- `Lithic.BookTransferTransaction.Result` (enum)
- `Lithic.BookTransferTransaction.Status` (enum)
- `Lithic.BusinessEntity` (struct)
- `Lithic.CardTransaction` (struct)
- `Lithic.CardTransaction.Network` (enum)
- `Lithic.CardTransaction.Result` (enum)
- `Lithic.CardTransaction.Status` (enum)
- `Lithic.CardholderLiabilityEvent` (struct)
- `Lithic.CardholderLiabilityEvent.TypeValue` (enum)
- `Lithic.CaseTransaction` (enum)
- `Lithic.CommonData` (struct)
- `Lithic.Conditional3DsActionParameters` (struct)
- `Lithic.Conditional3DsActionParameters.Action` (enum)
- `Lithic.Conditional3DsActionParameters.Conditions` (struct)
- `Lithic.Conditional3DsActionParameters.Conditions.Attribute` (enum)
- `Lithic.Conditional3DsActionParameters.Conditions.Operation` (enum)
- `Lithic.ConditionalAchActionParameters` (struct)
- `Lithic.ConditionalAchActionParameters.Conditions` (struct)
- `Lithic.ConditionalAchActionParameters.Conditions.Attribute` (enum)
- `Lithic.ConditionalAchActionParameters.Conditions.Operation` (enum)
- `Lithic.ConditionalAchPaymentUpdateActionParameters` (struct)
- `Lithic.ConditionalAchPaymentUpdateActionParameters.Conditions` (struct)
- `Lithic.ConditionalAchPaymentUpdateActionParameters.Conditions.Attribute` (enum)
- `Lithic.ConditionalAchPaymentUpdateActionParameters.Conditions.Operation` (enum)
- `Lithic.ConditionalAuthorizationActionParameters` (struct)
- `Lithic.ConditionalAuthorizationActionParameters.Action` (enum)
- `Lithic.ConditionalAuthorizationActionParameters.Action.Choice` (enum)
- `Lithic.ConditionalAuthorizationActionParameters.Conditions` (struct)
- `Lithic.ConditionalAuthorizationActionParameters.Conditions.Attribute` (enum)
- `Lithic.ConditionalAuthorizationActionParameters.Conditions.Operation` (enum)
- `Lithic.ConditionalAuthorizationActionParameters.Conditions.Parameters` (struct)
- `Lithic.ConditionalAuthorizationActionParameters.Conditions.Parameters.Interval` (enum)
- `Lithic.ConditionalAuthorizationActionParameters.Conditions.Parameters.Scope` (enum)
- `Lithic.ConditionalAuthorizationActionParameters.Conditions.Parameters.Unit` (enum)
- `Lithic.ConditionalCardTransactionUpdateActionParameters` (struct)
- `Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions` (struct)
- `Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Attribute` (enum)
- `Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Operation` (enum)
- `Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Parameters` (struct)
- `Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Parameters.Interval` (enum)
- `Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Parameters.Scope` (enum)
- `Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Parameters.Unit` (enum)
- `Lithic.ConditionalTokenizationActionParameters` (struct)
- `Lithic.ConditionalTokenizationActionParameters.Conditions` (struct)
- `Lithic.ConditionalTokenizationActionParameters.Conditions.Attribute` (enum)
- `Lithic.ConditionalTokenizationActionParameters.Conditions.Operation` (enum)
- `Lithic.CreateAuthRuleRequest` (enum)
- `Lithic.CreateAuthRuleRequest.AccountLevelRule` (struct)
- `Lithic.CreateAuthRuleRequest.AccountLevelRule.EventStream` (enum)
- `Lithic.CreateAuthRuleRequest.AccountLevelRule.TypeValue` (enum)
- `Lithic.CreateAuthRuleRequest.CardLevelRule` (struct)
- `Lithic.CreateAuthRuleRequest.CardLevelRule.EventStream` (enum)
- `Lithic.CreateAuthRuleRequest.CardLevelRule.TypeValue` (enum)
- `Lithic.CreateAuthRuleRequest.ProgramLevelRule` (struct)
- `Lithic.CreateAuthRuleRequest.ProgramLevelRule.EventStream` (enum)
- `Lithic.CreateAuthRuleRequest.ProgramLevelRule.TypeValue` (enum)
- `Lithic.CreateAuthRuleRequest.Rule` (struct)
- `Lithic.CreateAuthRuleRequest.Rule.EventStream` (enum)
- `Lithic.CreateAuthRuleRequest.Rule.TypeValue` (enum)
- `Lithic.CreateEntityResponse` (struct)
- `Lithic.CreateEntityResponse.Status` (enum)
- `Lithic.CreateEntityResponse.StatusReasons` (enum)
- `Lithic.CreatePaymentCredentialsResponse` (struct)
- `Lithic.CreatePaymentCredentialsResponse.Status` (enum)
- `Lithic.CreatePaymentCredentialsResponse.TypeValue` (enum)
- `Lithic.DirectionalLimits` (struct)
- `Lithic.Dispute` (struct)
- `Lithic.Dispute.Disposition` (enum)
- `Lithic.Dispute.Network` (enum)
- `Lithic.Dispute.Status` (enum)
- `Lithic.DisputeEvent` (enum)
- `Lithic.DisputeFinancialEvent` (struct)
- `Lithic.DisputeFinancialEvent.TypeValue` (enum)
- `Lithic.DisputesResponse` (struct)
- `Lithic.EnhancedData` (struct)
- `Lithic.EnhancedDataListResponse` (struct)
- `Lithic.EntityIndividual` (struct)
- `Lithic.EntityResponse` (struct)
- `Lithic.EntityResponse.Status` (enum)
- `Lithic.EntityResponse.TypeValue` (enum)
- `Lithic.ExternalPaymentResponse` (struct)
- `Lithic.ExternalPaymentResponse.Category` (enum)
- `Lithic.ExternalPaymentResponse.Family` (enum)
- `Lithic.ExternalPaymentResponse.PaymentType` (enum)
- `Lithic.ExternalPaymentResponse.Result` (enum)
- `Lithic.ExternalPaymentResponse.Status` (enum)
- `Lithic.ExternalPaymentsResponse` (struct)
- `Lithic.ExternallyVerifiedCreateBankAccountApiRequest` (struct)
- `Lithic.ExternallyVerifiedCreateBankAccountApiRequest.OwnerType` (enum)
- `Lithic.ExternallyVerifiedCreateBankAccountApiRequest.TypeValue` (enum)
- `Lithic.ExternallyVerifiedCreateBankAccountApiRequest.VerificationMethod` (enum)
- `Lithic.File` (struct)
- `Lithic.File.Status` (enum)
- `Lithic.FinancialAccountCreditConfig` (struct)
- `Lithic.FinancialAccountCreditConfigResponse` (struct)
- `Lithic.FinancialAccountResponse` (struct)
- `Lithic.FinancialAccountResponse.Status` (enum)
- `Lithic.FinancialAccountResponse.Substatus` (enum)
- `Lithic.FinancialAccountResponse.TypeValue` (enum)
- `Lithic.FinancialAccountResponse.TypeValue.AccountFinancialAccountType` (enum)
- `Lithic.FinancialAccountResponse.TypeValue.InstanceFinancialAccountType` (enum)
- `Lithic.FinancialAccountTransaction` (struct)
- `Lithic.FinancialAccountTransaction.Category` (enum)
- `Lithic.FinancialAccountTransaction.Result` (enum)
- `Lithic.FinancialAccountTransaction.Status` (enum)
- `Lithic.FinancialAccountsResponse` (struct)
- `Lithic.FinancialTransaction` (struct)
- `Lithic.FinancialTransaction.Category` (enum)
- `Lithic.FinancialTransaction.Family` (enum)
- `Lithic.FinancialTransaction.Result` (enum)
- `Lithic.FinancialTransaction.Status` (enum)
- `Lithic.Fleet` (struct)
- `Lithic.Fleet.ServiceType` (enum)
- `Lithic.FundingEventResponse` (struct)
- `Lithic.FundingEventResponse.CollectionResourceType` (enum)
- `Lithic.FundingEventResponses` (struct)
- `Lithic.HoldTransaction` (struct)
- `Lithic.HoldTransaction.Family` (enum)
- `Lithic.HoldTransaction.Result` (enum)
- `Lithic.HoldTransaction.Status` (enum)
- `Lithic.HoldsResponse` (struct)
- `Lithic.Installment` (struct)
- `Lithic.InstallmentPayment` (struct)
- `Lithic.InstallmentPlanResponse` (struct)
- `Lithic.InstallmentPlanResponse.SourceType` (enum)
- `Lithic.InstallmentPlanResponse.State` (enum)
- `Lithic.InstallmentPlanStatementInstallment` (struct)
- `Lithic.InstallmentPlanStatementResponse` (struct)
- `Lithic.InstallmentPlanStatementResponse.SourceType` (enum)
- `Lithic.InstallmentPlanStatementResponse.State` (enum)
- `Lithic.InstallmentPlanStatementsResponse` (struct)
- `Lithic.InterestDetails` (struct)
- `Lithic.InterestDetails.InterestCalculationMethod` (enum)
- `Lithic.Kyb` (struct)
- `Lithic.Kyb.Workflow` (enum)
- `Lithic.KybBusinessEntity` (struct)
- `Lithic.KybBusinessEntityPatch` (struct)
- `Lithic.KybDelegated` (struct)
- `Lithic.KybDelegatedBusinessEntity` (struct)
- `Lithic.KybDelegatedIndividual` (struct)
- `Lithic.KybIndividual` (struct)
- `Lithic.KybIndividualPatch` (struct)
- `Lithic.KybKycPatchResponse` (struct)
- `Lithic.KybKycPatchResponse.ExemptionType` (enum)
- `Lithic.KybKycPatchResponse.Status` (enum)
- `Lithic.KybKycPatchResponse.StatusReasons` (enum)
- `Lithic.KybKycPatchResponse.UserType` (enum)
- `Lithic.KybPatchRequest` (struct)
- `Lithic.Kyc` (struct)
- `Lithic.Kyc.Workflow` (enum)
- `Lithic.KycExempt` (struct)
- `Lithic.KycExempt.KycExemptionType` (enum)
- `Lithic.KycExempt.Workflow` (enum)
- `Lithic.KycIndividual` (struct)
- `Lithic.KycIndividualPatch` (struct)
- `Lithic.KycPatchRequest` (struct)
- `Lithic.ListTransactionsResponse` (struct)
- `Lithic.LoanTapeConfiguration` (struct)
- `Lithic.LoanTapeResponse` (struct)
- `Lithic.LoanTapesResponse` (struct)
- `Lithic.ManagementOperationTransaction` (struct)
- `Lithic.ManagementOperationTransaction.Category` (enum)
- `Lithic.ManagementOperationTransaction.Direction` (enum)
- `Lithic.ManagementOperationTransaction.Family` (enum)
- `Lithic.ManagementOperationTransaction.Result` (enum)
- `Lithic.ManagementOperationTransaction.Status` (enum)
- `Lithic.ManagementOperationTransactionsResponse` (struct)
- `Lithic.MonitoringCase` (struct)
- `Lithic.MonitoringCase.Priority` (enum)
- `Lithic.MonitoringCase.Status` (enum)
- `Lithic.NetworkSpecificData` (struct)
- `Lithic.NetworkTotalsList` (struct)
- `Lithic.NonPciCardResponse` (struct)
- `Lithic.NonPciCardResponse.PinStatus` (enum)
- `Lithic.NonPciCardResponse.SpendLimitDuration` (enum)
- `Lithic.NonPciCardResponse.State` (enum)
- `Lithic.NonPciCardResponse.Substatus` (enum)
- `Lithic.NonPciCardResponse.TypeValue` (enum)
- `Lithic.OpenToBuy` (struct)
- `Lithic.PatchRequest` (struct)
- `Lithic.PatchResponse` (struct)
- `Lithic.PaymentAllocation` (struct)
- `Lithic.PaymentTransaction` (struct)
- `Lithic.PaymentTransaction.Category` (enum)
- `Lithic.PaymentTransaction.Direction` (enum)
- `Lithic.PaymentTransaction.Family` (enum)
- `Lithic.PaymentTransaction.Method` (enum)
- `Lithic.PaymentTransaction.MethodAttributes` (enum)
- `Lithic.PaymentTransaction.Result` (enum)
- `Lithic.PaymentTransaction.Source` (enum)
- `Lithic.PaymentTransaction.Status` (enum)
- `Lithic.PaymentTransaction.TypeValue` (enum)
- `Lithic.PciCardResponse` (struct)
- `Lithic.PciCardResponse.PinStatus` (enum)
- `Lithic.PciCardResponse.SpendLimitDuration` (enum)
- `Lithic.PciCardResponse.State` (enum)
- `Lithic.PciCardResponse.Substatus` (enum)
- `Lithic.PciCardResponse.TypeValue` (enum)
- `Lithic.PerformanceReportV2` (struct)
- `Lithic.PerformanceReportV2.DailyStatistics` (struct)
- `Lithic.Pos` (struct)
- `Lithic.PostPaymentResponse` (struct)
- `Lithic.PostPaymentResponse.Category` (enum)
- `Lithic.PostPaymentResponse.Direction` (enum)
- `Lithic.PostPaymentResponse.Family` (enum)
- `Lithic.PostPaymentResponse.Method` (enum)
- `Lithic.PostPaymentResponse.MethodAttributes` (enum)
- `Lithic.PostPaymentResponse.Result` (enum)
- `Lithic.PostPaymentResponse.Source` (enum)
- `Lithic.PostPaymentResponse.Status` (enum)
- `Lithic.PostPaymentResponse.TypeValue` (enum)
- `Lithic.PrimeRatesResponse` (struct)
- `Lithic.ReportStatsV2` (struct)
- `Lithic.ReportStatsV2.Examples` (struct)
- `Lithic.ReportStatsV2.Examples.Actions` (enum)
- `Lithic.ReportStatsV2.State` (enum)
- `Lithic.RuleFeature` (struct)
- `Lithic.RuleFeature.Filters` (enum)
- `Lithic.RuleFeature.Scope` (enum)
- `Lithic.RuleFeature.TypeValue` (enum)
- `Lithic.SettlementReport` (struct)
- `Lithic.SpendFeatureState` (struct)
- `Lithic.SpendFeatureState.Scope` (enum)
- `Lithic.SpendFeatureState.Value` (struct)
- `Lithic.StatementLineItemsResponse` (struct)
- `Lithic.StatementResponse` (struct)
- `Lithic.StatementResponse.StatementType` (enum)
- `Lithic.StatementsResponse` (struct)
- `Lithic.TierScheduleResponse` (struct)
- `Lithic.Tokenization` (struct)
- `Lithic.Tokenization.Status` (enum)
- `Lithic.Tokenization.TokenRequestorName` (enum)
- `Lithic.Tokenization.TokenRequestorName.Choice` (enum)
- `Lithic.Tokenization.TokenizationChannel` (enum)
- `Lithic.TokenizationEvent` (struct)
- `Lithic.TokenizationEvent.Result` (enum)
- `Lithic.TokenizationEvent.TokenizationDeclineReasons` (enum)
- `Lithic.TokenizationEvent.TokenizationTfaReasons` (enum)
- `Lithic.TokenizationEvent.TypeValue` (enum)
- `Lithic.TransactionCategoryBalances` (struct)
- `Lithic.TransactionEvent` (struct)
- `Lithic.TransactionEvent.AccountType` (enum)
- `Lithic.TransactionEvent.DecisionMadeBy` (enum)
- `Lithic.TransactionEvent.DetailedResults` (enum)
- `Lithic.TransactionEvent.EffectivePolarity` (enum)
- `Lithic.TransactionEvent.Result` (enum)
- `Lithic.TransactionEvent.TypeValue` (enum)
- `Lithic.Transfer` (struct)
- `Lithic.Transfer.Result` (enum)
- `Lithic.Transfer.Status` (enum)
- `Lithic.TransferLimitItem` (struct)
- `Lithic.TransferLimitsResponse` (struct)
- `Lithic.TypescriptCodeParameters` (struct)
- `Lithic.UnverifiedCreateBankAccountApiRequest` (struct)
- `Lithic.UnverifiedCreateBankAccountApiRequest.OwnerType` (enum)
- `Lithic.UnverifiedCreateBankAccountApiRequest.TypeValue` (enum)
- `Lithic.UnverifiedCreateBankAccountApiRequest.VerificationMethod` (enum)
- `Lithic.VelocityLimitParameters` (struct)
- `Lithic.VelocityLimitParameters.Scope` (enum)
- `Lithic.VerificationApplication` (struct)
- `Lithic.VerificationApplication.Status` (enum)
- `Lithic.VerificationApplication.StatusReasons` (enum)
- `Lithic.VisaNetworkSpecificData` (struct)
- `Lithic.WebPushProvisioningResponse` (enum)
- `Lithic.WebPushProvisioningResponseHeader` (struct)
- `Lithic.WebPushProvisioningResponseJws` (struct)
- `Lithic.WireMethodAttributes` (struct)
- `Lithic.WireMethodAttributes.WireNetwork` (enum)
- `Lithic.WirePartyDetails` (struct)
- `Lithic.WorkflowEvent` (struct)
- `Lithic.WorkflowEvent.TypeValue` (enum)
- `Lithic.WorkflowEventData` (struct)
- `Lithic.WorkflowEventData.Action` (enum)
- `Lithic.WorkflowEventData.Disposition` (enum)
- `Lithic.WorkflowEventData.Stage` (enum)

## Operations

### `LithicContracts.API.V2.AuthRules`

- `list(_:)`: `GET /v2/auth_rules`
- `create(_:)`: `POST /v2/auth_rules`
- `get(authRuleToken:)`: `GET /v2/auth_rules/{authRuleToken}`
- `update(authRuleToken:_:)`: `PATCH /v2/auth_rules/{authRuleToken}`
- `delete(authRuleToken:)`: `DELETE /v2/auth_rules/{authRuleToken}`
- `draft(authRuleToken:_:)`: `POST /v2/auth_rules/{authRuleToken}/draft`
- `promote(authRuleToken:)`: `POST /v2/auth_rules/{authRuleToken}/promote`

### `LithicContracts.API.V2.AuthRules.Backtests`

- `list(authRuleToken:_:)`: `GET /v2/auth_rules/{authRuleToken}/backtests`
- `create(authRuleToken:_:)`: `POST /v2/auth_rules/{authRuleToken}/backtests`
- `get(authRuleToken:authRuleBacktestToken:)`: `GET /v2/auth_rules/{authRuleToken}/backtests/{authRuleBacktestToken}`

### `LithicContracts.API.V2.AuthRules.Entities`

- `update(authRuleToken:_:)`: `PATCH /v2/auth_rules/{authRuleToken}/entities`

### `LithicContracts.API.V2.AuthRules.Features`

- `get(authRuleToken:_:)`: `GET /v2/auth_rules/{authRuleToken}/features`

### `LithicContracts.API.V2.AuthRules.Report`

- `get(authRuleToken:_:)`: `GET /v2/auth_rules/{authRuleToken}/report`

### `LithicContracts.API.V2.AuthRules.Results`

- `list(_:)`: `GET /v2/auth_rules/results`

### `LithicContracts.API.V2.AuthRules.Versions`

- `get(authRuleToken:)`: `GET /v2/auth_rules/{authRuleToken}/versions`

### `LithicContracts.API.V2.Disputes`

- `list(_:)`: `GET /v2/disputes`
- `get(disputeToken:)`: `GET /v2/disputes/{disputeToken}`

### `LithicContracts1.V1.AccountHolders`

- `list(_:)`: `GET /v1/account_holders`
- `create(_:)`: `POST /v1/account_holders`
- `get(accountHolderToken:)`: `GET /v1/account_holders/{accountHolderToken}`
- `update(accountHolderToken:_:)`: `PATCH /v1/account_holders/{accountHolderToken}`

### `LithicContracts1.V1.AccountHolders.Documents`

- `get(accountHolderToken:)`: `GET /v1/account_holders/{accountHolderToken}/documents`
- `create(accountHolderToken:_:)`: `POST /v1/account_holders/{accountHolderToken}/documents`
- `get(accountHolderToken:documentToken:)`: `GET /v1/account_holders/{accountHolderToken}/documents/{documentToken}`

### `LithicContracts1.V1.AccountHolders.Entities`

- `create(accountHolderToken:_:)`: `POST /v1/account_holders/{accountHolderToken}/entities`
- `delete(accountHolderToken:entityToken:)`: `DELETE /v1/account_holders/{accountHolderToken}/entities/{entityToken}`

### `LithicContracts1.V1.Accounts`

- `list(_:)`: `GET /v1/accounts`
- `get(accountToken:)`: `GET /v1/accounts/{accountToken}`
- `update(accountToken:_:)`: `PATCH /v1/accounts/{accountToken}`

### `LithicContracts1.V1.Accounts.Signals`

- `get(accountToken:)`: `GET /v1/accounts/{accountToken}/signals`

### `LithicContracts1.V1.Accounts.SpendLimits`

- `get(accountToken:)`: `GET /v1/accounts/{accountToken}/spend_limits`

### `LithicContracts1.V1.AuthStream.Secret`

- `get()`: `GET /v1/auth_stream/secret`

### `LithicContracts1.V1.AuthStream.Secret.Rotate`

- `create()`: `POST /v1/auth_stream/secret/rotate`

### `LithicContracts1.V1.Balances`

- `list(_:)`: `GET /v1/balances`

### `LithicContracts1.V1.BlockchainRecipients`

- `create(_:)`: `POST /v1/blockchain_recipients`
- `get(blockchainRecipientToken:)`: `GET /v1/blockchain_recipients/{blockchainRecipientToken}`

### `LithicContracts1.V1.CardAuthorizations`

- `challengeResponse(eventToken:_:)`: `POST /v1/card_authorizations/{eventToken}/challenge_response`

### `LithicContracts1.V1.CardBulkOrders`

- `list(_:)`: `GET /v1/card_bulk_orders`
- `create(_:)`: `POST /v1/card_bulk_orders`
- `get(bulkOrderToken:)`: `GET /v1/card_bulk_orders/{bulkOrderToken}`
- `update(bulkOrderToken:_:)`: `PATCH /v1/card_bulk_orders/{bulkOrderToken}`

### `LithicContracts1.V1.CardPrograms`

- `list(_:)`: `GET /v1/card_programs`
- `get(cardProgramToken:)`: `GET /v1/card_programs/{cardProgramToken}`

### `LithicContracts1.V1.Cards`

- `list(_:)`: `GET /v1/cards`
- `create(_:_:)`: `POST /v1/cards`
- `get(cardToken:)`: `GET /v1/cards/{cardToken}`
- `update(cardToken:_:)`: `PATCH /v1/cards/{cardToken}`
- `provision(cardToken:_:)`: `POST /v1/cards/{cardToken}/provision`
- `webProvision(cardToken:_:)`: `POST /v1/cards/{cardToken}/web_provision`
- `reissue(cardToken:_:)`: `POST /v1/cards/{cardToken}/reissue`
- `renew(cardToken:_:)`: `POST /v1/cards/{cardToken}/renew`
- `reassignAccount(cardToken:_:)`: `POST /v1/cards/{cardToken}/reassign_account`
- `convertPhysical(cardToken:_:)`: `POST /v1/cards/{cardToken}/convert_physical`
- `embedValue(cardToken:_:)`: `POST /v1/cards/{cardToken}/embed`
- `tokenizations(cardToken:_:)`: `POST /v1/cards/{cardToken}/tokenizations`

### `LithicContracts1.V1.Cards.Balances`

- `list(cardToken:_:)`: `GET /v1/cards/{cardToken}/balances`

### `LithicContracts1.V1.Cards.FinancialTransactions`

- `list(cardToken:_:)`: `GET /v1/cards/{cardToken}/financial_transactions`
- `get(cardToken:financialTransactionToken:)`: `GET /v1/cards/{cardToken}/financial_transactions/{financialTransactionToken}`

### `LithicContracts1.V1.Cards.SearchByPan`

- `create(_:)`: `POST /v1/cards/search_by_pan`

### `LithicContracts1.V1.Cards.Signals`

- `get(cardToken:)`: `GET /v1/cards/{cardToken}/signals`

### `LithicContracts1.V1.Cards.SpendLimits`

- `get(cardToken:)`: `GET /v1/cards/{cardToken}/spend_limits`

### `LithicContracts1.V1.Cards.WithPan`

- `create(_:_:_:)`: `POST /v1/cards/with_pan`
- `get(cardToken:_:)`: `GET /v1/cards/{cardToken}/with_pan`

### `LithicContracts1.V1.CreditProducts.ExtendedCredit`

- `get(creditProductToken:)`: `GET /v1/credit_products/{creditProductToken}/extended_credit`

### `LithicContracts1.V1.CreditProducts.PrimeRates`

- `list(creditProductToken:_:)`: `GET /v1/credit_products/{creditProductToken}/prime_rates`
- `create(creditProductToken:_:)`: `POST /v1/credit_products/{creditProductToken}/prime_rates`

### `LithicContracts1.V1.DigitalCardArt`

- `list(_:)`: `GET /v1/digital_card_art`
- `get(digitalCardArtToken:)`: `GET /v1/digital_card_art/{digitalCardArtToken}`

### `LithicContracts1.V1.Disputes`

- `list(_:)`: `GET /v1/disputes`
- `create(_:)`: `POST /v1/disputes`
- `get(disputeToken:)`: `GET /v1/disputes/{disputeToken}`
- `update(disputeToken:_:)`: `PATCH /v1/disputes/{disputeToken}`
- `delete(disputeToken:)`: `DELETE /v1/disputes/{disputeToken}`

### `LithicContracts1.V1.Disputes.Evidences`

- `list(disputeToken:_:)`: `GET /v1/disputes/{disputeToken}/evidences`
- `create(disputeToken:_:)`: `POST /v1/disputes/{disputeToken}/evidences`
- `get(disputeToken:evidenceToken:)`: `GET /v1/disputes/{disputeToken}/evidences/{evidenceToken}`
- `delete(disputeToken:evidenceToken:)`: `DELETE /v1/disputes/{disputeToken}/evidences/{evidenceToken}`

### `LithicContracts1.V1.EmbedValue`

- `get(_:)`: `GET /v1/embed`

### `LithicContracts1.V1.EmbedValue.Card`

- `get(_:)`: `GET /v1/embed/card`

### `LithicContracts1.V1.EventSubscriptions`

- `list(_:)`: `GET /v1/event_subscriptions`
- `create(_:)`: `POST /v1/event_subscriptions`
- `get(eventSubscriptionToken:)`: `GET /v1/event_subscriptions/{eventSubscriptionToken}`
- `update(eventSubscriptionToken:_:)`: `PATCH /v1/event_subscriptions/{eventSubscriptionToken}`
- `delete(eventSubscriptionToken:)`: `DELETE /v1/event_subscriptions/{eventSubscriptionToken}`
- `recover(eventSubscriptionToken:_:_:)`: `POST /v1/event_subscriptions/{eventSubscriptionToken}/recover`
- `replayMissing(eventSubscriptionToken:_:)`: `POST /v1/event_subscriptions/{eventSubscriptionToken}/replay_missing`

### `LithicContracts1.V1.EventSubscriptions.Attempts`

- `list(eventSubscriptionToken:_:)`: `GET /v1/event_subscriptions/{eventSubscriptionToken}/attempts`

### `LithicContracts1.V1.EventSubscriptions.Secret`

- `get(eventSubscriptionToken:)`: `GET /v1/event_subscriptions/{eventSubscriptionToken}/secret`

### `LithicContracts1.V1.EventSubscriptions.Secret.Rotate`

- `create(eventSubscriptionToken:)`: `POST /v1/event_subscriptions/{eventSubscriptionToken}/secret/rotate`

### `LithicContracts1.V1.Events`

- `list(_:)`: `GET /v1/events`
- `get(eventToken:)`: `GET /v1/events/{eventToken}`

### `LithicContracts1.V1.Events.Attempts`

- `list(eventToken:_:)`: `GET /v1/events/{eventToken}/attempts`

### `LithicContracts1.V1.Events.EventSubscriptions`

- `resend(eventToken:eventSubscriptionToken:_:)`: `POST /v1/events/{eventToken}/event_subscriptions/{eventSubscriptionToken}/resend`

### `LithicContracts1.V1.ExternalBankAccounts`

- `list(_:)`: `GET /v1/external_bank_accounts`
- `create(_:)`: `POST /v1/external_bank_accounts`
- `get(externalBankAccountToken:)`: `GET /v1/external_bank_accounts/{externalBankAccountToken}`
- `update(externalBankAccountToken:_:)`: `PATCH /v1/external_bank_accounts/{externalBankAccountToken}`
- `microDeposits(externalBankAccountToken:_:)`: `POST /v1/external_bank_accounts/{externalBankAccountToken}/micro_deposits`
- `pause(externalBankAccountToken:)`: `POST /v1/external_bank_accounts/{externalBankAccountToken}/pause`
- `retryMicroDeposits(externalBankAccountToken:_:)`: `POST /v1/external_bank_accounts/{externalBankAccountToken}/retry_micro_deposits`
- `retryPrenote(externalBankAccountToken:_:)`: `POST /v1/external_bank_accounts/{externalBankAccountToken}/retry_prenote`
- `setVerificationMethod(externalBankAccountToken:_:)`: `POST /v1/external_bank_accounts/{externalBankAccountToken}/set_verification_method`
- `unpause(externalBankAccountToken:)`: `POST /v1/external_bank_accounts/{externalBankAccountToken}/unpause`

### `LithicContracts1.V1.Fraud.Transactions`

- `get(transactionToken:)`: `GET /v1/fraud/transactions/{transactionToken}`
- `update(transactionToken:_:)`: `POST /v1/fraud/transactions/{transactionToken}`

### `LithicContracts1.V1.Transactions`

- `expireAuthorization(transactionToken:)`: `POST /v1/transactions/{transactionToken}/expire_authorization`
- `route(transactionToken:_:)`: `POST /v1/transactions/{transactionToken}/route`
- `list(_:)`: `GET /v1/transactions`
- `get(transactionToken:)`: `GET /v1/transactions/{transactionToken}`

### `LithicContracts1.V1.Transactions.EnhancedCommercialData`

- `get(transactionToken:)`: `GET /v1/transactions/{transactionToken}/enhanced_commercial_data`

### `LithicContracts1.V1.Transactions.Events.EnhancedCommercialData`

- `get(eventToken:)`: `GET /v1/transactions/events/{eventToken}/enhanced_commercial_data`

### `LithicContracts2.V1.AccountActivity`

- `list(_:)`: `GET /v1/account_activity`
- `get(transactionToken:)`: `GET /v1/account_activity/{transactionToken}`

### `LithicContracts2.V1.BookTransfers`

- `list(_:)`: `GET /v1/book_transfers`
- `create(_:)`: `POST /v1/book_transfers`
- `get(bookTransferToken:)`: `GET /v1/book_transfers/{bookTransferToken}`
- `retry(bookTransferToken:_:)`: `POST /v1/book_transfers/{bookTransferToken}/retry`
- `reverse(bookTransferToken:_:)`: `POST /v1/book_transfers/{bookTransferToken}/reverse`

### `LithicContracts2.V1.FinancialAccounts`

- `list(_:)`: `GET /v1/financial_accounts`
- `create(_:_:)`: `POST /v1/financial_accounts`
- `get(financialAccountToken:)`: `GET /v1/financial_accounts/{financialAccountToken}`
- `update(financialAccountToken:_:)`: `PATCH /v1/financial_accounts/{financialAccountToken}`
- `registerAccountNumber(financialAccountToken:_:)`: `POST /v1/financial_accounts/{financialAccountToken}/register_account_number`
- `updateStatus(financialAccountToken:_:)`: `POST /v1/financial_accounts/{financialAccountToken}/update_status`

### `LithicContracts2.V1.FinancialAccounts.Balances`

- `list(financialAccountToken:_:)`: `GET /v1/financial_accounts/{financialAccountToken}/balances`

### `LithicContracts2.V1.FinancialAccounts.CreditConfiguration`

- `get(financialAccountToken:)`: `GET /v1/financial_accounts/{financialAccountToken}/credit_configuration`
- `update(financialAccountToken:_:)`: `PATCH /v1/financial_accounts/{financialAccountToken}/credit_configuration`

### `LithicContracts2.V1.FinancialAccounts.FinancialTransactions`

- `list(financialAccountToken:_:)`: `GET /v1/financial_accounts/{financialAccountToken}/financial_transactions`
- `get(financialAccountToken:financialTransactionToken:)`: `GET /v1/financial_accounts/{financialAccountToken}/financial_transactions/{financialTransactionToken}`

### `LithicContracts2.V1.FinancialAccounts.Holds`

- `list(financialAccountToken:_:)`: `GET /v1/financial_accounts/{financialAccountToken}/holds`
- `create(financialAccountToken:_:)`: `POST /v1/financial_accounts/{financialAccountToken}/holds`

### `LithicContracts2.V1.FinancialAccounts.InstallmentPlans`

- `list(financialAccountToken:_:)`: `GET /v1/financial_accounts/{financialAccountToken}/installment_plans`
- `get(financialAccountToken:installmentPlanToken:)`: `GET /v1/financial_accounts/{financialAccountToken}/installment_plans/{installmentPlanToken}`

### `LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements`

- `list(financialAccountToken:installmentPlanToken:_:)`: `GET /v1/financial_accounts/{financialAccountToken}/installment_plans/{installmentPlanToken}/statements`
- `get(financialAccountToken:installmentPlanToken:statementToken:)`: `GET /v1/financial_accounts/{financialAccountToken}/installment_plans/{installmentPlanToken}/statements/{statementToken}`

### `LithicContracts2.V1.FinancialAccounts.InterestTierSchedule`

- `list(financialAccountToken:_:)`: `GET /v1/financial_accounts/{financialAccountToken}/interest_tier_schedule`
- `create(financialAccountToken:_:)`: `POST /v1/financial_accounts/{financialAccountToken}/interest_tier_schedule`
- `get(financialAccountToken:effectiveDate:)`: `GET /v1/financial_accounts/{financialAccountToken}/interest_tier_schedule/{effectiveDate}`
- `replace(financialAccountToken:effectiveDate:_:)`: `PUT /v1/financial_accounts/{financialAccountToken}/interest_tier_schedule/{effectiveDate}`
- `delete(financialAccountToken:effectiveDate:)`: `DELETE /v1/financial_accounts/{financialAccountToken}/interest_tier_schedule/{effectiveDate}`

### `LithicContracts2.V1.FinancialAccounts.LoanTapeConfiguration`

- `get(financialAccountToken:)`: `GET /v1/financial_accounts/{financialAccountToken}/loan_tape_configuration`

### `LithicContracts2.V1.FinancialAccounts.LoanTapes`

- `list(financialAccountToken:_:)`: `GET /v1/financial_accounts/{financialAccountToken}/loan_tapes`
- `get(financialAccountToken:loanTapeToken:)`: `GET /v1/financial_accounts/{financialAccountToken}/loan_tapes/{loanTapeToken}`

### `LithicContracts2.V1.FinancialAccounts.OpenToBuy`

- `get(financialAccountToken:)`: `GET /v1/financial_accounts/{financialAccountToken}/open_to_buy`

### `LithicContracts2.V1.FinancialAccounts.Statements`

- `list(financialAccountToken:_:)`: `GET /v1/financial_accounts/{financialAccountToken}/statements`
- `get(financialAccountToken:statementToken:)`: `GET /v1/financial_accounts/{financialAccountToken}/statements/{statementToken}`

### `LithicContracts2.V1.FinancialAccounts.Statements.LineItems`

- `list(financialAccountToken:statementToken:_:)`: `GET /v1/financial_accounts/{financialAccountToken}/statements/{statementToken}/line_items`

### `LithicContracts2.V1.Holds`

- `get(holdToken:)`: `GET /v1/holds/{holdToken}`
- `void(holdToken:_:)`: `POST /v1/holds/{holdToken}/void`

### `LithicContracts2.V1.IpRanges`

- `get()`: `GET /v1/ip_ranges`

### `LithicContracts2.V1.Payments`

- `list(_:)`: `GET /v1/payments`
- `create(_:)`: `POST /v1/payments`
- `get(paymentToken:)`: `GET /v1/payments/{paymentToken}`
- `retry(paymentToken:_:)`: `POST /v1/payments/{paymentToken}/retry`
- `return(paymentToken:_:)`: `POST /v1/payments/{paymentToken}/return`

### `LithicContracts2.V1.Payments.Stablecoin`

- `create(_:)`: `POST /v1/payments/stablecoin`

### `LithicContracts2.V1.Reports.Settlement.Details`

- `list(reportDate:_:)`: `GET /v1/reports/settlement/details/{reportDate}`

### `LithicContracts2.V1.Reports.Settlement.NetworkTotals`

- `list(_:)`: `GET /v1/reports/settlement/network_totals`
- `get(token:)`: `GET /v1/reports/settlement/network_totals/{token}`

### `LithicContracts2.V1.Reports.Settlement.Summary`

- `get(reportDate:)`: `GET /v1/reports/settlement/summary/{reportDate}`

### `LithicContracts2.V1.ResponderEndpoints`

- `get(_:)`: `GET /v1/responder_endpoints`
- `create(_:)`: `POST /v1/responder_endpoints`
- `delete(_:)`: `DELETE /v1/responder_endpoints`

### `LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview`

- `create(_:)`: `POST /v1/simulate/account_holders/enrollment_document_review`

### `LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview`

- `create(_:)`: `POST /v1/simulate/account_holders/enrollment_review`

### `LithicContracts2.V1.Simulate.AuthorizationAdvice`

- `create(_:)`: `POST /v1/simulate/authorization_advice`

### `LithicContracts2.V1.Simulate.Authorize`

- `create(_:)`: `POST /v1/simulate/authorize`

### `LithicContracts2.V1.Simulate.Clearing`

- `create(_:)`: `POST /v1/simulate/clearing`

### `LithicContracts2.V1.Simulate.CreditAuthorizationAdvice`

- `create(_:)`: `POST /v1/simulate/credit_authorization_advice`

### `LithicContracts2.V1.Simulate.EventSubscriptions`

- `sendExample(eventSubscriptionToken:_:)`: `POST /v1/simulate/event_subscriptions/{eventSubscriptionToken}/send_example`

### `LithicContracts2.V1.Simulate.Payments`

- `action(paymentToken:_:)`: `POST /v1/simulate/payments/{paymentToken}/action`

### `LithicContracts2.V1.Simulate.Payments.Receipt`

- `create(_:)`: `POST /v1/simulate/payments/receipt`

### `LithicContracts2.V1.Simulate.Payments.Release`

- `create(_:)`: `POST /v1/simulate/payments/release`

### `LithicContracts2.V1.Simulate.Payments.Return`

- `create(_:)`: `POST /v1/simulate/payments/return`

### `LithicContracts2.V1.Simulate.Return`

- `create(_:)`: `POST /v1/simulate/return`

### `LithicContracts2.V1.Simulate.ReturnReversal`

- `create(_:)`: `POST /v1/simulate/return_reversal`

### `LithicContracts2.V1.Simulate.Tokenizations`

- `create(_:)`: `POST /v1/simulate/tokenizations`

### `LithicContracts2.V1.Simulate.Void`

- `create(_:)`: `POST /v1/simulate/void`

### `LithicContracts2.V1.Status`

- `get()`: `GET /v1/status`

### `LithicContracts2.V1.ThreeDsAuthentication`

- `get(threeDsAuthenticationToken:)`: `GET /v1/three_ds_authentication/{threeDsAuthenticationToken}`

### `LithicContracts2.V1.ThreeDsAuthentication.Simulate`

- `create(_:)`: `POST /v1/three_ds_authentication/simulate`

### `LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse`

- `create(_:)`: `POST /v1/three_ds_decisioning/challenge_response`

### `LithicContracts2.V1.ThreeDsDecisioning.Secret`

- `get()`: `GET /v1/three_ds_decisioning/secret`

### `LithicContracts2.V1.ThreeDsDecisioning.Secret.Rotate`

- `create()`: `POST /v1/three_ds_decisioning/secret/rotate`

### `LithicContracts2.V1.ThreeDsDecisioning.Simulate.EnterOtp`

- `create(_:)`: `POST /v1/three_ds_decisioning/simulate/enter_otp`

### `LithicContracts2.V1.TokenizationDecisioning.Secret`

- `get()`: `GET /v1/tokenization_decisioning/secret`

### `LithicContracts2.V1.TokenizationDecisioning.Secret.Rotate`

- `create()`: `POST /v1/tokenization_decisioning/secret/rotate`

### `LithicContracts2.V1.Tokenizations`

- `selectTfaMethod(tokenizationToken:_:)`: `POST /v1/tokenizations/{tokenizationToken}/select_tfa_method`
- `submitTfa(tokenizationToken:_:)`: `POST /v1/tokenizations/{tokenizationToken}/submit_tfa`
- `paymentCredentials(tokenizationToken:_:)`: `POST /v1/tokenizations/{tokenizationToken}/payment_credentials`
- `list(_:)`: `GET /v1/tokenizations`
- `get(tokenizationToken:)`: `GET /v1/tokenizations/{tokenizationToken}`
- `pause(tokenizationToken:)`: `POST /v1/tokenizations/{tokenizationToken}/pause`
- `unpause(tokenizationToken:)`: `POST /v1/tokenizations/{tokenizationToken}/unpause`
- `deactivate(tokenizationToken:)`: `POST /v1/tokenizations/{tokenizationToken}/deactivate`
- `activate(tokenizationToken:)`: `POST /v1/tokenizations/{tokenizationToken}/activate`
- `resendActivationCode(tokenizationToken:_:)`: `POST /v1/tokenizations/{tokenizationToken}/resend_activation_code`
- `updateDigitalCardArt(tokenizationToken:_:)`: `POST /v1/tokenizations/{tokenizationToken}/update_digital_card_art`

### `LithicContracts2.V1.TransactionMonitoring.CasesValue`

- `list(_:)`: `GET /v1/transaction_monitoring/cases`
- `get(caseToken:)`: `GET /v1/transaction_monitoring/cases/{caseToken}`
- `update(caseToken:_:)`: `PATCH /v1/transaction_monitoring/cases/{caseToken}`

### `LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity`

- `list(caseToken:_:)`: `GET /v1/transaction_monitoring/cases/{caseToken}/activity`

### `LithicContracts2.V1.TransactionMonitoring.CasesValue.Cards`

- `list(caseToken:)`: `GET /v1/transaction_monitoring/cases/{caseToken}/cards`

### `LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments`

- `create(caseToken:_:)`: `POST /v1/transaction_monitoring/cases/{caseToken}/comments`
- `update(caseToken:commentToken:_:)`: `PATCH /v1/transaction_monitoring/cases/{caseToken}/comments/{commentToken}`
- `delete(caseToken:commentToken:)`: `DELETE /v1/transaction_monitoring/cases/{caseToken}/comments/{commentToken}`

### `LithicContracts2.V1.TransactionMonitoring.CasesValue.Files`

- `list(caseToken:_:)`: `GET /v1/transaction_monitoring/cases/{caseToken}/files`
- `create(caseToken:_:)`: `POST /v1/transaction_monitoring/cases/{caseToken}/files`
- `get(caseToken:fileToken:)`: `GET /v1/transaction_monitoring/cases/{caseToken}/files/{fileToken}`
- `delete(caseToken:fileToken:)`: `DELETE /v1/transaction_monitoring/cases/{caseToken}/files/{fileToken}`

### `LithicContracts2.V1.TransactionMonitoring.CasesValue.Transactions`

- `list(caseToken:_:)`: `GET /v1/transaction_monitoring/cases/{caseToken}/transactions`

### `LithicContracts2.V1.TransactionMonitoring.Queues`

- `list(_:)`: `GET /v1/transaction_monitoring/queues`
- `create(_:)`: `POST /v1/transaction_monitoring/queues`
- `get(queueToken:)`: `GET /v1/transaction_monitoring/queues/{queueToken}`
- `update(queueToken:_:)`: `PATCH /v1/transaction_monitoring/queues/{queueToken}`
- `delete(queueToken:)`: `DELETE /v1/transaction_monitoring/queues/{queueToken}`

### `LithicContracts2.V1.Transfer`

- `create(_:)`: `POST /v1/transfer`

### `LithicContracts2.V1.TransferLimits`

- `list(_:)`: `GET /v1/transfer_limits`

### `LithicContracts3.V1.ExternalPayments`

- `list(_:)`: `GET /v1/external_payments`
- `create(_:)`: `POST /v1/external_payments`
- `get(externalPaymentToken:)`: `GET /v1/external_payments/{externalPaymentToken}`
- `settle(externalPaymentToken:_:)`: `POST /v1/external_payments/{externalPaymentToken}/settle`
- `release(externalPaymentToken:_:)`: `POST /v1/external_payments/{externalPaymentToken}/release`
- `cancel(externalPaymentToken:_:)`: `POST /v1/external_payments/{externalPaymentToken}/cancel`
- `reverse(externalPaymentToken:_:)`: `POST /v1/external_payments/{externalPaymentToken}/reverse`

### `LithicContracts3.V1.FundingEvents`

- `list(_:)`: `GET /v1/funding_events`
- `get(fundingEventToken:)`: `GET /v1/funding_events/{fundingEventToken}`

### `LithicContracts3.V1.FundingEvents.Details`

- `get(fundingEventToken:)`: `GET /v1/funding_events/{fundingEventToken}/details`

### `LithicContracts3.V1.ManagementOperations`

- `list(_:)`: `GET /v1/management_operations`
- `create(_:)`: `POST /v1/management_operations`
- `get(managementOperationToken:)`: `GET /v1/management_operations/{managementOperationToken}`
- `reverse(managementOperationToken:_:)`: `POST /v1/management_operations/{managementOperationToken}/reverse`

### `LithicContracts3.V1.NetworkPrograms`

- `list(_:)`: `GET /v1/network_programs`
- `get(networkProgramToken:)`: `GET /v1/network_programs/{networkProgramToken}`

## Laws

- `Lithic.API.Laws.reads(_:)`

## Left out

- Webhooks: the events Lithic sends to your server, the signatures on them, and the answers to authorization, tokenization and 3DS requests Lithic asks of you.
- Encrypting a PIN block. `pin` takes the encrypted block as Lithic documents it.
- Following the pages of a list by itself. A list gives one page; `startingAfter` and `endingBefore` ask for the next.

## Notice

`Tests/Fixtures/lithic-openapi.yml` is Lithic's own description of its API, 234 operations, copied unchanged from [lithic-com/lithic-openapi](https://github.com/lithic-com/lithic-openapi/blob/0b872b582294555169f32611a14abf1e878d0b23/lithic-openapi.yml). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Lithic, which neither makes nor endorses it.

Card numbers, CVVs, PIN blocks, payment credentials, signing secrets, bank account numbers, government ids and the API key show as `hidden` in a description or a dump, and `Lithic.Failure` hides a long run of digits in Lithic's words. The values themselves, once taken out of their type, print as any text. The embed calls give Lithic's card page as text, which can hold a card's details: do not log it.

`Lithic.origin()` is production, where calls move real money; `Lithic.sandbox()` is Lithic's sandbox. `swift run --traits Generator "Lithic Generator" generate --description Tests/Fixtures/lithic-openapi.yml` writes the code again, and `coverage` in the place of `generate` lists what is missing.
