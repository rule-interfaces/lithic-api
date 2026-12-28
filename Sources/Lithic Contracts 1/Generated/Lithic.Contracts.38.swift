public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_1

extension LithicContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var attempts: LithicContracts1.V1.Events.Attempts { get }
            var eventSubscriptions: LithicContracts1.V1.Events.EventSubscriptions { get }
            func list(_ query: LithicContracts1.V1.Events.Request.ListQuery) async throws(Lithic.Failure) -> LithicContracts1.V1.Events.Reply.List
            func get(eventToken: String) async throws(Lithic.Failure) -> Lithic.Event
        }
    }
}

extension LithicContracts1.V1.Events: HTTP.Interface {}

extension LithicContracts1.V1.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/events"
        HTTP.Query.form(LithicContracts1.V1.Events.Request.ListQuery.self)
    }
}

extension LithicContracts1.V1.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/events"
        \.eventToken
    }
}

extension LithicContracts1.V1.Events {
    public enum Request {}
}

extension LithicContracts1.V1.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var eventTypes: Lithic.Joined<LithicContracts1.V1.Events.Request.ListQuery.EventTypes>?
        public var withContent: Bool?
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingBefore: String?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(
            eventTypes: Lithic.Joined<LithicContracts1.V1.Events.Request.ListQuery.EventTypes>? = nil,
            withContent: Bool? = nil,
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingBefore: String? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.eventTypes = eventTypes
            self.withContent = withContent
            self.begin = begin
            self.end = end
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts1.V1.Events {
    public enum Reply {}
}

extension LithicContracts1.V1.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.Event]
        public var hasMore: Bool

        public init(data: [Lithic.Event], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension LithicContracts1.V1.Events.Request.ListQuery.EventTypes {
    public var description: String { rawValue }
}

extension LithicContracts1.V1.Events.Request.ListQuery {
    public enum EventTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accountHolderDocumentUpdated = "account_holder_document.updated"
        case accountHolderCreated = "account_holder.created"
        case accountHolderUpdated = "account_holder.updated"
        case accountHolderVerification = "account_holder.verification"
        case authRulesBacktestReportCreated = "auth_rules.backtest_report.created"
        case balanceUpdated = "balance.updated"
        case bookTransferTransactionCreated = "book_transfer_transaction.created"
        case bookTransferTransactionUpdated = "book_transfer_transaction.updated"
        case cardAuthorizationChallenge = "card_authorization.challenge"
        case cardAuthorizationChallengeResponse = "card_authorization.challenge_response"
        case cardTransactionEnhancedDataCreated = "card_transaction.enhanced_data.created"
        case cardTransactionEnhancedDataUpdated = "card_transaction.enhanced_data.updated"
        case cardTransactionUpdated = "card_transaction.updated"
        case cardConverted = "card.converted"
        case cardCreated = "card.created"
        case cardPinUpdated = "card.pin_updated"
        case cardReissued = "card.reissued"
        case cardRenewed = "card.renewed"
        case cardShipped = "card.shipped"
        case cardUpdated = "card.updated"
        case claimDocumentAccepted = "claim_document.accepted"
        case claimDocumentRejected = "claim_document.rejected"
        case claimDocumentUploaded = "claim_document.uploaded"
        case claimCreated = "claim.created"
        case claimUpdated = "claim.updated"
        case digitalWalletTokenizationResult = "digital_wallet.tokenization_result"
        case digitalWalletTokenizationTwoFactorAuthenticationCode = "digital_wallet.tokenization_two_factor_authentication_code"
        case digitalWalletTokenizationTwoFactorAuthenticationCodeSent = "digital_wallet.tokenization_two_factor_authentication_code_sent"
        case digitalWalletTokenizationUpdated = "digital_wallet.tokenization_updated"
        case disputeEvidenceUploadFailed = "dispute_evidence.upload_failed"
        case disputeTransactionCreated = "dispute_transaction.created"
        case disputeTransactionUpdated = "dispute_transaction.updated"
        case disputeUpdated = "dispute.updated"
        case embedSessionGenerated = "embed.session_generated"
        case embedViewed = "embed.viewed"
        case externalBankAccountCreated = "external_bank_account.created"
        case externalBankAccountUpdated = "external_bank_account.updated"
        case externalPaymentCreated = "external_payment.created"
        case externalPaymentUpdated = "external_payment.updated"
        case financialAccountCreated = "financial_account.created"
        case financialAccountUpdated = "financial_account.updated"
        case fundingEventCreated = "funding_event.created"
        case internalTransactionCreated = "internal_transaction.created"
        case internalTransactionUpdated = "internal_transaction.updated"
        case loanTapeCreated = "loan_tape.created"
        case loanTapeUpdated = "loan_tape.updated"
        case managementOperationCreated = "management_operation.created"
        case managementOperationUpdated = "management_operation.updated"
        case networkTotalCreated = "network_total.created"
        case networkTotalUpdated = "network_total.updated"
        case paymentTransactionCreated = "payment_transaction.created"
        case paymentTransactionUpdated = "payment_transaction.updated"
        case settlementReportUpdated = "settlement_report.updated"
        case statementsCreated = "statements.created"
        case threeDsAuthenticationChallenge = "three_ds_authentication.challenge"
        case threeDsAuthenticationCreated = "three_ds_authentication.created"
        case threeDsAuthenticationUpdated = "three_ds_authentication.updated"
        case tokenizationApprovalRequest = "tokenization.approval_request"
        case tokenizationResult = "tokenization.result"
        case tokenizationTwoFactorAuthenticationCode = "tokenization.two_factor_authentication_code"
        case tokenizationTwoFactorAuthenticationCodeSent = "tokenization.two_factor_authentication_code_sent"
        case tokenizationUpdated = "tokenization.updated"
    }
}
