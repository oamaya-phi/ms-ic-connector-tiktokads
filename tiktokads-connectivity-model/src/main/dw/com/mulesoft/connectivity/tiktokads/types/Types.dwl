%dw 2.8

import Float, Integer from com::mulesoft::connectivity::Types

import Description from com::mulesoft::connectivity::decorator::Annotations

type T_CampaignCreateBody = {
  advertiser_id: @Description(value = "ID del advertiser propietario de la campaña.")
  String,
  objective_type: @Description(value = "Objetivo de la campaña.\n- `REACH`: Alcance\n- `TRAFFIC`: Tráfico al sitio web / landing\n- `VIDEO_VIEW`: Reproducciones de video\n- `APP_INSTALL`: Instalaciones de app\n- `LEAD_GENERATION`: Generación de leads (formulario nativo)\n- `WEB_CONVERSIONS`: Conversiones en sitio web\n- `PRODUCT_SALES`: Ventas de producto (Shopping)\n- `ENGAGEMENT`: Interacciones con la publicación\n- `RF_REACH`: Reach and Frequency — Alcance\n- `RF_VIDEO_VIEW`: Reach and Frequency — Video views\n")
  T_ObjectiveType,
  campaign_name: @Description(value = "Nombre de la campaña. Máx. 512 caracteres, sin emojis.")
  String,
  app_promotion_type?: "APP_INSTALL" | "APP_RETARGETING" | "APP_PREREGISTRATION" | Null,
  virtual_objective_type?: "SALES" | Null,
  sales_destination?: "TIKTOK_SHOP" | "WEBSITE" | "APP" | Null,
  is_search_campaign?: Boolean | Null,
  campaign_type?: "REGULAR_CAMPAIGN" | "IOS14_CAMPAIGN" | "SEARCH_CAMPAIGN" | Null,
  app_id?: String | Null,
  is_advanced_dedicated_campaign?: Boolean | Null,
  disable_skan_campaign?: Boolean | Null,
  campaign_app_profile_page_state?: "ON" | "OFF" | Null,
  rf_campaign_type?: "STANDARD" | "PULSE" | Null,
  campaign_product_source?: "CATALOG" | "STORE" | Null,
  catalog_enabled?: Boolean | Null,
  request_id?: String | Null,
  special_industries?: @Description(value = "Declaración de industrias especiales reguladas.")
  Array<T_SpecialIndustry>,
  budget_optimize_on?: Boolean | Null,
  budget_mode?: T_BudgetMode | Null,
  budget?: Float | Null,
  rta_id?: String | Null,
  rta_bid_enabled?: Boolean | Null,
  rta_product_selection_enabled?: Boolean | Null,
  operation_status?: "ENABLE" | "DISABLE" | Null,
  postback_window_mode?: "POSTBACK_WINDOW_MODE1" | "POSTBACK_WINDOW_MODE2" | "POSTBACK_WINDOW_MODE3" | Null,
  po_number?: String | Null
}

type T_CampaignUpdateBody = {
  advertiser_id: @Description(value = "ID del advertiser propietario.")
  String,
  campaign_id: @Description(value = "ID de la campaña a actualizar.")
  String,
  campaign_name?: @Description(value = "Nuevo nombre de la campaña. Máx. 512 caracteres, sin emojis.")
  String,
  special_industries?: @Description(value = "Industrias especiales reguladas declaradas para la campaña.")
  Array<T_SpecialIndustry>,
  budget?: @Description(value = "Nuevo presupuesto (total o diario, según el `budget_mode` original de la campaña). No puede ser menor al gasto acumulado. El `budget_mode` no es modificable en update — sólo se ajusta el monto.")
  Float,
  po_number?: String | Null
}

type T_CampaignStatusUpdateBody = {
  advertiser_id: @Description(value = "ID del advertiser.")
  String,
  campaign_ids: @Description(value = "Lista de IDs de campañas a actualizar. Máx. **100** por solicitud.")
  Array<String>,
  operation_status: @Description(value = "Estado operativo a establecer. Use `DELETE` para eliminar permanentemente la campaña (la API oficial no expone un endpoint `/campaign/delete/` separado).")
  "ENABLE" | "DISABLE" | "DELETE",
  postback_window_mode?: "POSTBACK_WINDOW_MODE1" | "POSTBACK_WINDOW_MODE2" | "POSTBACK_WINDOW_MODE3" | Null
}

