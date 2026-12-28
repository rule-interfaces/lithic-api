public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseEntity: Hashable, Sendable, JSON.Coded {
        public var entityType: Lithic.CaseEntity.EntityType
        public var entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(entityType: Lithic.CaseEntity.EntityType, entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.entityType = entityType
            self.entityToken = entityToken
        }
    }
}

extension Lithic.CaseEntity.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CARD": .card
            case "ACCOUNT": .account
            case "FINANCIAL_ACCOUNT": .financialAccount
            case "PROGRAM": .program
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "CARD"
        case .account: "ACCOUNT"
        case .financialAccount: "FINANCIAL_ACCOUNT"
        case .program: "PROGRAM"
        case .other(let value): value
        }
    }
}

extension Lithic.CaseEntity {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case account
        case financialAccount
        case program
        case other(String)
    }
}
