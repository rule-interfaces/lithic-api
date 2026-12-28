#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import Lithic

    extension Lithic {
        public static func origin() throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://api.lithic.com")
        }

        public static func sandbox() throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://sandbox.lithic.com")
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            key: Lithic.Key,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            client
                .origin(origin)
                .header(IETF.RFC.`9110`.Field(name: .authorization, value: try .init(key.secret)))
        }
    }
#endif