type T_AdGroupCreateBody = {
  advertiser_id: @Description(value = "ID del advertiser.")
  String,
  campaign_id: @Description(value = "ID de la campaña a la que pertenece el ad group.")
  String,
  adgroup_name: @Description(value = "Nombre del ad group. Máx. 512 caracteres.")
  String,
  request_id?: String | Null,
  shopping_ads_type?: "LIVE" | "VIDEO" | "CATALOG_LISTING_ADS" | "STORE" | "PRODUCT_SHOPPING_ADS" | Null,
  identity_id?: String | Null,
  identity_type?: "CUSTOMIZED_USER" | "AUTH_CODE" | "TT_USER" | "BC_AUTH_TT" | Null,
  identity_authorized_bc_id?: String | Null,
  product_source?: "CATALOG" | "STORE" | "SHOWCASE" | Null,
  catalog_id?: String | Null,
  catalog_authorized_bc_id?: String | Null,
  store_id?: String | Null,
  store_authorized_bc_id?: String | Null,
  promotion_type?: T_PromotionType | Null,
  promotion_target_type?: String | Null,
  messaging_app_type?: "WHATSAPP" | "MESSENGER" | "INSTAGRAM" | Null,
  messaging_app_account_id?: String | Null,
  phone_region_code?: String | Null,
  phone_region_calling_code?: String | Null,
  phone_number?: String | Null,
  promotion_website_type?: "UNSET" | "INSTANT_PAGE" | "EXTERNAL_WEBSITE" | Null,
  app_id?: String | Null,
  app_download_url?: String | Null,
  landing_page_url?: String | Null,
  pixel_id?: String | Null,
  optimization_event?: String | Null,
  custom_conversion_id?: String | Null,
  app_config?: Array<Object> | Null,
  deep_funnel_optimization_status?: "ON" | "OFF" | Null,
  deep_funnel_event_source?: "PIXEL" | "APP" | "OFFLINE_EVENT_SET" | Null,
  deep_funnel_event_source_id?: String | Null,
  deep_funnel_optimization_event?: String | Null,
  placement_type?: T_PlacementType | Null,
  placements?: @Description(value = "Placements manuales. Requerido si `placement_type=PLACEMENT_TYPE_NORMAL`.")
  Array<T_Placement>,
  tiktok_subplacements?: Array<String> | Null,
  search_result_enabled?: Boolean | Null,
  automated_keywords_enabled?: Boolean | Null,
  search_keywords?: Array<T_SearchKeyword> | Null,
  comment_disabled?: Boolean | Null,
  video_download_disabled?: Boolean | Null,
  share_disabled?: Boolean | Null,
  blocked_pangle_app_ids?: Array<String> | Null,
  saved_audience_id?: String | Null,
  auto_targeting_enabled?: Boolean | Null,
  shopping_ads_retargeting_type?: "LAPU" | "CAU" | "CUSTOMIZE" | Null,
  shopping_ads_retargeting_actions_days?: Integer | Null,
  included_custom_actions?: Array<T_CustomAction> | Null,
  excluded_custom_actions?: Array<T_CustomAction> | Null,
  shopping_ads_retargeting_custom_audience_relation?: "INCLUDE" | "EXCLUDE" | Null,
  location_ids?: @Description(value = "Códigos ISO 3166-1 alpha-2 o IDs de región. Requeridos cuando la campaña no es global.")
  Array<String>,
  zipcode_ids?: Array<String> | Null,
  languages?: @Description(value = "Idiomas del dispositivo (códigos ISO 639-1).")
  Array<String>,
  gender?: @Description(value = "Segmentación por género.\n- `GENDER_UNLIMITED`: Sin restricción\n- `GENDER_MALE`: Masculino\n- `GENDER_FEMALE`: Femenino\n")
  T_Gender,
  age_groups?: @Description(value = "Rangos de edad objetivo.")
  Array<T_AgeGroup>,
  exclude_age_under_eighteen?: Boolean | Null,
  spending_power?: "ALL" | "HIGH" | Null,
  household_income?: Array<String> | Null,
  audience_ids?: @Description(value = "IDs de Custom Audiences de inclusión.")
  Array<String>,
  smart_audience_enabled?: Boolean | Null,
  excluded_audience_ids?: @Description(value = "IDs de Custom Audiences de exclusión.")
  Array<String>,
  interest_category_ids?: @Description(value = "IDs de categorías de interés.")
  Array<String>,
  interest_keyword_ids?: Array<String> | Null,
  purchase_intention_keyword_ids?: Array<String> | Null,
  actions?: Array<T_BehaviorAction> | Null,
  smart_interest_behavior_enabled?: Boolean | Null,
  included_pangle_audience_package_ids?: Array<String> | Null,
  excluded_pangle_audience_package_ids?: Array<String> | Null,
  operating_systems?: @Description(value = "Sistemas operativos objetivo. Requerido para promociones de app.")
  Array<"ANDROID" | "IOS">,
  min_android_version?: String | Null,
  ios14_targeting?: "IOS14_PLUS" | "IOS14_MINUS" | "ALL" | Null,
  min_ios_version?: String | Null,
  device_model_ids?: Array<String> | Null,
  network_types?: Array<String> | Null,
  carrier_ids?: Array<String> | Null,
  isp_ids?: Array<String> | Null,
  device_price_ranges?: Array<Number> | Null,
  targeting_expansion?: {
    expansion_enabled?: @Description(value = "Habilita expansión.")
    Boolean,
    expansion_types?: @Description(value = "Tipos de expansión a aplicar. Requerido si `expansion_enabled=true`.")
    Array<String>
  } | Null,
  audience_type?: "NORMAL" | "TARGETING_EXPANSION" | "CUSTOM" | Null,
  audience_rule?: Object | Null,
  contextual_tag_ids?: Array<String> | Null,
  brand_safety_type?: "NO_BRAND_SAFETY" | "STANDARD_INVENTORY" | "LIMITED_INVENTORY" | "FULL_INVENTORY" | "THIRD_PARTY" | Null,
  brand_safety_partner?: "IAS" | "DOUBLEVERIFY" | "ZEFR" | Null,
  category_exclusion_ids?: Array<String> | Null,
  vertical_sensitivity_id?: String | Null,
  budget_mode: @Description(value = "Modo de presupuesto.\n- `BUDGET_MODE_TOTAL`: Presupuesto total del ciclo de vida\n- `BUDGET_MODE_DAY`: Presupuesto diario\n- `BUDGET_MODE_INFINITE`: Sin límite de presupuesto\n")
  T_BudgetMode,
  budget: @Description(value = "Presupuesto del ad group (total o diario).")
  Float,
  schedule_type: @Description(value = "Tipo de programación del ad group.\n- `SCHEDULE_FROM_NOW`: Inicia ahora, sin fecha de fin\n- `SCHEDULE_START_END`: Rango de fechas definido\n")
  T_ScheduleType,
  schedule_start_time: @Description(value = "Inicio en UTC. Formato YYYY-MM-DD HH:MM:SS.")
  String,
  schedule_end_time?: String | Null,
  dayparting?: String | Null,
  optimization_goal: @Description(value = "Evento de optimización del ad group.\n- `CLICK`: Clics\n- `CONVERT`: Conversiones (requiere TikTok Pixel)\n- `INSTALL`: Instalaciones de app\n- `REACH`: Alcance máximo\n- `ENGAGEMENT`: Interacciones\n- `VIEW_CONTENT`: Vistas de contenido\n- `PURCHASE`: Compras\n- `ADD_TO_CART`: Agregar al carrito\n- `PAGE_EVENT`: Eventos de página\n- `FORM`: Formularios completados\n- `FOLLOWERS`: Seguidores del perfil\n- `VIDEO_PLAY`: Reproducciones de video\n- `LEAD`: Leads\n")
  T_OptimizationGoal,
  secondary_optimization_event?: String | Null,
  message_event_set_id?: String | Null,
  frequency?: Integer | Null,
  frequency_schedule?: Integer | Null,
  bid_type?: T_BidType | Null,
  bid_price?: Float | Null,
  conversion_bid_price?: Float | Null,
  deep_bid_type?: "VO_MIN" | "VO_MAX" | "VO_HIGHEST_VALUE" | "MIN_ROAS" | "PAYMENT_COMPLETE_ROAS" | Null,
  roas_bid?: Float | Null,
  vbo_window?: "SEVEN_DAYS" | "FOURTEEN_DAYS" | Null,
  bid_display_mode?: String | Null,
  next_day_retention?: Float | Null,
  click_attribution_window?: "OFF" | "ONE_DAY" | "SEVEN_DAYS" | "FOURTEEN_DAYS" | "TWENTY_EIGHT_DAYS" | Null,
  engaged_view_attribution_window?: "OFF" | "ONE_DAY" | Null,
  view_attribution_window?: "OFF" | "ONE_DAY" | "SEVEN_DAYS" | Null,
  attribution_event_count?: "ONE" | "EVERY" | Null,
  billing_event: @Description(value = "Evento de facturación.\n- `CPC`: Costo por clic\n- `CPM`: Costo por mil impresiones\n- `CPV`: Costo por vista de video\n- `OCPM`: Costo por mil optimizado (puja automática hacia conversión)\n- `CPF`: Costo por follower\n")
  T_BillingEvent,
  pacing: @Description(value = "Modo de distribución del presupuesto a lo largo del día.")
  "PACING_MODE_SMOOTH" | "PACING_MODE_FAST",
  statistic_type?: "DEFAULT" | "CUSTOM" | Null,
  is_hfss?: Boolean | Null,
  is_lhf_compliance?: Boolean | Null,
  operation_status?: "ENABLE" | "DISABLE" | Null,
  creative_material_mode?: "CUSTOM" | "SMART_CREATIVE" | "DYNAMIC_CREATIVE" | "ACO" | Null,
  adgroup_app_profile_page_state?: "ON" | "OFF" | Null,
  conversion_window?: String | Null
}

