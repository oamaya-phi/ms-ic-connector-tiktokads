%dw 2.8

import OperationElement from com::mulesoft::connectivity::Metadata

import alwaysMapsTo, extractRequestBody, fromMapping, mapsTo, withTransformer from com::mulesoft::connectivity::codegen::Transformation

import Label from com::mulesoft::connectivity::decorator::Annotations

import O_open_api_v1_3_campaign_status_update_post, O_open_api_v1_3_campaign_status_update_post_Type from com::mulesoft::connectivity::tiktokads::operations::O_open_api_v1_3_campaign_status_update_post

type flow_O_open_api_v1_3_campaign_status_update_post_request = {
  campaignStatusUpdateBody: @Label(value = "body")
  O_open_api_v1_3_campaign_status_update_post_Type.request.body
}

var flow_O_open_api_v1_3_campaign_status_update_post_mapping = [
  {} alwaysMapsTo "query",
  {} alwaysMapsTo "headers",
  {} alwaysMapsTo "cookie",
  "campaignStatusUpdateBody" mapsTo "body"
]

@OperationElement()
var flow_O_open_api_v1_3_campaign_status_update_post = O_open_api_v1_3_campaign_status_update_post withTransformer {
  in: fromMapping<flow_O_open_api_v1_3_campaign_status_update_post_request, O_open_api_v1_3_campaign_status_update_post_Type.request>(flow_O_open_api_v1_3_campaign_status_update_post_mapping),
  out: extractRequestBody
}

