%dw 2.8

import FlowConnectorElement from com::mulesoft::connectivity::flow::Metadata

import AccessToken, test from com::mulesoft::connectivity::tiktokads::connections::Connections

import flow_O_open_api_v1_3_ad_create__post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_ad_create__post

import flow_O_open_api_v1_3_ad_get__get from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_ad_get__get

import flow_O_open_api_v1_3_ad_status_update__post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_ad_status_update__post

import flow_O_open_api_v1_3_ad_update__post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_ad_update__post

import flow_O_open_api_v1_3_adgroup_create__post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_adgroup_create__post

import flow_O_open_api_v1_3_adgroup_get__get from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_adgroup_get__get

import flow_O_open_api_v1_3_adgroup_status_update__post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_adgroup_status_update__post

import flow_O_open_api_v1_3_adgroup_update__post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_adgroup_update__post

import flow_O_open_api_v1_3_campaign_create__post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_campaign_create__post

import flow_O_open_api_v1_3_campaign_get__get from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_campaign_get__get

import flow_O_open_api_v1_3_campaign_status_update__post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_campaign_status_update__post

import flow_O_open_api_v1_3_campaign_update__post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_campaign_update__post

import flow_O_open_api_v1_3_file_image_ad_info__get from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_file_image_ad_info__get

import flow_O_open_api_v1_3_file_image_ad_search__get from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_file_image_ad_search__get

import flow_O_open_api_v1_3_file_image_ad_update__post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_file_image_ad_update__post

import flow_O_open_api_v1_3_file_image_ad_upload__post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_file_image_ad_upload__post

import flow_O_open_api_v1_3_file_video_ad_info__get from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_file_video_ad_info__get

import flow_O_open_api_v1_3_file_video_ad_search__get from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_file_video_ad_search__get

import flow_O_open_api_v1_3_file_video_ad_update__post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_file_video_ad_update__post

import flow_O_open_api_v1_3_file_video_ad_upload__post from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_file_video_ad_upload__post

import flow_O_open_api_v1_3_identity_get__get from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_identity_get__get

import flow_O_open_api_v1_3_oauth2_advertiser_get__get from com::mulesoft::connectivity::tiktokads::flow::operations::O_open_api_v1_3_oauth2_advertiser_get__get

@FlowConnectorElement()
var connector = {
  name: "tiktokads",
  displayName: "tiktokads",
  version: "0.0.1-SNAPSHOT",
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
    adCreate: flow_O_open_api_v1_3_ad_create__post,
    adGet: flow_O_open_api_v1_3_ad_get__get,
    adStatusUpdate: flow_O_open_api_v1_3_ad_status_update__post,
    adUpdate: flow_O_open_api_v1_3_ad_update__post,
    adgroupCreate: flow_O_open_api_v1_3_adgroup_create__post,
    adgroupGet: flow_O_open_api_v1_3_adgroup_get__get,
    adgroupStatusUpdate: flow_O_open_api_v1_3_adgroup_status_update__post,
    adgroupUpdate: flow_O_open_api_v1_3_adgroup_update__post,
    campaignCreate: flow_O_open_api_v1_3_campaign_create__post,
    campaignGet: flow_O_open_api_v1_3_campaign_get__get,
    campaignStatusUpdate: flow_O_open_api_v1_3_campaign_status_update__post,
    campaignUpdate: flow_O_open_api_v1_3_campaign_update__post,
    getAdvertisers: flow_O_open_api_v1_3_oauth2_advertiser_get__get,
    getIdentities: flow_O_open_api_v1_3_identity_get__get,
    getImageAssetInfo: flow_O_open_api_v1_3_file_image_ad_info__get,
    getVideoAssetInfo: flow_O_open_api_v1_3_file_video_ad_info__get,
    searchImageAssets: flow_O_open_api_v1_3_file_image_ad_search__get,
    searchVideoAssets: flow_O_open_api_v1_3_file_video_ad_search__get,
    updateImageAsset: flow_O_open_api_v1_3_file_image_ad_update__post,
    updateVideoAsset: flow_O_open_api_v1_3_file_video_ad_update__post
  },
  valueProviders: {},
  metadataProviders: {}
}

