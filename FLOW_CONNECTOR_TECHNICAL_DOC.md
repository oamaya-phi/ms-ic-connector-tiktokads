# TikTok Ads — Flow Connector: Technical Documentation

## General Information

| Property | Value |
|---|---|
| **Name** | `tiktokads` |
| **Version** | `0.0.2-SNAPSHOT` |
| **Release** | BETA |
| **API Target** | TikTok Business API v1.3 |
| **Base URL** | `https://business-api.tiktok.com` |
| **Since** | R258 |
| **Module** | `tiktokads-flow-connector-model` |
| **Vendor** | auto-generated |

---

## Authentication

The connector uses **OAuth 2.0 Access Token** via the `AccessToken` connection.

| Parameter | Detail |
|---|---|
| **Type** | Bearer Token |
| **Access Token Validity** | 24 hours |
| **Refresh Token Validity** | 1 year |
| **Configuration** | `connections.AccessToken` + `testConnection` |

The token is automatically injected into the `Authorization` header of each request by the connectivity framework.

---

## Module Architecture

The flow connector is an adaptation layer on top of the `tiktokads-connectivity-model`. Its responsibility is to simplify the interface exposed to Flow Designer users by flattening request parameters.

```
Flow Designer
    │
    ▼
tiktokads-flow-connector-model  (this layer)
    │   - Connector.dwl          → operation registry
    │   - operations/*.dwl       → parameter transformation
    ▼
tiktokads-connectivity-model
    │   - operations/*.dwl       → HTTP logic + error handling
    │   - types/Types.dwl        → request/response types
    ▼
TikTok Business API v1.3
```

### Transformation Pattern

Each flow connector operation applies `withTransformer` on top of the connectivity model operation:

```dataweave
var flow_<operation> = <connectivity_operation> withTransformer {
  in: fromMapping<flow_request_type, connectivity_request_type>(mapping),
  out: extractRequestBody
}
```

The mapping can expose:
- **Query parameters** directly as fields of the request type (`mapsTo "query.<field>"`)
- **Body as a single object** with label `"body"` (`mapsTo "body"`)
- Internal fields always mapped to `{}` via `alwaysMapsTo` for `headers` and `cookie`

---

## Available Operations

The flow connector exposes **21 operations** grouped into 5 domains.

> **Note:** The `uploadVideoAsset` and `uploadImageAsset` operations are defined in `.dwl` files but **are not registered** in the connector due to a Flow Designer limitation with `Binary` types in `multipart/form-data` requests.

---

### 1. Campaigns

#### `campaignCreate`
Creates a new advertising campaign.

- **HTTP Method:** `POST /open_api/v1.3/campaign/create`
- **Input parameter:** `campaignCreateBody`
- **Content-Type:** `application/json`

**Body fields (`T_CampaignCreateBody`):**

| Field | Type | Required | Description |
|---|---|---|---|
| `advertiser_id` | String | Yes | Owner advertiser ID |
| `campaign_name` | String | Yes | Name. Max 512 characters, no emojis |
| `objective_type` | T_ObjectiveType | Yes | Campaign objective |
| `budget_mode` | T_BudgetMode | No | `BUDGET_MODE_TOTAL` / `BUDGET_MODE_DAY` / `BUDGET_MODE_INFINITE` |
| `budget` | Float | No | Budget amount |
| `operation_status` | String | No | `ENABLE` / `DISABLE` |
| `special_industries` | Array\<T_SpecialIndustry\> | No | Regulated industries declaration |
| `campaign_type` | String | No | `REGULAR_CAMPAIGN` / `IOS14_CAMPAIGN` / `SEARCH_CAMPAIGN` |
| `app_id` | String | No | App ID (for app campaigns) |
| `rf_campaign_type` | String | No | `STANDARD` / `PULSE` (Reach & Frequency) |