type T_AdGroupUpdateBody = {
  advertiser_id: @Description(value = "ID del advertiser.")
  String,
  adgroup_id: @Description(value = "ID del ad group a actualizar.")
  String,
  adgroup_name?: String | Null,
  catalog_authorized_bc_id?: String | Null,
  deep_funnel_optimization_status?: "ON" | "OFF" | Null,
  deep_funnel_event_source?: "PIXEL" | "APP" | "OFFLINE_EVENT_SET" | Null,
  deep_funnel_event_source_id?: String | Null,
  deep_funnel_optimization_event?: String | Null,
  comment_disabled?: Boolean | Null,
  share_disabled?: Boolean | Null,
  blocked_pangle_app_ids?: Array<String> | Null,
  search_result_enabled?: Boolean | Null,
  automated_keywords_enabled?: Boolean | Null,
  search_keywords?: Array<T_SearchKeyword> | Null,
  audience_type?: "NORMAL" | "TARGETING_EXPANSION" | "CUSTOM" | Null,
  audience_rule?: Object | Null,
  saved_audience_id?: String | Null,
  auto_targeting_enabled?: Boolean | Null,
  shopping_ads_retargeting_type?: "LAPU" | "CAU" | "CUSTOMIZE" | Null,
  shopping_ads_retargeting_actions_days?: Integer | Null,
  included_custom_actions?: Array<T_CustomAction> | Null,
  excluded_custom_actions?: Array<T_CustomAction> | Null,
  shopping_ads_retargeting_custom_audience_relation?: "INCLUDE" | "EXCLUDE" | Null,
  location_ids?: Array<String> | Null,
  zipcode_ids?: Array<String> | Null,
  languages?: Array<String> | Null,
  gender?: @Description(value = "Segmentación por género.\n- `GENDER_UNLIMITED`: Sin restricción\n- `GENDER_MALE`: Masculino\n- `GENDER_FEMALE`: Femenino\n")
  T_Gender,
  age_groups?: Array<T_AgeGroup>,
  exclude_age_under_eighteen?: Boolean | Null,
  spending_power?: "ALL" | "HIGH" | Null,
  household_income?: Array<String> | Null,
  audience_ids?: Array<String> | Null,
  smart_audience_enabled?: Boolean | Null,
  excluded_audience_ids?: Array<String> | Null,
  interest_category_ids?: Array<String> | Null,
  interest_keyword_ids?: Array<String> | Null,
  purchase_intention_keyword_ids?: Array<String> | Null,
  actions?: Array<T_BehaviorAction> | Null,
  smart_interest_behavior_enabled?: Boolean | Null,
  included_pangle_audience_package_ids?: Array<String> | Null,
  excluded_pangle_audience_package_ids?: Array<String> | Null,
  operating_systems?: Array<"ANDROID" | "IOS"> | Null,
  min_android_version?: String | Null,
  ios14_targeting?: "IOS14_PLUS" | "IOS14_MINUS" | "ALL" | Null,
  min_ios_version?: String | Null,
  device_model_ids?: Array<String> | Null,
  network_types?: Array<String> | Null,
  carrier_ids?: Array<String> | Null,
  isp_ids?: Array<String> | Null,
  device_price_ranges?: Array<Number> | Null,
  targeting_expansion?: {
    expansion_enabled?: Boolean,
    expansion_types?: Array<String>
  } | Null,
  contextual_tag_ids?: Array<String> | Null,
  brand_safety_type?: "NO_BRAND_SAFETY" | "STANDARD_INVENTORY" | "LIMITED_INVENTORY" | "FULL_INVENTORY" | "THIRD_PARTY" | Null,
  category_exclusion_ids?: Array<String> | Null,
  vertical_sensitivity_id?: String | Null,
  budget?: Float | Null,
  schedule_type?: T_ScheduleType | Null,
  schedule_start_time?: String | Null,
  schedule_end_time?: String | Null,
  dayparting?: String | Null,
  frequency?: Integer | Null,
  frequency_schedule?: Integer | Null,
  secondary_optimization_event?: String | Null,
  bid_type?: T_BidType | Null,
  bid_price?: Float | Null,
  conversion_bid_price?: Float | Null,
  deep_bid_type?: "VO_MIN" | "VO_MAX" | "VO_HIGHEST_VALUE" | "MIN_ROAS" | "PAYMENT_COMPLETE_ROAS" | Null,
  roas_bid?: Float | Null,
  deep_cpa_bid?: Float | Null,
  next_day_retention?: Float | Null,
  pacing?: "PACING_MODE_SMOOTH" | "PACING_MODE_FAST" | Null,
  is_hfss?: Boolean | Null,
  is_lhf_compliance?: Boolean | Null
}

