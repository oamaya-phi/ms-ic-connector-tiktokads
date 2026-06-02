%dw 2.8

import ConnectionElement, TestConnectionElement from com::mulesoft::connectivity::Metadata

import ApiKeyAuthSchema, defineApiKeyHttpConnectionProvider, HttpConnection from com::mulesoft::connectivity::transport::Http

@TestConnectionElement()
var test = {
  validate: (connection: HttpConnection) -> do {
    var response = connection({
      method: "GET",
      path: "/open_api/v1.3/ad/get",
      queryParams: {},
      headers: {},
      cookie: {}
    })
    var code = response.body.code
    ---
    if (code == 40100 or code == 40102)
      { isValid: false, message: "Access token inválido o expirado (código TikTok: " ++ (code as String) ++ ")" }
    else
      { isValid: true }
  }
}

@ConnectionElement()
var AccessToken = defineApiKeyHttpConnectionProvider<ApiKeyAuthSchema & { baseUri: String }>((schema) -> {
  apiKey: schema.apiKey
}, (schema) -> {
  baseUri: schema.baseUri
}, {
  in: "header",
  name: "Access-Token"
})

