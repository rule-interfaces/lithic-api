public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_2

extension LithicContracts1.V1.CreditProducts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PrimeRates: PrimeRates.Interface, Sendable {
        public protocol Interface {
            func list(creditProductToken: String, _ query: LithicContracts1.V1.CreditProducts.PrimeRates.Request.ListQuery) async throws(Lithic.Failure) -> Lithic.PrimeRatesResponse
            func create(creditProductToken: String, _ request: LithicContracts1.V1.CreditProducts.PrimeRates.Request.Create) async throws(Lithic.Failure)
        }
    }
}

extension LithicContracts1.V1.CreditProducts.PrimeRates: HTTP.Interface {}

extension LithicContracts1.V1.CreditProducts.PrimeRates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/credit_products"
        \.creditProductToken
        "prime_rates"
        HTTP.Query.form(LithicContracts1.V1.CreditProducts.PrimeRates.Request.ListQuery.self)
    }
}

extension LithicContracts1.V1.CreditProducts.PrimeRates.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/credit_products"
        \.creditProductToken
        "prime_rates"
        HTTP.Body.json(LithicContracts1.V1.CreditProducts.PrimeRates.Request.Create.self)
    }
}

extension LithicContracts1.V1.CreditProducts.PrimeRates {
    public enum Request {}
}

extension LithicContracts1.V1.CreditProducts.PrimeRates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var startingAfter: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var endingBefore: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(startingAfter: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, endingBefore: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.startingAfter = startingAfter
            self.endingBefore = endingBefore
        }
    }
}

extension LithicContracts1.V1.CreditProducts.PrimeRates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var rate: String

        public init(effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, rate: String) {
            self.effectiveDate = effectiveDate
            self.rate = rate
        }
    }
}