type T_AdGroupStatusUpdateBody = {
  advertiser_id: @Description(value = "ID del advertiser.")
  String,
  adgroup_ids: @Description(value = "Lista de IDs de ad groups a actualizar. Máx. 100 por solicitud.")
  Array<String>,
  operation_status: @Description(value = "Estado operativo a establecer. Use `DELETE` para eliminar permanentemente el ad group (la API oficial no expone un endpoint `/adgroup/delete/` separado).")
  "ENABLE" | "DISABLE" | "DELETE",
  allow_partial_success?: Boolean | Null
}

type T_AdGroupBudgetUpdateBody = {
  advertiser_id: String,
  budget_list: @Description(value = "Lista de actualizaciones de presupuesto. Máx. 20 items.")
  Array<{ adgroup_id: String, budget: @Description(value = "Nuevo presupuesto del ad group.")
  Float }>
}

type T_AdCreateBody = {
  advertiser_id: String,
  adgroup_id: @Description(value = "ID del ad group donde se crearán los anuncios.")
  String,
  creatives: @Description(value = "Lista de creatividades. Mínimo 1, máximo 20.")
  Array<T_AdCreativeCreate>
}

type T_AdUpdateBody = {
  advertiser_id: @Description(value = "ID del advertiser.")
  String,
  adgroup_id: @Description(value = "ID del ad group que contiene los anuncios a actualizar.")
  String,
  patch_update?: Boolean | Null,
  creatives: @Description(value = "Lista de creatividades a actualizar. Cada item debe incluir `ad_id`.")
  Array<T_AdCreativeUpdate>
}

type T_AdStatusUpdateBody = {
  advertiser_id: @Description(value = "ID del advertiser.")
  String,
  ad_ids?: @Description(value = "Lista de IDs de anuncios estándar. Requerido si NO se usa `aco_ad_ids`. Máx. 100 por solicitud.")
  Array<String>,
  aco_ad_ids?: @Description(value = "Lista de IDs de anuncios ACO (Automated Creative Optimization). Requerido si NO se usa `ad_ids`. Máx. 100 por solicitud.")
  Array<String>,
  operation_status: @Description(value = "Estado operativo a establecer. Use `DELETE` para eliminar permanentemente el anuncio (la API oficial no expone un endpoint `/ad/delete/` separado).")
  "ENABLE" | "DISABLE" | "DELETE"
}

type T_VideoUploadBody = {
  advertiser_id: @Description(value = "ID del advertiser.")
  String,
  upload_type?: "UPLOAD_BY_FILE" | "UPLOAD_BY_URL" | "UPLOAD_BY_FILE_ID" | "UPLOAD_BY_VIDEO_ID" | Null,
  file_name?: String | Null,
  video_file?: Binary | Null,
  video_signature?: String | Null,
  video_url?: String | Null,
  file_id?: String | Null,
  video_id?: String | Null,
  is_third_party?: Boolean | Null,
  flaw_detect?: Boolean | Null,
  auto_fix_enabled?: Boolean | Null,
  auto_bind_enabled?: Boolean | Null
}

type T_VideoUpdateBody = {
  advertiser_id: String,
  video_id: @Description(value = "ID del video a actualizar.")
  String,
  file_name: @Description(value = "Nuevo nombre del video. Máx. 100 caracteres.")
  String
}

type T_ImageUploadBody = {
  advertiser_id: @Description(value = "ID del advertiser.")
  String,
  upload_type: @Description(value = "Método de carga de la imagen:\n- `UPLOAD_BY_FILE`: multipart/form-data con el archivo binario.\n- `UPLOAD_BY_URL`: URL pública (TikTok descarga la imagen).\n- `UPLOAD_BY_FILE_ID`: ID de un archivo ya subido a Asset Library.")
  "UPLOAD_BY_FILE" | "UPLOAD_BY_URL" | "UPLOAD_BY_FILE_ID",
  file_name?: String | Null,
  image_file?: Binary | Null,
  image_signature?: String | Null,
  image_url?: String | Null,
  file_id?: String | Null
}

type T_ImageUpdateBody = {
  advertiser_id: String,
  image_id: @Description(value = "ID de la imagen a actualizar.")
  String,
  file_name: @Description(value = "Nuevo nombre de la imagen. Máx. 100 caracteres.")
  String
}

type T_ObjectiveType = "REACH" | "TRAFFIC" | "VIDEO_VIEW" | "APP_INSTALL" | "LEAD_GENERATION" | "WEB_CONVERSIONS" | "PRODUCT_SALES" | "ENGAGEMENT" | "RF_REACH" | "RF_VIDEO_VIEW"

type T_SpecialIndustry = "HOUSING" | "CREDIT" | "EMPLOYMENT" | "POLITICS" | "HEALTHCARE" | "SOCIAL_ISSUES" | "GAMING_AND_GAMBLING" | "FINANCIAL_SERVICE"

type T_BudgetMode = "BUDGET_MODE_TOTAL" | "BUDGET_MODE_DAY" | "BUDGET_MODE_INFINITE"

type T_CampaignCreateResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    campaign_id?: String
  }
}

type T_ErrorResponse = {
  code?: @Description(value = "Código de error.")
  Integer,
  message?: @Description(value = "Descripción del error en texto.")
  String,
  request_id?: @Description(value = "ID único de la solicitud fallida.")
  String,
  data?: Any | Null
}

