public import Coder
public import IETF_RFC_3339
import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.CreditProduct {
    public struct PrimeRates: Sendable {
        package let contract: LithicContracts.API
        package let creditProductToken: String
    }
}

extension Lithic.Path.V1.CreditProduct {
    public var primeRates: Lithic.Path.V1.CreditProduct.PrimeRates { .init(contract: contract, creditProductToken: creditProductToken) }
}

extension Lithic.Path.V1.CreditProduct.PrimeRates {
    public func list(
        startingAfter: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        endingBefore: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Lithic.Failure) -> Lithic.PrimeRatesResponse {
        try await self.contract.v1.creditProducts.primeRates.list(
            creditProductToken: self.creditProductToken,
            LithicContracts1.V1.CreditProducts.PrimeRates.Request.ListQuery(startingAfter: startingAfter, endingBefore: endingBefore)
        )
    }

    public func create(effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, rate: String) async throws(Lithic.Failure) {
        try await self.contract.v1.creditProducts.primeRates.create(
            creditProductToken: self.creditProductToken,
            LithicContracts1.V1.CreditProducts.PrimeRates.Request.Create(effectiveDate: effectiveDate, rate: rate)
        )
    }
}
