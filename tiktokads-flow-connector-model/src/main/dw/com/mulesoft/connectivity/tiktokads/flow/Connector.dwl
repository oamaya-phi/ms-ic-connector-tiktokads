%dw 2.8

import FlowConnectorElement from com::mulesoft::connectivity::flow::Metadata

import AccessToken, test from com::mulesoft::connectivity::tiktokads::connections::Connections

import flow_O_open_api_v1_3_ad_create_post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_ad_create_post

import flow_O_open_api_v1_3_ad_get_get from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_ad_get_get

import flow_O_open_api_v1_3_ad_status_update_post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_ad_status_update_post

import flow_O_open_api_v1_3_ad_update_post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_ad_update_post

import flow_O_open_api_v1_3_adgroup_budget_update_post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_adgroup_budget_update_post

import flow_O_open_api_v1_3_adgroup_create_post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_adgroup_create_post

import flow_O_open_api_v1_3_adgroup_get_get from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_adgroup_get_get

import flow_O_open_api_v1_3_adgroup_status_update_post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_adgroup_status_update_post

import flow_O_open_api_v1_3_adgroup_update_post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_adgroup_update_post

import flow_O_open_api_v1_3_campaign_create_post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_campaign_create_post

import flow_O_open_api_v1_3_campaign_get_get from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_campaign_get_get

import flow_O_open_api_v1_3_campaign_status_update_post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_campaign_status_update_post

import flow_O_open_api_v1_3_campaign_update_post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_campaign_update_post

import flow_O_open_api_v1_3_file_image_ad_info_get from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_file_image_ad_info_get

import flow_O_open_api_v1_3_file_image_ad_search_get from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_file_image_ad_search_get

import flow_O_open_api_v1_3_file_image_ad_update_post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_file_image_ad_update_post

import flow_O_open_api_v1_3_file_image_ad_upload_post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_file_image_ad_upload_post

import flow_O_open_api_v1_3_file_video_ad_info_get from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_file_video_ad_info_get

import flow_O_open_api_v1_3_file_video_ad_search_get from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_file_video_ad_search_get

import flow_O_open_api_v1_3_file_video_ad_update_post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_file_video_ad_update_post

import flow_O_open_api_v1_3_file_video_ad_upload_post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_file_video_ad_upload_post

import flow_O_open_api_v1_3_identity_get_get from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_identity_get_get

import flow_O_open_api_v1_3_oauth2_advertiser_get_get from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_oauth2_advertiser_get_get

@FlowConnectorElement()
var connector = {
  name: "tiktokads",
  displayName: "tiktokads",
  version: "0.0.2-SNAPSHOT",
  since: "R258",
  description: "tiktokads",
  icons: [
    {
      name: "tiktokads",
      alternateText: "tiktokads",
      resource: "icon/icon.svg",
      size: 1,
      dimensions: "0x0"
    }
  ],
  vendor: "auto-generated",
  connections: {
    AccessToken: AccessToken
  },
  testConnection: test,
  operations: {
    adCreate: flow_O_open_api_v1_3_ad_create_post,
    adGet: flow_O_open_api_v1_3_ad_get_get,
    adStatusUpdate: flow_O_open_api_v1_3_ad_status_update_post,
    adUpdate: flow_O_open_api_v1_3_ad_update_post,
    adgroupBudgetUpdate: flow_O_open_api_v1_3_adgroup_budget_update_post,
    adgroupCreate: flow_O_open_api_v1_3_adgroup_create_post,
    adgroupGet: flow_O_open_api_v1_3_adgroup_get_get,
    adgroupStatusUpdate: flow_O_open_api_v1_3_adgroup_status_update_post,
    adgroupUpdate: flow_O_open_api_v1_3_adgroup_update_post,
    campaignCreate: flow_O_open_api_v1_3_campaign_create_post,
    campaignGet: flow_O_open_api_v1_3_campaign_get_get,
    campaignStatusUpdate: flow_O_open_api_v1_3_campaign_status_update_post,
    campaignUpdate: flow_O_open_api_v1_3_campaign_update_post,
    getAdvertisers: flow_O_open_api_v1_3_oauth2_advertiser_get_get,
    getIdentities: flow_O_open_api_v1_3_identity_get_get,
    getImageAssetInfo: flow_O_open_api_v1_3_file_image_ad_info_get,
    getVideoAssetInfo: flow_O_open_api_v1_3_file_video_ad_info_get,
    searchImageAssets: flow_O_open_api_v1_3_file_image_ad_search_get,
    searchVideoAssets: flow_O_open_api_v1_3_file_video_ad_search_get,
    updateImageAsset: flow_O_open_api_v1_3_file_image_ad_update_post,
    updateVideoAsset: flow_O_open_api_v1_3_file_video_ad_update_post
  },
  valueProviders: {},
  metadataProviders: {}
}

