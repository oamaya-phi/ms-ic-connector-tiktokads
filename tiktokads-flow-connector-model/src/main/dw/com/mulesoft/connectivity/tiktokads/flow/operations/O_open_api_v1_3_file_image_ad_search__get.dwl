%dw 2.8

import OperationElement from com::mulesoft::connectivity::Metadata

import alwaysMapsTo, extractRequestBody, fromMapping, mapsTo, withTransformer from com::mulesoft::connectivity::codegen::Transformation

import O_open_api_v1_3_file_image_ad_search__get, O_open_api_v1_3_file_image_ad_search__get_Type from com::mulesoft::connectivity::tiktokads::operations::O_open_api_v1_3_file_image_ad_search__get

type flow_O_open_api_v1_3_file_image_ad_search__get_request = {
  advertiser_id: O_open_api_v1_3_file_image_ad_search__get_Type.request.query.advertiser_id
}

var flow_O_open_api_v1_3_file_image_ad_search__get_mapping = [
  "advertiser_id" mapsTo "query.advertiser_id",
  {} alwaysMapsTo "headers",
  {} alwaysMapsTo "cookie"
]

@OperationElement()
var flow_O_open_api_v1_3_file_image_ad_search__get = O_open_api_v1_3_file_image_ad_search__get withTransformer {
  in: fromMapping<flow_O_open_api_v1_3_file_image_ad_search__get_request, O_open_api_v1_3_file_image_ad_search__get_Type.request>(flow_O_open_api_v1_3_file_image_ad_search__get_mapping),
  out: extractRequestBody
}

