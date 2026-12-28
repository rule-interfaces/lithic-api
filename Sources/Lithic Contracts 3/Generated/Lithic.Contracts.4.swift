public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lithic_Types
public import Lithic_Types_1

extension LithicContracts3.V1.FundingEvents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Details: Details.Interface, Sendable {
        public protocol Interface {
            func get(fundingEventToken: String) async throws(Lithic.Failure) -> Lithic.FundingEventDetailsResponse
        }
    }
}

extension LithicContracts3.V1.FundingEvents.Details: HTTP.Interface {}

extension LithicContracts3.V1.FundingEvents.Details.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/funding_events"
        \.fundingEventToken
        "details"
    }
}