**`T_ObjectiveType` values:** `REACH` · `TRAFFIC` · `VIDEO_VIEW` · `APP_INSTALL` · `LEAD_GENERATION` · `WEB_CONVERSIONS` · `PRODUCT_SALES` · `ENGAGEMENT` · `RF_REACH` · `RF_VIDEO_VIEW`

**Response (`T_CampaignCreateResponse`):**
```json
{ "code": 0, "message": "OK", "request_id": "...", "data": { "campaign_id": "..." } }
```

---

#### `campaignGet`
Retrieves campaigns for an advertiser.

- **HTTP Method:** `GET /open_api/v1.3/campaign/get`
- **Input parameter:** `advertiser_id` (query param)

| Field | Type | Required | Description |
|---|---|---|---|
| `advertiser_id` | String | Yes | Advertiser ID |

**Response (`T_CampaignGetResponse`):** Paginated list of `T_CampaignInfo` with `page_info`.

---

#### `campaignUpdate`
Updates an existing campaign.

- **HTTP Method:** `POST /open_api/v1.3/campaign/update`
- **Input parameter:** `campaignUpdateBody`

| Field | Type | Required | Description |
|---|---|---|---|
| `advertiser_id` | String | Yes | Advertiser ID |
| `campaign_id` | String | Yes | ID of the campaign to update |
| `campaign_name` | String | No | New name |
| `budget` | Float | No | New budget amount |
| `special_industries` | Array\<T_SpecialIndustry\> | No | |
| `po_number` | String | No | |

**Response (`T_CampaignUpdateResponse`):** `{ "data": { "campaign_id": "..." } }`

---

#### `campaignStatusUpdate`
Changes the operational status of campaigns (enable, pause, or delete).

- **HTTP Method:** `POST /open_api/v1.3/campaign/status/update`
- **Input parameter:** `campaignStatusUpdateBody`

| Field | Type | Required | Description |
|---|---|---|---|
| `advertiser_id` | String | Yes | |
| `campaign_ids` | Array\<String\> | Yes | Max 100 IDs per request |
| `operation_status` | String | Yes | `ENABLE` / `DISABLE` / `DELETE` |

> `DELETE` performs a soft-delete. The v1.3 API does not expose a separate `/campaign/delete/` endpoint.

**Response (`T_CampaignStatusUpdateResponse`):** `{ "data": { "campaign_ids": [...] } }`

---

### 2. Ad Groups

#### `adgroupCreate`
Creates a new ad group within a campaign.

- **HTTP Method:** `POST /open_api/v1.3/adgroup/create`
- **Input parameter:** `adGroupBody` (full body `T_AdGroupCreateBody`)

**Key fields:**

| Field | Type | Required | Description |
|---|---|---|---|
| `advertiser_id` | String | Yes | |
| `campaign_id` | String | Yes | Parent campaign |
| `adgroup_name` | String | Yes | Max 512 characters |
| `budget_mode` | T_BudgetMode | Yes | Budget mode |
| `budget` | Float | Yes | Budget amount |
| `schedule_type` | T_ScheduleType | Yes | `SCHEDULE_FROM_NOW` / `SCHEDULE_START_END` |
| `schedule_start_time` | String | Yes | UTC, format `YYYY-MM-DD HH:MM:SS` |
| `optimization_goal` | T_OptimizationGoal | Yes | Optimization event |
| `billing_event` | T_BillingEvent | Yes | `CPC` / `CPM` / `CPV` / `OCPM` / `CPF` |
| `pacing` | String | Yes | `PACING_MODE_SMOOTH` / `PACING_MODE_FAST` |
| `placement_type` | T_PlacementType | No | `PLACEMENT_TYPE_AUTOMATIC` (default) |
| `location_ids` | Array\<String\> | No | ISO 3166-1 codes or region IDs |
| `gender` | T_Gender | No | `GENDER_UNLIMITED` / `GENDER_MALE` / `GENDER_FEMALE` |
| `age_groups` | Array\<T_AgeGroup\> | No | `AGE_13_17` · `AGE_18_24` · `AGE_25_34` · `AGE_35_44` · `AGE_45_54` · `AGE_55_100` |
| `promotion_type` | T_PromotionType | No | Traffic destination |
| `bid_type` | T_BidType | No | Bidding strategy |
| `bid_price` | Float | No | Manual bid amount |

