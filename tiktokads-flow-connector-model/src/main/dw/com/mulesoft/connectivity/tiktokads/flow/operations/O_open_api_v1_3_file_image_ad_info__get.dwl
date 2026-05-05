%dw 2.8

import OperationElement from com::mulesoft::connectivity::Metadata

import alwaysMapsTo, extractRequestBody, fromMapping, mapsTo, withTransformer from com::mulesoft::connectivity::codegen::Transformation

import O_open_api_v1_3_file_image_ad_info__get, O_open_api_v1_3_file_image_ad_info__get_Type from com::mulesoft::connectivity::tiktokads::operations::O_open_api_v1_3_file_image_ad_info__get

type flow_O_open_api_v1_3_file_image_ad_info__get_request = {
  advertiser_id: O_open_api_v1_3_file_image_ad_info__get_Type.request.query.advertiser_id,
  image_ids: O_open_api_v1_3_file_image_ad_info__get_Type.request.query.image_ids
}

var flow_O_open_api_v1_3_file_image_ad_info__get_mapping = [
  "advertiser_id" mapsTo "query.advertiser_id",
  "image_ids" mapsTo "query.image_ids",
  {} alwaysMapsTo "headers",
  {} alwaysMapsTo "cookie"
]

@OperationElement()
var flow_O_open_api_v1_3_file_image_ad_info__get = O_open_api_v1_3_file_image_ad_info__get withTransformer {
  in: fromMapping<flow_O_open_api_v1_3_file_image_ad_info__get_request, O_open_api_v1_3_file_image_ad_info__get_Type.request>(flow_O_open_api_v1_3_file_image_ad_info__get_mapping),
  out: extractRequestBody
}

