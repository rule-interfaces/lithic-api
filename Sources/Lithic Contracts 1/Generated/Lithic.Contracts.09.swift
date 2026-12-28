public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_2

extension LithicContracts1.V1.Cards {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SearchByPan: SearchByPan.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LithicContracts1.V1.Cards.SearchByPan.Request.Create) async throws(Lithic.Failure) -> Lithic.PciCardResponse
        }
    }
}

extension LithicContracts1.V1.Cards.SearchByPan: HTTP.Interface {}

extension LithicContracts1.V1.Cards.SearchByPan.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/cards/search_by_pan"
        HTTP.Body.json(LithicContracts1.V1.Cards.SearchByPan.Request.Create.self)
    }
}

extension LithicContracts1.V1.Cards.SearchByPan {
    public enum Request {}
}

extension LithicContracts1.V1.Cards.SearchByPan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var pan: String

        public init(pan: String) {
            self.pan = pan
        }
    }
}

extension LithicContracts1.V1.Cards.SearchByPan.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "pan": "hidden"
            ],
            displayStyle: .struct
        )
    }
}
