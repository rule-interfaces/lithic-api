public import JSON
public import Lithic_Types_1

extension Lithic {
    public enum AuthRuleEntity: Hashable, Sendable, JSON.Coded {
        indirect case authRuleProgramEntity(Lithic.AuthRuleProgramEntity)
        indirect case authRuleCardEntity(Lithic.AuthRuleCardEntity)
        indirect case authRuleAccountEntity(Lithic.AuthRuleAccountEntity)
        indirect case authRuleBusinessAccountEntity(Lithic.AuthRuleBusinessAccountEntity)
        indirect case authRuleCardTagEntity(Lithic.AuthRuleCardTagEntity)
        case other(JSON)
    }
}

extension Lithic.AuthRuleEntity {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("CARD_TAG") { return .authRuleCardTagEntity(try Lithic.AuthRuleCardTagEntity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CARD") { return .authRuleCardEntity(try Lithic.AuthRuleCardEntity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ACCOUNT") { return .authRuleAccountEntity(try Lithic.AuthRuleAccountEntity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("BUSINESS_ACCOUNT") { return .authRuleBusinessAccountEntity(try Lithic.AuthRuleBusinessAccountEntity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PROGRAM") { return .authRuleProgramEntity(try Lithic.AuthRuleProgramEntity.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .authRuleProgramEntity(let value): try Lithic.AuthRuleProgramEntity.coder.json(value)
                case .authRuleCardEntity(let value): try Lithic.AuthRuleCardEntity.coder.json(value)
                case .authRuleAccountEntity(let value): try Lithic.AuthRuleAccountEntity.coder.json(value)
                case .authRuleBusinessAccountEntity(let value): try Lithic.AuthRuleBusinessAccountEntity.coder.json(value)
                case .authRuleCardTagEntity(let value): try Lithic.AuthRuleCardTagEntity.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