type T_CampaignGetResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    list?: Array<T_CampaignInfo>,
    page_info?: @Description(value = "Metadatos de paginación en respuestas de listado.")
    T_PageInfo
  }
}

type T_CampaignUpdateResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    campaign_id?: String
  }
}

type T_CampaignStatusUpdateResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    campaign_ids?: Array<String>
  }
}

type T_PromotionType = "WEBSITE" | "APP_ANDROID" | "APP_IOS" | "TIKTOK_NATIVE" | "LEAD_FORM" | "TIKTOK_SHOP" | "PHONE"

type T_PlacementType = "PLACEMENT_TYPE_NORMAL" | "PLACEMENT_TYPE_SEARCH" | "PLACEMENT_TYPE_AUTOMATIC"

type T_Placement = "PLACEMENT_TIKTOK" | "PLACEMENT_PANGLE" | "PLACEMENT_TOPFEED" | "PLACEMENT_SEARCH" | "PLACEMENT_OOBE"

type T_SearchKeyword = {
  keyword?: @Description(value = "La palabra clave en sí.")
  String,
  match_type?: @Description(value = "Tipo de match. Requerido cuando `keyword_bid_type=CUSTOM`.")
  "EXACT" | "PHRASE" | "BROAD",
  keyword_bid_type?: @Description(value = "Tipo de puja para esta keyword.")
  "DEFAULT" | "CUSTOM",
  keyword_bid?: @Description(value = "Puja personalizada. Requerido si `keyword_bid_type=CUSTOM`.")
  Float
}

type T_CustomAction = {
  code?: @Description(value = "Código de la acción.")
  String,
  days?: @Description(value = "Ventana de días desde la acción.")
  Integer
}

type T_Gender = "GENDER_UNLIMITED" | "GENDER_MALE" | "GENDER_FEMALE"

type T_AgeGroup = "AGE_13_17" | "AGE_18_24" | "AGE_25_34" | "AGE_35_44" | "AGE_45_54" | "AGE_55_100"

type T_BehaviorAction = {
  action_scene?: @Description(value = "Escenario de la acción.")
  "VIDEO_RELATED" | "CREATOR_RELATED",
  action_period?: @Description(value = "Periodo en días.")
  Integer,
  video_user_actions?: @Description(value = "Acciones del usuario sobre videos.")
  Array<String>,
  action_category_ids?: @Description(value = "IDs de categorías de la acción.")
  Array<String>
}

type T_ScheduleType = "SCHEDULE_FROM_NOW" | "SCHEDULE_START_END"

type T_OptimizationGoal = "CLICK" | "CONVERT" | "INSTALL" | "REACH" | "ENGAGEMENT" | "VIEW_CONTENT" | "PURCHASE" | "ADD_TO_CART" | "PAGE_EVENT" | "FORM" | "FOLLOWERS" | "VIDEO_PLAY" | "LEAD"

type T_BidType = "BID_TYPE_NO_BID" | "BID_TYPE_CUSTOM" | "BID_TYPE_MAX_CONVERSIONS"

type T_BillingEvent = "CPC" | "CPM" | "CPV" | "OCPM" | "CPF"

type T_AdGroupCreateResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    adgroup_id?: String
  }
}

type T_AdGroupGetResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    list?: Array<T_AdGroupInfo>,
    page_info?: @Description(value = "Metadatos de paginación en respuestas de listado.")
    T_PageInfo
  }
}

type T_AdGroupUpdateResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    adgroup_id?: String
  }
}

type T_AdGroupStatusUpdateResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    adgroup_ids?: Array<String>
  }
}

type T_BaseSuccessResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: Object | Null
}

type T_AdCreativeCreate = T_AdCreativeBase

type T_AdCreateResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    ad_ids?: Array<String>
  }
}

type T_AdGetResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    list?: Array<T_AdInfo>,
    page_info?: @Description(value = "Metadatos de paginación en respuestas de listado.")
    T_PageInfo
  }
}

type T_AdCreativeUpdate = T_AdCreativeBase & {
  ad_id: @Description(value = "ID del anuncio a actualizar.")
  String
}

type T_AdUpdateResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    ad_ids?: Array<String>
  }
}

type T_AdStatusUpdateResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    ad_ids?: Array<String>
  }
}

type T_IdentityGetResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    list?: Array<T_IdentityInfo>,
    page_info?: @Description(value = "Metadatos de paginación en respuestas de listado.")
    T_PageInfo
  }
}

type T_VideoAssetSearchResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    list?: Array<T_VideoAssetInfo>,
    page_info?: @Description(value = "Metadatos de paginación en respuestas de listado.")
    T_PageInfo
  }
}

type T_VideoAssetInfoResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    list?: Array<T_VideoAssetInfo>
  }
}

type T_VideoUploadResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    video_id?: @Description(value = "ID del video subido.")
    String,
    video_name?: String,
    size?: @Description(value = "Tamaño en bytes.")
    Integer,
    width?: Integer,
    height?: Integer,
    duration?: @Description(value = "Duración en segundos.")
    Float,
    format?: String,
    signature?: @Description(value = "Firma MD5 del archivo.")
    String,
    cover_url?: String,
    video_cover_url?: String,
    fix_task_id?: String | Null,
    flaw_types?: Array<"DURATION_OUT_OF_RANGE" | "RESOLUTION_OUT_OF_RANGE" | "FRAME_RATE_OUT_OF_RANGE" | "BITRATE_OUT_OF_RANGE" | "FILE_SIZE_OUT_OF_RANGE" | "FORMAT_UNSUPPORTED" | "CODEC_UNSUPPORTED"> | Null
  }
}

type T_ImageAssetSearchResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    list?: Array<T_ImageAssetInfo>,
    page_info?: @Description(value = "Metadatos de paginación en respuestas de listado.")
    T_PageInfo
  }
}

type T_ImageAssetInfoResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    list?: Array<T_ImageAssetInfo>
  }
}

