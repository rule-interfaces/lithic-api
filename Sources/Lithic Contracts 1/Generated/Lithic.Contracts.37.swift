public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Lithic_Types

extension LithicContracts1.V1.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventSubscriptions: EventSubscriptions.Interface, Sendable {
        public protocol Interface {
            func resend(eventToken: String, eventSubscriptionToken: String, _ request: JSON) async throws(Lithic.Failure)
        }
    }
}

extension LithicContracts1.V1.Events.EventSubscriptions: HTTP.Interface {}

extension LithicContracts1.V1.Events.EventSubscriptions.Resend: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/events"
        \.eventToken
        "event_subscriptions"
        \.eventSubscriptionToken
        "resend"
        HTTP.Body.json(JSON.self)
    }
}