**Response:** `{ "data": { "adgroup_id": "..." } }`

---

#### `adgroupGet`
Retrieves ad groups for an advertiser.

- **HTTP Method:** `GET /open_api/v1.3/adgroup/get`
- **Input parameter:** `advertiser_id` (query param)

**Response:** Paginated list of `T_AdGroupInfo`.

---

#### `adgroupUpdate`
Updates an existing ad group.

- **HTTP Method:** `POST /open_api/v1.3/adgroup/update`
- **Input parameter:** `adGroupUpdateBody` (`T_AdGroupUpdateBody`)

| Field | Type | Required | Description |
|---|---|---|---|
| `advertiser_id` | String | Yes | |
| `adgroup_id` | String | Yes | Ad group ID |
| `adgroup_name` | String | No | New name |
| `budget` | Float | No | New budget amount |
| `bid_price` | Float | No | New bid amount |
| `location_ids` | Array\<String\> | No | |
| `gender` | T_Gender | No | |
| `age_groups` | Array\<T_AgeGroup\> | No | |

**Response:** `{ "data": { "adgroup_id": "..." } }`

---

#### `adgroupStatusUpdate`
Changes the status of ad groups.

- **HTTP Method:** `POST /open_api/v1.3/adgroup/status/update`
- **Input parameter:** `adGroupStatusUpdateBody`

| Field | Type | Required | Description |
|---|---|---|---|
| `advertiser_id` | String | Yes | |
| `adgroup_ids` | Array\<String\> | Yes | Max 100 per request |
| `operation_status` | String | Yes | `ENABLE` / `DISABLE` / `DELETE` |
| `allow_partial_success` | Boolean | No | |

**Response:** `{ "data": { "adgroup_ids": [...] } }`

---

#### `adgroupBudgetUpdate`
Updates the budget of multiple ad groups in a single call.

- **HTTP Method:** `POST /open_api/v1.3/adgroup/budget/update`
- **Input parameter:** `adGroupBudgetUpdateBody`

| Field | Type | Required | Description |
|---|---|---|---|
| `advertiser_id` | String | Yes | |
| `budget_list` | Array\<{adgroup_id, budget}\> | Yes | Max 20 items |

**Response:** `T_BaseSuccessResponse`

---

### 3. Ads

#### `adCreate`
Creates ads within an ad group.

- **HTTP Method:** `POST /open_api/v1.3/ad/create`
- **Input parameter:** `adCreateBody` (`T_AdCreateBody`)

| Field | Type | Required | Description |
|---|---|---|---|
| `advertiser_id` | String | Yes | |
| `adgroup_id` | String | Yes | Ad group where ads will be created |
| `creatives` | Array\<T_AdCreativeCreate\> | Yes | Minimum 1, maximum 20 creatives |

**Key fields of `T_AdCreativeBase` (within `creatives`):**

| Field | Type | Description |
|---|---|---|
| `ad_name` | String | Max 512 characters |
| `ad_format` | T_AdFormat | `SINGLE_VIDEO` · `CAROUSEL_ADS` · `SPARK_ADS` · `IMAGE_ADS` · etc. |
| `video_id` | String | Video asset ID (for video formats) |
| `image_ids` | Array\<String\> | Image IDs (for carousel/image ads) |
| `call_to_action` | T_CallToAction | CTA button text |
| `landing_page_url` | String | Destination URL |
| `ad_text` | String | Ad copy text |
| `identity_id` | String | TikTok identity ID (Spark Ads) |
| `identity_type` | String | `CUSTOMIZED_USER` / `AUTH_CODE` / `TT_USER` / `BC_AUTH_TT` |
| `operation_status` | String | `ENABLE` / `DISABLE` |

