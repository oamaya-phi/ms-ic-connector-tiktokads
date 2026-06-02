%dw 2.8

import MuleConnectorElement from com::mulesoft::connectivity::mule::Metadata

import anypoint_O_open_api_v1_3_ad_create_post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_ad_create_post

import anypoint_O_open_api_v1_3_ad_get_get from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_ad_get_get

import anypoint_O_open_api_v1_3_ad_status_update_post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_ad_status_update_post

import anypoint_O_open_api_v1_3_ad_update_post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_ad_update_post

import anypoint_O_open_api_v1_3_adgroup_budget_update_post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_adgroup_budget_update_post

import anypoint_O_open_api_v1_3_adgroup_create_post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_adgroup_create_post

import anypoint_O_open_api_v1_3_adgroup_get_get from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_adgroup_get_get

import anypoint_O_open_api_v1_3_adgroup_status_update_post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_adgroup_status_update_post

import anypoint_O_open_api_v1_3_adgroup_update_post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_adgroup_update_post

import anypoint_O_open_api_v1_3_campaign_create_post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_campaign_create_post

import anypoint_O_open_api_v1_3_campaign_get_get from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_campaign_get_get

import anypoint_O_open_api_v1_3_campaign_status_update_post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_campaign_status_update_post

import anypoint_O_open_api_v1_3_campaign_update_post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_campaign_update_post

import anypoint_O_open_api_v1_3_file_image_ad_info_get from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_file_image_ad_info_get

import anypoint_O_open_api_v1_3_file_image_ad_search_get from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_file_image_ad_search_get

import anypoint_O_open_api_v1_3_file_image_ad_update_post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_file_image_ad_update_post

import anypoint_O_open_api_v1_3_file_image_ad_upload_post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_file_image_ad_upload_post

import anypoint_O_open_api_v1_3_file_video_ad_info_get from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_file_video_ad_info_get

import anypoint_O_open_api_v1_3_file_video_ad_search_get from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_file_video_ad_search_get

import anypoint_O_open_api_v1_3_file_video_ad_update_post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_file_video_ad_update_post

import anypoint_O_open_api_v1_3_file_video_ad_upload_post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_file_video_ad_upload_post

import anypoint_O_open_api_v1_3_identity_get_get from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_identity_get_get

import anypoint_O_open_api_v1_3_oauth2_advertiser_get_get from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_oauth2_advertiser_get_get

import AccessToken, test from com::mulesoft::connectivity::tiktokads::connections::Connections

@MuleConnectorElement()
var connector = {
  name: "tiktokads",
  displayName: "tiktokads",
  version: "0.0.2-SNAPSHOT",
  releaseStatus: "PILOT",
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
  category: "SELECT",
  connections: {
    AccessToken: AccessToken
  },
  testConnection: test,
  operations: {
    adCreate: anypoint_O_open_api_v1_3_ad_create_post,
    adGet: anypoint_O_open_api_v1_3_ad_get_get,
    adStatusUpdate: anypoint_O_open_api_v1_3_ad_status_update_post,
    adUpdate: anypoint_O_open_api_v1_3_ad_update_post,
    adgroupBudgetUpdate: anypoint_O_open_api_v1_3_adgroup_budget_update_post,
    adgroupCreate: anypoint_O_open_api_v1_3_adgroup_create_post,
    adgroupGet: anypoint_O_open_api_v1_3_adgroup_get_get,
    adgroupStatusUpdate: anypoint_O_open_api_v1_3_adgroup_status_update_post,
    adgroupUpdate: anypoint_O_open_api_v1_3_adgroup_update_post,
    campaignCreate: anypoint_O_open_api_v1_3_campaign_create_post,
    campaignGet: anypoint_O_open_api_v1_3_campaign_get_get,
    campaignStatusUpdate: anypoint_O_open_api_v1_3_campaign_status_update_post,
    campaignUpdate: anypoint_O_open_api_v1_3_campaign_update_post,
    getAdvertisers: anypoint_O_open_api_v1_3_oauth2_advertiser_get_get,
    getIdentities: anypoint_O_open_api_v1_3_identity_get_get,
    getImageAssetInfo: anypoint_O_open_api_v1_3_file_image_ad_info_get,
    getVideoAssetInfo: anypoint_O_open_api_v1_3_file_video_ad_info_get,
    searchImageAssets: anypoint_O_open_api_v1_3_file_image_ad_search_get,
    searchVideoAssets: anypoint_O_open_api_v1_3_file_video_ad_search_get,
    updateImageAsset: anypoint_O_open_api_v1_3_file_image_ad_update_post,
    updateVideoAsset: anypoint_O_open_api_v1_3_file_video_ad_update_post,
    uploadImageAsset: anypoint_O_open_api_v1_3_file_image_ad_upload_post,
    uploadVideoAsset: anypoint_O_open_api_v1_3_file_video_ad_upload_post
  },
  valueProviders: {},
  metadataProviders: {}
}

