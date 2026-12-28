public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lithic_Types

extension LithicContracts2.V1.Simulate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventSubscriptions: EventSubscriptions.Interface, Sendable {
        public protocol Interface {
            func sendExample(eventSubscriptionToken: String, _ request: LithicContracts2.V1.Simulate.EventSubscriptions.Request.SendExample) async throws(Lithic.Failure)
        }
    }
}

extension LithicContracts2.V1.Simulate.EventSubscriptions: HTTP.Interface {}

extension LithicContracts2.V1.Simulate.EventSubscriptions.SendExample: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/simulate/event_subscriptions"
        \.eventSubscriptionToken
        "send_example"
        HTTP.Body.json(LithicContracts2.V1.Simulate.EventSubscriptions.Request.SendExample.self)
    }
}

extension LithicContracts2.V1.Simulate.EventSubscriptions {
    public enum Request {}
}

extension LithicContracts2.V1.Simulate.EventSubscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendExample: Hashable, Sendable, JSON.Coded {
        public var eventType: LithicContracts2.V1.Simulate.EventSubscriptions.Request.SendExample.EventType?

        public init(eventType: LithicContracts2.V1.Simulate.EventSubscriptions.Request.SendExample.EventType? = nil) {
            self.eventType = eventType
        }
    }
}

extension LithicContracts2.V1.Simulate.EventSubscriptions.Request.SendExample.EventType {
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

extension LithicContracts2.V1.Simulate.EventSubscriptions.Request.SendExample {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