**`T_CallToAction` values:** `LEARN_MORE` · `SHOP_NOW` · `SIGN_UP` · `DOWNLOAD` · `BOOK_NOW` · `CONTACT_US` · `APPLY_NOW` · `GET_QUOTE` · `SUBSCRIBE` · `WATCH_MORE` · `BUY_NOW` · `ORDER_NOW` · `PLAY_GAME` · `OPEN_APP` · `USE_APP` · `INSTALL_APP` · `VIEW_NOW` · `GET_STARTED` · `VISIT_STORE` · `PLACE_ORDER`

**Response:** `{ "data": { "ad_ids": [...] } }`

---

#### `adGet`
Retrieves ads for an advertiser.

- **HTTP Method:** `GET /open_api/v1.3/ad/get`
- **Input parameter:** `advertiser_id` (query param)

**Response:** Paginated list of `T_AdInfo`.

---

#### `adUpdate`
Updates creatives of existing ads.

- **HTTP Method:** `POST /open_api/v1.3/ad/update`
- **Input parameter:** `adUpdateBody` (`T_AdUpdateBody`)

| Field | Type | Required | Description |
|---|---|---|---|
| `advertiser_id` | String | Yes | |
| `adgroup_id` | String | Yes | |
| `creatives` | Array\<T_AdCreativeUpdate\> | Yes | Each item must include `ad_id` |
| `patch_update` | Boolean | No | If `true`, only updates the provided fields |

**Response:** `{ "data": { "ad_ids": [...] } }`

---

#### `adStatusUpdate`
Changes the status of ads.

- **HTTP Method:** `POST /open_api/v1.3/ad/status/update`
- **Input parameter:** `adStatusUpdateBody`

| Field | Type | Required | Description |
|---|---|---|---|
| `advertiser_id` | String | Yes | |
| `ad_ids` | Array\<String\> | Cond. | Required if `aco_ad_ids` is not used. Max 100 |
| `aco_ad_ids` | Array\<String\> | Cond. | ACO ad IDs. Required if `ad_ids` is not used. Max 100 |
| `operation_status` | String | Yes | `ENABLE` / `DISABLE` / `DELETE` |

**Response:** `{ "data": { "ad_ids": [...] } }`

---

### 4. Assets — Videos

#### `searchVideoAssets`
Searches for videos in the advertiser's asset library.

- **HTTP Method:** `GET /open_api/v1.3/file/video/ad/search`
- **Input parameter:** `advertiser_id` (query param)

**Response (`T_VideoAssetSearchResponse`):** Paginated list of `T_VideoAssetInfo`.

| Response field | Type | Description |
|---|---|---|
| `video_id` | String | Unique video ID |
| `video_name` | String | File name |
| `size` | Integer | File size in bytes |
| `width` / `height` | Integer | Dimensions in pixels |
| `duration` | Float | Duration in seconds |
| `format` | String | `mp4` / `mov` / `mpeg` / `avi` / `gif` |
| `cover_url` | String | Thumbnail URL |
| `preview_url` | String | Preview URL (expires) |
| `classified_status` | String | `UNCLASSIFIED` / `PASS` / `REJECT` |

---

#### `getVideoAssetInfo`
Retrieves information for specific videos by ID.

- **HTTP Method:** `GET /open_api/v1.3/file/video/ad/info`
- **Input parameters:** `advertiser_id`, `video_ids` (query params)

| Field | Type | Required | Description |
|---|---|---|---|
| `advertiser_id` | String | Yes | |
| `video_ids` | Array\<String\> | Yes | IDs of the videos to query |

**Response (`T_VideoAssetInfoResponse`):** `{ "data": { "list": [...T_VideoAssetInfo] } }`

