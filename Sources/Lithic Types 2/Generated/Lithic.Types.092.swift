public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InterestDetails: Hashable, Sendable, JSON.Coded {
        public var interestCalculationMethod: Lithic.InterestDetails.InterestCalculationMethod
        public var effectiveApr: Lithic.CategoryDetails
        public var interestForPeriod: Lithic.CategoryDetails
        public var dailyBalanceAmounts: Lithic.CategoryDetails
        public var primeRate: String?
        public var minimumInterestCharged: Int64?
        public var actualInterestCharged: Int64?

        public init(
            interestCalculationMethod: Lithic.InterestDetails.InterestCalculationMethod,
            effectiveApr: Lithic.CategoryDetails,
            interestForPeriod: Lithic.CategoryDetails,
            dailyBalanceAmounts: Lithic.CategoryDetails,
            primeRate: String? = nil,
            minimumInterestCharged: Int64? = nil,
            actualInterestCharged: Int64? = nil
        ) {
            self.interestCalculationMethod = interestCalculationMethod
            self.effectiveApr = effectiveApr
            self.interestForPeriod = interestForPeriod
            self.dailyBalanceAmounts = dailyBalanceAmounts
            self.primeRate = primeRate
            self.minimumInterestCharged = minimumInterestCharged
            self.actualInterestCharged = actualInterestCharged
        }
    }
}

extension Lithic.InterestDetails.InterestCalculationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAILY": .daily
            case "AVERAGE_DAILY": .averageDaily
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "DAILY"
        case .averageDaily: "AVERAGE_DAILY"
        case .other(let value): value
        }
    }
}

extension Lithic.InterestDetails {
    public enum InterestCalculationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case averageDaily
        case other(String)
    }
}
