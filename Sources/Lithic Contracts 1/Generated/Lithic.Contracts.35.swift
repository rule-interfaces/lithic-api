public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_1

extension LithicContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventSubscriptions: EventSubscriptions.Interface, Sendable {
        public protocol Interface {
            var attempts: LithicContracts1.V1.EventSubscriptions.Attempts { get }
            var secret: LithicContracts1.V1.EventSubscriptions.Secret { get }
            func list(_ query: LithicContracts1.V1.EventSubscriptions.Request.ListQuery) async throws(Lithic.Failure) -> LithicContracts1.V1.EventSubscriptions.Reply.List
            func create(_ request: LithicContracts1.V1.EventSubscriptions.Request.Create) async throws(Lithic.Failure) -> Lithic.EventSubscription
            func get(eventSubscriptionToken: String) async throws(Lithic.Failure) -> Lithic.EventSubscription
            func update(eventSubscriptionToken: String, _ request: LithicContracts1.V1.EventSubscriptions.Request.Update) async throws(Lithic.Failure) -> Lithic.EventSubscription
            func delete(eventSubscriptionToken: String) async throws(Lithic.Failure)
            func recover(eventSubscriptionToken: String, _ query: LithicContracts1.V1.EventSubscriptions.Request.RecoverQuery, _ request: JSON) async throws(Lithic.Failure)
            func replayMissing(eventSubscriptionToken: String, _ query: LithicContracts1.V1.EventSubscriptions.Request.ReplayMissingQuery) async throws(Lithic.Failure)
        }
    }
}

extension LithicContracts1.V1.EventSubscriptions: HTTP.Interface {}

extension LithicContracts1.V1.EventSubscriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/event_subscriptions"
        HTTP.Query.form(LithicContracts1.V1.EventSubscriptions.Request.ListQuery.self)
    }
}

extension LithicContracts1.V1.EventSubscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/event_subscriptions"
        HTTP.Body.json(LithicContracts1.V1.EventSubscriptions.Request.Create.self)
    }
}

extension LithicContracts1.V1.EventSubscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/event_subscriptions"
        \.eventSubscriptionToken
    }
}

extension LithicContracts1.V1.EventSubscriptions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/event_subscriptions"
        \.eventSubscriptionToken
        HTTP.Body.json(LithicContracts1.V1.EventSubscriptions.Request.Update.self)
    }
}

extension LithicContracts1.V1.EventSubscriptions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/event_subscriptions"
        \.eventSubscriptionToken
    }
}

extension LithicContracts1.V1.EventSubscriptions.Recover: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/event_subscriptions"
        \.eventSubscriptionToken
        "recover"
        HTTP.Query.form(LithicContracts1.V1.EventSubscriptions.Request.RecoverQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension LithicContracts1.V1.EventSubscriptions.ReplayMissing: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/event_subscriptions"
        \.eventSubscriptionToken
        "replay_missing"
        HTTP.Query.form(LithicContracts1.V1.EventSubscriptions.Request.ReplayMissingQuery.self)
    }
}

extension LithicContracts1.V1.EventSubscriptions {
    public enum Request {}
}

extension LithicContracts1.V1.EventSubscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(endingBefore: String? = nil, pageSize: Int64? = nil, startingAfter: String? = nil) {
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts1.V1.EventSubscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var description: String?
        public var disabled: Bool?
        public var eventTypes: [LithicContracts1.V1.EventSubscriptions.Request.Create.EventTypes]?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            description: String? = nil,
            disabled: Bool? = nil,
            eventTypes: [LithicContracts1.V1.EventSubscriptions.Request.Create.EventTypes]? = nil
        ) {
            self.url = url
            self.description = description
            self.disabled = disabled
            self.eventTypes = eventTypes
        }
    }
}

extension LithicContracts1.V1.EventSubscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var description: String?
        public var disabled: Bool?
        public var eventTypes: [LithicContracts1.V1.EventSubscriptions.Request.Update.EventTypes]?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            description: String? = nil,
            disabled: Bool? = nil,
            eventTypes: [LithicContracts1.V1.EventSubscriptions.Request.Update.EventTypes]? = nil
        ) {
            self.url = url
            self.description = description
            self.disabled = disabled
            self.eventTypes = eventTypes
        }
    }
}

