%dw 2.8

import OperationElement from com::mulesoft::connectivity::Metadata

import Error, Result, ResultFailure, UnexpectedError, failure, success, unexpectedFailure from com::mulesoft::connectivity::Model

import T_CampaignStatusUpdateBody, T_CampaignStatusUpdateResponse, T_ErrorResponse from com::mulesoft::connectivity::tiktokads::types::Types

import HttpConnection, HttpRequestType, HttpResponse from com::mulesoft::connectivity::transport::Http

import serializeCookies, serializeHeaders, withSerializationConfig from com::mulesoft::connectivity::transport::Serialization

type O_open_api_v1_3_campaign_status_update__post_Type = {
  "200": HttpResponse<T_CampaignStatusUpdateResponse>,
  "400": HttpResponse<T_ErrorResponse>,
  "401": HttpResponse<T_ErrorResponse>,
  "500": HttpResponse<T_ErrorResponse>,
  errorResponse: ResultFailure<O_open_api_v1_3_campaign_status_update__post_Type."400", Error<"400", "CLIENT_ERROR">> | ResultFailure<O_open_api_v1_3_campaign_status_update__post_Type."401", Error<"401", "CLIENT_ERROR">> | ResultFailure<O_open_api_v1_3_campaign_status_update__post_Type."500", Error<"500", "SERVER_ERROR">> | ResultFailure<HttpResponse<Any>, UnexpectedError>,
  request: HttpRequestType<{| query: Object, headers: Object, cookie: Object, body: T_CampaignStatusUpdateBody |}>,
  response: O_open_api_v1_3_campaign_status_update__post_Type."200"
}

@OperationElement()
var O_open_api_v1_3_campaign_status_update__post = {
  name: "campaignStatusUpdate",
  displayName: "campaignStatusUpdate",
  executor: (parameter: O_open_api_v1_3_campaign_status_update__post_Type.request, connection: HttpConnection): Result<O_open_api_v1_3_campaign_status_update__post_Type.response, O_open_api_v1_3_campaign_status_update__post_Type.errorResponse> -> do {
      var query = parameter.query default {} withSerializationConfig {}
      var headers = serializeHeaders(parameter.headers default {}, {})
      var cookie = serializeCookies(parameter.cookie default {}, {})
      var response = connection({
        method: "POST",
        path: "/open_api/v1.3/campaign/status/update/",
        queryParams: query,
        headers: headers,
        config: {
          contentType: "application/json"
        },
        cookie: cookie,
        (body: parameter.body) if (parameter.body?)
      })
      var statusCode = response.status as String
      ---
      if (response.status == 200 and response is O_open_api_v1_3_campaign_status_update__post_Type."200")
        success(response)
      else if (response.status == 400 and response is O_open_api_v1_3_campaign_status_update__post_Type."400")
        failure(response, {
          kind: "400",
          categories: ["CLIENT_ERROR"]
        }, "Solicitud inválida — parámetro faltante o con valor incorrecto")
      else if (response.status == 401 and response is O_open_api_v1_3_campaign_status_update__post_Type."401")
        failure(response, {
          kind: "401",
          categories: ["CLIENT_ERROR"]
        }, "No autorizado — token inválido o expirado")
      else if (response.status == 500 and response is O_open_api_v1_3_campaign_status_update__post_Type."500")
        failure(response, {
          kind: "500",
          categories: ["SERVER_ERROR"]
        }, "Error interno del servidor")
      else
        unexpectedFailure(response, {
          kind: statusCode,
          categories: []
        })
    }
}

