%dw 2.8

import OperationElement from com::mulesoft::connectivity::Metadata

import alwaysMapsTo, extractRequestBody, fromMapping, mapsTo, withTransformer from com::mulesoft::connectivity::codegen::Transformation

import O_open_api_v1_3_oauth2_advertiser_get_get, O_open_api_v1_3_oauth2_advertiser_get_get_Type from com::mulesoft::connectivity::tiktokads::operations::O_open_api_v1_3_oauth2_advertiser_get_get

type flow_O_open_api_v1_3_oauth2_advertiser_get_get_request = {
  app_id: O_open_api_v1_3_oauth2_advertiser_get_get_Type.request.query.app_id,
  secret: O_open_api_v1_3_oauth2_advertiser_get_get_Type.request.query.secret
}

var flow_O_open_api_v1_3_oauth2_advertiser_get_get_mapping = [
  "app_id" mapsTo "query.app_id",
  "secret" mapsTo "query.secret",
  {} alwaysMapsTo "headers",
  {} alwaysMapsTo "cookie"
]

@OperationElement()
var flow_O_open_api_v1_3_oauth2_advertiser_get_get = O_open_api_v1_3_oauth2_advertiser_get_get withTransformer {
  in: fromMapping<flow_O_open_api_v1_3_oauth2_advertiser_get_get_request, O_open_api_v1_3_oauth2_advertiser_get_get_Type.request>(flow_O_open_api_v1_3_oauth2_advertiser_get_get_mapping),
  out: extractRequestBody
}

