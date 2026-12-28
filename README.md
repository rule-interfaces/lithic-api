# lithic-api

An unofficial interface for the Lithic API. Not affiliated with or endorsed by Lithic.

Unofficial Swift interface to the Lithic API, generated from Lithic's OpenAPI description.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/lithic-api", branch: "main")`
- `.product(name: "Lithic", package: "lithic-api")`
- `.product(name: "Lithic HTTP Client", package: "lithic-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Lithic Test Support", package: "lithic-api")`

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
