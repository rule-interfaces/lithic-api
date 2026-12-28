public import IETF_RFC_4648
public import Lithic_Contracts_1
public import Lithic_Types

extension Lithic.Path.V1 {
    public struct Embed: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var embed: Lithic.Path.V1.Embed { .init(contract: contract) }
}

extension Lithic.Path.V1.Embed {
    public func get(
        session: String,
        type: LithicContracts1.V1.EmbedValue.Request.GetQuery.TypeValue,
        styles: IETF.RFC.`4648`.Base64.Bytes? = nil,
        configuration: IETF.RFC.`4648`.Base64.Bytes? = nil
    ) async throws(Lithic.Failure) -> String {
        try await self.contract.v1.embedValue.get(LithicContracts1.V1.EmbedValue.Request.GetQuery(session: session, type: type, styles: styles, configuration: configuration))
    }
}
