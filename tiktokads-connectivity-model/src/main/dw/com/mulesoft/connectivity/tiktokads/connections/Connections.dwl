%dw 2.8

import ConnectionElement, TestConnectionElement from com::mulesoft::connectivity::Metadata

import ApiKeyAuthSchema, defineApiKeyHttpConnectionProvider from com::mulesoft::connectivity::transport::Http

@TestConnectionElement()
var test = {
  validate: (connection) -> ???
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