---

#### `updateVideoAsset`
Updates the name of a video asset.

- **HTTP Method:** `POST /open_api/v1.3/file/video/ad/update`
- **Input parameter:** `videoUpdateBody` (`T_VideoUpdateBody`)

| Field | Type | Required | Description |
|---|---|---|---|
| `advertiser_id` | String | Yes | |
| `video_id` | String | Yes | ID of the video to update |
| `file_name` | String | Yes | New name. Max 100 characters |

**Response:** `T_BaseSuccessResponse`

---

#### `uploadVideoAsset` _(not available in Flow)_

> **Limitation:** This operation exists in `tiktokads-flow-connector-model/src/main/dw/.../O_open_api_v1_3_file_video_ad_upload_post.dwl` but **is not registered** in the Flow connector because the `Binary` type required in the body (`video_file`) is not compatible with the Flow Designer type system.
>
> - **Endpoint:** `POST /open_api/v1.3/file/video/ad/upload`
> - **Content-Type:** `multipart/form-data`
> - **API-supported upload methods:** `UPLOAD_BY_FILE` · `UPLOAD_BY_URL` · `UPLOAD_BY_FILE_ID` · `UPLOAD_BY_VIDEO_ID`
> - **Alternative:** Use the Anypoint Platform connector, which supports this operation.

---

### 5. Assets — Images

#### `searchImageAssets`
Searches for images in the advertiser's asset library.

- **HTTP Method:** `GET /open_api/v1.3/file/image/ad/search`
- **Input parameter:** `advertiser_id` (query param)

**Response (`T_ImageAssetSearchResponse`):** Paginated list of `T_ImageAssetInfo`.

| Response field | Type | Description |
|---|---|---|
| `image_id` | String | Unique image ID |
| `image_name` | String | File name |
| `size` | Integer | File size in bytes |
| `width` / `height` | Integer | Dimensions in pixels |
| `format` | String | `jpg` / `jpeg` / `png` / `gif` / `webp` |
| `url` | String | TikTok CDN URL |
| `classified_status` | String | `UNCLASSIFIED` / `PASS` / `REJECT` |

---

#### `getImageAssetInfo`
Retrieves information for specific images by ID.

- **HTTP Method:** `GET /open_api/v1.3/file/image/ad/info`
- **Input parameters:** `advertiser_id`, `image_ids` (query params)

| Field | Type | Required | Description |
|---|---|---|---|
| `advertiser_id` | String | Yes | |
| `image_ids` | Array\<String\> | Yes | IDs of the images to query |

**Response (`T_ImageAssetInfoResponse`):** `{ "data": { "list": [...T_ImageAssetInfo] } }`

---

#### `updateImageAsset`
Updates the name of an image asset.

- **HTTP Method:** `POST /open_api/v1.3/file/image/ad/update`
- **Input parameter:** `imageUpdateBody` (`T_ImageUpdateBody`)

| Field | Type | Required | Description |
|---|---|---|---|
| `advertiser_id` | String | Yes | |
| `image_id` | String | Yes | ID of the image to update |
| `file_name` | String | Yes | New name. Max 100 characters |

**Response:** `T_BaseSuccessResponse`

---

#### `uploadImageAsset` _(not available in Flow)_

> **Limitation:** Same as `uploadVideoAsset` — the `.dwl` file exists but is not registered due to `Binary` type incompatibility in Flow Designer.
>
> - **Endpoint:** `POST /open_api/v1.3/file/image/ad/upload`
> - **Content-Type:** `multipart/form-data`
> - **Supported upload methods:** `UPLOAD_BY_FILE` · `UPLOAD_BY_URL` · `UPLOAD_BY_FILE_ID`
> - **Alternative:** Use the Anypoint Platform connector.

---

### 6. Account & Identities

#### `getAdvertisers`
Lists the authorized advertisers for an app.

