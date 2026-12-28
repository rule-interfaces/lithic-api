public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1 {
    public struct Tokenizations: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var tokenizations: Lithic.Path.V1.Tokenizations { .init(contract: contract) }
}

extension Lithic.Path.V1.Tokenizations {
    public func list(
        accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        tokenizationChannel: LithicContracts2.V1.Tokenizations.Request.ListQuery.TokenizationChannel? = nil,
        endingBefore: String? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> LithicContracts2.V1.Tokenizations.Reply.List {
        try await self.contract.v1.tokenizations.list(
            LithicContracts2.V1.Tokenizations.Request.ListQuery(
                accountToken: accountToken,
                begin: begin,
                cardToken: cardToken,
                end: end,
                tokenizationChannel: tokenizationChannel,
                endingBefore: endingBefore,
                pageSize: pageSize,
                startingAfter: startingAfter
            )
        )
    }
}