extension LithicContracts1.V1.EventSubscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RecoverQuery: Hashable, Sendable, Form.Coded {
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.begin = begin
            self.end = end
        }
    }
}

extension LithicContracts1.V1.EventSubscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplayMissingQuery: Hashable, Sendable, Form.Coded {
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.begin = begin
            self.end = end
        }
    }
}

extension LithicContracts1.V1.EventSubscriptions {
    public enum Reply {}
}

extension LithicContracts1.V1.EventSubscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.EventSubscription]
        public var hasMore: Bool

        public init(data: [Lithic.EventSubscription], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension LithicContracts1.V1.EventSubscriptions.Request.Create.EventTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account_holder_document.updated": .accountHolderDocumentUpdated
            case "account_holder.created": .accountHolderCreated
            case "account_holder.updated": .accountHolderUpdated
            case "account_holder.verification": .accountHolderVerification
            case "auth_rules.backtest_report.created": .authRulesBacktestReportCreated
            case "balance.updated": .balanceUpdated
            case "book_transfer_transaction.created": .bookTransferTransactionCreated
            case "book_transfer_transaction.updated": .bookTransferTransactionUpdated
            case "card_authorization.challenge": .cardAuthorizationChallenge
            case "card_authorization.challenge_response": .cardAuthorizationChallengeResponse
            case "card_transaction.enhanced_data.created": .cardTransactionEnhancedDataCreated
            case "card_transaction.enhanced_data.updated": .cardTransactionEnhancedDataUpdated
            case "card_transaction.updated": .cardTransactionUpdated
            case "card.converted": .cardConverted
            case "card.created": .cardCreated
            case "card.pin_updated": .cardPinUpdated
            case "card.reissued": .cardReissued
            case "card.renewed": .cardRenewed
            case "card.shipped": .cardShipped
            case "card.updated": .cardUpdated
            case "claim_document.accepted": .claimDocumentAccepted
            case "claim_document.rejected": .claimDocumentRejected
            case "claim_document.uploaded": .claimDocumentUploaded
            case "claim.created": .claimCreated
            case "claim.updated": .claimUpdated
            case "digital_wallet.tokenization_result": .digitalWalletTokenizationResult
            case "digital_wallet.tokenization_two_factor_authentication_code": .digitalWalletTokenizationTwoFactorAuthenticationCode
            case "digital_wallet.tokenization_two_factor_authentication_code_sent": .digitalWalletTokenizationTwoFactorAuthenticationCodeSent
            case "digital_wallet.tokenization_updated": .digitalWalletTokenizationUpdated
            case "dispute_evidence.upload_failed": .disputeEvidenceUploadFailed
            case "dispute_transaction.created": .disputeTransactionCreated
            case "dispute_transaction.updated": .disputeTransactionUpdated
            case "dispute.updated": .disputeUpdated
            case "embed.session_generated": .embedSessionGenerated
            case "embed.viewed": .embedViewed
            case "external_bank_account.created": .externalBankAccountCreated
            case "external_bank_account.updated": .externalBankAccountUpdated
            case "external_payment.created": .externalPaymentCreated
            case "external_payment.updated": .externalPaymentUpdated
            case "financial_account.created": .financialAccountCreated
            case "financial_account.updated": .financialAccountUpdated
            case "funding_event.created": .fundingEventCreated
            case "internal_transaction.created": .internalTransactionCreated
            case "internal_transaction.updated": .internalTransactionUpdated
            case "loan_tape.created": .loanTapeCreated
            case "loan_tape.updated": .loanTapeUpdated
            case "management_operation.created": .managementOperationCreated
            case "management_operation.updated": .managementOperationUpdated
            case "network_total.created": .networkTotalCreated
            case "network_total.updated": .networkTotalUpdated
            case "payment_transaction.created": .paymentTransactionCreated
            case "payment_transaction.updated": .paymentTransactionUpdated
            case "settlement_report.updated": .settlementReportUpdated
            case "statements.created": .statementsCreated
            case "three_ds_authentication.challenge": .threeDsAuthenticationChallenge
            case "three_ds_authentication.created": .threeDsAuthenticationCreated
            case "three_ds_authentication.updated": .threeDsAuthenticationUpdated
            case "tokenization.approval_request": .tokenizationApprovalRequest
            case "tokenization.result": .tokenizationResult
            case "tokenization.two_factor_authentication_code": .tokenizationTwoFactorAuthenticationCode
            case "tokenization.two_factor_authentication_code_sent": .tokenizationTwoFactorAuthenticationCodeSent
            case "tokenization.updated": .tokenizationUpdated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountHolderDocumentUpdated: "account_holder_document.updated"
        case .accountHolderCreated: "account_holder.created"
        case .accountHolderUpdated: "account_holder.updated"
        case .accountHolderVerification: "account_holder.verification"
        case .authRulesBacktestReportCreated: "auth_rules.backtest_report.created"
        case .balanceUpdated: "balance.updated"
        case .bookTransferTransactionCreated: "book_transfer_transaction.created"
        case .bookTransferTransactionUpdated: "book_transfer_transaction.updated"
        case .cardAuthorizationChallenge: "card_authorization.challenge"
        case .cardAuthorizationChallengeResponse: "card_authorization.challenge_response"
        case .cardTransactionEnhancedDataCreated: "card_transaction.enhanced_data.created"
        case .cardTransactionEnhancedDataUpdated: "card_transaction.enhanced_data.updated"
        case .cardTransactionUpdated: "card_transaction.updated"
        case .cardConverted: "card.converted"
        case .cardCreated: "card.created"
        case .cardPinUpdated: "card.pin_updated"
        case .cardReissued: "card.reissued"
        case .cardRenewed: "card.renewed"
        case .cardShipped: "card.shipped"
        case .cardUpdated: "card.updated"
        case .claimDocumentAccepted: "claim_document.accepted"
        case .claimDocumentRejected: "claim_document.rejected"
        case .claimDocumentUploaded: "claim_document.uploaded"
        case .claimCreated: "claim.created"
        case .claimUpdated: "claim.updated"
        case .digitalWalletTokenizationResult: "digital_wallet.tokenization_result"
        case .digitalWalletTokenizationTwoFactorAuthenticationCode: "digital_wallet.tokenization_two_factor_authentication_code"
        case .digitalWalletTokenizationTwoFactorAuthenticationCodeSent: "digital_wallet.tokenization_two_factor_authentication_code_sent"
        case .digitalWalletTokenizationUpdated: "digital_wallet.tokenization_updated"
        case .disputeEvidenceUploadFailed: "dispute_evidence.upload_failed"
        case .disputeTransactionCreated: "dispute_transaction.created"
        case .disputeTransactionUpdated: "dispute_transaction.updated"
        case .disputeUpdated: "dispute.updated"
        case .embedSessionGenerated: "embed.session_generated"
        case .embedViewed: "embed.viewed"
        case .externalBankAccountCreated: "external_bank_account.created"
        case .externalBankAccountUpdated: "external_bank_account.updated"
        case .externalPaymentCreated: "external_payment.created"
        case .externalPaymentUpdated: "external_payment.updated"
        case .financialAccountCreated: "financial_account.created"
        case .financialAccountUpdated: "financial_account.updated"
        case .fundingEventCreated: "funding_event.created"
        case .internalTransactionCreated: "internal_transaction.created"
        case .internalTransactionUpdated: "internal_transaction.updated"
        case .loanTapeCreated: "loan_tape.created"
        case .loanTapeUpdated: "loan_tape.updated"
        case .managementOperationCreated: "management_operation.created"
        case .managementOperationUpdated: "management_operation.updated"
        case .networkTotalCreated: "network_total.created"
        case .networkTotalUpdated: "network_total.updated"
        case .paymentTransactionCreated: "payment_transaction.created"
        case .paymentTransactionUpdated: "payment_transaction.updated"
        case .settlementReportUpdated: "settlement_report.updated"
        case .statementsCreated: "statements.created"
        case .threeDsAuthenticationChallenge: "three_ds_authentication.challenge"
        case .threeDsAuthenticationCreated: "three_ds_authentication.created"
        case .threeDsAuthenticationUpdated: "three_ds_authentication.updated"
        case .tokenizationApprovalRequest: "tokenization.approval_request"
        case .tokenizationResult: "tokenization.result"
        case .tokenizationTwoFactorAuthenticationCode: "tokenization.two_factor_authentication_code"
        case .tokenizationTwoFactorAuthenticationCodeSent: "tokenization.two_factor_authentication_code_sent"
        case .tokenizationUpdated: "tokenization.updated"
        case .other(let value): value
        }
    }
}