- **HTTP Method:** `GET /open_api/v1.3/oauth2/advertiser/get`
- **Input parameters:** `app_id`, `secret` (query params)

| Field | Type | Required | Description |
|---|---|---|---|
| `app_id` | String | Yes | TikTok application ID |
| `secret` | String | Yes | Application secret |

**Response (`T_AdvertiserGetResponse`):** List of `T_AdvertiserInfo`.

| Field | Type | Description |
|---|---|---|
| `advertiser_id` | String | Advertiser ID |
| `advertiser_name` | String | Account name |
| `timezone` | String | IANA timezone |
| `currency` | String | ISO 4217 currency code |
| `status` | String | `STATUS_ENABLE` / `STATUS_DISABLE` / `STATUS_PUNISH` |
| `country` | String | ISO 3166-1 alpha-2 country code |

---

#### `getIdentities`
Lists TikTok identities available for an advertiser (for use with Spark Ads).

- **HTTP Method:** `GET /open_api/v1.3/identity/get`
- **Input parameter:** `advertiser_id` (query param)

**Response (`T_IdentityGetResponse`):** Paginated list of `T_IdentityInfo`.

| Field | Type | Description |
|---|---|---|
| `identity_id` | String | Unique identity ID |
| `identity_type` | String | `AUTH_CODE` / `TT_USER` / `BC_AUTH_TT` |
| `display_name` | String | TikTok account display name |
| `can_push_video` | Boolean | Whether the identity can publish videos as Spark Ads |
| `follower_count` | Integer | Number of followers |

---

## Error Handling

All connectivity model operations implement the following error schema:

| HTTP Code | Category | Description |
|---|---|---|
| `400` | `CLIENT_ERROR` | Invalid request — missing or incorrect parameter value |
| `401` | `CLIENT_ERROR` | Unauthorized — invalid or expired token |
| `500` | `SERVER_ERROR` | Internal server error |
| Other | — | Unexpected error (`unexpectedFailure`) |

Error responses follow the `T_ErrorResponse` type:
```json
{
  "code": 40001,
  "message": "Invalid parameter",
  "request_id": "...",
  "data": null
}
```

---

## Shared Reference Types

### Pagination (`T_PageInfo`)
Present in all list responses (`campaignGet`, `adgroupGet`, `adGet`, `searchVideoAssets`, `searchImageAssets`, `getIdentities`).

| Field | Type | Description |
|---|---|---|
| `page` | Integer | Current page (1-based) |
| `page_size` | Integer | Results per page |
| `total_number` | Integer | Total matching records |
| `total_page` | Integer | Total available pages |

### Operation Status (`T_OperationStatus`)
`ENABLE` · `DISABLE` · `DELETE`

### Delivery Status (`T_DeliveryStatus`)
`STATUS_DELIVERY_OK` · `STATUS_NOT_DELIVERY` · `STATUS_AUDIT` · `STATUS_AUDIT_DENY` · `STATUS_REAUDIT` · `STATUS_DELETE` · `STATUS_ALL`

### Ad Formats (`T_AdFormat`)
`SINGLE_VIDEO` · `CAROUSEL_ADS` · `COLLECTION_ADS` · `COLLECTION_ADS_CATALOG` · `DYNAMIC_ADS` · `SPARK_ADS` · `IMAGE_ADS`

### Creative Type (`T_CreativeType`)
`ORIGINAL` · `SPARK_ADS`

---

## Operations Summary

