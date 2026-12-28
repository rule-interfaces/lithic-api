public import JSON
public import Lithic_Types_1

extension Lithic {
    public enum WebPushProvisioningResponse: Hashable, Sendable, JSON.Coded {
        indirect case appleWebPushProvisioningResponse(Lithic.AppleWebPushProvisioningResponse)
        indirect case googleWebPushProvisioningResponse(Lithic.GoogleWebPushProvisioningResponse)
        case other(JSON)
    }
}

extension Lithic.WebPushProvisioningResponse {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Lithic.has(json, ["jws", "state"]) { return .appleWebPushProvisioningResponse(try Lithic.AppleWebPushProvisioningResponse.coder.parse(json: json)) }
                if json.isObject { return .googleWebPushProvisioningResponse(try Lithic.GoogleWebPushProvisioningResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appleWebPushProvisioningResponse(let value): try Lithic.AppleWebPushProvisioningResponse.coder.json(value)
                case .googleWebPushProvisioningResponse(let value): try Lithic.GoogleWebPushProvisioningResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
