public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Lithic_Contracts_1
public import Lithic_Contracts_2
public import Lithic_Contracts_3

extension LithicContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var accountHolders: LithicContracts1.V1.AccountHolders { get }
            var accounts: LithicContracts1.V1.Accounts { get }
            var cards: LithicContracts1.V1.Cards { get }
            var authStream: LithicContracts1.V1.AuthStream { get }
            var balances: LithicContracts1.V1.Balances { get }
            var cardPrograms: LithicContracts1.V1.CardPrograms { get }
            var cardAuthorizations: LithicContracts1.V1.CardAuthorizations { get }
            var cardBulkOrders: LithicContracts1.V1.CardBulkOrders { get }
            var digitalCardArt: LithicContracts1.V1.DigitalCardArt { get }
            var disputes: LithicContracts1.V1.Disputes { get }
            var embedValue: LithicContracts1.V1.EmbedValue { get }
            var fraud: LithicContracts1.V1.Fraud { get }
            var transactions: LithicContracts1.V1.Transactions { get }
            var eventSubscriptions: LithicContracts1.V1.EventSubscriptions { get }
            var events: LithicContracts1.V1.Events { get }
            var blockchainRecipients: LithicContracts1.V1.BlockchainRecipients { get }
            var externalBankAccounts: LithicContracts1.V1.ExternalBankAccounts { get }
            var creditProducts: LithicContracts1.V1.CreditProducts { get }
            var financialAccounts: LithicContracts2.V1.FinancialAccounts { get }
            var holds: LithicContracts2.V1.Holds { get }
            var accountActivity: LithicContracts2.V1.AccountActivity { get }
            var payments: LithicContracts2.V1.Payments { get }
            var reports: LithicContracts2.V1.Reports { get }
            var responderEndpoints: LithicContracts2.V1.ResponderEndpoints { get }
            var ipRanges: LithicContracts2.V1.IpRanges { get }
            var simulate: LithicContracts2.V1.Simulate { get }
            var status: LithicContracts2.V1.Status { get }
            var threeDsAuthentication: LithicContracts2.V1.ThreeDsAuthentication { get }
            var threeDsDecisioning: LithicContracts2.V1.ThreeDsDecisioning { get }
            var tokenizationDecisioning: LithicContracts2.V1.TokenizationDecisioning { get }
            var tokenizations: LithicContracts2.V1.Tokenizations { get }
            var transactionMonitoring: LithicContracts2.V1.TransactionMonitoring { get }
            var transfer: LithicContracts2.V1.Transfer { get }
            var transferLimits: LithicContracts2.V1.TransferLimits { get }
            var bookTransfers: LithicContracts2.V1.BookTransfers { get }
            var externalPayments: LithicContracts3.V1.ExternalPayments { get }
            var managementOperations: LithicContracts3.V1.ManagementOperations { get }
            var networkPrograms: LithicContracts3.V1.NetworkPrograms { get }
            var fundingEvents: LithicContracts3.V1.FundingEvents { get }
        }
    }
}

extension LithicContracts.API.V1: HTTP.Interface {}

extension LithicContracts.API.V1 {
    public typealias AccountHolders = LithicContracts1.V1.AccountHolders
}

extension LithicContracts.API.V1 {
    public typealias Accounts = LithicContracts1.V1.Accounts
}

extension LithicContracts.API.V1 {
    public typealias Cards = LithicContracts1.V1.Cards
}

extension LithicContracts.API.V1 {
    public typealias AuthStream = LithicContracts1.V1.AuthStream
}

extension LithicContracts.API.V1 {
    public typealias Balances = LithicContracts1.V1.Balances
}

extension LithicContracts.API.V1 {
    public typealias CardPrograms = LithicContracts1.V1.CardPrograms
}

extension LithicContracts.API.V1 {
    public typealias CardAuthorizations = LithicContracts1.V1.CardAuthorizations
}

