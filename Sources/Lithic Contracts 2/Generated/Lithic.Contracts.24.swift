public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lithic_Types

extension LithicContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpRanges: IpRanges.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Lithic.Failure) -> LithicContracts2.V1.IpRanges.Reply.Get
        }
    }
}

extension LithicContracts2.V1.IpRanges: HTTP.Interface {}

extension LithicContracts2.V1.IpRanges.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ip_ranges"
    }
}

extension LithicContracts2.V1.IpRanges {
    public enum Reply {}
}

extension LithicContracts2.V1.IpRanges.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var responders: [String]
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(responders: [String], updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.responders = responders
            self.updated = updated
        }
    }
}
