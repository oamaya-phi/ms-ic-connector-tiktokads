# TikTok Ads Connector

MuleSoft Interpreted Connectivity Connector for the **TikTok Business API v1.3**. Supports Anypoint Platform (PILOT) and Flow Designer (BETA) deployment targets.

---

## Overview

This connector integrates with the TikTok Business Ads API to manage the full advertising lifecycle: campaigns, ad groups, ads, and creative assets (images and videos). It is built with DataWeave and follows the MuleSoft Interpreted Connectivity model.

**Connector version:** `0.0.3-SNAPSHOT`  
**API version:** `v1.3`  
**Base URI:** `https://business-api.tiktok.com`

---

## Authentication

The connector authenticates using an **OAuth 2.0 Access Token** passed as a request header (`Access-Token`).

**Token flow:**
1. Register your app at https://business-api.tiktok.com/portal and obtain your `app_id` and `secret`.
2. Complete the OAuth authorization flow to receive an `auth_code`.
3. Exchange the `auth_code` for an access token via `POST /open_api/v1.3/oauth2/access_token/`.
4. Use the returned access token in the connector's connection configuration.

| Token type     | Validity  |
|----------------|-----------|
| Access Token   | 24 hours  |
| Refresh Token  | 1 year    |

---

## Supported Operations

The connector exposes **20 operations** across 5 resource groups.

### Campaigns

| Operation | Method | Endpoint |
|---|---|---|
| Create Campaign | POST | `/open_api/v1.3/campaign/create/` |
| Get Campaigns | GET | `/open_api/v1.3/campaign/get/` |
| Update Campaign | POST | `/open_api/v1.3/campaign/update/` |
| Update Campaign Status | POST | `/open_api/v1.3/campaign/status/update/` |

**Supported objectives:** `REACH`, `TRAFFIC`, `VIDEO_VIEW`, `APP_INSTALL`, `LEAD_GENERATION`, `WEB_CONVERSIONS`, `PRODUCT_SALES`, `ENGAGEMENT`, `RF_REACH`, `RF_VIDEO_VIEW`

**Budget modes:** `BUDGET_MODE_TOTAL`, `BUDGET_MODE_DAY`, `BUDGET_MODE_INFINITE`

**Status values:** `ENABLE`, `DISABLE`, `DELETE` (up to 20 IDs per request)

---

### Ad Groups

| Operation | Method | Endpoint |
|---|---|---|
| Create Ad Group | POST | `/open_api/v1.3/adgroup/create/` |
| Get Ad Groups | GET | `/open_api/v1.3/adgroup/get/` |
| Update Ad Group | POST | `/open_api/v1.3/adgroup/update/` |
| Update Ad Group Status | POST | `/open_api/v1.3/adgroup/status/update/` |

**Placement types:** `PLACEMENT_TYPE_NORMAL`, `PLACEMENT_TYPE_SEARCH`, `PLACEMENT_TYPE_AUTOMATIC`

**Placements:** `PLACEMENT_TIKTOK`, `PLACEMENT_PANGLE`, `PLACEMENT_TOPFEED`, `PLACEMENT_SEARCH`, `PLACEMENT_OOBE`

**Targeting options include:**
- Location IDs, gender (`GENDER_UNLIMITED`, `MALE`, `FEMALE`)
- Age groups: `AGE_13_17` through `AGE_55_100`
- Device OS, network type, device price range
- Languages, brand safety, contextual tagging

**Optimization goals:** `CLICK`, `CONVERT`, `INSTALL`, `REACH`, `ENGAGEMENT`, `VIEW_CONTENT`, `PURCHASE`, `ADD_TO_CART`, `FORM`, `FOLLOWERS`, `VIDEO_PLAY`, `LEAD`

**Billing events:** `CPC`, `CPM`, `CPV`, `OCPM`, `CPF`

---

### Ads

| Operation | Method | Endpoint |
|---|---|---|
| Create Ads | POST | `/open_api/v1.3/ad/create/` |
| Get Ads | GET | `/open_api/v1.3/ad/get/` |
| Update Ads | POST | `/open_api/v1.3/ad/update/` |
| Update Ad Status | POST | `/open_api/v1.3/ad/status/update/` |

Create and update support up to **20 ads per request**.

**Supported ad formats:** `SINGLE_VIDEO`, `CAROUSEL_ADS`, `COLLECTION_ADS`, `COLLECTION_ADS_CATALOG`, `DYNAMIC_ADS`, `SPARK_ADS`, `IMAGE_ADS`

**Call-to-action options:** `LEARN_MORE`, `SHOP_NOW`, `SIGN_UP`, `DOWNLOAD`, `BUY_NOW`, `ORDER_NOW`, `PLAY_GAME`, `INSTALL_APP`, `GET_STARTED`, `VISIT_STORE`, and more.