extension LithicContracts1.V1.EventSubscriptions.Request.Create {
    public enum EventTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountHolderDocumentUpdated
        case accountHolderCreated
        case accountHolderUpdated
        case accountHolderVerification
        case authRulesBacktestReportCreated
        case balanceUpdated
        case bookTransferTransactionCreated
        case bookTransferTransactionUpdated
        case cardAuthorizationChallenge
        case cardAuthorizationChallengeResponse
        case cardTransactionEnhancedDataCreated
        case cardTransactionEnhancedDataUpdated
        case cardTransactionUpdated
        case cardConverted
        case cardCreated
        case cardPinUpdated
        case cardReissued
        case cardRenewed
        case cardShipped
        case cardUpdated
        case claimDocumentAccepted
        case claimDocumentRejected
        case claimDocumentUploaded
        case claimCreated
        case claimUpdated
        case digitalWalletTokenizationResult
        case digitalWalletTokenizationTwoFactorAuthenticationCode
        case digitalWalletTokenizationTwoFactorAuthenticationCodeSent
        case digitalWalletTokenizationUpdated
        case disputeEvidenceUploadFailed
        case disputeTransactionCreated
        case disputeTransactionUpdated
        case disputeUpdated
        case embedSessionGenerated
        case embedViewed
        case externalBankAccountCreated
        case externalBankAccountUpdated
        case externalPaymentCreated
        case externalPaymentUpdated
        case financialAccountCreated
        case financialAccountUpdated
        case fundingEventCreated
        case internalTransactionCreated
        case internalTransactionUpdated
        case loanTapeCreated
        case loanTapeUpdated
        case managementOperationCreated
        case managementOperationUpdated
        case networkTotalCreated
        case networkTotalUpdated
        case paymentTransactionCreated
        case paymentTransactionUpdated
        case settlementReportUpdated
        case statementsCreated
        case threeDsAuthenticationChallenge
        case threeDsAuthenticationCreated
        case threeDsAuthenticationUpdated
        case tokenizationApprovalRequest
        case tokenizationResult
        case tokenizationTwoFactorAuthenticationCode
        case tokenizationTwoFactorAuthenticationCodeSent
        case tokenizationUpdated
        case other(String)
    }
}

