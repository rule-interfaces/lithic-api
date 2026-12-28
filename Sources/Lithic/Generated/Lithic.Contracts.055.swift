public import Coder
public import IETF_RFC_3986
public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1 {
    public struct ResponderEndpoints: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var responderEndpoints: Lithic.Path.V1.ResponderEndpoints { .init(contract: contract) }
}

extension Lithic.Path.V1.ResponderEndpoints {
    public func get(type: LithicContracts2.V1.ResponderEndpoints.Request.GetQuery.TypeValue) async throws(Lithic.Failure) -> LithicContracts2.V1.ResponderEndpoints.Reply.Get {
        try await self.contract.v1.responderEndpoints.get(LithicContracts2.V1.ResponderEndpoints.Request.GetQuery(type: type))
    }

    public func create(
        type: LithicContracts2.V1.ResponderEndpoints.Request.Create.TypeValue? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Lithic.Failure) -> LithicContracts2.V1.ResponderEndpoints.Reply.Create {
        try await self.contract.v1.responderEndpoints.create(LithicContracts2.V1.ResponderEndpoints.Request.Create(type: type, url: url))
    }

    public func delete(type: LithicContracts2.V1.ResponderEndpoints.Request.DeleteQuery.TypeValue) async throws(Lithic.Failure) {
        try await self.contract.v1.responderEndpoints.delete(LithicContracts2.V1.ResponderEndpoints.Request.DeleteQuery(type: type))
    }
}
