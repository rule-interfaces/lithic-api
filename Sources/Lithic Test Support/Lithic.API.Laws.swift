public import Lithic

extension Lithic.API {
    public enum Laws {}
}

extension Lithic.API.Laws {
    public static func reads(_ call: Lithic.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Lithic.API.router)
    }
}