| Flow Operation | HTTP Method | Endpoint | Available |
|---|---|---|---|
| `campaignCreate` | POST | `/open_api/v1.3/campaign/create` | Yes |
| `campaignGet` | GET | `/open_api/v1.3/campaign/get` | Yes |
| `campaignUpdate` | POST | `/open_api/v1.3/campaign/update` | Yes |
| `campaignStatusUpdate` | POST | `/open_api/v1.3/campaign/status/update` | Yes |
| `adgroupCreate` | POST | `/open_api/v1.3/adgroup/create` | Yes |
| `adgroupGet` | GET | `/open_api/v1.3/adgroup/get` | Yes |
| `adgroupUpdate` | POST | `/open_api/v1.3/adgroup/update` | Yes |
| `adgroupStatusUpdate` | POST | `/open_api/v1.3/adgroup/status/update` | Yes |
| `adgroupBudgetUpdate` | POST | `/open_api/v1.3/adgroup/budget/update` | Yes |
| `adCreate` | POST | `/open_api/v1.3/ad/create` | Yes |
| `adGet` | GET | `/open_api/v1.3/ad/get` | Yes |
| `adUpdate` | POST | `/open_api/v1.3/ad/update` | Yes |
| `adStatusUpdate` | POST | `/open_api/v1.3/ad/status/update` | Yes |
| `searchVideoAssets` | GET | `/open_api/v1.3/file/video/ad/search` | Yes |
| `getVideoAssetInfo` | GET | `/open_api/v1.3/file/video/ad/info` | Yes |
| `updateVideoAsset` | POST | `/open_api/v1.3/file/video/ad/update` | Yes |
| `uploadVideoAsset` | POST | `/open_api/v1.3/file/video/ad/upload` | **No** (Binary) |
| `searchImageAssets` | GET | `/open_api/v1.3/file/image/ad/search` | Yes |
| `getImageAssetInfo` | GET | `/open_api/v1.3/file/image/ad/info` | Yes |
| `updateImageAsset` | POST | `/open_api/v1.3/file/image/ad/update` | Yes |
| `uploadImageAsset` | POST | `/open_api/v1.3/file/image/ad/upload` | **No** (Binary) |
| `getAdvertisers` | GET | `/open_api/v1.3/oauth2/advertiser/get` | Yes |
| `getIdentities` | GET | `/open_api/v1.3/identity/get` | Yes |

---

## Module Source Files

```
tiktokads-flow-connector-model/
└── src/main/dw/com/mulesoft/connectivity/tiktokads/flow/
    ├── Connector.dwl                                          ← main registry
    └── operations/
        ├── O_open_api_v1_3_ad_create_post.dwl
        ├── O_open_api_v1_3_ad_get_get.dwl
        ├── O_open_api_v1_3_ad_status_update_post.dwl
        ├── O_open_api_v1_3_ad_update_post.dwl
        ├── O_open_api_v1_3_adgroup_budget_update_post.dwl
        ├── O_open_api_v1_3_adgroup_create_post.dwl
        ├── O_open_api_v1_3_adgroup_get_get.dwl
        ├── O_open_api_v1_3_adgroup_status_update_post.dwl
        ├── O_open_api_v1_3_adgroup_update_post.dwl
        ├── O_open_api_v1_3_campaign_create_post.dwl
        ├── O_open_api_v1_3_campaign_get_get.dwl
        ├── O_open_api_v1_3_campaign_status_update_post.dwl
        ├── O_open_api_v1_3_campaign_update_post.dwl
        ├── O_open_api_v1_3_file_image_ad_info_get.dwl
        ├── O_open_api_v1_3_file_image_ad_search_get.dwl
        ├── O_open_api_v1_3_file_image_ad_update_post.dwl
        ├── O_open_api_v1_3_file_image_ad_upload_post.dwl     ← not registered
        ├── O_open_api_v1_3_file_video_ad_info_get.dwl
        ├── O_open_api_v1_3_file_video_ad_search_get.dwl
        ├── O_open_api_v1_3_file_video_ad_update_post.dwl
        ├── O_open_api_v1_3_file_video_ad_upload_post.dwl     ← not registered
        ├── O_open_api_v1_3_identity_get_get.dwl
        └── O_open_api_v1_3_oauth2_advertiser_get_get.dwl
```
