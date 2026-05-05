%dw 2.8

import MuleConnectorElement from com::mulesoft::connectivity::mule::Metadata

import anypoint_O_open_api_v1_3_ad_create__post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_ad_create__post

import anypoint_O_open_api_v1_3_ad_get__get from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_ad_get__get

import anypoint_O_open_api_v1_3_ad_status_update__post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_ad_status_update__post

import anypoint_O_open_api_v1_3_ad_update__post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_ad_update__post

import anypoint_O_open_api_v1_3_adgroup_create__post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_adgroup_create__post

import anypoint_O_open_api_v1_3_adgroup_get__get from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_adgroup_get__get

import anypoint_O_open_api_v1_3_adgroup_status_update__post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_adgroup_status_update__post

import anypoint_O_open_api_v1_3_adgroup_update__post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_adgroup_update__post

import anypoint_O_open_api_v1_3_campaign_create__post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_campaign_create__post

import anypoint_O_open_api_v1_3_campaign_get__get from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_campaign_get__get

import anypoint_O_open_api_v1_3_campaign_status_update__post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_campaign_status_update__post

import anypoint_O_open_api_v1_3_campaign_update__post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_campaign_update__post

import anypoint_O_open_api_v1_3_file_image_ad_info__get from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_file_image_ad_info__get

import anypoint_O_open_api_v1_3_file_image_ad_search__get from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_file_image_ad_search__get

import anypoint_O_open_api_v1_3_file_image_ad_update__post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_file_image_ad_update__post

import anypoint_O_open_api_v1_3_file_image_ad_upload__post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_file_image_ad_upload__post

import anypoint_O_open_api_v1_3_file_video_ad_info__get from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_file_video_ad_info__get

import anypoint_O_open_api_v1_3_file_video_ad_search__get from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_file_video_ad_search__get

import anypoint_O_open_api_v1_3_file_video_ad_update__post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_file_video_ad_update__post

import anypoint_O_open_api_v1_3_file_video_ad_upload__post from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_file_video_ad_upload__post

import anypoint_O_open_api_v1_3_identity_get__get from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_identity_get__get

import anypoint_O_open_api_v1_3_oauth2_advertiser_get__get from com::mulesoft::connectivity::tiktokads::anypoint::operations::O_open_api_v1_3_oauth2_advertiser_get__get

import AccessToken, test from com::mulesoft::connectivity::tiktokads::connections::Connections

@MuleConnectorElement()
var connector = {
  name: "tiktokads",
  displayName: "tiktokads",
  version: "0.0.1-SNAPSHOT",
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
    adCreate: anypoint_O_open_api_v1_3_ad_create__post,
    adGet: anypoint_O_open_api_v1_3_ad_get__get,
    adStatusUpdate: anypoint_O_open_api_v1_3_ad_status_update__post,
    adUpdate: anypoint_O_open_api_v1_3_ad_update__post,
    adgroupCreate: anypoint_O_open_api_v1_3_adgroup_create__post,
    adgroupGet: anypoint_O_open_api_v1_3_adgroup_get__get,
    adgroupStatusUpdate: anypoint_O_open_api_v1_3_adgroup_status_update__post,
    adgroupUpdate: anypoint_O_open_api_v1_3_adgroup_update__post,
    campaignCreate: anypoint_O_open_api_v1_3_campaign_create__post,
    campaignGet: anypoint_O_open_api_v1_3_campaign_get__get,
    campaignStatusUpdate: anypoint_O_open_api_v1_3_campaign_status_update__post,
    campaignUpdate: anypoint_O_open_api_v1_3_campaign_update__post,
    getAdvertisers: anypoint_O_open_api_v1_3_oauth2_advertiser_get__get,
    getIdentities: anypoint_O_open_api_v1_3_identity_get__get,
    getImageAssetInfo: anypoint_O_open_api_v1_3_file_image_ad_info__get,
    getVideoAssetInfo: anypoint_O_open_api_v1_3_file_video_ad_info__get,
    searchImageAssets: anypoint_O_open_api_v1_3_file_image_ad_search__get,
    searchVideoAssets: anypoint_O_open_api_v1_3_file_video_ad_search__get,
    updateImageAsset: anypoint_O_open_api_v1_3_file_image_ad_update__post,
    updateVideoAsset: anypoint_O_open_api_v1_3_file_video_ad_update__post,
    uploadImageAsset: anypoint_O_open_api_v1_3_file_image_ad_upload__post,
    uploadVideoAsset: anypoint_O_open_api_v1_3_file_video_ad_upload__post
  },
  valueProviders: {},
  metadataProviders: {}
}