**Identity types (Spark Ads):** `CUSTOMIZED_USER`, `AUTH_CODE`, `TT_USER`, `BC_AUTH_TT`

**Viewability/brand safety partners:** `IAS`, `DOUBLEVERIFY`, `MOAT`, `ZEFR`

---

### Video Assets

| Operation | Method | Endpoint |
|---|---|---|
| Search Video Assets | GET | `/open_api/v1.3/file/video/ad/search/` |
| Get Video Asset Info | GET | `/open_api/v1.3/file/video/ad/info/` |
| Upload Video Asset | POST | `/open_api/v1.3/file/video/ad/upload/` |
| Update Video Asset | POST | `/open_api/v1.3/file/video/ad/update/` |

**Upload types:** `UPLOAD_BY_FILE`, `UPLOAD_BY_URL`, `UPLOAD_BY_FILE_ID`, `UPLOAD_BY_VIDEO_ID`

Upload supports optional `flaw_detect`, `auto_fix_enabled`, and `auto_bind_enabled` flags.

**Supported formats:** `mp4`, `mov`, `mpeg`, `avi`, `gif`

---

### Image Assets

| Operation | Method | Endpoint |
|---|---|---|
| Search Image Assets | GET | `/open_api/v1.3/file/image/ad/search/` |
| Get Image Asset Info | GET | `/open_api/v1.3/file/image/ad/info/` |
| Upload Image Asset | POST | `/open_api/v1.3/file/image/ad/upload/` |
| Update Image Asset | POST | `/open_api/v1.3/file/image/ad/update/` |

**Upload types:** `UPLOAD_BY_FILE`, `UPLOAD_BY_URL`, `UPLOAD_BY_FILE_ID`

**Supported formats:** `jpg`, `jpeg`, `png`, `gif`, `webp`

---

### Account & Identity

| Operation | Method | Endpoint |
|---|---|---|
| Get Advertisers | GET | `/open_api/v1.3/oauth2/advertiser/get/` |
| Get Identities | GET | `/open_api/v1.3/identity/get/` |

**Get Advertisers** requires `app_id` and `secret` query parameters (in addition to the access token) and returns a list of advertiser accounts the token has access to, including `advertiser_id`, `advertiser_name`, `timezone`, `currency`, `country`, and `status`.

**Get Identities** returns TikTok identities available for use in Spark Ads, including `identity_id`, `display_name`, `profile_image`, and `follower_count`.

---

## Common Parameters

Most list/GET operations share these query parameters:

| Parameter | Description |
|---|---|
| `advertiser_id` | Required. The ID of the advertiser account. |
| `filtering` | Optional JSON object with filter conditions. |
| `fields` | Optional array to limit returned fields. |
| `page` | Page number (1-based). |
| `page_size` | Number of results per page. |
| `exclude_field_types_in_response` | E.g., `["NULL_FIELD"]` to omit null fields. |

All paginated responses include: `page`, `page_size`, `total_number`, `total_page`.

---

## Error Handling

| HTTP Status | Category | Description |
|---|---|---|
| 200 | Success | Request completed successfully |
| 400 | `CLIENT_ERROR` | Invalid request parameters |
| 401 | `CLIENT_ERROR` | Invalid or expired access token |
| 500 | `SERVER_ERROR` | TikTok server-side error |

All responses follow the TikTok standard envelope:
```json
{
  "code": 0,
  "message": "OK",
  "request_id": "...",
  "data": { ... }
}
```

---

## Project Structure

```
ms-ic-connector-tiktokads/
├── tiktokads-connectivity-model/       # Core DataWeave operations and types
│   ├── api/tiktok-business-api-ads-oas3.yaml
│   └── src/main/dw/
│       ├── connections/Connections.dwl
│       ├── types/Types.dwl
│       └── operations/                # 20+ operation files
├── tiktokads-flow-connector-model/     # Flow Designer integration
│   └── src/main/dw/
│       ├── Connector.dwl
│       └── operations/
├── tiktokads-anypoint-connector-model/ # Anypoint Platform integration
│   └── src/main/dw/
│       ├── Connector.dwl
│       └── operations/
└── pom.xml
```

---

## Dependencies

| Dependency | Purpose |
|---|---|
| DataWeave 2.8+ | Operation logic and type definitions |
| `connectivity-language` | Core connectivity abstractions |
| `connectivity-mule-language` | Anypoint/Mule integration |
| `connectivity-flow-language` | Flow Designer integration |
| `connectivity-mule-maven-plugin` | Model validation and generation |
| DataWeave Maven Plugin | DW compilation and test execution |

---

## References

- [TikTok Business API Docs](https://business-api.tiktok.com/portal/docs)