type T_ImageUploadResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    image_id?: @Description(value = "ID de la imagen subida.")
    String,
    image_name?: String,
    size?: Integer,
    width?: Integer,
    height?: Integer,
    format?: String,
    url?: String,
    signature?: String
  }
}

type T_AdvertiserGetResponse = {
  code?: Integer,
  message?: String,
  request_id?: String,
  data?: {
    list?: @Description(value = "Lista de advertisers autorizados.")
    Array<T_AdvertiserInfo>
  }
}

type T_CampaignInfo = {
  campaign_id?: String,
  advertiser_id?: String,
  campaign_name?: String,
  objective_type?: @Description(value = "Objetivo de la campaña.\n- `REACH`: Alcance\n- `TRAFFIC`: Tráfico al sitio web / landing\n- `VIDEO_VIEW`: Reproducciones de video\n- `APP_INSTALL`: Instalaciones de app\n- `LEAD_GENERATION`: Generación de leads (formulario nativo)\n- `WEB_CONVERSIONS`: Conversiones en sitio web\n- `PRODUCT_SALES`: Ventas de producto (Shopping)\n- `ENGAGEMENT`: Interacciones con la publicación\n- `RF_REACH`: Reach and Frequency — Alcance\n- `RF_VIDEO_VIEW`: Reach and Frequency — Video views\n")
  T_ObjectiveType,
  budget_mode?: @Description(value = "Modo de presupuesto.\n- `BUDGET_MODE_TOTAL`: Presupuesto total del ciclo de vida\n- `BUDGET_MODE_DAY`: Presupuesto diario\n- `BUDGET_MODE_INFINITE`: Sin límite de presupuesto\n")
  T_BudgetMode,
  budget?: Float,
  operation_status?: @Description(value = "Estado operativo de una entidad (campaña / ad group / ad).\n- `ENABLE`: Activo / habilitado\n- `DISABLE`: Pausado\n- `DELETE`: Eliminado (soft-delete; en API v1.3 este es el método oficial de eliminación — no existen endpoints `/delete/` separados)\n")
  T_OperationStatus,
  status?: @Description(value = "Estado de entrega determinado por TikTok.")
  T_DeliveryStatus,
  is_new_structure?: Boolean,
  special_industries?: Array<T_SpecialIndustry>,
  roas_bid?: Number | Null,
  app_id?: String | Null,
  create_time?: String,
  modify_time?: String
}

type T_PageInfo = {
  page?: @Description(value = "Página actual (base 1).")
  Integer,
  page_size?: @Description(value = "Resultados por página.")
  Integer,
  total_number?: @Description(value = "Total de registros que coinciden con el filtro.")
  Integer,
  total_page?: @Description(value = "Total de páginas disponibles.")
  Integer
}

type T_AdGroupInfo = {
  adgroup_id?: String,
  campaign_id?: String,
  advertiser_id?: String,
  adgroup_name?: String,
  placement_type?: @Description(value = "Modo de selección de placement.\n- `PLACEMENT_TYPE_NORMAL`: Selección manual de placements\n- `PLACEMENT_TYPE_SEARCH`: Solo búsqueda (Search Ads)\n- `PLACEMENT_TYPE_AUTOMATIC`: TikTok selecciona automáticamente\n")
  T_PlacementType,
  placements?: Array<T_Placement>,
  promotion_type?: @Description(value = "Tipo de promoción / destino del tráfico.\n- `WEBSITE`: Directo a sitio web\n- `APP_ANDROID` / `APP_IOS`: Instalación de app\n- `TIKTOK_NATIVE`: Formulario o perfil nativo de TikTok\n- `LEAD_FORM`: Lead form nativo\n- `TIKTOK_SHOP`: TikTok Shopping\n- `PHONE`: Llamada telefónica\n")
  T_PromotionType,
  optimization_goal?: @Description(value = "Evento de optimización del ad group.\n- `CLICK`: Clics\n- `CONVERT`: Conversiones (requiere TikTok Pixel)\n- `INSTALL`: Instalaciones de app\n- `REACH`: Alcance máximo\n- `ENGAGEMENT`: Interacciones\n- `VIEW_CONTENT`: Vistas de contenido\n- `PURCHASE`: Compras\n- `ADD_TO_CART`: Agregar al carrito\n- `PAGE_EVENT`: Eventos de página\n- `FORM`: Formularios completados\n- `FOLLOWERS`: Seguidores del perfil\n- `VIDEO_PLAY`: Reproducciones de video\n- `LEAD`: Leads\n")
  T_OptimizationGoal,
  bid_type?: @Description(value = "Estrategia de puja.\n- `BID_TYPE_NO_BID`: Sin puja manual (automática)\n- `BID_TYPE_CUSTOM`: Puja CPC / CPM / CPV manual\n- `BID_TYPE_MAX_CONVERSIONS`: Maximizar conversiones con presupuesto dado\n")
  T_BidType,
  bid_price?: Float | Null,
  budget_mode?: @Description(value = "Modo de presupuesto.\n- `BUDGET_MODE_TOTAL`: Presupuesto total del ciclo de vida\n- `BUDGET_MODE_DAY`: Presupuesto diario\n- `BUDGET_MODE_INFINITE`: Sin límite de presupuesto\n")
  T_BudgetMode,
  budget?: Float,
  schedule_type?: @Description(value = "Tipo de programación del ad group.\n- `SCHEDULE_FROM_NOW`: Inicia ahora, sin fecha de fin\n- `SCHEDULE_START_END`: Rango de fechas definido\n")
  T_ScheduleType,
  schedule_start_time?: String,
  schedule_end_time?: String,
  billing_event?: @Description(value = "Evento de facturación.\n- `CPC`: Costo por clic\n- `CPM`: Costo por mil impresiones\n- `CPV`: Costo por vista de video\n- `OCPM`: Costo por mil optimizado (puja automática hacia conversión)\n- `CPF`: Costo por follower\n")
  T_BillingEvent,
  age_groups?: Array<T_AgeGroup>,
  gender?: @Description(value = "Segmentación por género.\n- `GENDER_UNLIMITED`: Sin restricción\n- `GENDER_MALE`: Masculino\n- `GENDER_FEMALE`: Femenino\n")
  T_Gender,
  location_ids?: Array<String>,
  operation_status?: @Description(value = "Estado operativo de una entidad (campaña / ad group / ad).\n- `ENABLE`: Activo / habilitado\n- `DISABLE`: Pausado\n- `DELETE`: Eliminado (soft-delete; en API v1.3 este es el método oficial de eliminación — no existen endpoints `/delete/` separados)\n")
  T_OperationStatus,
  status?: @Description(value = "Estado de entrega determinado por TikTok.")
  T_DeliveryStatus,
  landing_page_url?: String,
  pixel_id?: String | Null,
  app_id?: String | Null,
  create_time?: String,
  modify_time?: String
}

