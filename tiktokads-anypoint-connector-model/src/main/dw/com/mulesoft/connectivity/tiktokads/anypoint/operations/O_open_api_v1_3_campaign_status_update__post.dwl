%dw 2.8

import OperationElement from com::mulesoft::connectivity::Metadata

import alwaysMapsTo, extractRequestBody, fromMapping, mapsTo, withTransformer from com::mulesoft::connectivity::codegen::Transformation

import Label from com::mulesoft::connectivity::decorator::Annotations

import O_open_api_v1_3_campaign_status_update__post, O_open_api_v1_3_campaign_status_update__post_Type from com::mulesoft::connectivity::tiktokads::operations::O_open_api_v1_3_campaign_status_update__post

type anypoint_O_open_api_v1_3_campaign_status_update__post_request = {
  "campaignStatusUpdate--body": @Label(value = "body")
  O_open_api_v1_3_campaign_status_update__post_Type.request.body
}

var anypoint_O_open_api_v1_3_campaign_status_update__post_mapping = [
  {} alwaysMapsTo "query",
  {} alwaysMapsTo "headers",
  {} alwaysMapsTo "cookie",
  "campaignStatusUpdate--body" mapsTo "body"
]

@OperationElement()
var anypoint_O_open_api_v1_3_campaign_status_update__post = O_open_api_v1_3_campaign_status_update__post withTransformer {
  in: fromMapping<anypoint_O_open_api_v1_3_campaign_status_update__post_request, O_open_api_v1_3_campaign_status_update__post_Type.request>(anypoint_O_open_api_v1_3_campaign_status_update__post_mapping),
  out: extractRequestBody
}