extension LithicContracts1.V1.EventSubscriptions.Request.Update.EventTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account_holder_document.updated": .accountHolderDocumentUpdated
            case "account_holder.created": .accountHolderCreated
            case "account_holder.updated": .accountHolderUpdated
            case "account_holder.verification": .accountHolderVerification
            case "auth_rules.backtest_report.created": .authRulesBacktestReportCreated
            case "balance.updated": .balanceUpdated
            case "book_transfer_transaction.created": .bookTransferTransactionCreated
            case "book_transfer_transaction.updated": .bookTransferTransactionUpdated
            case "card_authorization.challenge": .cardAuthorizationChallenge
            case "card_authorization.challenge_response": .cardAuthorizationChallengeResponse
            case "card_transaction.enhanced_data.created": .cardTransactionEnhancedDataCreated
            case "card_transaction.enhanced_data.updated": .cardTransactionEnhancedDataUpdated
            case "card_transaction.updated": .cardTransactionUpdated
            case "card.converted": .cardConverted
            case "card.created": .cardCreated
            case "card.pin_updated": .cardPinUpdated
            case "card.reissued": .cardReissued
            case "card.renewed": .cardRenewed
            case "card.shipped": .cardShipped
            case "card.updated": .cardUpdated
            case "claim_document.accepted": .claimDocumentAccepted
            case "claim_document.rejected": .claimDocumentRejected
            case "claim_document.uploaded": .claimDocumentUploaded
            case "claim.created": .claimCreated
            case "claim.updated": .claimUpdated
            case "digital_wallet.tokenization_result": .digitalWalletTokenizationResult
            case "digital_wallet.tokenization_two_factor_authentication_code": .digitalWalletTokenizationTwoFactorAuthenticationCode
            case "digital_wallet.tokenization_two_factor_authentication_code_sent": .digitalWalletTokenizationTwoFactorAuthenticationCodeSent
            case "digital_wallet.tokenization_updated": .digitalWalletTokenizationUpdated
            case "dispute_evidence.upload_failed": .disputeEvidenceUploadFailed
            case "dispute_transaction.created": .disputeTransactionCreated
            case "dispute_transaction.updated": .disputeTransactionUpdated
            case "dispute.updated": .disputeUpdated
            case "embed.session_generated": .embedSessionGenerated
            case "embed.viewed": .embedViewed
            case "external_bank_account.created": .externalBankAccountCreated
            case "external_bank_account.updated": .externalBankAccountUpdated
            case "external_payment.created": .externalPaymentCreated
            case "external_payment.updated": .externalPaymentUpdated
            case "financial_account.created": .financialAccountCreated
            case "financial_account.updated": .financialAccountUpdated
            case "funding_event.created": .fundingEventCreated
            case "internal_transaction.created": .internalTransactionCreated
            case "internal_transaction.updated": .internalTransactionUpdated
            case "loan_tape.created": .loanTapeCreated
            case "loan_tape.updated": .loanTapeUpdated
            case "management_operation.created": .managementOperationCreated
            case "management_operation.updated": .managementOperationUpdated
            case "network_total.created": .networkTotalCreated
            case "network_total.updated": .networkTotalUpdated
            case "payment_transaction.created": .paymentTransactionCreated
            case "payment_transaction.updated": .paymentTransactionUpdated
            case "settlement_report.updated": .settlementReportUpdated
            case "statements.created": .statementsCreated
            case "three_ds_authentication.challenge": .threeDsAuthenticationChallenge
            case "three_ds_authentication.created": .threeDsAuthenticationCreated
            case "three_ds_authentication.updated": .threeDsAuthenticationUpdated
            case "tokenization.approval_request": .tokenizationApprovalRequest
            case "tokenization.result": .tokenizationResult
            case "tokenization.two_factor_authentication_code": .tokenizationTwoFactorAuthenticationCode
            case "tokenization.two_factor_authentication_code_sent": .tokenizationTwoFactorAuthenticationCodeSent
            case "tokenization.updated": .tokenizationUpdated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountHolderDocumentUpdated: "account_holder_document.updated"
        case .accountHolderCreated: "account_holder.created"
        case .accountHolderUpdated: "account_holder.updated"
        case .accountHolderVerification: "account_holder.verification"
        case .authRulesBacktestReportCreated: "auth_rules.backtest_report.created"
        case .balanceUpdated: "balance.updated"
        case .bookTransferTransactionCreated: "book_transfer_transaction.created"
        case .bookTransferTransactionUpdated: "book_transfer_transaction.updated"
        case .cardAuthorizationChallenge: "card_authorization.challenge"
        case .cardAuthorizationChallengeResponse: "card_authorization.challenge_response"
        case .cardTransactionEnhancedDataCreated: "card_transaction.enhanced_data.created"
        case .cardTransactionEnhancedDataUpdated: "card_transaction.enhanced_data.updated"
        case .cardTransactionUpdated: "card_transaction.updated"
        case .cardConverted: "card.converted"
        case .cardCreated: "card.created"
        case .cardPinUpdated: "card.pin_updated"
        case .cardReissued: "card.reissued"
        case .cardRenewed: "card.renewed"
        case .cardShipped: "card.shipped"
        case .cardUpdated: "card.updated"
        case .claimDocumentAccepted: "claim_document.accepted"
        case .claimDocumentRejected: "claim_document.rejected"
        case .claimDocumentUploaded: "claim_document.uploaded"
        case .claimCreated: "claim.created"
        case .claimUpdated: "claim.updated"
        case .digitalWalletTokenizationResult: "digital_wallet.tokenization_result"
        case .digitalWalletTokenizationTwoFactorAuthenticationCode: "digital_wallet.tokenization_two_factor_authentication_code"
        case .digitalWalletTokenizationTwoFactorAuthenticationCodeSent: "digital_wallet.tokenization_two_factor_authentication_code_sent"
        case .digitalWalletTokenizationUpdated: "digital_wallet.tokenization_updated"
        case .disputeEvidenceUploadFailed: "dispute_evidence.upload_failed"
        case .disputeTransactionCreated: "dispute_transaction.created"
        case .disputeTransactionUpdated: "dispute_transaction.updated"
        case .disputeUpdated: "dispute.updated"
        case .embedSessionGenerated: "embed.session_generated"
        case .embedViewed: "embed.viewed"
        case .externalBankAccountCreated: "external_bank_account.created"
        case .externalBankAccountUpdated: "external_bank_account.updated"
        case .externalPaymentCreated: "external_payment.created"
        case .externalPaymentUpdated: "external_payment.updated"
        case .financialAccountCreated: "financial_account.created"
        case .financialAccountUpdated: "financial_account.updated"
        case .fundingEventCreated: "funding_event.created"
        case .internalTransactionCreated: "internal_transaction.created"
        case .internalTransactionUpdated: "internal_transaction.updated"
        case .loanTapeCreated: "loan_tape.created"
        case .loanTapeUpdated: "loan_tape.updated"
        case .managementOperationCreated: "management_operation.created"
        case .managementOperationUpdated: "management_operation.updated"
        case .networkTotalCreated: "network_total.created"
        case .networkTotalUpdated: "network_total.updated"
        case .paymentTransactionCreated: "payment_transaction.created"
        case .paymentTransactionUpdated: "payment_transaction.updated"
        case .settlementReportUpdated: "settlement_report.updated"
        case .statementsCreated: "statements.created"
        case .threeDsAuthenticationChallenge: "three_ds_authentication.challenge"
        case .threeDsAuthenticationCreated: "three_ds_authentication.created"
        case .threeDsAuthenticationUpdated: "three_ds_authentication.updated"
        case .tokenizationApprovalRequest: "tokenization.approval_request"
        case .tokenizationResult: "tokenization.result"
        case .tokenizationTwoFactorAuthenticationCode: "tokenization.two_factor_authentication_code"
        case .tokenizationTwoFactorAuthenticationCodeSent: "tokenization.two_factor_authentication_code_sent"
        case .tokenizationUpdated: "tokenization.updated"
        case .other(let value): value
        }
    }
}