type T_AdCreativeBase = {
  ad_name?: @Description(value = "Nombre del anuncio. Máx. 512 caracteres, sin emojis. Si se envía `\"\"` (string vacío), TikTok genera el nombre automáticamente como `ad_<id>`.")
  String,
  identity_type?: @Description(value = "Tipo de identidad TikTok para el anuncio.")
  "CUSTOMIZED_USER" | "AUTH_CODE" | "TT_USER" | "BC_AUTH_TT",
  identity_id?: @Description(value = "ID de identidad TikTok (Spark Ads / cuenta de marca).")
  String,
  identity_authorized_bc_id?: String | Null,
  catalog_id?: String | Null,
  product_specific_type?: "SET" | "PRODUCT" | "VEHICLE" | "SHOWCASE" | Null,
  item_group_ids?: Array<String> | Null,
  product_set_id?: String | Null,
  sku_ids?: Array<String> | Null,
  vehicle_ids?: Array<String> | Null,
  showcase_products?: Array<Object> | Null,
  ad_format?: @Description(value = "Formato del ad creativo.")
  T_AdFormat,
  vertical_video_strategy?: "SINGLE_VIDEO" | "CUSTOMIZE_FOR_EACH_PLACEMENT" | Null,
  dynamic_format?: String | Null,
  video_id?: String | Null,
  image_ids?: Array<String> | Null,
  carousel_image_index?: Integer | Null,
  end_card_cta?: String | Null,
  product_display_field_list?: Array<String> | Null,
  auto_disclaimer_types?: Array<String> | Null,
  music_id?: String | Null,
  tiktok_item_id?: String | Null,
  promotional_music_disabled?: Boolean | Null,
  item_duet_status?: "ON" | "OFF" | Null,
  item_stitch_status?: "ON" | "OFF" | Null,
  dark_post_status?: "ON" | "OFF" | Null,
  shopping_ads_video_package_id?: String | Null,
  ad_text?: String | Null,
  ad_texts?: Array<String> | Null,
  call_to_action?: @Description(value = "Texto del botón de llamada a la acción.")
  T_CallToAction,
  call_to_action_id?: String | Null,
  card_id?: String | Null,
  landing_page_url?: String | Null,
  utm_params?: Array<T_UtmParam>,
  page_id?: Integer | Null,
  cpp_url?: String | Null,
  tiktok_page_category?: String | Null,
  phone_region_code?: String | Null,
  phone_region_calling_code?: String | Null,
  phone_number?: String | Null,
  creative_auto_enhancement_strategy_list?: Array<String> | Null,
  deeplink?: String | Null,
  deeplink_type?: "NORMAL" | "DEFERRED_DEEPLINK" | Null,
  deeplink_format_type?: String | Null,
  shopping_ads_deeplink_type?: String | Null,
  deeplink_utm_params?: Array<T_UtmParam> | Null,
  shopping_ads_fallback_type?: String | Null,
  fallback_type?: String | Null,
  dynamic_destination?: String | Null,
  instant_product_page_used?: Boolean | Null,
  page_image_index?: Integer | Null,
  auto_message_id?: String | Null,
  aigc_disclosure_type?: String | Null,
  disclaimer_type?: String | Null,
  disclaimer_text?: Object | Null,
  disclaimer_clickable_texts?: Array<Object> | Null,
  tracking_pixel_id?: Integer | Null,
  tracking_app_id?: String | Null,
  tracking_offline_event_set_ids?: Array<String> | Null,
  tracking_message_event_set_id?: String | Null,
  viewability_postbid_partner?: "IAS" | "DOUBLEVERIFY" | "MOAT" | Null,
  viewability_vast_url?: String | Null,
  brand_safety_postbid_partner?: "IAS" | "DOUBLEVERIFY" | Null,
  brand_safety_vast_url?: String | Null,
  impression_tracking_url?: String | Null,
  click_tracking_url?: String | Null,
  playable_url?: String | Null,
  operation_status?: "ENABLE" | "DISABLE" | Null,
  creative_type?: T_CreativeType | Null,
  video_view_tracking_url?: String | Null,
  app_name?: String | Null,
  display_name?: String | Null,
  avatar_icon_web_uri?: String | Null,
  creative_authorized?: Boolean | Null,
  schedule_id?: String | Null,
  profile_image?: String | Null,
  disclaimer?: String | Null
}

type T_AdInfo = {
  ad_id?: String,
  adgroup_id?: String,
  campaign_id?: String,
  advertiser_id?: String,
  ad_name?: String,
  ad_format?: @Description(value = "Formato del ad creativo.")
  T_AdFormat,
  ad_text?: String,
  landing_page_url?: String,
  display_name?: String,
  video_id?: String,
  image_ids?: Array<String>,
  call_to_action?: @Description(value = "Texto del botón de llamada a la acción.")
  T_CallToAction,
  creative_type?: @Description(value = "Origen del creativo.\n- `ORIGINAL`: Creativo subido directamente\n- `SPARK_ADS`: Publicación orgánica amplificada\n")
  T_CreativeType,
  operation_status?: @Description(value = "Estado operativo de una entidad (campaña / ad group / ad).\n- `ENABLE`: Activo / habilitado\n- `DISABLE`: Pausado\n- `DELETE`: Eliminado (soft-delete; en API v1.3 este es el método oficial de eliminación — no existen endpoints `/delete/` separados)\n")
  T_OperationStatus,
  status?: @Description(value = "Estado de entrega determinado por TikTok.")
  T_DeliveryStatus,
  audit_reason?: @Description(value = "Motivo de rechazo en auditoría.")
  String,
  create_time?: String,
  modify_time?: String
}

