public import JSON
public import Lithic_Types_1

extension Lithic {
    public enum AuthRuleParameters: Hashable, Sendable, JSON.Coded {
        indirect case velocityLimitParameters(Lithic.VelocityLimitParameters)
        indirect case merchantLockParameters(Lithic.MerchantLockParameters)
        indirect case conditional3DsActionParameters(Lithic.Conditional3DsActionParameters)
        indirect case conditionalAuthorizationActionParameters(Lithic.ConditionalAuthorizationActionParameters)
        indirect case conditionalAchActionParameters(Lithic.ConditionalAchActionParameters)
        indirect case conditionalTokenizationActionParameters(Lithic.ConditionalTokenizationActionParameters)
        indirect case conditionalCardTransactionUpdateActionParameters(Lithic.ConditionalCardTransactionUpdateActionParameters)
        indirect case conditionalAchPaymentUpdateActionParameters(Lithic.ConditionalAchPaymentUpdateActionParameters)
        indirect case typescriptCodeParameters(Lithic.TypescriptCodeParameters)
        case other(JSON)
    }
}

extension Lithic.AuthRuleParameters {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Lithic.has(json, ["scope", "period"]) { return .velocityLimitParameters(try Lithic.VelocityLimitParameters.coder.parse(json: json)) }
                if json.isObject && Lithic.has(json, ["action", "conditions"]) {
                    do throws(JSON.Error) {
                        return .conditional3DsActionParameters(try Lithic.Conditional3DsActionParameters.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Lithic.has(json, ["action", "conditions"]) {
                    do throws(JSON.Error) {
                        return .conditionalAuthorizationActionParameters(try Lithic.ConditionalAuthorizationActionParameters.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Lithic.has(json, ["action", "conditions"]) {
                    do throws(JSON.Error) {
                        return .conditionalAchActionParameters(try Lithic.ConditionalAchActionParameters.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Lithic.has(json, ["action", "conditions"]) {
                    do throws(JSON.Error) {
                        return .conditionalTokenizationActionParameters(try Lithic.ConditionalTokenizationActionParameters.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Lithic.has(json, ["action", "conditions"]) {
                    do throws(JSON.Error) {
                        return .conditionalCardTransactionUpdateActionParameters(try Lithic.ConditionalCardTransactionUpdateActionParameters.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Lithic.has(json, ["action", "conditions"]) {
                    return .conditionalAchPaymentUpdateActionParameters(try Lithic.ConditionalAchPaymentUpdateActionParameters.coder.parse(json: json))
                }
                if json.isObject && Lithic.has(json, ["features", "code"]) { return .typescriptCodeParameters(try Lithic.TypescriptCodeParameters.coder.parse(json: json)) }
                if json.isObject && Lithic.has(json, ["merchants"]) { return .merchantLockParameters(try Lithic.MerchantLockParameters.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .velocityLimitParameters(let value): try Lithic.VelocityLimitParameters.coder.json(value)
                case .merchantLockParameters(let value): try Lithic.MerchantLockParameters.coder.json(value)
                case .conditional3DsActionParameters(let value): try Lithic.Conditional3DsActionParameters.coder.json(value)
                case .conditionalAuthorizationActionParameters(let value): try Lithic.ConditionalAuthorizationActionParameters.coder.json(value)
                case .conditionalAchActionParameters(let value): try Lithic.ConditionalAchActionParameters.coder.json(value)
                case .conditionalTokenizationActionParameters(let value): try Lithic.ConditionalTokenizationActionParameters.coder.json(value)
                case .conditionalCardTransactionUpdateActionParameters(let value): try Lithic.ConditionalCardTransactionUpdateActionParameters.coder.json(value)
                case .conditionalAchPaymentUpdateActionParameters(let value): try Lithic.ConditionalAchPaymentUpdateActionParameters.coder.json(value)
                case .typescriptCodeParameters(let value): try Lithic.TypescriptCodeParameters.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