extension LithicContracts.API.V1 {
    public typealias CardBulkOrders = LithicContracts1.V1.CardBulkOrders
}

extension LithicContracts.API.V1 {
    public typealias DigitalCardArt = LithicContracts1.V1.DigitalCardArt
}

extension LithicContracts.API.V1 {
    public typealias Disputes = LithicContracts1.V1.Disputes
}

extension LithicContracts.API.V1 {
    public typealias EmbedValue = LithicContracts1.V1.EmbedValue
}

extension LithicContracts.API.V1 {
    public typealias Fraud = LithicContracts1.V1.Fraud
}

extension LithicContracts.API.V1 {
    public typealias Transactions = LithicContracts1.V1.Transactions
}

extension LithicContracts.API.V1 {
    public typealias EventSubscriptions = LithicContracts1.V1.EventSubscriptions
}

extension LithicContracts.API.V1 {
    public typealias Events = LithicContracts1.V1.Events
}

extension LithicContracts.API.V1 {
    public typealias BlockchainRecipients = LithicContracts1.V1.BlockchainRecipients
}

extension LithicContracts.API.V1 {
    public typealias ExternalBankAccounts = LithicContracts1.V1.ExternalBankAccounts
}

extension LithicContracts.API.V1 {
    public typealias CreditProducts = LithicContracts1.V1.CreditProducts
}

extension LithicContracts.API.V1 {
    public typealias FinancialAccounts = LithicContracts2.V1.FinancialAccounts
}

extension LithicContracts.API.V1 {
    public typealias Holds = LithicContracts2.V1.Holds
}

extension LithicContracts.API.V1 {
    public typealias AccountActivity = LithicContracts2.V1.AccountActivity
}

extension LithicContracts.API.V1 {
    public typealias Payments = LithicContracts2.V1.Payments
}

extension LithicContracts.API.V1 {
    public typealias Reports = LithicContracts2.V1.Reports
}

extension LithicContracts.API.V1 {
    public typealias ResponderEndpoints = LithicContracts2.V1.ResponderEndpoints
}

extension LithicContracts.API.V1 {
    public typealias IpRanges = LithicContracts2.V1.IpRanges
}

extension LithicContracts.API.V1 {
    public typealias Simulate = LithicContracts2.V1.Simulate
}

extension LithicContracts.API.V1 {
    public typealias Status = LithicContracts2.V1.Status
}

extension LithicContracts.API.V1 {
    public typealias ThreeDsAuthentication = LithicContracts2.V1.ThreeDsAuthentication
}

extension LithicContracts.API.V1 {
    public typealias ThreeDsDecisioning = LithicContracts2.V1.ThreeDsDecisioning
}

extension LithicContracts.API.V1 {
    public typealias TokenizationDecisioning = LithicContracts2.V1.TokenizationDecisioning
}

extension LithicContracts.API.V1 {
    public typealias Tokenizations = LithicContracts2.V1.Tokenizations
}

extension LithicContracts.API.V1 {
    public typealias TransactionMonitoring = LithicContracts2.V1.TransactionMonitoring
}

extension LithicContracts.API.V1 {
    public typealias Transfer = LithicContracts2.V1.Transfer
}

extension LithicContracts.API.V1 {
    public typealias TransferLimits = LithicContracts2.V1.TransferLimits
}

extension LithicContracts.API.V1 {
    public typealias BookTransfers = LithicContracts2.V1.BookTransfers
}

extension LithicContracts.API.V1 {
    public typealias ExternalPayments = LithicContracts3.V1.ExternalPayments
}

extension LithicContracts.API.V1 {
    public typealias ManagementOperations = LithicContracts3.V1.ManagementOperations
}

extension LithicContracts.API.V1 {
    public typealias NetworkPrograms = LithicContracts3.V1.NetworkPrograms
}

extension LithicContracts.API.V1 {
    public typealias FundingEvents = LithicContracts3.V1.FundingEvents
}
