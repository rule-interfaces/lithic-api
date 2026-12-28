public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommonData: Hashable, Sendable, JSON.Coded {
        public var tax: Lithic.TaxData
        public var lineItems: [Lithic.LineItem]
        public var customerReferenceNumber: String?
        public var merchantReferenceNumber: String?
        public var orderDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            tax: Lithic.TaxData,
            lineItems: [Lithic.LineItem],
            customerReferenceNumber: String? = nil,
            merchantReferenceNumber: String? = nil,
            orderDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.tax = tax
            self.lineItems = lineItems
            self.customerReferenceNumber = customerReferenceNumber
            self.merchantReferenceNumber = merchantReferenceNumber
            self.orderDate = orderDate
        }
    }
}
