%dw 2.8

import OperationElement from com::mulesoft::connectivity::Metadata

import alwaysMapsTo, extractRequestBody, fromMapping, mapsTo, withTransformer from com::mulesoft::connectivity::codegen::Transformation

import O_open_api_v1_3_oauth2_advertiser_get__get, O_open_api_v1_3_oauth2_advertiser_get__get_Type from com::mulesoft::connectivity::tiktokads::operations::O_open_api_v1_3_oauth2_advertiser_get__get

type anypoint_O_open_api_v1_3_oauth2_advertiser_get__get_request = {
  app_id: O_open_api_v1_3_oauth2_advertiser_get__get_Type.request.query.app_id,
  secret: O_open_api_v1_3_oauth2_advertiser_get__get_Type.request.query.secret
}

var anypoint_O_open_api_v1_3_oauth2_advertiser_get__get_mapping = [
  "app_id" mapsTo "query.app_id",
  "secret" mapsTo "query.secret",
  {} alwaysMapsTo "headers",
  {} alwaysMapsTo "cookie"
]

@OperationElement()
var anypoint_O_open_api_v1_3_oauth2_advertiser_get__get = O_open_api_v1_3_oauth2_advertiser_get__get withTransformer {
  in: fromMapping<anypoint_O_open_api_v1_3_oauth2_advertiser_get__get_request, O_open_api_v1_3_oauth2_advertiser_get__get_Type.request>(anypoint_O_open_api_v1_3_oauth2_advertiser_get__get_mapping),
  out: extractRequestBody
}

