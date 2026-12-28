public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialAccountState: Hashable, Sendable, JSON.Coded {
        public var status: Lithic.FinancialAccountState.Status
        public var substatus: Lithic.FinancialAccountState.Substatus?

        public init(status: Lithic.FinancialAccountState.Status, substatus: Lithic.FinancialAccountState.Substatus? = nil) {
            self.status = status
            self.substatus = substatus
        }
    }
}

extension Lithic.FinancialAccountState.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "CLOSED": .closed
            case "SUSPENDED": .suspended
            case "PENDING": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .closed: "CLOSED"
        case .suspended: "SUSPENDED"
        case .pending: "PENDING"
        case .other(let value): value
        }
    }
}

extension Lithic.FinancialAccountState.Substatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHARGED_OFF_DELINQUENT": .chargedOffDelinquent
            case "CHARGED_OFF_FRAUD": .chargedOffFraud
            case "END_USER_REQUEST": .endUserRequest
            case "BANK_REQUEST": .bankRequest
            case "DELINQUENT": .delinquent
            case "INTEREST_AND_FEES_PAUSED": .interestAndFeesPaused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chargedOffDelinquent: "CHARGED_OFF_DELINQUENT"
        case .chargedOffFraud: "CHARGED_OFF_FRAUD"
        case .endUserRequest: "END_USER_REQUEST"
        case .bankRequest: "BANK_REQUEST"
        case .delinquent: "DELINQUENT"
        case .interestAndFeesPaused: "INTEREST_AND_FEES_PAUSED"
        case .other(let value): value
        }
    }
}

extension Lithic.FinancialAccountState {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case suspended
        case pending
        case other(String)
    }
}

extension Lithic.FinancialAccountState {
    public enum Substatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chargedOffDelinquent
        case chargedOffFraud
        case endUserRequest
        case bankRequest
        case delinquent
        case interestAndFeesPaused
        case other(String)
    }
}
