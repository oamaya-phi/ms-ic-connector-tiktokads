%dw 2.8

import OperationElement from com::mulesoft::connectivity::Metadata

import alwaysMapsTo, extractRequestBody, fromMapping, mapsTo, withTransformer from com::mulesoft::connectivity::codegen::Transformation

import O_open_api_v1_3_file_video_ad_info__get, O_open_api_v1_3_file_video_ad_info__get_Type from com::mulesoft::connectivity::tiktokads::operations::O_open_api_v1_3_file_video_ad_info__get

type anypoint_O_open_api_v1_3_file_video_ad_info__get_request = {
  advertiser_id: O_open_api_v1_3_file_video_ad_info__get_Type.request.query.advertiser_id,
  video_ids: O_open_api_v1_3_file_video_ad_info__get_Type.request.query.video_ids
}

var anypoint_O_open_api_v1_3_file_video_ad_info__get_mapping = [
  "advertiser_id" mapsTo "query.advertiser_id",
  "video_ids" mapsTo "query.video_ids",
  {} alwaysMapsTo "headers",
  {} alwaysMapsTo "cookie"
]

@OperationElement()
var anypoint_O_open_api_v1_3_file_video_ad_info__get = O_open_api_v1_3_file_video_ad_info__get withTransformer {
  in: fromMapping<anypoint_O_open_api_v1_3_file_video_ad_info__get_request, O_open_api_v1_3_file_video_ad_info__get_Type.request>(anypoint_O_open_api_v1_3_file_video_ad_info__get_mapping),
  out: extractRequestBody
}

