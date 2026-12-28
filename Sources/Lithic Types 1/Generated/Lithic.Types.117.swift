public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentVelocityFilters: Hashable, Sendable, JSON.Coded {
        public var includePolarities: [Lithic.PaymentVelocityFilters.IncludePolarities]?
        public var includePaymentTypes: [Lithic.PaymentVelocityFilters.IncludePaymentTypes]?
        public var includeStatuses: [Lithic.PaymentVelocityFilters.IncludeStatuses]?
        public var result: Lithic.PaymentVelocityFilters.Result?
        public var includeTags: [String: String]?
        public var excludeTags: [String: String]?

        public init(
            includePolarities: [Lithic.PaymentVelocityFilters.IncludePolarities]? = nil,
            includePaymentTypes: [Lithic.PaymentVelocityFilters.IncludePaymentTypes]? = nil,
            includeStatuses: [Lithic.PaymentVelocityFilters.IncludeStatuses]? = nil,
            result: Lithic.PaymentVelocityFilters.Result? = nil,
            includeTags: [String: String]? = nil,
            excludeTags: [String: String]? = nil
        ) {
            self.includePolarities = includePolarities
            self.includePaymentTypes = includePaymentTypes
            self.includeStatuses = includeStatuses
            self.result = result
            self.includeTags = includeTags
            self.excludeTags = excludeTags
        }
    }
}

extension Lithic.PaymentVelocityFilters.IncludePolarities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREDIT": .credit
            case "DEBIT": .debit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "CREDIT"
        case .debit: "DEBIT"
        case .other(let value): value
        }
    }
}

extension Lithic.PaymentVelocityFilters.IncludePaymentTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ORIGINATION": .origination
            case "RECEIPT": .receipt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .origination: "ORIGINATION"
        case .receipt: "RECEIPT"
        case .other(let value): value
        }
    }
}

extension Lithic.PaymentVelocityFilters.IncludeStatuses {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "SETTLED": .settled
            case "DECLINED": .declined
            case "REVERSED": .reversed
            case "CANCELED": .canceled
            case "RETURNED": .returned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .settled: "SETTLED"
        case .declined: "DECLINED"
        case .reversed: "REVERSED"
        case .canceled: "CANCELED"
        case .returned: "RETURNED"
        case .other(let value): value
        }
    }
}

extension Lithic.PaymentVelocityFilters.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "DECLINED": .declined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .declined: "DECLINED"
        case .other(let value): value
        }
    }
}

extension Lithic.PaymentVelocityFilters {
    public enum IncludePolarities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case other(String)
    }
}

extension Lithic.PaymentVelocityFilters {
    public enum IncludePaymentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case origination
        case receipt
        case other(String)
    }
}

extension Lithic.PaymentVelocityFilters {
    public enum IncludeStatuses: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case settled
        case declined
        case reversed
        case canceled
        case returned
        case other(String)
    }
}

extension Lithic.PaymentVelocityFilters {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case other(String)
    }
}