extension LithicContracts1.V1.EventSubscriptions.Request.Update {
    public enum EventTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountHolderDocumentUpdated
        case accountHolderCreated
        case accountHolderUpdated
        case accountHolderVerification
        case authRulesBacktestReportCreated
        case balanceUpdated
        case bookTransferTransactionCreated
        case bookTransferTransactionUpdated
        case cardAuthorizationChallenge
        case cardAuthorizationChallengeResponse
        case cardTransactionEnhancedDataCreated
        case cardTransactionEnhancedDataUpdated
        case cardTransactionUpdated
        case cardConverted
        case cardCreated
        case cardPinUpdated
        case cardReissued
        case cardRenewed
        case cardShipped
        case cardUpdated
        case claimDocumentAccepted
        case claimDocumentRejected
        case claimDocumentUploaded
        case claimCreated
        case claimUpdated
        case digitalWalletTokenizationResult
        case digitalWalletTokenizationTwoFactorAuthenticationCode
        case digitalWalletTokenizationTwoFactorAuthenticationCodeSent
        case digitalWalletTokenizationUpdated
        case disputeEvidenceUploadFailed
        case disputeTransactionCreated
        case disputeTransactionUpdated
        case disputeUpdated
        case embedSessionGenerated
        case embedViewed
        case externalBankAccountCreated
        case externalBankAccountUpdated
        case externalPaymentCreated
        case externalPaymentUpdated
        case financialAccountCreated
        case financialAccountUpdated
        case fundingEventCreated
        case internalTransactionCreated
        case internalTransactionUpdated
        case loanTapeCreated
        case loanTapeUpdated
        case managementOperationCreated
        case managementOperationUpdated
        case networkTotalCreated
        case networkTotalUpdated
        case paymentTransactionCreated
        case paymentTransactionUpdated
        case settlementReportUpdated
        case statementsCreated
        case threeDsAuthenticationChallenge
        case threeDsAuthenticationCreated
        case threeDsAuthenticationUpdated
        case tokenizationApprovalRequest
        case tokenizationResult
        case tokenizationTwoFactorAuthenticationCode
        case tokenizationTwoFactorAuthenticationCodeSent
        case tokenizationUpdated
        case other(String)
    }
}