type T_IdentityInfo = {
  identity_id?: @Description(value = "ID único de la identidad.")
  String,
  identity_type?: @Description(value = "Tipo de identidad.")
  "AUTH_CODE" | "TT_USER" | "BC_AUTH_TT",
  display_name?: @Description(value = "Nombre de display de la cuenta TikTok.")
  String,
  profile_image?: @Description(value = "URL de la foto de perfil de la cuenta.")
  String,
  can_use_library?: @Description(value = "Si la identidad tiene acceso a la librería de contenido.")
  Boolean,
  can_push_video?: @Description(value = "Si la identidad puede publicar videos como Spark Ads.")
  Boolean,
  follower_count?: @Description(value = "Número de seguidores de la cuenta TikTok.")
  Integer,
  tiktok_account_id?: @Description(value = "ID de la cuenta TikTok asociada.")
  String,
  create_time?: @Description(value = "Timestamp Unix de creación de la identidad.")
  Integer
}

type T_VideoAssetInfo = {
  video_id?: @Description(value = "ID único del video asset.")
  String,
  material_id?: @Description(value = "ID de material (librería).")
  String,
  video_name?: @Description(value = "Nombre del video.")
  String,
  size?: @Description(value = "Tamaño del archivo en bytes.")
  Integer,
  width?: @Description(value = "Ancho del video en píxeles.")
  Integer,
  height?: @Description(value = "Alto del video en píxeles.")
  Integer,
  duration?: @Description(value = "Duración del video en segundos.")
  Float,
  format?: @Description(value = "Formato del archivo.")
  "mp4" | "mov" | "mpeg" | "avi" | "gif",
  cover_url?: @Description(value = "URL del thumbnail/cover del video.")
  String,
  preview_url?: @Description(value = "URL de preview del video.")
  String,
  preview_url_expire_time?: @Description(value = "Fecha de expiración de la URL de preview. Formato YYYY-MM-DD HH:MM:SS.")
  String,
  signature?: @Description(value = "Firma MD5 del archivo de video.")
  String,
  allow_download?: @Description(value = "Si el video puede descargarse.")
  Boolean,
  allow_edit?: @Description(value = "Si el video puede editarse.")
  Boolean,
  classified_status?: @Description(value = "Estado de clasificación de contenido.")
  "UNCLASSIFIED" | "PASS" | "REJECT",
  create_time?: @Description(value = "Timestamp Unix de creación.")
  Integer,
  modify_time?: @Description(value = "Timestamp Unix de última modificación.")
  Integer
}

type T_ImageAssetInfo = {
  image_id?: @Description(value = "ID único del image asset.")
  String,
  material_id?: @Description(value = "ID de material (librería).")
  String,
  image_name?: @Description(value = "Nombre de la imagen.")
  String,
  size?: @Description(value = "Tamaño del archivo en bytes.")
  Integer,
  width?: @Description(value = "Ancho de la imagen en píxeles.")
  Integer,
  height?: @Description(value = "Alto de la imagen en píxeles.")
  Integer,
  format?: @Description(value = "Formato del archivo.")
  "jpg" | "jpeg" | "png" | "gif" | "webp",
  url?: @Description(value = "URL de la imagen en el CDN de TikTok.")
  String,
  signature?: @Description(value = "Firma MD5 del archivo.")
  String,
  classified_status?: @Description(value = "Estado de clasificación de contenido.")
  "UNCLASSIFIED" | "PASS" | "REJECT",
  create_time?: @Description(value = "Timestamp Unix de creación.")
  Integer,
  modify_time?: @Description(value = "Timestamp Unix de última modificación.")
  Integer
}

type T_AdvertiserInfo = {
  advertiser_id?: @Description(value = "ID del advertiser.")
  String,
  advertiser_name?: @Description(value = "Nombre de la cuenta del advertiser.")
  String,
  timezone?: @Description(value = "Zona horaria de la cuenta. Formato IANA.")
  String,
  currency?: @Description(value = "Moneda de la cuenta (ISO 4217).")
  String,
  status?: @Description(value = "Estado de la cuenta.")
  "STATUS_ENABLE" | "STATUS_DISABLE" | "STATUS_PUNISH",
  country?: @Description(value = "País de la cuenta (ISO 3166-1 alpha-2).")
  String,
  industry?: @Description(value = "Industria o categoría del advertiser.")
  String,
  description?: @Description(value = "Descripción del advertiser.")
  String,
  create_time?: @Description(value = "Timestamp Unix de creación de la cuenta.")
  Integer
}

type T_OperationStatus = "ENABLE" | "DISABLE" | "DELETE"

type T_DeliveryStatus = "STATUS_DELIVERY_OK" | "STATUS_NOT_DELIVERY" | "STATUS_AUDIT" | "STATUS_AUDIT_DENY" | "STATUS_REAUDIT" | "STATUS_DELETE" | "STATUS_ALL"

type T_AdFormat = "SINGLE_VIDEO" | "CAROUSEL_ADS" | "COLLECTION_ADS" | "COLLECTION_ADS_CATALOG" | "DYNAMIC_ADS" | "SPARK_ADS" | "IMAGE_ADS"

type T_CallToAction = "LEARN_MORE" | "SHOP_NOW" | "SIGN_UP" | "DOWNLOAD" | "BOOK_NOW" | "CONTACT_US" | "APPLY_NOW" | "GET_QUOTE" | "SUBSCRIBE" | "WATCH_MORE" | "BUY_NOW" | "ORDER_NOW" | "PLAY_GAME" | "OPEN_APP" | "USE_APP" | "INSTALL_APP" | "VIEW_NOW" | "GET_STARTED" | "VISIT_STORE" | "PLACE_ORDER"

type T_UtmParam = {
  key?: String,
  value?: String
}

type T_CreativeType = "ORIGINAL" | "SPARK_ADS"

