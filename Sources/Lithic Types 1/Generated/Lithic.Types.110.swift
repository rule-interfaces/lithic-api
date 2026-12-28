public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339

extension Lithic {
    public enum ConditionalValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case any(Lithic.ConditionalValue.`Any`)
        indirect case list([String])
        indirect case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case other(JSON)
    }
}

extension Lithic.ConditionalValue.`Any` {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Lithic.ConditionalValue {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .any(try Lithic.ConditionalValue.`Any`.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isString { return .dateTime(try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .any(let value): try Lithic.ConditionalValue.`Any`.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Lithic.ConditionalValue {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case number(Double)
        case other(JSON)
    }
}
