class ZCL_XJS_JOB definition
  public
  final
  create private .

public section.
  type-pools ZXJST .

  class-methods GET_INSTANCE
    returning
      value(RO_XJS_JOB) type ref to ZCL_XJS_JOB .
  methods CREATE_V2_JOB
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      value(REQUEST_BODY) type ZXJST_T_JOB_POST_REQ
      !ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_JOB_POST_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods GET_V2_JOBS
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      !ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_JOB_GETALL_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods GET_V2_ARCHIVED_JOBS
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      !ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_ATT_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
*      value(REQUEST_BODY) type ZXJST_TY_JOB_POST_REQ_S
  methods CREATE_V2_JOB_WITH_ENRICHMENT
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      value(REQUEST_BODY) type ZXJST_T_JOB_POST_REQ
      !ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_JOB_POST_ENR_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods GET_V2_JOB_BY_ID
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING default '3001030268'
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      !ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_JOB_GET_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods DELETE_V2_JOB_BY_ID
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING optional
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      !ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type STRING
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods UPDATE_V2_JOB_BY_ID
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING default '3000560208'
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      value(REQUEST_BODY) type ZXJST_T_JOB_PATCH_REQ
      !ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_JOB_PATCH_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
**      value(RESPONSE_SUCCESS) type ZXJST_TY_JOB_PUT_RES_S
  methods COMPLETE_V2_JOB_BY_ID
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING optional
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      value(REQUEST_BODY) type ZXJST_T_JOB_PUT_REQ
      !ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_JOB_PUT_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods ARCHIVE_V2_JOB_BY_ID
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING optional
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      !ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type STRING
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods BASICANDMAINT_V2_JOB_BY_ID
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING optional
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      value(REQUEST_BODY) type ZXJST_T_BAM_UPDT_REQ
      !ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_BAM_UPDT_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods CANCEL_V2_JOB_BY_ID
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING optional
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      !ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type STRING
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods CUSTOMER_V2_JOB_BY_ID
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING optional
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      value(REQUEST_BODY) type ZXJST_T_CUSTOMER_UDPT_REQ
      !ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_CUSTOMER_UDPT_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods MIGRATE_V2_JOB_BY_ID
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING optional
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      !ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_TY_JOB_MIGRATE_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods ORDER_V2_JOB_BY_ID
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING optional
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      value(REQUEST_BODY) type ZXJST_T_ORDER_UPDT_REQ
      !ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_ORDER_UPDT_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods UNLINK_V2_JOB_BY_ID
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING default '3000560208'
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      !ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_JOB_UNLINK_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods GET_ETAG
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING default '3000560208'
      value(W_O_DOUBLE_QUOTES) type XFELD default ABAP_FALSE
      !ORDER type ref to /DBE/CL_ORDER optional
    returning
      value(ETAG) type STRING .
  class-methods GET_VSS_ORDER_CUSTOMER_INFO
    importing
      value(CUSTOMER_NUMBER) type BU_PARTNER optional
      value(ORDER) type ref to /DBE/CL_ORDER optional
    returning
      value(CUSTOMER_INFO) type ZXJST_T_CUSTOMER_UDPT_REQ .
  class-methods GET_VSS_ORDER_HEADER
    importing
      value(ORDER_NUMBER) type /DBE/VBELN_VA optional
      value(ORDER) type ref to /DBE/CL_ORDER optional
    returning
      value(ORDER_REQUEST_BODY) type ZXJST_T_ORDER_UPDT_REQ .
  class-methods GET_VSS_ORDER_BAM
    importing
      value(ORDER_NUMBER) type /DBE/VBELN_VA optional
      value(ORDER) type ref to /DBE/CL_ORDER optional
    returning
      value(ORDER_BAM_REQUEST_BODY) type ZXJST_T_BAM_UPDT_REQ .
  class-methods GET_VSS_ORDER_VEHICLE
    importing
      value(ORDER_NUMBER) type /DBE/VBELN_VA optional
      value(ORDER) type ref to /DBE/CL_ORDER optional
    returning
      value(VEHICLE_REQUEST_BODY) type ZXJST_T_VEHICLE_UPDT_REQ .
  class-methods GET_REQ_BY_VSS_ORDER_REF
    importing
      !ORDER_NUMBER type /DBE/VBELN_VA default '2000000062'
      value(CREATE_FULL) type XFELD default 'X'
    returning
      value(ORDER_REQUEST_BODY) type ZXJST_T_JOB_POST_REQ .
  methods SEARCH_V2_JOBS_BY_ORDER
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(ORDER_NUMBER) type /DBE/VBAK_DB-VBELN default '2000000161'
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR
    exporting
      value(IDENTIFIER) type STRING
      value(RESPONSE_SUCCESS) type ZXJST_T_JOB_GETALL_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods SHOW_LINKS_IN_BROWSER
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      !URL type STRING .
  class-methods TEST_VEGA_CALL
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
    exporting
      !RESPONSE_SUCCESS type STRING
      !RESPONSE_ERROR type STRING .
  class-methods POST_I01_FILE
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      !COUNTRY_CODE type STRING default '00000'
      !DEALER_CODE type STRING default '80701'
      !LANGUAGE type STRING default 'en'
    exporting
      !RESPONSE_SUCCESS type STRING
      !RESPONSE_ERROR type STRING .
  class-methods READ_FILE
    exporting
      !FILE_CONTENT type XSTRING
      !FILE_LENGTH type I .
  class-methods GET_I01_BY_UUID
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      !COUNTRY_CODE type STRING default '00000'
      !DEALER_CODE type STRING default '80701'
      !LANGUAGE type STRING default 'en'
      !UUID type STRING
    exporting
      !RESPONSE_SUCCESS type STRING
      !RESPONSE_ERROR type STRING .
  PROTECTED SECTION.
private section.

  class-data MO_INSTANCE type ref to ZCL_XJS_JOB .
  data LO_AUTHENTICATE type ref to ZCL_XP_AUTHENTICATE .
  data LO_DATABASE type ref to ZCL_XP_DATABASE .
  data LO_HTTP_CLIENT type ref to ZCL_XP_HTTP_CLIENT .

  methods CONSTRUCTOR .
ENDCLASS.



CLASS ZCL_XJS_JOB IMPLEMENTATION.


  METHOD ARCHIVE_V2_JOB_BY_ID.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& If the job exists and the conditions for archiving are met (see below) then its state will be set to ARCHIVED.
*& ARCHIVED means that the job cannot be edited anymore and the sensitive data is deleted e.g. customer data, prices.
*&
*& Conditions for archiving:
*& --------------------------
*&     1. archivedBy must be provided
*&     2. A canceled job can be archived only if the archivedBy is FINISH_ORDER
*&
*& In case the job doesn’t exist an error response 404 NOT FOUND will be returned. In case the conditions for
*&   cancellation are not met an error response 409 CONFLICT will be returned.
*&   In case the job was locked before archiving it is unlocked after archiving.
*&
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,

          R_JSON                  TYPE STRING,
          EV_TOKEN_TYPE           TYPE STRING,
          EV_ACCESS_TOKEN         TYPE STRING,

          LV_CONTENT_LENGTH_VALUE TYPE I,
          LV_CODE                 TYPE I,
          LV_REASON               TYPE STRING.
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    IF NOT LINE_EXISTS( IT_PARAMETERS[ NAME = 'archivedBy' ] ).
*      SMASH ERROR
    ENDIF.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).

    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                             APPLICATION_TYPE = 'XJS'
                                                                             API_RESOURCE     = 'JOBS'
                                                                             CRUD_TYPE        = 'POST'
                                                                             BY_ID            = 'X'
                                                                             ACTION           = 'ARCHIVE' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'JOBS'
                                                                CRUD_TYPE        = 'POST'
                                                                BY_ID            = 'X'
                                                                ACTION           = 'ARCHIVE' ]
                                )
        IV_TOKEN        = EV_ACCESS_TOKEN
        IT_PARAMETERS   = VALUE #( BASE IT_PARAMETERS
                                   ( NAME = ':identifier' VALUE = IDENTIFIER )
                                   ( NAME = 'archivedBy'  VALUE = |FINISH_ORDER| )
                                 )
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->REQUEST->SET_HEADER_FIELDS(
      FIELDS = VALUE #(
                        ( NAME = 'Content-Type' VALUE = 'application/json; charset=utf-8' )
                        ( NAME = 'If-Match'     VALUE = ME->GET_ETAG( COMPANY_CODE = COMPANY_CODE
                                                                      SERVER       = SERVER
                                                                      IDENTIFIER   = IDENTIFIER ) )
     )
    ).
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_SUCCESS ).

        DATA: LT_RES_HEADERFIELDS TYPE TIHTTPNVP.
        LIF_HTTP_CLIENT->RESPONSE->GET_HEADER_FIELDS(
          CHANGING
            FIELDS = LT_RES_HEADERFIELDS               " Header fields
        ).

        IF LINE_EXISTS( LT_RES_HEADERFIELDS[ NAME = 'etag' ] ).
          RESPONSE_SUCCESS = LT_RES_HEADERFIELDS[ NAME = 'etag' ]-VALUE.
          RESPONSE_SUCCESS = REPLACE( VAL = RESPONSE_SUCCESS PCRE = '"' WITH = '' OCC = 0 ).
        ENDIF.

*         HTTP Code 200! Success!
*        MESSAGE S000(ZXJS).

        MESSAGE S022(ZXJS) WITH IDENTIFIER.
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
**          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 500! Server Error!
*          MESSAGE E002(ZXJS).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
    DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

    REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

    LO_DATABASE->LOG_API_CALL(
      IV_LOG = VALUE #(
                        COMPANY_CODE  = COMPANY_CODE
                        SERVER        = SERVER
                        LOG_DATE      = SY-DATUM
                        LOG_TIME      = SY-UZEIT
                        LOG_LEVEL     = COND #( WHEN LV_CODE_S+0(1) = '2' THEN 'INFO'
                                                WHEN LV_CODE_S+0(1) = '4' OR LV_CODE_S+0(1) = '5' THEN 'ERROR'
                                              )
                        HTTP_METHOD   = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_method' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_method' ]-VALUE )
                        REQUEST_URI   = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ]    ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE )
                        SERVICE_NAME  = LV_URL
                        REQUEST_BODY  = LIF_HTTP_CLIENT->REQUEST->GET_CDATA( )
                        RESPONSE_BODY = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                        STATUS_CODE   = LV_CODE
                        LOG_TIMESTAMP = XCO_CP=>SY->MOMENT( XCO_CP_TIME=>TIME_ZONE->USER )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE
                        CREATED_BY    = SY-UNAME
                    )
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD BASICANDMAINT_V2_JOB_BY_ID.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& You can update the basic and maintenance data by executing a PATCH request on the job’s basicandmaintenancedata sub-resource.
*& In case of the odometer source is not specified yet it is recommended that you add a source if you want to add or update the odometer value. If the source is missing the default value Manual is assumed.
*&
*& In a PATCH
*&
*&     Not sending the field in the JSON dont changes the value of the field.
*&     Sending the field with value null, will delete the value
*&     Otherwise the value is stored
*&
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,

          R_JSON                  TYPE STRING,
          EV_TOKEN_TYPE           TYPE STRING,
          EV_ACCESS_TOKEN         TYPE STRING,

          LV_CONTENT_LENGTH_VALUE TYPE I,
          LV_CODE                 TYPE I,
          LV_REASON               TYPE STRING.
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                             APPLICATION_TYPE = 'XJS'
                                                                             API_RESOURCE     = 'JOBS'
                                                                             CRUD_TYPE        = 'PATCH'
                                                                             BY_ID            = 'X'
                                                                             ACTION           = 'BAM' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'JOBS'
                                                                CRUD_TYPE        = 'PATCH'
                                                                BY_ID            = 'X'
                                                                ACTION           = 'BAM' ]
                                )
        IV_TOKEN        = EV_ACCESS_TOKEN
        IT_PARAMETERS   = VALUE #(
                                   ( NAME = ':identifier' VALUE = IDENTIFIER )
                                 )
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).
*& -------------------------------------------------------------------------- *
*    GET ETAG
*& -------------------------------------------------------------------------- *
*    REQUEST_BODY = VALUE #(
*    ).

*     Serialize the JSON string into the matching deep datatype
    /UI2/CL_JSON=>SERIALIZE(
      EXPORTING
        DATA             = REQUEST_BODY                                                           " Data to serialize
        PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE                                   " Pretty Print property names
        COMPRESS         = COND #( WHEN REQUEST_BODY IS INITIAL THEN ABAP_FALSE ELSE ABAP_TRUE )  " Skip empty elements
        ASSOC_ARRAYS     = ABAP_TRUE                                                              " Serialize tables with unique keys as associative array
        ASSOC_ARRAYS_OPT = ABAP_TRUE                                                              " Optimize rendering of name-value maps
        NAME_MAPPINGS    = VALUE #(
*                                     ( ABAP = '' JSON = '' )
                                     ( ABAP = 'ACCEPTANCE_PERFORMED_AT_VEHICL' JSON = 'acceptancePerformedAtVehicle' )
                                     ( ABAP = 'DISTANCE_TO_SERVICE_VALUE_IN_M' JSON = 'distanceToServiceValueInMeters' )
                                     ( ABAP = 'PREVIOUS_SERVICE_BMILEAGE_IN_M' JSON = 'previousServiceBMileageInMeters' )
                                   )
      RECEIVING
        R_JSON           = R_JSON                                                                 " JSON string
    ).

    LV_CONTENT_LENGTH_VALUE = STRLEN( R_JSON ).

    LIF_HTTP_CLIENT->REQUEST->SET_CDATA(
      EXPORTING
        DATA   = R_JSON                      " Character data
        LENGTH = LV_CONTENT_LENGTH_VALUE     " Length of character data
    ).

    LIF_HTTP_CLIENT->REQUEST->SET_HEADER_FIELDS(
      FIELDS = VALUE #(
                        ( NAME = 'Content-Type' VALUE = 'application/json; charset=utf-8' )
                        ( NAME = 'If-Match'     VALUE = ME->GET_ETAG( COMPANY_CODE = COMPANY_CODE
                                                                      SERVER       = SERVER
                                                                      IDENTIFIER   = IDENTIFIER ) )
     )
    ).
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_SUCCESS ).

*         HTTP Code 200! Success!
        MESSAGE S000(ZXJS).
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 500! Server Error!
*          MESSAGE E002(ZXJS).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
    DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

    REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

    LO_DATABASE->LOG_API_CALL(
      IV_LOG = VALUE #(
                        COMPANY_CODE       = COMPANY_CODE
                        SERVER             = SERVER
                        LOG_DATE           = SY-DATUM
                        LOG_TIME           = SY-UZEIT
                        LOG_LEVEL          = COND #( WHEN LV_CODE_S+0(1) = '2' THEN 'INFO'
                                                     WHEN LV_CODE_S+0(1) = '4' OR LV_CODE_S+0(1) = '5' THEN 'ERROR'
                                                   )
                        HTTP_METHOD        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_method' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_method' ]-VALUE )
                        REQUEST_URI        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ]    ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE )
                        SERVICE_NAME       = LV_URL
                        REQUEST_HEADERS    = /UI2/CL_JSON=>SERIALIZE( DATA = LT_HEADERFIELDS PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_PARAMETERS = /UI2/CL_JSON=>SERIALIZE( DATA = LT_FORMFIELDS   PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_BODY       = LIF_HTTP_CLIENT->REQUEST->GET_CDATA( )
                        RESPONSE_BODY      = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                        STATUS_CODE        = LV_CODE
                        LOG_TIMESTAMP      = XCO_CP=>SY->MOMENT( XCO_CP_TIME=>TIME_ZONE->USER )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE
                        CREATED_BY         = SY-UNAME
                    )
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD CANCEL_V2_JOB_BY_ID.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& Existing XENTRY jobs can be canceled by posting on the appropriate action resource.
*& If the job exists and the conditions for cancellation are met (see below) then its state will be set to CANCELED.
*& CANCELED means that e.g. the customer has declined his appointment in the workshop.
*& To make this visible to the service advisor the job is not deleted, but canceled.
*& The service advisor should delete the job after he did whatever needs to be done when an appointment is declined.
*&
*& Jobs which can be canceled will provide a cancel link. If the link is not present, one or more of the conditions are not met!
*&
*& Conditions for cancellation:
*& ----------------------------
*&     1. job type attribute must be UNLINKED_JOB
*&        a. if the job type is PROCESS or XJS4DMS the job can only be cancelled by the DMS application (user must have entitlement RETACC.DMS)
*&     2. job state must not be
*&        a. ARCHIVED (Only users entitled with RETACC.DMS are able to cancel already archived jobs even if the job type is PROCESS or XJS4DMS)
*&        b. CANCELED
*&     3. the job must not be locked
*&
*& In case the job doesn’t exist an error response 404 NOT FOUND will be returned.
*& In case the conditions for cancellation are not met an error response 409 CONFLICT will be returned.
*&
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,

          R_JSON                  TYPE STRING,
          EV_TOKEN_TYPE           TYPE STRING,
          EV_ACCESS_TOKEN         TYPE STRING,

          LV_CONTENT_LENGTH_VALUE TYPE I,
          LV_CODE                 TYPE I,
          LV_REASON               TYPE STRING.
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).

    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                             APPLICATION_TYPE = 'XJS'
                                                                             API_RESOURCE     = 'JOBS'
                                                                             CRUD_TYPE        = 'POST'
                                                                             BY_ID            = 'X'
                                                                             ACTION           = 'CANCEL' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'JOBS'
                                                                CRUD_TYPE        = 'POST'
                                                                BY_ID            = 'X'
                                                                ACTION           = 'CANCEL' ]
                                )
        IV_TOKEN        = EV_ACCESS_TOKEN
        IT_PARAMETERS   = VALUE #(
                                   ( NAME = ':identifier' VALUE = IDENTIFIER )
                                 )
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->REQUEST->SET_HEADER_FIELDS(
      FIELDS = VALUE #(
                        ( NAME = 'Content-Type' VALUE = 'application/x-www-form-urlencoded' )
                        ( NAME = 'If-Match'     VALUE = ME->GET_ETAG( COMPANY_CODE = COMPANY_CODE
                                                                      SERVER       = SERVER
                                                                      IDENTIFIER   = IDENTIFIER ) )
     )
    ).
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_SUCCESS ).

        DATA: LT_RES_HEADERFIELDS TYPE TIHTTPNVP.
        LIF_HTTP_CLIENT->RESPONSE->GET_HEADER_FIELDS(
          CHANGING
            FIELDS = LT_RES_HEADERFIELDS               " Header fields
        ).

        IF LINE_EXISTS( LT_RES_HEADERFIELDS[ NAME = 'etag' ] ).
          RESPONSE_SUCCESS = LT_RES_HEADERFIELDS[ NAME = 'etag' ]-VALUE.
          RESPONSE_SUCCESS = REPLACE( VAL = RESPONSE_SUCCESS PCRE = '"' WITH = '' OCC = 0 ).
        ENDIF.

*         HTTP Code 200! Success!
*        MESSAGE S000(ZXJS).
        MESSAGE S023(ZXJS) WITH IDENTIFIER.

      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 500! Server Error!
*          MESSAGE E002(ZXJS).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
    DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

    REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

    LO_DATABASE->LOG_API_CALL(
      IV_LOG = VALUE #(
                        COMPANY_CODE       = COMPANY_CODE
                        SERVER             = SERVER
                        LOG_DATE           = SY-DATUM
                        LOG_TIME           = SY-UZEIT
                        LOG_LEVEL          = COND #( WHEN LV_CODE_S+0(1) = '2' THEN 'INFO'
                                                     WHEN LV_CODE_S+0(1) = '4' OR LV_CODE_S+0(1) = '5' THEN 'ERROR'
                                                   )
                        HTTP_METHOD        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_method' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_method' ]-VALUE )
                        REQUEST_URI        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ]    ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE )
                        SERVICE_NAME       = LV_URL
                        REQUEST_HEADERS    = /UI2/CL_JSON=>SERIALIZE( DATA = LT_HEADERFIELDS PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_PARAMETERS = /UI2/CL_JSON=>SERIALIZE( DATA = LT_FORMFIELDS   PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_BODY       = LIF_HTTP_CLIENT->REQUEST->GET_CDATA( )
                        RESPONSE_BODY      = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                        STATUS_CODE        = LV_CODE
                        LOG_TIMESTAMP      = XCO_CP=>SY->MOMENT( XCO_CP_TIME=>TIME_ZONE->USER )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE
                        CREATED_BY         = SY-UNAME
                    )
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD COMPLETE_V2_JOB_BY_ID.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,

          R_JSON                  TYPE STRING,
          EV_TOKEN_TYPE           TYPE STRING,
          EV_ACCESS_TOKEN         TYPE STRING,

          LV_CONTENT_LENGTH_VALUE TYPE I,
          LV_CODE                 TYPE I,
          LV_REASON               TYPE STRING.
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    LOOP AT REQUEST_BODY-CUSTOMER_CONCERNS ASSIGNING FIELD-SYMBOL(<CC>).
      DATA(CC_TITLE)                      = XCO_CP=>STRING( <CC>-TITLE ).
      <CC>-TITLE                          = CC_TITLE->FROM( 1 )->TO( 180 )->VALUE.

      DATA(CC_CSN)                        = XCO_CP=>STRING( <CC>-CUSTOMER_STATEMENT_NOTE ).
      <CC>-CUSTOMER_STATEMENT_NOTE        = CC_CSN->FROM( 1 )->TO( 300 )->VALUE.

      DATA(CC_COMMENT)                    = XCO_CP=>STRING( <CC>-COMMENT ).
      <CC>-COMMENT                        = CC_COMMENT->FROM( 1 )->TO( 300 )->VALUE.

      DATA(CC_CORRECTION)                 = XCO_CP=>STRING( <CC>-CORRECTION ).
      <CC>-CORRECTION                     = CC_CORRECTION->FROM( 1 )->TO( 300 )->VALUE.

      DATA(CC_CAUSE)                      = XCO_CP=>STRING( <CC>-CAUSE ).
      <CC>-CAUSE                          = CC_CAUSE->FROM( 1 )->TO( 4000 )->VALUE.

      DATA(CC_REMEDY)                     = XCO_CP=>STRING( <CC>-REMEDY ).
      <CC>-REMEDY                         = CC_REMEDY->FROM( 1 )->TO( 4000 )->VALUE.

      DATA(CC_DMGTXT)                     = XCO_CP=>STRING( <CC>-DAMAGE_KEY_DEFECT_TYPE_DESCRIP ).
      <CC>-DAMAGE_KEY_DEFECT_TYPE_DESCRIP = CC_DMGTXT->FROM( 1 )->TO( 100 )->VALUE.
    ENDLOOP.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).

    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER       = SERVER
                                                                             API_RESOURCE = 'JOBS'
                                                                             CRUD_TYPE    = 'PUT'
                                                                             BY_ID        = 'X'
                                                                             ACTION       = '' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER       = SERVER
                                                                API_RESOURCE = 'JOBS'
                                                                CRUD_TYPE    = 'PUT'
                                                                BY_ID        = 'X'
                                                                ACTION       = '' ]
                                )
        IT_PARAMETERS   = VALUE #(
                                   ( NAME = ':identifier' VALUE = IDENTIFIER )
                                 )
        IV_TOKEN        = EV_ACCESS_TOKEN
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).
*& -------------------------------------------------------------------------- *
**    REQUEST_BODY = VALUE #(
**    ).

*   Serialize the JSON string into the matching deep datatype
    /UI2/CL_JSON=>SERIALIZE(
      EXPORTING
        DATA             = REQUEST_BODY                                                           " Data to serialize
        PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE                                   " Pretty Print property names
        COMPRESS         = COND #( WHEN REQUEST_BODY IS INITIAL THEN ABAP_FALSE ELSE ABAP_TRUE )  " Skip empty elements
        ASSOC_ARRAYS     = ABAP_TRUE                                                              " Serialize tables with unique keys as associative array
        ASSOC_ARRAYS_OPT = ABAP_TRUE                                                              " Optimize rendering of name-value maps
*       NAME_MAPPINGS    = VALUE #(
*                                    ( ABAP = '' JSON = '' )
*                                  )
      RECEIVING
        R_JSON           = R_JSON                                                                 " JSON string
    ).

    LV_CONTENT_LENGTH_VALUE = STRLEN( R_JSON ).

    LIF_HTTP_CLIENT->REQUEST->SET_CDATA(
      EXPORTING
        DATA   = R_JSON                      " Character data
        LENGTH = LV_CONTENT_LENGTH_VALUE     " Length of character data
    ).


    LIF_HTTP_CLIENT->REQUEST->SET_HEADER_FIELDS(
      FIELDS = VALUE #(
                        ( NAME = 'Content-Type' VALUE = 'application/json; charset=utf-8' )
                        ( NAME = 'If-Match'     VALUE = ME->GET_ETAG( COMPANY_CODE = COMPANY_CODE
                                                                      SERVER       = SERVER
                                                                      IDENTIFIER   = IDENTIFIER ) )
     )
    ).
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_SUCCESS ).

*         HTTP Code 200! Success!
        MESSAGE S000(ZXJS).
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 500! Server Error!
*          MESSAGE E002(ZXJS).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
    DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

    REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

    LO_DATABASE->LOG_API_CALL(
      IV_LOG = VALUE #(
                        COMPANY_CODE       = COMPANY_CODE
                        SERVER             = SERVER
                        LOG_DATE           = SY-DATUM
                        LOG_TIME           = SY-UZEIT
                        LOG_LEVEL          = COND #( WHEN LV_CODE_S+0(1) = '2' THEN 'INFO'
                                                     WHEN LV_CODE_S+0(1) = '4' OR LV_CODE_S+0(1) = '5' THEN 'ERROR'
                                                   )
                        HTTP_METHOD        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_method' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_method' ]-VALUE )
                        REQUEST_URI        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ]    ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE )
                        SERVICE_NAME       = LV_URL
                        REQUEST_HEADERS    = /UI2/CL_JSON=>SERIALIZE( DATA = LT_HEADERFIELDS PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_PARAMETERS = /UI2/CL_JSON=>SERIALIZE( DATA = LT_FORMFIELDS   PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_BODY       = LIF_HTTP_CLIENT->REQUEST->GET_CDATA( )
                        RESPONSE_BODY      = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                        STATUS_CODE        = LV_CODE
                        LOG_TIMESTAMP      = XCO_CP=>SY->MOMENT( XCO_CP_TIME=>TIME_ZONE->USER )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE
                        CREATED_BY         = SY-UNAME
                    )
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD CONSTRUCTOR.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& -------------------------------------------------------------------------- *
*    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    CREATE OBJECT LO_AUTHENTICATE.
    LO_DATABASE = ZCL_XP_DATABASE=>GET_INSTANCE( ).
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD CREATE_V2_JOB.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,

          R_JSON                  TYPE STRING,
          EV_TOKEN_TYPE           TYPE STRING,
          EV_ACCESS_TOKEN         TYPE STRING,

          LV_CONTENT_LENGTH_VALUE TYPE I,
          LV_CODE                 TYPE I,
          LV_REASON               TYPE STRING.
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    LOOP AT REQUEST_BODY-CUSTOMER_CONCERNS ASSIGNING FIELD-SYMBOL(<CC>).
      DATA(CC_TITLE)                      = XCO_CP=>STRING( <CC>-TITLE ).
      <CC>-TITLE                          = CC_TITLE->FROM( 1 )->TO( 180 )->VALUE.

      DATA(CC_CSN)                        = XCO_CP=>STRING( <CC>-CUSTOMER_STATEMENT_NOTE ).
      <CC>-CUSTOMER_STATEMENT_NOTE        = CC_CSN->FROM( 1 )->TO( 300 )->VALUE.

      DATA(CC_COMMENT)                    = XCO_CP=>STRING( <CC>-COMMENT ).
      <CC>-COMMENT                        = CC_COMMENT->FROM( 1 )->TO( 300 )->VALUE.

      DATA(CC_CORRECTION)                 = XCO_CP=>STRING( <CC>-CORRECTION ).
      <CC>-CORRECTION                     = CC_CORRECTION->FROM( 1 )->TO( 300 )->VALUE.

      DATA(CC_CAUSE)                      = XCO_CP=>STRING( <CC>-CAUSE ).
      <CC>-CAUSE                          = CC_CAUSE->FROM( 1 )->TO( 4000 )->VALUE.

      DATA(CC_REMEDY)                     = XCO_CP=>STRING( <CC>-REMEDY ).
      <CC>-REMEDY                         = CC_REMEDY->FROM( 1 )->TO( 4000 )->VALUE.

      DATA(CC_DMGTXT)                     = XCO_CP=>STRING( <CC>-DAMAGE_KEY_DEFECT_TYPE_DESCRIP ).
      <CC>-DAMAGE_KEY_DEFECT_TYPE_DESCRIP = CC_DMGTXT->FROM( 1 )->TO( 100 )->VALUE.
    ENDLOOP.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).

    IF LINE_EXISTS( LO_DATABASE->MT_SUBOUTLET[ COMPANY_CODE = COMPANY_CODE
                                               SERVER       = SERVER ] ).
      APPEND VALUE #( NAME = 'subOutletId'   VALUE = LO_DATABASE->MT_SUBOUTLET[ COMPANY_CODE = COMPANY_CODE
                                                                                SERVER       = SERVER ]-SUBOUTLET ) TO IT_PARAMETERS.
    ENDIF.

    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                             APPLICATION_TYPE = 'XJS'
                                                                             API_RESOURCE     = 'JOBS'
                                                                             CRUD_TYPE        = 'POST'
                                                                             BY_ID            = ''
                                                                             ACTION           = '' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'JOBS'
                                                                CRUD_TYPE        = 'POST'
                                                                BY_ID            = ''
                                                                ACTION           = '' ]
                                )
        IT_PARAMETERS   = IT_PARAMETERS
        IV_TOKEN        = EV_ACCESS_TOKEN
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).
*& -------------------------------------------------------------------------- *
**    REQUEST_BODY = VALUE #(
**    ).

*     Serialize the JSON string into the matching deep datatype
    /UI2/CL_JSON=>SERIALIZE(
      EXPORTING
        DATA        = REQUEST_BODY                                 " Data to serialize
        PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE         " Pretty Print property names
      RECEIVING
        R_JSON      = R_JSON                                       " JSON string
    ).

    LV_CONTENT_LENGTH_VALUE = STRLEN( R_JSON ).

    LIF_HTTP_CLIENT->REQUEST->SET_CDATA(
      EXPORTING
        DATA   = R_JSON                      " Character data
        LENGTH = LV_CONTENT_LENGTH_VALUE     " Length of character data
    ).

    LIF_HTTP_CLIENT->REQUEST->SET_HEADER_FIELDS(
      FIELDS = VALUE #(
                        ( NAME = 'Content-Type' VALUE = 'application/json; charset=utf-8' )
     )
    ).
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_SUCCESS ).

*         HTTP Code 200! Success!
*          MESSAGE S000(ZXJS).
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 400! Client Error!
**          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 500! Server Error!
**          MESSAGE E002(ZXJS).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
    DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

    REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

    LO_DATABASE->LOG_API_CALL(
      IV_LOG = VALUE #(
                        COMPANY_CODE       = COMPANY_CODE
                        SERVER             = SERVER
                        LOG_DATE           = SY-DATUM
                        LOG_TIME           = SY-UZEIT
                        LOG_LEVEL          = COND #( WHEN LV_CODE_S+0(1) = '2' THEN 'INFO'
                                                     WHEN LV_CODE_S+0(1) = '4' OR LV_CODE_S+0(1) = '5' THEN 'ERROR'
                                                   )
                        HTTP_METHOD        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_method' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_method' ]-VALUE )
                        REQUEST_URI        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ]    ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE )
                        SERVICE_NAME       = LV_URL
                        REQUEST_HEADERS    = /UI2/CL_JSON=>SERIALIZE( DATA = LT_HEADERFIELDS PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_PARAMETERS = /UI2/CL_JSON=>SERIALIZE( DATA = LT_FORMFIELDS   PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_BODY       = LIF_HTTP_CLIENT->REQUEST->GET_CDATA( )
                        RESPONSE_BODY      = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                        STATUS_CODE        = LV_CODE
                        LOG_TIMESTAMP      = XCO_CP=>SY->MOMENT( XCO_CP_TIME=>TIME_ZONE->USER )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE
                        CREATED_BY         = SY-UNAME
                    )
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
*    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD CREATE_V2_JOB_WITH_ENRICHMENT.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,

          R_JSON                  TYPE STRING,
          EV_TOKEN_TYPE           TYPE STRING,
          EV_ACCESS_TOKEN         TYPE STRING,

          LV_CONTENT_LENGTH_VALUE TYPE I,
          LV_CODE                 TYPE I,
          LV_REASON               TYPE STRING,
          JOB_TITLE               TYPE C LENGTH 180,
          JOB_CUSTOMER_STATEMENT  TYPE C LENGTH 300,
          JOB_COMMENT             TYPE C LENGTH 300.
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
*    FOR EACH JOB,
    LOOP AT REQUEST_BODY-CUSTOMER_CONCERNS ASSIGNING FIELD-SYMBOL(<CC>).
*     MAKE SURE TITLE IS NOT MORE THAN 180 CHARACTERS.
      IF STRLEN( <CC>-TITLE ) > 180.
        JOB_TITLE = <CC>-TITLE.
        <CC>-TITLE = JOB_TITLE.
      ENDIF.
*     MAKE SURE TITLE IS NOT MORE THAN 300 CHARACTERS.
      IF STRLEN( <CC>-CUSTOMER_STATEMENT_NOTE ) > 300.
        JOB_CUSTOMER_STATEMENT = <CC>-CUSTOMER_STATEMENT_NOTE.
        <CC>-CUSTOMER_STATEMENT_NOTE = JOB_CUSTOMER_STATEMENT.
      ENDIF.
*     MAKE SURE TITLE IS NOT MORE THAN 300 CHARACTERS.
      IF STRLEN( <CC>-COMMENT ) > 300.
        JOB_COMMENT = <CC>-COMMENT.
        <CC>-COMMENT = JOB_COMMENT.
      ENDIF.
    ENDLOOP.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).

*******    nbk sayeed 06-10-2025
    wait up to 10 SECONDS.
*******    nbk sayeed 06-10-2025


    IF LINE_EXISTS( LO_DATABASE->MT_SUBOUTLET[ COMPANY_CODE = COMPANY_CODE
                                               SERVER       = SERVER ] ).
      APPEND VALUE #( NAME = 'subOutletId'   VALUE = LO_DATABASE->MT_SUBOUTLET[ COMPANY_CODE = COMPANY_CODE
                                                                                SERVER       = SERVER ]-SUBOUTLET ) TO IT_PARAMETERS.
    ENDIF.

    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                             APPLICATION_TYPE = 'XJS'
                                                                             API_RESOURCE     = 'JOBS'
                                                                             CRUD_TYPE        = 'POST'
                                                                             BY_ID            = ''
                                                                             ACTION           = 'ENRICHMENT' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'JOBS'
                                                                CRUD_TYPE        = 'POST'
                                                                BY_ID            = ''
                                                                ACTION           = 'ENRICHMENT' ]
                                )
        IT_PARAMETERS   = IT_PARAMETERS
        IV_TOKEN        = EV_ACCESS_TOKEN
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).
*& -------------------------------------------------------------------------- *
**    REQUEST_BODY = VALUE #(
**    ).

*     Serialize the JSON string into the matching deep datatype
    /UI2/CL_JSON=>SERIALIZE(
      EXPORTING
        DATA             = REQUEST_BODY                                                           " Data to serialize
        PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-EXTENDED                                     " Pretty Print property names
        COMPRESS         = COND #( WHEN REQUEST_BODY IS INITIAL THEN ABAP_FALSE ELSE ABAP_TRUE )  " Skip empty elements
        ASSOC_ARRAYS     = ABAP_TRUE                                                              " Serialize tables with unique keys as associative array
        ASSOC_ARRAYS_OPT = ABAP_TRUE                                                              " Optimize rendering of name-value maps
        NAME_MAPPINGS    = VALUE #(
                                      ( ABAP = 'ACCEPTANCE_PERFORMED_AT_VEHICL' JSON = 'acceptancePerformedAtVehicle' )
                                      ( ABAP = 'DISTANCE_TO_SERVICE_VALUE_IN_M' JSON = 'distanceToServiceValueInMeters' )
                                      ( ABAP = 'PREVIOUS_SERVICE_BMILEAGE_IN_M' JSON = 'previousServiceBMileageInMeters' )
                                   )
      RECEIVING
        R_JSON           = R_JSON                                                                 " JSON string
    ).

    LV_CONTENT_LENGTH_VALUE = STRLEN( R_JSON ).

    LIF_HTTP_CLIENT->REQUEST->SET_CDATA(
      EXPORTING
        DATA   = R_JSON                      " Character data
        LENGTH = LV_CONTENT_LENGTH_VALUE     " Length of character data
    ).

    LIF_HTTP_CLIENT->REQUEST->SET_HEADER_FIELDS(
      FIELDS = VALUE #(
                        ( NAME = 'Content-Type' VALUE = 'application/json; charset=utf-8' )
     )
    ).
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_SUCCESS ).

*         HTTP Code 200! Success!
*        MESSAGE S000(ZXJS).

*       A New XJS Job &1 Is Created And Linked To VSS Order &2
        MESSAGE S016(ZXJS) WITH RESPONSE_SUCCESS-JOB-IDENTIFIER RESPONSE_SUCCESS-JOB-ORDER-ORDERID.
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 500! Server Error!
*          MESSAGE E002(ZXJS).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
    DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

    REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

    LO_DATABASE->LOG_API_CALL(
      IV_LOG = VALUE #(
                        COMPANY_CODE       = COMPANY_CODE
                        SERVER             = SERVER
                        LOG_DATE           = SY-DATUM
                        LOG_TIME           = SY-UZEIT
                        LOG_LEVEL          = COND #( WHEN LV_CODE_S+0(1) = '2' THEN 'INFO'
                                                     WHEN LV_CODE_S+0(1) = '4' OR LV_CODE_S+0(1) = '5' THEN 'ERROR'
                                                   )
                        HTTP_METHOD        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_method' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_method' ]-VALUE )
                        REQUEST_URI        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ]    ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE )
                        SERVICE_NAME       = LV_URL
                        REQUEST_HEADERS    = /UI2/CL_JSON=>SERIALIZE( DATA = LT_HEADERFIELDS PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_PARAMETERS = /UI2/CL_JSON=>SERIALIZE( DATA = LT_FORMFIELDS   PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_BODY       = LIF_HTTP_CLIENT->REQUEST->GET_CDATA( )
                        RESPONSE_BODY      = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                        STATUS_CODE        = LV_CODE
                        LOG_TIMESTAMP      = XCO_CP=>SY->MOMENT( XCO_CP_TIME=>TIME_ZONE->USER )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE
                        CREATED_BY         = SY-UNAME
                    )
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
*    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD CUSTOMER_V2_JOB_BY_ID.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& You can update the customer data by executing a PATCH request on the job’s customer sub-resource. In a PATCH
*&
*&  . Not sending the field in the JSON dont changes the value of the field.
*&  . Sending the field with value null, will delete the value
*&  . Otherwise the value is stored
*&
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,

          R_JSON                  TYPE STRING,
          EV_TOKEN_TYPE           TYPE STRING,
          EV_ACCESS_TOKEN         TYPE STRING,

          LV_CONTENT_LENGTH_VALUE TYPE I,
          LV_CODE                 TYPE I,
          LV_REASON               TYPE STRING.
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).

    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                             APPLICATION_TYPE = 'XJS'
                                                                             API_RESOURCE     = 'JOBS'
                                                                             CRUD_TYPE        = 'PATCH'
                                                                             BY_ID            = 'X'
                                                                             ACTION           = 'CUSTOMER' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'JOBS'
                                                                CRUD_TYPE        = 'PATCH'
                                                                BY_ID            = 'X'
                                                                ACTION           = 'CUSTOMER' ]
                                )
        IV_TOKEN        = EV_ACCESS_TOKEN
        IT_PARAMETERS   = VALUE #(
                                   ( NAME = ':identifier' VALUE = IDENTIFIER )
                                 )
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).
*& -------------------------------------------------------------------------- *
**    REQUEST_BODY = VALUE #(
**    ).
*
*     Serialize the JSON string into the matching deep datatype
    /UI2/CL_JSON=>SERIALIZE(
      EXPORTING
        DATA             = REQUEST_BODY                                                           " Data to serialize
        PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE                                   " Pretty Print property names
        COMPRESS         = COND #( WHEN REQUEST_BODY IS INITIAL THEN ABAP_FALSE ELSE ABAP_TRUE )  " Skip empty elements
        ASSOC_ARRAYS     = ABAP_TRUE                                                              " Serialize tables with unique keys as associative array
        ASSOC_ARRAYS_OPT = ABAP_TRUE                                                              " Optimize rendering of name-value maps
*       NAME_MAPPINGS    = VALUE #(
*                                    ( ABAP = '' JSON = '' )
*                                  )
      RECEIVING
        R_JSON           = R_JSON                                                                 " JSON string
    ).

    LV_CONTENT_LENGTH_VALUE = STRLEN( R_JSON ).

    LIF_HTTP_CLIENT->REQUEST->SET_CDATA(
      EXPORTING
        DATA   = R_JSON                      " Character data
        LENGTH = LV_CONTENT_LENGTH_VALUE     " Length of character data
    ).

    LIF_HTTP_CLIENT->REQUEST->SET_HEADER_FIELDS(
      FIELDS = VALUE #(
                        ( NAME = 'Content-Type' VALUE = 'application/json; charset=utf-8' )
                        ( NAME = 'If-Match'     VALUE = ME->GET_ETAG( COMPANY_CODE = COMPANY_CODE
                                                                      SERVER       = SERVER
                                                                      IDENTIFIER   = IDENTIFIER ) )
     )
    ).
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_SUCCESS ).

*         HTTP Code 200! Success!
*        MESSAGE S000(ZXJS).
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 500! Server Error!
*          MESSAGE E002(ZXJS).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
    DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

    REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

    LO_DATABASE->LOG_API_CALL(
      IV_LOG = VALUE #(
                        COMPANY_CODE       = COMPANY_CODE
                        SERVER             = SERVER
                        LOG_DATE           = SY-DATUM
                        LOG_TIME           = SY-UZEIT
                        LOG_LEVEL          = COND #( WHEN LV_CODE_S+0(1) = '2' THEN 'INFO'
                                                     WHEN LV_CODE_S+0(1) = '4' OR LV_CODE_S+0(1) = '5' THEN 'ERROR'
                                                   )
                        HTTP_METHOD        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_method' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_method' ]-VALUE )
                        REQUEST_URI        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ]    ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE )
                        SERVICE_NAME       = LV_URL
                        REQUEST_HEADERS    = /UI2/CL_JSON=>SERIALIZE( DATA = LT_HEADERFIELDS PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_PARAMETERS = /UI2/CL_JSON=>SERIALIZE( DATA = LT_FORMFIELDS   PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_BODY       = LIF_HTTP_CLIENT->REQUEST->GET_CDATA( )
                        RESPONSE_BODY      = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                        STATUS_CODE        = LV_CODE
                        LOG_TIMESTAMP      = XCO_CP=>SY->MOMENT( XCO_CP_TIME=>TIME_ZONE->USER )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE
                        CREATED_BY         = SY-UNAME
                    )
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
*    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD DELETE_V2_JOB_BY_ID.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*&  Existing XENTRY jobs can be deleted by sending a DELETE to the jobs resource.
*&  If the job exists and the conditions for deletion are met (see below) then its persisted instance will
*&  be deleted from the database (together with all its associated data like its customer, vehicle, external references etc.)
*&  and an HTTP 204 NO_CONTENT code will be returned.
*&
*&  Conditions for deletion:
*&  ------------------------
*&      1. job type attribute must be UNLINKED_JOB
*&        a. if the job type is PROCESS or XJS4DMS the job can only be deleted by the DMS application (user must have entitlement RETACC.DMS)
*&      2. job state must not be ARCHIVED
*&
*&  - In case the job doesn’t exist an error response 404 NOT FOUND will be returned.
*&    In case the conditions for deletion are not met an error response 409 CONFLICT will be returned.
*&
*&  - If the job contains a shorttest, the shorttest is unassigned in ASDI.
*&    If the job contains attachments, the attachments are deleted or the delegation is removed in ATS.
*&    In both cases, if the backend returns an error, the error is ignored and the job is deleted anyway.
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,

          R_JSON                  TYPE STRING,
          EV_TOKEN_TYPE           TYPE STRING,
          EV_ACCESS_TOKEN         TYPE STRING,

          LV_CONTENT_LENGTH_VALUE TYPE I,
          LV_CODE                 TYPE I,
          LV_REASON               TYPE STRING.
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).

    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                             APPLICATION_TYPE = 'XJS'
                                                                             API_RESOURCE     = 'JOBS'
                                                                             CRUD_TYPE        = 'DELETE'
                                                                             BY_ID            = 'X'
                                                                             ACTION           = '' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'JOBS'
                                                                CRUD_TYPE        = 'DELETE'
                                                                BY_ID            = 'X'
                                                                ACTION           = '' ]
                                )
        IV_TOKEN        = EV_ACCESS_TOKEN
        IT_PARAMETERS   = VALUE #(
                                   ( NAME = ':identifier' VALUE = IDENTIFIER )
                                 )
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->REQUEST->SET_HEADER_FIELDS(
      FIELDS = VALUE #(
                        ( NAME = 'If-Match'  VALUE = ME->GET_ETAG( COMPANY_CODE = COMPANY_CODE
                                                                   SERVER       = SERVER
                                                                   IDENTIFIER   = IDENTIFIER ) )
     )
    ).
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_SUCCESS ).

        DATA: LT_RES_HEADERFIELDS TYPE TIHTTPNVP.
        LIF_HTTP_CLIENT->RESPONSE->GET_HEADER_FIELDS(
          CHANGING
            FIELDS = LT_RES_HEADERFIELDS               " Header fields
        ).

        IF LINE_EXISTS( LT_RES_HEADERFIELDS[ NAME = 'etag' ] ).
          RESPONSE_SUCCESS = LT_RES_HEADERFIELDS[ NAME = 'etag' ]-VALUE.
          RESPONSE_SUCCESS = REPLACE( VAL = RESPONSE_SUCCESS PCRE = '"' WITH = '' OCC = 0 ).
        ENDIF.

*         HTTP Code 200! Success!
*        MESSAGE S000(ZXJS).
        MESSAGE S024(ZXJS) WITH IDENTIFIER.
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 500! Server Error!
*          MESSAGE E002(ZXJS).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
    DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

    REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

    LO_DATABASE->LOG_API_CALL(
      IV_LOG = VALUE #(
                        COMPANY_CODE       = COMPANY_CODE
                        SERVER             = SERVER
                        LOG_DATE           = SY-DATUM
                        LOG_TIME           = SY-UZEIT
                        LOG_LEVEL          = COND #( WHEN LV_CODE_S+0(1) = '2' THEN 'INFO'
                                                     WHEN LV_CODE_S+0(1) = '4' OR LV_CODE_S+0(1) = '5' THEN 'ERROR'
                                                   )
                        HTTP_METHOD        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_method' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_method' ]-VALUE )
                        REQUEST_URI        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ]    ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE )
                        SERVICE_NAME       = LV_URL
                        REQUEST_HEADERS    = /UI2/CL_JSON=>SERIALIZE( DATA = LT_HEADERFIELDS PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_PARAMETERS = /UI2/CL_JSON=>SERIALIZE( DATA = LT_FORMFIELDS   PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_BODY       = LIF_HTTP_CLIENT->REQUEST->GET_CDATA( )
                        RESPONSE_BODY      = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                        STATUS_CODE        = LV_CODE
                        LOG_TIMESTAMP      = XCO_CP=>SY->MOMENT( XCO_CP_TIME=>TIME_ZONE->USER )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE
                        CREATED_BY         = SY-UNAME
                    )
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
*    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD GET_INSTANCE.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& -------------------------------------------------------------------------- *
*    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    IF MO_INSTANCE IS NOT BOUND.
      MO_INSTANCE = NEW #( ).
    ENDIF.
    RO_XJS_JOB = MO_INSTANCE.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD GET_V2_JOBS.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,

          R_JSON                  TYPE STRING,
          EV_TOKEN_TYPE           TYPE STRING,
          EV_ACCESS_TOKEN         TYPE STRING,

          LV_CONTENT_LENGTH_VALUE TYPE I,
          LV_CODE                 TYPE I,
          LV_REASON               TYPE STRING,
          LV_STATE_FILTERS        TYPE STRING,
          LV_DUMMY                TYPE C.
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    LV_STATE_FILTERS = 'ACCEPTANCE_DATE_PENDING, ACCEPTANCE_DATE_CONFIRMED, ACCEPTANCE_PREPARED, ACCEPTANCE_COMPLETED, VEHICLE_REPAIR_STARTED, VEHICLE_REPAIR_COMPLETED, VEHICLE_READY_FOR_PICKUP, ACTIVITY_COMPLETED, ARCHIVED, CANCELED'.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).

    IF LINE_EXISTS( LO_DATABASE->MT_SUBOUTLET[ COMPANY_CODE = COMPANY_CODE
                                               SERVER       = SERVER ] ).
      APPEND VALUE #( NAME = 'subOutletId'   VALUE = LO_DATABASE->MT_SUBOUTLET[ COMPANY_CODE = COMPANY_CODE
                                                                                SERVER       = SERVER ]-SUBOUTLET ) TO IT_PARAMETERS.
    ENDIF.

    IT_PARAMETERS = VALUE #(
                             BASE IT_PARAMETERS
                             ( NAME = 'include'      VALUE = 'COUNT_CUSTOMER_CONCERNS, COUNT_JOBS, COUNT_SERVICE_MEASURES, LABOR_TIME, DETERMINE_BLOCKED_CONCERNS, ORDER_ENHANCEMENT_CONFIRMATION_STATUS' )
                             ( NAME = 'stateFilters' VALUE = LV_STATE_FILTERS )
    ).

    DELETE IT_PARAMETERS WHERE VALUE IS INITIAL.

    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                             APPLICATION_TYPE = 'XJS'
                                                                             API_RESOURCE     = 'JOBS'
                                                                             CRUD_TYPE        = 'GET'
                                                                             BY_ID            = ''
                                                                             ACTION           = '' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'JOBS'
                                                                CRUD_TYPE        = 'GET'
                                                                BY_ID            = ''
                                                                ACTION           = '' ]
                                )
        IT_PARAMETERS   = IT_PARAMETERS
        IV_TOKEN        = EV_ACCESS_TOKEN
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->REQUEST->SET_HEADER_FIELDS(
      FIELDS = VALUE #(
                        ( NAME = 'Content-Type' VALUE = 'application/x-www-form-urlencoded' )
     )
    ).
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      IF NOT ( SY-TCODE = 'ZXJS_INT_TEST' OR SY-TCODE = 'SE24' ).
        MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
          WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4 INTO LV_DUMMY.
      ELSE.
        MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
          WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
      ENDIF.

    ENDIF.
    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON             = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-USER
*                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-NONE
                                             ASSOC_ARRAYS     = ABAP_TRUE
                                             ASSOC_ARRAYS_OPT = ABAP_TRUE
                                             NAME_MAPPINGS    = VALUE #(
*                                                                          BasicAndMaintenance
                                                                          ( ABAP = 'CUSTOMERCONCERNCONFIRMATIONSTA' JSON = 'customerConcernConfirmationStateOpen' )
                                                                       )
                                   CHANGING  DATA             = RESPONSE_SUCCESS ).

*        IF SY-UNAME = 'AHMED.NASR'.
*          BREAK-POINT.
*        ENDIF.

*        DATA: LO_CONV     TYPE REF TO CL_ABAP_CONV_IN_CE,           " Code Page and Endian Conversion (External -> System Format)
*              LV_RESPONSE TYPE STRING.
*        DATA(LV_BIN) = LIF_HTTP_CLIENT->RESPONSE->GET_DATA( ).
*
*        LO_CONV = CL_ABAP_CONV_IN_CE=>CREATE( INPUT = LV_BIN ).
*        LO_CONV->READ( IMPORTING DATA = LV_RESPONSE ).
*
*        CALL TRANSFORMATION SJSON2HTML SOURCE XML LV_BIN
*                                       RESULT XML DATA(HTML).
*
*        CL_ABAP_BROWSER=>SHOW_HTML( HTML_STRING = CL_ABAP_CODEPAGE=>CONVERT_FROM( HTML ) ).

*         HTTP Code 200! Success!
*        MESSAGE S000(ZXJS).
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 500! Server Error!
*          MESSAGE E002(ZXJS).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
    DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

    REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

    LO_DATABASE->LOG_API_CALL(
      IV_LOG = VALUE #(
                        COMPANY_CODE       = COMPANY_CODE
                        SERVER             = SERVER
                        LOG_DATE           = SY-DATUM
                        LOG_TIME           = SY-UZEIT
                        LOG_LEVEL          = COND #( WHEN LV_CODE_S+0(1) = '2' THEN 'INFO'
                                                     WHEN LV_CODE_S+0(1) = '4' OR LV_CODE_S+0(1) = '5' THEN 'ERROR'
                                                   )
                        HTTP_METHOD        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_method' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_method' ]-VALUE )
                        REQUEST_URI        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ]    ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE )
                        SERVICE_NAME       = LV_URL
                        REQUEST_HEADERS    = /UI2/CL_JSON=>SERIALIZE( DATA = LT_HEADERFIELDS PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_PARAMETERS = /UI2/CL_JSON=>SERIALIZE( DATA = LT_FORMFIELDS   PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_BODY       = LIF_HTTP_CLIENT->REQUEST->GET_CDATA( )
                        RESPONSE_BODY      = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                        STATUS_CODE        = LV_CODE
                        LOG_TIMESTAMP      = XCO_CP=>SY->MOMENT( XCO_CP_TIME=>TIME_ZONE->USER )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE
                        CREATED_BY         = SY-UNAME
                    )
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4 INTO LV_DUMMY.
    ENDIF.
*& -------------------------------------------------------------------------- *
*    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD GET_V2_JOB_BY_ID.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*&    When querying a XENTRY job a list of include options can optionally be provided to select additional objects which should be included with the returned job.
*&    This makes it possible to fetch all required data in one go instead of needing to send multiple synchronous requests.
*&    To set the items to be included the optional request parameter include must be used. There is a specific ALL option, that is representing a default set of include options containing:
*&        VEHICLE
*&        CUSTOMER
*&        OUTLET
*&        EXTERNAL_REFERENCES
*&        BASIC_AND_MAINTENANCE_DATA
*&        GEAR
*&        POWER_UNIT
*&        SERVICE_MEASURES
*&        SERVICE_MEASURE_PARTS
*&        SERVICE_MEASURE_OPERATIONS
*&        SERVICE_MEASURE_PACKAGES
*&        SERVICE_MEASURE_PACKAGE_PARTS
*&        SERVICE_MEASURE_PACKAGE_OPERATIONS
*&        CUSTOMER_CONCERNS
*&        CUSTOMER_CONCERN_OPERATIONS
*&        CUSTOMER_CONCERN_PARTS
*&        CUSTOMER_CONCERN_DOCUMENTS
*&        CUSTOMER_CONCERN_ENVIRONMENT_DATA
*&        CUSTOMER_CONCERN_EXTERNAL_REFERENCES
*&        CUSTOMER_CONCERN_SERVICE_PACKAGES
*&        CUSTOMER_CONCERN_SERVICE_PACKAGE_PARTS
*&        CUSTOMER_CONCERN_SERVICE_PACKAGE_OPERATIONS
*&
*&    The values of include are treated fairly leniently. For example it is no error to add other values in addition to ALL,
*&    or to include parts or operations without also explicitly including customer concerns.
*&    When getting the job with the ALL include option the attachments are not included for performance reasons.
*&    The ATS has to be called for each attachment to obtain the shared key. The include options for loading attachments are
*&        'JOB_ATTACHMENTS'
*&        'CUSTOMER_CONCERN_ATTACHMENTS'
*&        'SERVICE_MEASURE_ATTACHMENTS'
*&
*&    The attachments should only be loaded when it is really necessary, because it influences the performance.
*&    For loading customer concerns that are pending or not-invoice-relevant use
*&        'PENDING_CUSTOMER_CONCERNS'
*&        'REJECTED_CUSTOMER_CONCERNS'
*&
*&    They are not in the default ALL, because they are only needed in specific applications. When using these include options,
*&    they can be combined with any include option starting with CUSTOMER_CONCERN_ or the ALL options. Then the requested sub resources for these customer concerns are also loaded.
*&    The customer concerns are ordered by the creation date and as fallback by its identifier.
*&    The include option SERVICE_MEASURE_UNDELETED can be used instead of SERVICE_MEASURE to filter out the service measures that have a state DELETED.
*&    If both provided the SERVICE_MEASURE_UNDELETED has priority.


*&    include=VEHICLE,
*&            CUSTOMER,
*&            OUTLET,
*&            EXTERNAL_REFERENCES,
*&            BASIC_AND_MAINTENANCE_DATA,
*&            GEAR,
*&            POWER_UNIT,
*&            SERVICE_MEASURES,
*&            SERVICE_MEASURE_PARTS,
*&            SERVICE_MEASURE_OPERATIONS,
*&            SERVICE_MEASURE_EXTERNAL_REFERENCES,
*&            SERVICE_MEASURE_PACKAGES,
*&            SERVICE_MEASURE_PACKAGE_PARTS,
*&            SERVICE_MEASURE_PACKAGE_OPERATIONS,
*&            CUSTOMER_CONCERNS,
*&            CUSTOMER_CONCERN_OPERATIONS,
*&            CUSTOMER_CONCERN_PARTS,
*&            CUSTOMER_CONCERN_DOCUMENTS,
*&            CUSTOMER_CONCERN_ENVIRONMENT_DATA,
*&            CUSTOMER_CONCERN_EXTERNAL_REFERENCES,
*&            CUSTOMER_CONCERN_SERVICE_PACKAGES,
*&            CUSTOMER_CONCERN_SERVICE_PACKAGE_PARTS,
*&            CUSTOMER_CONCERN_SERVICE_PACKAGE_OPERATIONS,
*&            REJECTED_CUSTOMER_CONCERNS,
*&            PENDING_CUSTOMER_CONCERNS,
*&            JOB_ATTACHMENTS,
*&            CUSTOMER_CONCERN_ATTACHMENTS,
*&            SERVICE_MEASURE_ATTACHMENTS.
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,

          R_JSON                  TYPE STRING,
          EV_TOKEN_TYPE           TYPE STRING,
          EV_ACCESS_TOKEN         TYPE STRING,

          LV_CONTENT_LENGTH_VALUE TYPE I,
          LV_CODE                 TYPE I,
          LV_REASON               TYPE STRING,
          INCLUDE                 TYPE STRING.
*& -------------------------------------------------------------------------- *
    INCLUDE = `VEHICLE,CUSTOMER,OUTLET,EXTERNAL_REFERENCES,BASIC_AND_MAINTENANCE_DATA,GEAR,POWER_UNIT,SERVICE_MEASURES,SERVICE_MEASURE_PARTS,SERVICE_MEASURE_OPERATIONS,`
           && `SERVICE_MEASURE_EXTERNAL_REFERENCES,SERVICE_MEASURE_PACKAGES,SERVICE_MEASURE_PACKAGE_PARTS,SERVICE_MEASURE_PACKAGE_OPERATIONS,CUSTOMER_CONCERNS,CUSTOMER_CONCERN_OPERATIONS,`
           && `CUSTOMER_CONCERN_PARTS,CUSTOMER_CONCERN_DOCUMENTS,CUSTOMER_CONCERN_ENVIRONMENT_DATA,CUSTOMER_CONCERN_EXTERNAL_REFERENCES,CUSTOMER_CONCERN_SERVICE_PACKAGES,`
           && `CUSTOMER_CONCERN_SERVICE_PACKAGE_PARTS,CUSTOMER_CONCERN_SERVICE_PACKAGE_OPERATIONS,REJECTED_CUSTOMER_CONCERNS,PENDING_CUSTOMER_CONCERNS,JOB_ATTACHMENTS,`
           && `CUSTOMER_CONCERN_ATTACHMENTS,SERVICE_MEASURE_ATTACHMENTS`.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).

    IF IT_PARAMETERS IS INITIAL.
      IT_PARAMETERS = VALUE #(
                               BASE IT_PARAMETERS
                               ( NAME = ':identifier' VALUE = |{ IDENTIFIER }| )
                               ( NAME = 'include'     VALUE = INCLUDE )
      ).
    ENDIF.

    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                             APPLICATION_TYPE = 'XJS'
                                                                             API_RESOURCE     = 'JOBS'
                                                                             CRUD_TYPE        = 'GET'
                                                                             BY_ID            = 'X'
                                                                             ACTION           = '' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'JOBS'
                                                                CRUD_TYPE        = 'GET'
                                                                BY_ID            = 'X'
                                                                ACTION           = '' ]
                                )
        IV_TOKEN        = EV_ACCESS_TOKEN
        IT_PARAMETERS   = IT_PARAMETERS
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
    DATA: LT_RHEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->RESPONSE->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_RHEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON             = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-USER
*                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-NONE
                                             ASSOC_ARRAYS     = ABAP_TRUE
                                             ASSOC_ARRAYS_OPT = ABAP_TRUE
                                             NAME_MAPPINGS    = VALUE #(
*                                                                          BasicAndMaintenance
*                                                                          ( ABAP = 'IGNORECUSTOMERCONCERNSFROMOABI' JSON = 'ignoreCustomerConcernsFromOABinMerge' )
*                                                                          Outlet
                                                                          ( ABAP = 'IGNORECUSTOMERCONCERNSFROMOABI' JSON = 'ignoreCustomerConcernsFromOABinMerge'   )
                                                                          ( ABAP = 'LASTCHANGELINKEDJOBARCHIVINGIN' JSON = 'lastChangeLinkedJobArchivingInterval'   )
                                                                          ( ABAP = 'LASTCHANGEUNLINKEDJOBARCHIVING' JSON = 'lastChangeUnlinkedJobArchivingInterval' )
                                                                          ( ABAP = 'ORDER_UI'                       JSON = 'order-ui'                               )
                                                                          ( ABAP = 'WORKSHOP_UI'                    JSON = 'workshop-ui'                            )
                                                                       )
                                   CHANGING  DATA             = RESPONSE_SUCCESS ).

*        DATA RR_DATA TYPE REF TO DATA.
*        /UI2/CL_JSON=>GENERATE(
*          EXPORTING
*            JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
*            PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
**           NAME_MAPPINGS =                  " ABAP<->JSON Name Mapping Table
**           JSONX       =
*          RECEIVING
*            RR_DATA     = RR_DATA
*        ).

*        IF SY-UNAME = 'AHMED.NASR'.
*          BREAK-POINT.
*        ENDIF.
*        DATA: LO_CONV     TYPE REF TO CL_ABAP_CONV_IN_CE,           " Code Page and Endian Conversion (External -> System Format)
*              LV_RESPONSE TYPE STRING.
*        DATA(LV_BIN) = LIF_HTTP_CLIENT->RESPONSE->GET_DATA( ).
        DATA(LV_BIN) = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( ).
*
*        LO_CONV = CL_ABAP_CONV_IN_CE=>CREATE( INPUT = LV_BIN ).
*        LO_CONV->READ( IMPORTING DATA = LV_RESPONSE ).
*
*        CALL TRANSFORMATION SJSON2HTML SOURCE XML LV_BIN
*                                       RESULT XML DATA(HTML).
*
*        CL_ABAP_BROWSER=>SHOW_HTML( HTML_STRING = CL_ABAP_CODEPAGE=>CONVERT_FROM( HTML ) ).

*         HTTP Code 200! Success!
*        MESSAGE S000(ZXJS).
      WHEN '3'.                                        " 301: would be Moved Permanently
*          perform another get with the new identifier
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 500! Server Error!
*          MESSAGE E002(ZXJS).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
    DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

    REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

    LO_DATABASE->LOG_API_CALL(
      IV_LOG = VALUE #(
                        COMPANY_CODE       = COMPANY_CODE
                        SERVER             = SERVER
                        LOG_DATE           = SY-DATUM
                        LOG_TIME           = SY-UZEIT
                        LOG_LEVEL          = COND #( WHEN LV_CODE_S+0(1) = '2' THEN 'INFO'
                                                     WHEN LV_CODE_S+0(1) = '4' OR LV_CODE_S+0(1) = '5' THEN 'ERROR'
                                                   )
                        HTTP_METHOD        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_method' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_method' ]-VALUE )
                        REQUEST_URI        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ]    ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE )
                        SERVICE_NAME       = LV_URL
                        REQUEST_HEADERS    = /UI2/CL_JSON=>SERIALIZE( DATA = LT_HEADERFIELDS PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_PARAMETERS = /UI2/CL_JSON=>SERIALIZE( DATA = LT_FORMFIELDS   PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_BODY       = LIF_HTTP_CLIENT->REQUEST->GET_CDATA( )
                        RESPONSE_BODY      = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                        STATUS_CODE        = LV_CODE
                        LOG_TIMESTAMP      = XCO_CP=>SY->MOMENT( XCO_CP_TIME=>TIME_ZONE->USER )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE
                        CREATED_BY         = SY-UNAME
                    )
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
*    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD MIGRATE_V2_JOB_BY_ID.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& While migrating to the new XJS4DMS interface it can be necessary to migrate a job to the new interface.
*& The migration changes the job type to 'XJS4DMS' and the job state to 'ACCEPTANCE_DATE_CONFIRMED' in case it is 'ACCEPTANCE_DATE_PENDING'
*& and order id is not null. Additionally the migration unlocks a job if necessary. The caller must be a XJS4DMS user.
*&
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,

          R_JSON                  TYPE STRING,
          EV_TOKEN_TYPE           TYPE STRING,
          EV_ACCESS_TOKEN         TYPE STRING,

          LV_CONTENT_LENGTH_VALUE TYPE I,
          LV_CODE                 TYPE I,
          LV_REASON               TYPE STRING.
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).

    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                             APPLICATION_TYPE = 'XJS'
                                                                             API_RESOURCE     = 'JOBS'
                                                                             CRUD_TYPE        = 'POST'
                                                                             BY_ID            = 'X'
                                                                             ACTION           = 'MIGRATE' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'JOBS'
                                                                CRUD_TYPE        = 'POST'
                                                                BY_ID            = 'X'
                                                                ACTION           = 'MIGRATE' ]
                                )
        IV_TOKEN        = EV_ACCESS_TOKEN
        IT_PARAMETERS   = VALUE #(
                                   ( NAME = ':identifier' VALUE = IDENTIFIER )
                                 )
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->REQUEST->SET_HEADER_FIELDS(
      FIELDS = VALUE #(
                        ( NAME = 'Content-Type' VALUE = 'application/json; charset=utf-8' )
                        ( NAME = 'If-Match'     VALUE = ME->GET_ETAG( COMPANY_CODE = COMPANY_CODE
                                                                      SERVER       = SERVER
                                                                      IDENTIFIER   = IDENTIFIER ) )
     )
    ).
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_SUCCESS ).

*         HTTP Code 200! Success!
        MESSAGE S000(ZXJS).
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 500! Server Error!
*          MESSAGE E002(ZXJS).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
    DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

    REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

    LO_DATABASE->LOG_API_CALL(
      IV_LOG = VALUE #(
                        COMPANY_CODE       = COMPANY_CODE
                        SERVER             = SERVER
                        LOG_DATE           = SY-DATUM
                        LOG_TIME           = SY-UZEIT
                        LOG_LEVEL          = COND #( WHEN LV_CODE_S+0(1) = '2' THEN 'INFO'
                                                     WHEN LV_CODE_S+0(1) = '4' OR LV_CODE_S+0(1) = '5' THEN 'ERROR'
                                                   )
                        HTTP_METHOD        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_method' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_method' ]-VALUE )
                        REQUEST_URI        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ]    ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE )
                        SERVICE_NAME       = LV_URL
                        REQUEST_HEADERS    = /UI2/CL_JSON=>SERIALIZE( DATA = LT_HEADERFIELDS PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_PARAMETERS = /UI2/CL_JSON=>SERIALIZE( DATA = LT_FORMFIELDS   PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_BODY       = LIF_HTTP_CLIENT->REQUEST->GET_CDATA( )
                        RESPONSE_BODY      = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                        STATUS_CODE        = LV_CODE
                        LOG_TIMESTAMP      = XCO_CP=>SY->MOMENT( XCO_CP_TIME=>TIME_ZONE->USER )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE
                        CREATED_BY         = SY-UNAME
                    )
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
*    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD ORDER_V2_JOB_BY_ID.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& You can update the order data by executing a PATCH request on the job’s order sub-resource.
*& An orderId can only be changed or deleted in one of the following conditions
*&
*&    . the job is linked to a DMS Order and the consumer is OCS
*&    . the job is not linked to a DMS
*&
*& In a PATCH
*&
*&     . Not sending the field in the JSON dont changes the value of the field.
*&     . Sending the field with value null, will delete the value
*&     . Otherwise the value is stored
*&
*& JobType will be set to XJS4DMS in case user has entitlement RETACC.XJS4D and
*& job is UNLINKED_JOB.
*& JobState will be set to ACCEPTANCE_DATE_CONFIRMED in case user has entitlement RETACC.XJS4D,
*& jobState is ACCEPTANCE_DATE_PENDING and orderId is newly set.
*&
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,

          R_JSON                  TYPE STRING,
          EV_TOKEN_TYPE           TYPE STRING,
          EV_ACCESS_TOKEN         TYPE STRING,

          LV_CONTENT_LENGTH_VALUE TYPE I,
          LV_CODE                 TYPE I,
          LV_REASON               TYPE STRING.
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).

    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                             APPLICATION_TYPE = 'XJS'
                                                                             API_RESOURCE     = 'JOBS'
                                                                             CRUD_TYPE        = 'PATCH'
                                                                             BY_ID            = 'X'
                                                                             ACTION           = 'ORDER' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'JOBS'
                                                                CRUD_TYPE        = 'PATCH'
                                                                BY_ID            = 'X'
                                                                ACTION           = 'ORDER' ]
                                )
        IV_TOKEN        = EV_ACCESS_TOKEN
        IT_PARAMETERS   = VALUE #(
                                   ( NAME = ':identifier' VALUE = IDENTIFIER )
                                 )
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).
*& -------------------------------------------------------------------------- *
**    REQUEST_BODY = VALUE #(
**    ).
*
*     Serialize the JSON string into the matching deep datatype
    /UI2/CL_JSON=>SERIALIZE(
      EXPORTING
        DATA             = REQUEST_BODY                                                           " Data to serialize
        PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE                                   " Pretty Print property names
        COMPRESS         = COND #( WHEN REQUEST_BODY IS INITIAL THEN ABAP_FALSE ELSE ABAP_TRUE )  " Skip empty elements
        ASSOC_ARRAYS     = ABAP_TRUE                                                              " Serialize tables with unique keys as associative array
        ASSOC_ARRAYS_OPT = ABAP_TRUE                                                              " Optimize rendering of name-value maps
*       NAME_MAPPINGS    = VALUE #(
*                                    ( ABAP = '' JSON = '' )
*                                  )
      RECEIVING
        R_JSON           = R_JSON                                                                 " JSON string
    ).

*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
    R_JSON = REPLACE( VAL = R_JSON PCRE = '"null"' WITH = 'null' OCC = 0 ).

    LV_CONTENT_LENGTH_VALUE = STRLEN( R_JSON ).

    LIF_HTTP_CLIENT->REQUEST->SET_CDATA(
      EXPORTING
        DATA   = R_JSON                      " Character data
        LENGTH = LV_CONTENT_LENGTH_VALUE     " Length of character data
    ).

    LIF_HTTP_CLIENT->REQUEST->SET_HEADER_FIELDS(
      FIELDS = VALUE #(
                        ( NAME = 'Content-Type' VALUE = 'application/json; charset=utf-8' )
                        ( NAME = 'If-Match'     VALUE = ME->GET_ETAG( COMPANY_CODE = COMPANY_CODE
                                                                      SERVER       = SERVER
                                                                      IDENTIFIER   = IDENTIFIER ) )
     )
    ).
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_SUCCESS ).

*         HTTP Code 200! Success!
*        MESSAGE S000(ZXJS).
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 500! Server Error!
*          MESSAGE E002(ZXJS).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
    DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

    REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

    LO_DATABASE->LOG_API_CALL(
      IV_LOG = VALUE #(
                        COMPANY_CODE       = COMPANY_CODE
                        SERVER             = SERVER
                        LOG_DATE           = SY-DATUM
                        LOG_TIME           = SY-UZEIT
                        LOG_LEVEL          = COND #( WHEN LV_CODE_S+0(1) = '2' THEN 'INFO'
                                                     WHEN LV_CODE_S+0(1) = '4' OR LV_CODE_S+0(1) = '5' THEN 'ERROR'
                                                   )
                        HTTP_METHOD        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_method' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_method' ]-VALUE )
                        REQUEST_URI        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ]    ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE )
                        SERVICE_NAME       = LV_URL
                        REQUEST_HEADERS    = /UI2/CL_JSON=>SERIALIZE( DATA = LT_HEADERFIELDS PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_PARAMETERS = /UI2/CL_JSON=>SERIALIZE( DATA = LT_FORMFIELDS   PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_BODY       = LIF_HTTP_CLIENT->REQUEST->GET_CDATA( )
                        RESPONSE_BODY      = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                        STATUS_CODE        = LV_CODE
                        LOG_TIMESTAMP      = XCO_CP=>SY->MOMENT( XCO_CP_TIME=>TIME_ZONE->USER )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE
                        CREATED_BY         = SY-UNAME
                    )
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
*    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD UNLINK_V2_JOB_BY_ID.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& To provide the ability to correct a linking between a DMS order and a XJS job, a job of type XJS4DMS can be unlinked.
*& When unlinking a job the type is changed to UNLINKED_JOB, the order ID and dmsOrderInformation is set to null and all locks on parts,
*& operations and service packages are removed.
*&
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,

          R_JSON                  TYPE STRING,
          EV_TOKEN_TYPE           TYPE STRING,
          EV_ACCESS_TOKEN         TYPE STRING,

          LV_CONTENT_LENGTH_VALUE TYPE I,
          LV_CODE                 TYPE I,
          LV_REASON               TYPE STRING.
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).

    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                             APPLICATION_TYPE = 'XJS'
                                                                             API_RESOURCE     = 'JOBS'
                                                                             CRUD_TYPE        = 'POST'
                                                                             BY_ID            = 'X'
                                                                             ACTION           = 'UNLINK' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'JOBS'
                                                                CRUD_TYPE        = 'POST'
                                                                BY_ID            = 'X'
                                                                ACTION           = 'UNLINK' ]
                                )
        IV_TOKEN        = EV_ACCESS_TOKEN
        IT_PARAMETERS   = VALUE #(
                                   ( NAME = ':identifier' VALUE = IDENTIFIER )
                                 )
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->REQUEST->SET_HEADER_FIELDS(
      FIELDS = VALUE #(
                        ( NAME = 'Content-Type' VALUE = 'application/json; charset=utf-8' )
                        ( NAME = 'If-Match'     VALUE = ME->GET_ETAG( COMPANY_CODE = COMPANY_CODE
                                                                      SERVER       = SERVER
                                                                      IDENTIFIER   = IDENTIFIER ) )
     )
    ).
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_SUCCESS ).
*         HTTP Code 200! Success!
        MESSAGE S025(ZXJS).
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 500! Server Error!
*          MESSAGE E002(ZXJS).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
    DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

    REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

    LO_DATABASE->LOG_API_CALL(
      IV_LOG = VALUE #(
                        COMPANY_CODE       = COMPANY_CODE
                        SERVER             = SERVER
                        LOG_DATE           = SY-DATUM
                        LOG_TIME           = SY-UZEIT
                        LOG_LEVEL          = COND #( WHEN LV_CODE_S+0(1) = '2' THEN 'INFO'
                                                     WHEN LV_CODE_S+0(1) = '4' OR LV_CODE_S+0(1) = '5' THEN 'ERROR'
                                                   )
                        HTTP_METHOD        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_method' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_method' ]-VALUE )
                        REQUEST_URI        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ]    ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE )
                        SERVICE_NAME       = LV_URL
                        REQUEST_HEADERS    = /UI2/CL_JSON=>SERIALIZE( DATA = LT_HEADERFIELDS PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_PARAMETERS = /UI2/CL_JSON=>SERIALIZE( DATA = LT_FORMFIELDS   PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_BODY       = LIF_HTTP_CLIENT->REQUEST->GET_CDATA( )
                        RESPONSE_BODY      = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                        STATUS_CODE        = LV_CODE
                        LOG_TIMESTAMP      = XCO_CP=>SY->MOMENT( XCO_CP_TIME=>TIME_ZONE->USER )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE
                        CREATED_BY         = SY-UNAME
                    )
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
*    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD UPDATE_V2_JOB_BY_ID.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,

          R_JSON                  TYPE STRING,
          EV_TOKEN_TYPE           TYPE STRING,
          EV_ACCESS_TOKEN         TYPE STRING,

          LV_CONTENT_LENGTH_VALUE TYPE I,
          LV_CODE                 TYPE I,
          LV_REASON               TYPE STRING.
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).

    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                             APPLICATION_TYPE = 'XJS'
                                                                             API_RESOURCE     = 'JOBS'
                                                                             CRUD_TYPE        = 'PATCH'
                                                                             BY_ID            = 'X'
                                                                             ACTION           = '' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'JOBS'
                                                                CRUD_TYPE        = 'PATCH'
                                                                BY_ID            = 'X'
                                                                ACTION           = '' ]
                                )
        IT_PARAMETERS   = VALUE #(
                                   ( NAME = ':identifier' VALUE = IDENTIFIER )
                                 )
        IV_TOKEN        = EV_ACCESS_TOKEN
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).
*& -------------------------------------------------------------------------- *
*    REQUEST_BODY = VALUE #(
*            JOB_TYPE = 'XJS4DMS'
*    ).
**
*     Serialize the JSON string into the matching deep datatype
    /UI2/CL_JSON=>SERIALIZE(
      EXPORTING
        DATA             = REQUEST_BODY                                                           " Data to serialize
        PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE                                   " Pretty Print property names
        COMPRESS         = COND #( WHEN REQUEST_BODY IS INITIAL THEN ABAP_FALSE ELSE ABAP_TRUE )  " Skip empty elements
        ASSOC_ARRAYS     = ABAP_TRUE                                                              " Serialize tables with unique keys as associative array
        ASSOC_ARRAYS_OPT = ABAP_TRUE                                                              " Optimize rendering of name-value maps
*       NAME_MAPPINGS    = VALUE #(
*                                    ( ABAP = '' JSON = '' )
*                                  )
      RECEIVING
        R_JSON           = R_JSON                                                                 " JSON string
    ).

    LV_CONTENT_LENGTH_VALUE = STRLEN( R_JSON ).

    LIF_HTTP_CLIENT->REQUEST->SET_CDATA(
      EXPORTING
        DATA   = R_JSON                      " Character data
        LENGTH = LV_CONTENT_LENGTH_VALUE     " Length of character data
    ).

    LIF_HTTP_CLIENT->REQUEST->SET_HEADER_FIELDS(
      FIELDS = VALUE #(
                        ( NAME = 'Content-Type' VALUE = 'application/json; charset=utf-8' )
                        ( NAME = 'If-Match'     VALUE = ME->GET_ETAG( COMPANY_CODE = COMPANY_CODE
                                                                      SERVER       = SERVER
                                                                      IDENTIFIER   = IDENTIFIER ) )
     )
    ).
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_SUCCESS ).

*         HTTP Code 200! Success!
        MESSAGE S000(ZXJS).
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 500! Server Error!
*          MESSAGE E002(ZXJS).
**          MESSAGE E002(ZXJS).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
    DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

    REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

    LO_DATABASE->LOG_API_CALL(
      IV_LOG = VALUE #(
                        COMPANY_CODE       = COMPANY_CODE
                        SERVER             = SERVER
                        LOG_DATE           = SY-DATUM
                        LOG_TIME           = SY-UZEIT
                        LOG_LEVEL          = COND #( WHEN LV_CODE_S+0(1) = '2' THEN 'INFO'
                                                     WHEN LV_CODE_S+0(1) = '4' OR LV_CODE_S+0(1) = '5' THEN 'ERROR'
                                                   )
                        HTTP_METHOD        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_method' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_method' ]-VALUE )
                        REQUEST_URI        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ]    ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE )
                        SERVICE_NAME       = LV_URL
                        REQUEST_HEADERS    = /UI2/CL_JSON=>SERIALIZE( DATA = LT_HEADERFIELDS PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_PARAMETERS = /UI2/CL_JSON=>SERIALIZE( DATA = LT_FORMFIELDS   PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_BODY       = LIF_HTTP_CLIENT->REQUEST->GET_CDATA( )
                        RESPONSE_BODY      = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                        STATUS_CODE        = LV_CODE
                        LOG_TIMESTAMP      = XCO_CP=>SY->MOMENT( XCO_CP_TIME=>TIME_ZONE->USER )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE
                        CREATED_BY         = SY-UNAME
                    )
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
*    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD GET_ETAG.
*& -------------------------------------------------------------------------- *
*&  Date:  07.04.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&  execute the get request for resource by id and apply head as the http method
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT TYPE REF TO IF_HTTP_CLIENT,
          EV_TOKEN_TYPE   TYPE STRING,
          EV_ACCESS_TOKEN TYPE STRING,
          LV_CODE         TYPE I,
          LV_REASON       TYPE STRING.
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).

    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                             APPLICATION_TYPE = 'XJS'
                                                                             API_RESOURCE     = 'JOBS'
                                                                             CRUD_TYPE        = 'GET'
                                                                             BY_ID            = 'X'
                                                                             ACTION           = '' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'JOBS'
                                                                CRUD_TYPE        = 'GET'
                                                                BY_ID            = 'X'
                                                                ACTION           = '' ]
                                )
        IV_TOKEN        = EV_ACCESS_TOKEN
        IT_PARAMETERS   = VALUE #(
                                   ( NAME = ':identifier' VALUE = |{ IDENTIFIER }| )
                                 )
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->REQUEST->SET_METHOD( METHOD = 'HEAD' ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful

        DATA: LT_RHEADERFIELDS TYPE TIHTTPNVP.
        LIF_HTTP_CLIENT->RESPONSE->GET_HEADER_FIELDS(
          CHANGING
            FIELDS = LT_RHEADERFIELDS               " Header fields
        ).

        IF LINE_EXISTS( LT_RHEADERFIELDS[ NAME = 'etag' ] ) AND W_O_DOUBLE_QUOTES = ABAP_FALSE.
          ETAG = LT_RHEADERFIELDS[ NAME = 'etag' ]-VALUE.
        ELSEIF LINE_EXISTS( LT_RHEADERFIELDS[ NAME = 'etag' ] ) AND W_O_DOUBLE_QUOTES = ABAP_TRUE.
          ETAG = LT_RHEADERFIELDS[ NAME = 'etag' ]-VALUE.
          ETAG = REPLACE( VAL = ETAG PCRE = '"' WITH = '' OCC = 0 ).
        ENDIF.

*        IF SY-UNAME = 'AHMED.NASR'.
*          BREAK-POINT.
*        ENDIF.
      WHEN '4'.
      WHEN '5'.
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD GET_REQ_BY_VSS_ORDER_REF.
*& -------------------------------------------------------------------------- *
*&  Date:  15.04.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*&
*& -------------------------------------------------------------------------- *
*    DATA:
*      ES_VBAK_RFC      TYPE /DBE/VBAK_COM_RFC,
*      ET_JOB_RFC       TYPE TABLE OF /DBE/JOB_COM_RFC,
*      ET_TASK_RFC      TYPE TABLE OF /DBE/TASK_COM_RFC,
*      ET_TASKSCH_RFC   TYPE TABLE OF /DBE/TASKSCH_COM_RFC,
*      ET_VBAP_RFC      TYPE TABLE OF /DBE/VBAP_COM_RFC,
*      ET_VBEP_RFC      TYPE TABLE OF /DBE/VBEP_COM_RFC,
*      ET_SPLHDR_RFC    TYPE TABLE OF /DBE/SPLHDR_COM_RFC,
*      ET_SPLIT_RFC     TYPE TABLE OF /DBE/SPLIT_COM_RFC,
*      ET_VBPA_RFC      TYPE TABLE OF /DBE/VBPA_COM_RFC,
*      ET_LTEXT_RFC     TYPE TABLE OF /DBE/LT_LTEXT_RFC,
*      ET_EXTENSION_OUT TYPE TABLE OF BAPIPAREX,
*      ET_RETURN        TYPE TABLE OF BAPIRET2,
*

**& -------------------------------------------------------------------------- *
*    CALL FUNCTION '/DBE/ORD_RFC_GETDETAIL'
*      EXPORTING
*        IV_VBELN         = ORDER_NUMBER
*      IMPORTING
*        ES_VBAK_RFC      = ES_VBAK_RFC
*      TABLES
*        ET_JOB_RFC       = ET_JOB_RFC
*        ET_TASK_RFC      = ET_TASK_RFC
*        ET_TASKSCH_RFC   = ET_TASKSCH_RFC
*        ET_VBAP_RFC      = ET_VBAP_RFC
*        ET_VBEP_RFC      = ET_VBEP_RFC
*        ET_SPLHDR_RFC    = ET_SPLHDR_RFC
*        ET_SPLIT_RFC     = ET_SPLIT_RFC
*        ET_VBPA_RFC      = ET_VBPA_RFC
*        ET_LTEXT_RFC     = ET_LTEXT_RFC
*        ET_EXTENSION_OUT = ET_EXTENSION_OUT
*        ET_RETURN        = ET_RETURN.

    DATA: LO_ORDER          TYPE REF TO /DBE/CL_ORDER,
          LT_CC_CONTAINER   TYPE ZXJST_TT_JOB_POST_REQ_CC,
          LS_DIALOG_CONTROL TYPE /DBE/OE_DIALOG_CONTROL.


    LS_DIALOG_CONTROL-DISPLAY_IF_LOCKED = ABAP_TRUE.
    CALL FUNCTION '/DBE/ORD_INT_ORDER_ENGINE_CALL'
      EXPORTING
        IV_EVENT          = /DBE/CL_ORDER_ENGINE=>C_ORD_GET
        IS_DIALOG_CONTROL = LS_DIALOG_CONTROL
        IV_VBELN          = ORDER_NUMBER
      CHANGING
        CO_ORDER          = LO_ORDER
      EXCEPTIONS
        ERROR_OCCURED     = 1
        OTHERS            = 2.

    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
              WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
    CREATE_FULL = 'X'.
*& -------------------------------------------------------------------------- *
*   Each Unique Job and its linked items (Parts/Operations) Represent a Customer Concern
*   we need to create a customer concern container based on that, Also for now we will ignore
*   service packages & service measures
    LT_CC_CONTAINER = COND #( WHEN CREATE_FULL = 'X' THEN
                              VALUE #( FOR JOB IN LO_ORDER->MT_JOB_COM
                              WHERE ( JOBNR <> '000000' ) " It should not be allowed to save an order with items assigned to job 0
                                (
                                  TITLE                          = CONDENSE( JOB-DESCR1 ) "
                                  TYPE                           = COND #(
                                                                           WHEN JOB-ZZ_CC_TYPE = '1' THEN 'UNASSIGNED'
                                                                           WHEN JOB-ZZ_CC_TYPE = '2' THEN 'MAINTENANCE'
                                                                           WHEN JOB-ZZ_CC_TYPE = '3' THEN 'COMPLAINT'
                                                                           WHEN JOB-ZZ_CC_TYPE = '4' THEN 'CUSTOMER_REQUEST'
                                                                         ) " VALID VALUES: UNASSIGNED, COMPLAINT, MAINTENANCE, CUSTOMER_REQUEST
                                  ORIGIN                         = 'DMS'                            "
                                  LAST_STATUS_ORIGIN             = 'DMS'                            "
                                  LAST_STATUS_COMMENT            = ''                               "
                                  DMS_EXTERNAL_ID                = CONDENSE( JOB-JOBNR )            "
                                  CONFIRMATION_STATUS            = 'OPEN'                           "
                                  CONFIRMATION_METHOD            = ''                               " SIGNATURE
                                  CUSTOMER_STATEMENT_NOTE        = ''                               "
                                  CAUSE                          = ''                               "
                                  REMEDY                         = ''                               "
                                  COMMENT                        = ''                               "
                                  CORRECTION                     = ''                               "
                                  DAMAGE_KEY_CODE                = ''                               "
                                  DAMAGE_KEY_DEFECT_TYPE_DESCRIP = ''                               "

*                                 Valid values: PARTS_NOT_AVAILABLE,PENDING_TIPS_CASE,MISSING_SOFTWARE_UPDATE,MISSING_WORKSHOP_CAPACITY,PENDING_FINANCIAL_CONFIRMATION_FROM_INSURANCE,PENDING_FINANCIAL_CONFIRMATION_FROM_CUSTOMER
*                                  VEHICLE_REPAIR_IS_BLOCKED_BY   = '' "

                                  WORK_ITEM_STATUS               = 'OPEN'                           " fixed
*                                  REPAIR_PAUSED                  = ''                          "
*                                  CERTIFIED_TECHNICIAN_GROUP     = ''               "
*                                  CERTIFIED_TECHNICIAN           = VALUE #(
*                                                                            IDENTIFICATION = 'D8LABIBA'
*                                                                            FIRST_NAME     = 'Adel'
*                                                                            LAST_NAME      = 'Labib'
*                                                                          )
                                  EXTERNAL_REFERENCES            = VALUE #(
*                                                                          ( ORIGIN = '' REFERENCE = '' )
                                                                          )
                                  ESKULAB_DECISION               = VALUE #(
*                                                                            AUTHORIZATION_NUMBER   = '945672'
*                                                                            VALID_TO_MILEAGE_UNIT  = 'KM'
*                                                                            VALID_TO_MILEAGE       = '846'
*                                                                            DAMAGE_POSITION_STATUS = '02'
*                                                                            VALID_TO_DATE          = '2014-02-07T14:58:48.723Z'
                                                                           )
                                  OPERATIONS                     = VALUE #( FOR ITEM IN LO_ORDER->MT_VBAP_COM
                                                                            WHERE ( JOBS = JOB-JOBNR AND JOBS <> '000000' AND ITCAT = 'P001' OR ITCAT = 'P008' )
                                                                            (
                                                                              ZM                      = COND #( WHEN ITEM-ITCAT = 'P008' THEN 'true' ELSE 'false' )  "
                                                                              ORIGIN                  = 'DMS'                                                        "
                                                                              DMS_ORIGIN              = 'CENTRAL'                                                    "
                                                                              LAST_DMS_PRICE_UPDATE   = ''                                                           "
                                                                              DMS_EXTERNAL_ID         = CONDENSE( ITEM-JOBS  )                                       "
                                                                              SEQUENCE_NUMBER         = CONDENSE( ITEM-POSNR )                                       "
                                                                              OPERATION_NUMBER        = CONDENSE( ITEM-POSNR )                                       "
                                                                              OPERATION_NUMBER_SHORT  = CONDENSE( ITEM-POSNR )                                       "
                                                                              DESCRIPTION             = ITEM-ARKTX                                                   "
                                                                              DESCRIPTION_EDITABLE    = 'true'                                                       "
*                                                                              COMMENT                 = 'Comment'                                                   "
                                                                              OPERATION_UNIT          = COND #( WHEN ITEM-VRKME <> 'H' THEN 'H' )                    "
                                                                              OPERATION_VALUE         = CONDENSE( CONV STRING( ITEM-NETWR ) )                        "
                                                                              PRICE_GROSS_VALUE       = CONDENSE( CONV STRING( ITEM-BRTWR ) )                        "
                                                                              PRICE_NET_VALUE         = CONDENSE( CONV STRING( ITEM-NETWR ) )                        "
                                                                              VALUE_EDITABLE          = 'true'                                                       "
                                                                              CREATED_BY_ROLE         = 'SERVICEADVISOR' " Valid values: SERVICEADVISOR, TECHNICIAN  "
                                                                              COMPLETED               = ''                                                           "
                                                                              REFUND                  = ''                                                           "
                                                                              INVOICE_CODE            = ''                                                           "
                                                                              EDIT_RESTRICTED         = 'NONE'                                                       "
                                                                              EDIT_RESTRICTED_COMMENT = ''                                                           "
                                                                              PRICE_NAME              = ''                                                           "
                                                                            )
                                                                          )
                                  PARTS                          = VALUE #( FOR ITEM IN LO_ORDER->MT_VBAP_COM
                                                                            WHERE ( JOBS = JOB-JOBNR AND JOBS <> '000000' AND ITCAT = 'P002' OR ITCAT = 'P009' )
                                                                            (
                                                                              ORIGIN                  = 'DMS'                                                        "
                                                                              DMS_ORIGIN              = 'CENTRAL'                                                    "
                                                                              DMS_EXTERNAL_ID         = CONDENSE( ITEM-JOBS )                                        "
                                                                              SEQUENCE_NUMBER         = CONDENSE( ITEM-POSNR )                                       "
                                                                              PART_NUMBER             = CONDENSE( ITEM-ITOBJID )                                     "
                                                                              PART                    = VALUE #( )                                                   "
                                                                              DESCRIPTION             = CONDENSE( CONV STRING( ITEM-ARKTX ) )                        "
                                                                              NAME                    = CONDENSE( CONV STRING( ITEM-ARKTX ) )                        "
                                                                              QUANTITY                = CONDENSE( CONV STRING( ITEM-ZMENG ) )                        "
                                                                              PRICE_NET_VALUE         = CONDENSE( CONV STRING( ITEM-NETWR ) )                        "
                                                                              PRICE_GROSS_VALUE       = CONDENSE( CONV STRING( ITEM-BRTWR ) )                        "
                                                                              EDIT_RESTRICTED         = 'NONE'                                                       "
                                                                              EDIT_RESTRICTED_COMMENT = ''                                                           "
                                                                              FAULT_LOCATIONS         = VALUE #( ( ) )                                               "
                                                                              AVAILABILITY_LEVEL      = 'AVAILABLE_IMMEDIATELY' " Valid values: AVAILABLE_IMMEDIATELY, AVAILABLE_IN_1_TO_2_DAYS, NOT_AVAILABLE, NOT_AVAILABLE_DUE_TO_ERROR
                                                                              AVAILABILITY_DATE       = ''                                                           "
                                                                              LAST_DMS_PRICE_UPDATE   = ''                                                           "
                                                                              CREATED_BY_ROLE         = 'SERVICEADVISOR'                                             " VALID VALUES: SERVICEADVISOR, TECHNICIAN
                                                                              PRICE_NAME              = ''                                                           "
                                                                              DAMAGE_CAUSING_PART     = ''                                                           "
                                                                              CRITICAL                = 'true'                                                       "
                                                                              REFUND                  = COND #( WHEN ITEM-/DBE/BACKLOG = 'X' THEN 'true' )           "
                                                                              COMPLETED               = ''                                                           "
                                                                              INVOICE_CODE            = ''                                                           "
                                                                            )
                                                                          )
*                                  SERVICE_PACKAGES               = VALUE #(
*                                                                            (
*                                                                              NUMBER                      = '' "
*                                                                              SEQUENCE_NUMBER             = '' "
*                                                                              ORIGIN                      = '' "
*                                                                              DMS_ORIGIN                  = '' "
*                                                                              DMS_EXTERNAL_ID             = '' "
*                                                                              DESCRIPTION                 = '' "
*                                                                              INVOICE_CODE                = '' "
*                                                                              REFUND                      = '' "
*                                                                              COMPLETED                   = '' "
*                                                                              META_PACKAGE_ID             = '' "
*                                                                              EDIT_RESTRICTED             = '' "
*                                                                              EDIT_RESTRICTED_COMMENT     = '' "
*                                                                              SPPS_GROUP_PRICE_NAME       = '' "
*                                                                              LAST_DMS_PRICE_UPDATE       = '' "
*                                                                              OPERATIONS                     = VALUE #( FOR ITEM IN ET_VBAP_RFC
*                                                                                                                          WHERE ( JOBS = JOB-JOBNR AND ITCAT = 'P001' OR ITCAT = 'P008' )
*                                                                                                                          (
*                                                                                                                            ZM                      = COND #( WHEN ITEM-ITCAT = 'P008' THEN 'true' ELSE 'false' ) "
*                                                                                                                            ORIGIN                  = 'DMS'                                                       "
*                                                                                                                            DMS_ORIGIN              = 'CENTRAL'                                                   "
*                                                                                                                            DMS_EXTERNAL_ID         = CONDENSE( ITEM-ITOBJID )                                    "
*                                                                                                                            SEQUENCE_NUMBER         = CONDENSE( ITEM-POSNR )                                      "
*                                                                                                                            OPERATION_NUMBER        = CONDENSE( ITEM-TASKNR )                                     "
*                                                                                                                            OPERATION_NUMBER_SHORT  = CONDENSE( ITEM-TASKNR )                                     "
*                                                                                                                            DESCRIPTION             = ITEM-ARKTX                                                  "
*                                                                                                                            DESCRIPTION_EDITABLE    = 'true'                                                      "
**                                                                                                                            COMMENT                 = 'Comment'                                                  "
*                                                                                                                            OPERATION_UNIT          = COND #( WHEN ITEM-VRKME <> 'H' THEN 'H' )                   "
*                                                                                                                            OPERATION_VALUE         = ITEM-NETWR                                                  "
*                                                                                                                            PRICE_GROSS_VALUE       = ITEM-BRTWR                                                  "
*                                                                                                                            PRICE_NET_VALUE         = ITEM-NETWR                                                  "
*                                                                                                                            VALUE_EDITABLE          = 'true'                                                      "
*                                                                                                                            CREATED_BY_ROLE         = 'SERVICEADVISOR' " Valid values: SERVICEADVISOR, TECHNICIAN "
*                                                                                                                            COMPLETED               = ''                                                          "
*                                                                                                                            REFUND                  = ''                                                          "
**                                                                                                                            INVOICE_CODE            = ''                                                         "
**                                                                                                                            EDIT_RESTRICTED         = ''                                                         "
**                                                                                                                            EDIT_RESTRICTED_COMMENT = ''                                                         "
**                                                                                                                            LAST_DMS_PRICE_UPDATE   = ''                                                         "
**                                                                                                                            PRICE_NAME              = ''                                                         "
*                                                                                                                          )
*                                                                                                                        )
*                                                                                PARTS                          = VALUE #( FOR ITEM IN ET_VBAP_RFC
*                                                                                                                          WHERE ( JOBS = JOB-JOBNR AND ITCAT = 'P002' OR ITCAT = 'P009' )
*                                                                                                                          (
*                                                                                                                            ORIGIN                  = 'DMS'                    "
*                                                                                                                            DMS_ORIGIN              = 'CENTRAL'                "
*                                                                                                                            DMS_EXTERNAL_ID         = CONDENSE( ITEM-ITOBJID ) "
*                                                                                                                            SEQUENCE_NUMBER         = CONDENSE( ITEM-POSNR )   "
*                                                                                                                            PART                    = VALUE #(
*                                                                                                                                                                ES1 = '' ES2 = '' NUMBER = CONDENSE( ITEM-ITOBJID )
*                                                                                                                                                             )
*                                                                                                                            DESCRIPTION             = ITEM-ARKTX               "
*                                                                                                                            NAME                    = ITEM-ARKTX               "
*
*                                                                                                                            QUANTITY                = ITEM-ZMENG               "
*                                                                                                                            PRICE_NET_VALUE         = ITEM-NETWR               "
*                                                                                                                            PRICE_GROSS_VALUE       = ITEM-BRTWR               "
**                                                                                                                            EDIT_RESTRICTED         = ''                      "
**                                                                                                                            EDIT_RESTRICTED_COMMENT = ''                      "
**                                                                                                                            FAULT_LOCATIONS         = VALUE #( ( ) )          "
**                                                                                                                            AVAILABILITY_LEVEL      = 'AVAILABLE_IMMEDIATELY' " Valid values: AVAILABLE_IMMEDIATELY, AVAILABLE_IN_1_TO_2_DAYS,
*                                                                                                                                                        NOT_AVAILABLE, NOT_AVAILABLE_DUE_TO_ERROR
**                                                                                                                            LAST_DMS_PRICE_UPDATE   = ''                      "
**                                                                                                                            CREATED_BY_ROLE         = 'SERVICEADVISOR'        "
**                                                                                                                            PRICE_NAME              = ''                      "
*                                                                                                                            DAMAGE_CAUSING_PART     = ''                       "
*                                                                                                                            CRITICAL                = 'true'                   "
*                                                                                                                            REFUND                  = COND #( WHEN ITEM-/DBE/BACKLOG = 'X' THEN 'true' ) "
**                                                                                                                            COMPLETED               = ''                      "
**                                                                                                                            INVOICE_CODE            = ''                      "
**                                                                                                                            AVAILABILITY_DATE       = ''                      "
*                                                                                                                          )
*                                                                                                                        )
*                                                                              PRICE_TYPE                  = '' "
*                                                                              PRICES                      = VALUE #(
*                                                                                                                     SPPS_NET_VALUE                 = ''
*                                                                                                                     SPPS_GROSS_VALUE               = ''
*                                                                                                                     DMS_NET_VALUE                  = ''
*                                                                                                                     DMS_GROSS_VALUE                = ''
*                                                                                                                     SERVICE_MANAGEMENT_GROSS_VALUE = ''
*                                                                                                                   )
*                                                                              USER_FRIENDLY_TEXT          = '' "
*                                                                              USER_FRIENDLY_TEXT_LANGUAGE = '' "
*                                                                            )
*                                                                          )
                                )
                              )
                            ).
*& -------------------------------------------------------------------------- *
    IF SY-UNAME = 'AHMED.NASR'.
      BREAK-POINT.
    ENDIF.
*& -------------------------------------------------------------------------- *
    IF LO_ORDER->MS_VBAK_COM-VHVIN IS NOT INITIAL OR
       LO_ORDER->MS_VBAK_COM-LICPL IS NOT INITIAL.
      ORDER_REQUEST_BODY = VALUE #(
                                    LICENSE_PLATE_NUMBER       = COND #( WHEN LO_ORDER->MS_VBAK_COM-VHVIN IS INITIAL THEN CONDENSE(  LO_ORDER->MS_VBAK_COM-LICPL ) )
                                    INITIATOR                  = 'DMS' " MEANS CREATED BY SAP VSS
                                    DISTANCE_UNIT              = 'KM' "
                                    FIN_OR_VIN                 = COND #( WHEN LO_ORDER->MS_VBAK_COM-LICPL IS INITIAL THEN CONDENSE( LO_ORDER->MS_VBAK_COM-VHVIN ) ) "
                                    GROSS_NET_INDICATOR        = 'GROSS' "
                                    OFFER_PRICE_LOCKED         = 'false' "
                                    AUTOMATIC_TRANSFER         = 'false' "
                                    CURRENCY                   = LO_ORDER->MS_VBAK_COM-WAERK "
                                    STATE                      = 'ACCEPTANCE_DATE_PENDING' "
                                    EXTERNAL_REFERENCES        = VALUE #(
                                                                         ( )
                                                                        )
                                    CERTIFIED_SERVICE_ADVISOR  = VALUE #( IDENTIFICATION = '' FIRST_NAME = '' LAST_NAME = '' )
                                    CERTIFIED_TECHNICIAN       = VALUE #( IDENTIFICATION = '' FIRST_NAME = '' LAST_NAME = '' )
                                    CERTIFIED_TECHNICIAN_GROUP = ''
                                    ME_CONNECT_STATE           = 'NONE'
                                    ORDER                      = GET_VSS_ORDER_HEADER( ORDER_NUMBER = ORDER_NUMBER )
                                    CUSTOMER                   = GET_VSS_ORDER_CUSTOMER_INFO( CUSTOMER_NUMBER = LO_ORDER->MS_VBAK_COM-PARTNER )
                                    BASIC_AND_MAINTENANCE_DATA = GET_VSS_ORDER_BAM( ORDER_NUMBER = ORDER_NUMBER )
                                    VEHICLE                    = GET_VSS_ORDER_VEHICLE( ORDER_NUMBER = ORDER_NUMBER )
                                    CUSTOMER_CONCERNS          = COND #( WHEN CREATE_FULL = 'X' THEN LT_CC_CONTAINER )
      ).
    ELSE.
    ENDIF.

*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD GET_V2_ARCHIVED_JOBS.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,

          R_JSON                  TYPE STRING,
          EV_TOKEN_TYPE           TYPE STRING,
          EV_ACCESS_TOKEN         TYPE STRING,

          LV_CONTENT_LENGTH_VALUE TYPE I,
          LV_CODE                 TYPE I,
          LV_REASON               TYPE STRING.
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).

    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER       = SERVER
                                                                             API_RESOURCE = 'JOBS'
                                                                             CRUD_TYPE    = 'GET'
                                                                             BY_ID        = ''
                                                                             ACTION       = 'ARCHIVED' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER       = SERVER
                                                                API_RESOURCE = 'JOBS'
                                                                CRUD_TYPE    = 'GET'
                                                                BY_ID        = ''
                                                                ACTION       = 'ARCHIVED' ]
                                )
        IT_PARAMETERS   = VALUE #(  BASE IT_PARAMETERS
                                   ( NAME = '' VALUE = '' )
                                 )
        IV_TOKEN        = EV_ACCESS_TOKEN
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).
*& -------------------------------------------------------------------------- *
*    LIF_HTTP_CLIENT->REQUEST->SET_FORM_FIELDS(
*      FIELDS = VALUE #(
*                        ( NAME = 'subOutletId'   VALUE = 'GS0003430' )
*     )
*    ).

    LIF_HTTP_CLIENT->REQUEST->IF_HTTP_ENTITY~SET_FORMFIELD_ENCODING(
      EXPORTING
        FORMFIELD_ENCODING = CL_HTTP_REQUEST=>IF_HTTP_ENTITY~CO_FORMFIELD_ENCODING_ENCODED
    ).
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
    IF SY-UNAME = 'AHMED.NASR'.
      BREAK-POINT.
    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_SUCCESS ).

*         HTTP Code 200! Success!
        MESSAGE S000(ZXJS).
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 500! Server Error!
*          MESSAGE E002(ZXJS).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
    DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

    REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

    LO_DATABASE->LOG_API_CALL(
      IV_LOG = VALUE #(
                        COMPANY_CODE       = COMPANY_CODE
                        SERVER             = SERVER
                        LOG_DATE           = SY-DATUM
                        LOG_TIME           = SY-UZEIT
                        LOG_LEVEL          = COND #( WHEN LV_CODE_S+0(1) = '2' THEN 'INFO'
                                                     WHEN LV_CODE_S+0(1) = '4' OR LV_CODE_S+0(1) = '5' THEN 'ERROR'
                                                   )
                        HTTP_METHOD        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_method' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_method' ]-VALUE )
                        REQUEST_URI        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ]    ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE )
                        SERVICE_NAME       = LV_URL
                        REQUEST_HEADERS    = /UI2/CL_JSON=>SERIALIZE( DATA = LT_HEADERFIELDS PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_PARAMETERS = /UI2/CL_JSON=>SERIALIZE( DATA = LT_FORMFIELDS   PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_BODY       = LIF_HTTP_CLIENT->REQUEST->GET_CDATA( )
                        RESPONSE_BODY      = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                        STATUS_CODE        = LV_CODE
                        LOG_TIMESTAMP      = XCO_CP=>SY->MOMENT( XCO_CP_TIME=>TIME_ZONE->USER )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE
                        CREATED_BY         = SY-UNAME
                    )
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
*    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD GET_VSS_ORDER_BAM.
*& -------------------------------------------------------------------------- *
*&  Date:  10.04.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*&
*& -------------------------------------------------------------------------- *
    DATA:
      ES_VBAK_RFC      TYPE /DBE/VBAK_COM_RFC,
      ET_JOB_RFC       TYPE TABLE OF /DBE/JOB_COM_RFC,
      ET_TASK_RFC      TYPE TABLE OF /DBE/TASK_COM_RFC,
      ET_TASKSCH_RFC   TYPE TABLE OF /DBE/TASKSCH_COM_RFC,
      ET_VBAP_RFC      TYPE TABLE OF /DBE/VBAP_COM_RFC,
      ET_VBEP_RFC      TYPE TABLE OF /DBE/VBEP_COM_RFC,
      ET_SPLHDR_RFC    TYPE TABLE OF /DBE/SPLHDR_COM_RFC,
      ET_SPLIT_RFC     TYPE TABLE OF /DBE/SPLIT_COM_RFC,
      ET_VBPA_RFC      TYPE TABLE OF /DBE/VBPA_COM_RFC,
      ET_LTEXT_RFC     TYPE TABLE OF /DBE/LT_LTEXT_RFC,
      ET_EXTENSION_OUT TYPE TABLE OF BAPIPAREX,
      ET_RETURN        TYPE TABLE OF BAPIRET2.
*& -------------------------------------------------------------------------- *
    IF ORDER IS NOT BOUND AND ORDER_NUMBER IS NOT INITIAL.
      CALL FUNCTION '/DBE/ORD_RFC_GETDETAIL'
        EXPORTING
          IV_VBELN         = ORDER_NUMBER
        IMPORTING
          ES_VBAK_RFC      = ES_VBAK_RFC
        TABLES
          ET_JOB_RFC       = ET_JOB_RFC
          ET_TASK_RFC      = ET_TASK_RFC
          ET_TASKSCH_RFC   = ET_TASKSCH_RFC
          ET_VBAP_RFC      = ET_VBAP_RFC
          ET_VBEP_RFC      = ET_VBEP_RFC
          ET_SPLHDR_RFC    = ET_SPLHDR_RFC
          ET_SPLIT_RFC     = ET_SPLIT_RFC
          ET_VBPA_RFC      = ET_VBPA_RFC
          ET_LTEXT_RFC     = ET_LTEXT_RFC
          ET_EXTENSION_OUT = ET_EXTENSION_OUT
          ET_RETURN        = ET_RETURN.
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
      ORDER_BAM_REQUEST_BODY = VALUE #(
                                        ACCEPTANCE_PERFORMED_AT_VEHICL = SWITCH #( ES_VBAK_RFC-HSTAT
                                                                                   WHEN 'H030' OR
                                                                                        'H031' OR
                                                                                        'H035' OR
                                                                                        'H050' OR
                                                                                        'H060' OR
                                                                                        'H070' OR
                                                                                        'H080' OR
                                                                                        'H090'
                                                                                   THEN 'true'
                                                                                   ELSE 'false'
                                        )
                                        CAPACITY                       = '' " no
                                        DISTANCE_TO_SERVICE_VALUE_IN_M = '' " no
                                        DSB_DOCU_STATE                 = 'NOT_DONE'
                                        FOOTNOTE                       = '' " no
                                        FOOTNOTE_LANGUAGE              = '' " no
                                        FUEL_INDICATOR_VALUE           = '' " no
                                        MAINTENANCE_DELETED            = 'false'
                                        ODOMETER_SOURCE                = 'DMS'
                                        ODOMETER                       = VALUE #(
                                                                                  UNIT  = ES_VBAK_RFC-MILEAGE_UOM
                                                                                  VALUE = ES_VBAK_RFC-MILEAGE
*                                                                                VALUE = CONDENSE( CONV STRING( ES_VBAK_RFC-MILEAGE ) )
                                                                                )
                                        ODOMETER_VALUE_IN_METERS       = ES_VBAK_RFC-MILEAGE * 1000
*                                      ODOMETER_VALUE_IN_METERS       = CONDENSE( CONV STRING( ES_VBAK_RFC-MILEAGE * 1000 ) )
                                        OPERATING_TIME_VALUE_IN_HOURS  = '' " no
                                        PLUS_PACKAGE_SELECTED          = '' " no
                                        PREVIOUS_MILEAGE_IN_METERS     = '' " no
                                        PREVIOUS_SERVICE_BMILEAGE_IN_M = '' " no
                                        PREVIOUS_SERVICE_DATE          = '' " no
                                        SERVICE_CODE                   = '' " no
                                        SERVICE_EXTENT                 = '' " no
                                        START_RANGE_IN_KM              = '' " no
                                        START_RANGE_IN_MILES           = '' " no
                                        TIME_TO_SERVICE_VALUE_IN_DAYS  = '' " no
                                        VISCOSITY                      = '' " no
                                        VISCOSITY_MANUAL_ENTERED       = '' " no
                                        WORKSHOP_CODE                  = '' " no
     ).
    ELSEIF ORDER IS BOUND.
      ORDER_BAM_REQUEST_BODY = VALUE #(
                                        ACCEPTANCE_PERFORMED_AT_VEHICL = SWITCH #( ORDER->MS_VBAK_COM-HSTAT
                                                                                   WHEN 'H030' OR
                                                                                        'H031' OR
                                                                                        'H035' OR
                                                                                        'H050' OR
                                                                                        'H060' OR
                                                                                        'H070' OR
                                                                                        'H080' OR
                                                                                        'H090'
                                                                                   THEN 'true'
                                                                                   ELSE 'false'
                                        )
                                        CAPACITY                       = '' " no
                                        DISTANCE_TO_SERVICE_VALUE_IN_M = '' " no
                                        DSB_DOCU_STATE                 = 'NOT_DONE'
                                        FOOTNOTE                       = '' " no
                                        FOOTNOTE_LANGUAGE              = '' " no
                                        FUEL_INDICATOR_VALUE           = '' " no
                                        MAINTENANCE_DELETED            = 'false'
                                        ODOMETER_SOURCE                = 'DMS'
                                        ODOMETER                       = VALUE #(
                                                                                  UNIT  = ORDER->MS_VBAK_COM-MILEAGE_UOM
                                                                                  VALUE = ORDER->MS_VBAK_COM-MILEAGE
                                                                                )
                                        ODOMETER_VALUE_IN_METERS       = ORDER->MS_VBAK_COM-MILEAGE * 1000
                                        OPERATING_TIME_VALUE_IN_HOURS  = '' " no
                                        PLUS_PACKAGE_SELECTED          = '' " no
                                        PREVIOUS_MILEAGE_IN_METERS     = '' " no
                                        PREVIOUS_SERVICE_BMILEAGE_IN_M = '' " no
                                        PREVIOUS_SERVICE_DATE          = '' " no
                                        SERVICE_CODE                   = '' " no
                                        SERVICE_EXTENT                 = '' " no
                                        START_RANGE_IN_KM              = '' " no
                                        START_RANGE_IN_MILES           = '' " no
                                        TIME_TO_SERVICE_VALUE_IN_DAYS  = '' " no
                                        VISCOSITY                      = '' " no
                                        VISCOSITY_MANUAL_ENTERED       = '' " no
                                        WORKSHOP_CODE                  = '' " no
     ).

    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD GET_VSS_ORDER_CUSTOMER_INFO.
*& -------------------------------------------------------------------------- *
*&  Date:  10.04.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*&
*& -------------------------------------------------------------------------- *
    SELECT SINGLE
      FROM BUT000
      LEFT OUTER JOIN BUT020          ON BUT020~PARTNER           = BUT000~PARTNER
      LEFT OUTER JOIN I_CONTACTPERSON ON I_CONTACTPERSON~CUSTOMER = BUT000~PARTNER
      LEFT OUTER JOIN KNB1            ON KNB1~KUNNR               = BUT000~PARTNER
      LEFT OUTER JOIN T001            ON KNB1~BUKRS               = T001~BUKRS
      LEFT OUTER JOIN TSAD3T          ON TSAD3T~TITLE             = BUT000~TITLE AND TSAD3T~LANGU = 'E'
      LEFT OUTER JOIN ADRC            ON ADRC~ADDRNUMBER          = BUT020~ADDRNUMBER
      LEFT OUTER JOIN ADR2            AS TEL ON TEL~ADDRNUMBER    = BUT020~ADDRNUMBER AND TEL~R3_USER = '1'
      LEFT OUTER JOIN ADR2            AS MOB ON MOB~ADDRNUMBER    = BUT020~ADDRNUMBER AND MOB~R3_USER = '3'
      LEFT OUTER JOIN ADR3            ON ADR3~ADDRNUMBER          = BUT020~ADDRNUMBER
      LEFT OUTER JOIN ADR6            ON ADR6~ADDRNUMBER          = BUT020~ADDRNUMBER
    FIELDS
           'DMS'                                                         AS ID_SOURCE,
           LTRIM( BUT000~PARTNER, '0' )                                  AS UC_ID,
           LTRIM( BUT000~PARTNER, '0' )                                  AS NUMBER,
           TSAD3T~TITLE_MEDI                                             AS SALUTATION,
           TSAD3T~TITLE_MEDI                                             AS TITLE,
           BUT000~NAME_FIRST                                             AS FIRST_NAME,
           BUT000~NAME_LAST                                              AS LAST_NAME,
           TEL~TEL_NUMBER                                                AS PHONE,
           ADR6~SMTP_ADDR                                                AS EMAIL,

           ADRC~STREET      && ' ' &&
*           ADRC~STR_SUPPL1  && ' ' &&
*           ADRC~STR_SUPPL2  && ' ' &&
*           ADRC~STR_SUPPL3  && ' ' &&
           ADRC~LOCATION    && ' ' &&
           ADRC~BUILDING    && ' ' &&
           ADRC~FLOOR       &&
           ADRC~ROOMNUMBER                                               AS PRIVATE_CUSTOMER_ADDRESS,
*                                                                         AS BUSINESS_CUSTOMER_ADDRESS,
*                                                                         AS COMPANY_PREFERENCES,
*           T001~BUTXT                                                    AS COMPANY_NAME,
*           TEL~TEL_NUMBER                                                AS COMPANY_PHONE,
*           ADR6~SMTP_ADDR                                                AS COMPANY_EMAIL,
*           ADR3~FAX_NUMBER                                               AS COMPANY_FAX,
           I_CONTACTPERSON~FIRSTNAME && '  ' && I_CONTACTPERSON~LASTNAME AS COMPANY_CONTACT_PERSON,
*                                                                         AS MOBILE_SERVICE_ADDRESS,
           'true'                                                        AS RECALL,
*                                                                         AS RECALL_NOTE,

*                                                                         AS WAITING,
*                                                                         AS WAITING_NOTE,

           'Customer Peferences'                                         AS PREFERENCES,
           'Customer Comments'                                           AS COMMENTS,
           CONCAT( BUT000~NAME_FIRST, CONCAT( ' ', BUT000~NAME_LAST ) )  AS VEHICLE_PICKUP_PERSON
*                                                                          AS HAS_SERVICE_SELECT_CONTRACT

     WHERE BUT000~PARTNER = @CUSTOMER_NUMBER
      INTO CORRESPONDING FIELDS OF @CUSTOMER_INFO.
*& -------------------------------------------------------------------------- *
    IF ORDER IS BOUND.
      CASE ORDER->MS_VBAK_COM-CUST_WAITING.
          WHEN ABAP_TRUE.
          CUSTOMER_INFO-WAITING = 'true'.
          WHEN ABAP_FALSE.
          CUSTOMER_INFO-WAITING = 'false'.
      ENDCASE.
    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD GET_VSS_ORDER_HEADER.
*& -------------------------------------------------------------------------- *
*&  Date:  10.04.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*&
*& -------------------------------------------------------------------------- *
    DATA:
      ES_VBAK_RFC      TYPE /DBE/VBAK_COM_RFC,
      ET_JOB_RFC       TYPE TABLE OF /DBE/JOB_COM_RFC,
      ET_TASK_RFC      TYPE TABLE OF /DBE/TASK_COM_RFC,
      ET_TASKSCH_RFC   TYPE TABLE OF /DBE/TASKSCH_COM_RFC,
      ET_VBAP_RFC      TYPE TABLE OF /DBE/VBAP_COM_RFC,
      ET_VBEP_RFC      TYPE TABLE OF /DBE/VBEP_COM_RFC,
      ET_SPLHDR_RFC    TYPE TABLE OF /DBE/SPLHDR_COM_RFC,
      ET_SPLIT_RFC     TYPE TABLE OF /DBE/SPLIT_COM_RFC,
      ET_VBPA_RFC      TYPE TABLE OF /DBE/VBPA_COM_RFC,
      ET_LTEXT_RFC     TYPE TABLE OF /DBE/LT_LTEXT_RFC,
      ET_EXTENSION_OUT TYPE TABLE OF BAPIPAREX,
      ET_RETURN        TYPE TABLE OF BAPIRET2.
*& -------------------------------------------------------------------------- *
    IF ORDER IS NOT BOUND AND ORDER_NUMBER IS NOT INITIAL.
      CALL FUNCTION '/DBE/ORD_RFC_GETDETAIL'
        EXPORTING
          IV_VBELN         = ORDER_NUMBER
        IMPORTING
          ES_VBAK_RFC      = ES_VBAK_RFC
        TABLES
          ET_JOB_RFC       = ET_JOB_RFC
          ET_TASK_RFC      = ET_TASK_RFC
          ET_TASKSCH_RFC   = ET_TASKSCH_RFC
          ET_VBAP_RFC      = ET_VBAP_RFC
          ET_VBEP_RFC      = ET_VBEP_RFC
          ET_SPLHDR_RFC    = ET_SPLHDR_RFC
          ET_SPLIT_RFC     = ET_SPLIT_RFC
          ET_VBPA_RFC      = ET_VBPA_RFC
          ET_LTEXT_RFC     = ET_LTEXT_RFC
          ET_EXTENSION_OUT = ET_EXTENSION_OUT
          ET_RETURN        = ET_RETURN.
*& -------------------------------------------------------------------------- *
      IF ES_VBAK_RFC-VISIT_START_DATE IS NOT INITIAL.
        DATA(ACCEPTANCE_DATE_TS)   = XCO_CP_TIME=>MOMENT( IV_YEAR   = ES_VBAK_RFC-VISIT_START_DATE(4)
                                                          IV_MONTH  = ES_VBAK_RFC-VISIT_START_DATE+4(2)
                                                          IV_DAY    = ES_VBAK_RFC-VISIT_START_DATE+6(2)
                                                          IV_HOUR   = ES_VBAK_RFC-VISIT_START_TIME(2)
                                                          IV_MINUTE = ES_VBAK_RFC-VISIT_START_TIME+2(2)
                                                          IV_SECOND = ES_VBAK_RFC-VISIT_START_TIME+4(2)
                                                        )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE.
      ELSE.
        ACCEPTANCE_DATE_TS         = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }|.
      ENDIF.

      IF ES_VBAK_RFC-VISIT_END_DATE IS NOT INITIAL.
        DATA(DELIVERY_DATE_TS)     = XCO_CP_TIME=>MOMENT( IV_YEAR   = ES_VBAK_RFC-VISIT_END_DATE(4)
                                                          IV_MONTH  = ES_VBAK_RFC-VISIT_END_DATE+4(2)
                                                          IV_DAY    = ES_VBAK_RFC-VISIT_END_DATE+6(2)
                                                          IV_HOUR   = ES_VBAK_RFC-VISIT_END_TIME(2)
                                                          IV_MINUTE = ES_VBAK_RFC-VISIT_END_TIME+2(2)
                                                          IV_SECOND = ES_VBAK_RFC-VISIT_END_TIME+4(2)
                                                        )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE.
      ELSE.
        DELIVERY_DATE_TS           = |{ XCO_CP=>SY->MOMENT( )->ADD( IV_DAY         = 1
                                                                    IO_CALCULATION = XCO_CP_TIME=>DATE_CALCULATION->ULTIMO
                                                                  )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }|.
      ENDIF.

      ORDER_REQUEST_BODY = VALUE #(
                                    ORDER_ID                 = |{ ORDER_NUMBER ALPHA = OUT }|

*                                   The planned date and time, the customer can get back his car. The value must be after the acceptance date.
*                                   If an acceptance date is provided but not the delivery date, the delivery date is calculated from the acceptance date + 24h
                                    DELIVERY_DATE            = COND #( WHEN DELIVERY_DATE_TS IS NOT INITIAL
                                                                       THEN |{ DELIVERY_DATE_TS }Z| )     " order drop off date

                                    ACCEPTANCE_DATE          = COND #( WHEN ACCEPTANCE_DATE_TS IS NOT INITIAL
                                                                       THEN |{ ACCEPTANCE_DATE_TS }Z| )   " date when order released --> H030
*                                   WORK_COMPLETED_DATE      = |{ ORDER->MS_VBAK_COM- }| " date when order teco --> H050

                                    RECEPTION_COMPLETED_DATE = ''  " no
                                    VEHICLE_HANDOVER_DATE    = ''  " no
                                    DATES_TRANSFERRED_TO_DMS = ''  " no

*                                   based on a custom mapping table we fetch the value
                                    RECEPTION_TYPE           = ''  " Valid values: RECEPTION_WITH_ADVISOR,WALK_IN,DROP_KEYS,PICKUP_RETURN,DROPOFF,MOBILE_SERVICE,D,N

                                    PAYMENT_METHOD           = ''  " Currently No payment methods are stored in the XENTRY Order operating settings
                                    COST_LIMIT               = COND #( WHEN ORDER->MS_VBAK_COM-PRICE_LIMIT IS NOT INITIAL THEN CONDENSE( CONV STRING( ORDER->MS_VBAK_COM-PRICE_LIMIT ) ) ) " no
                                    COST_ESTIMATE            = ''  " no
                                    COST_ESTIMATE_MARKER     = ''  " no
                                    COST_ESTIMATE_NOTE       = ''  " no
                                    COMPANY_PAYMENT_METHOD   = ''  " no
                                    DMS_ORDER_INFORMATION    = ''  " no
                                    COURTESY_MOBILITY_MARKER = ''  " no
                                    COURTESY_MOBILITY_NOTE   = ''  " no
      ).
    ELSEIF ORDER IS BOUND.

      IF ORDER->MS_VBAK_COM-VISIT_START_DATE IS NOT INITIAL.
        ACCEPTANCE_DATE_TS     = |{ XCO_CP_TIME=>MOMENT( IV_YEAR   = ORDER->MS_VBAK_COM-VISIT_START_DATE(4)
                                                         IV_MONTH  = ORDER->MS_VBAK_COM-VISIT_START_DATE+4(2)
                                                         IV_DAY    = ORDER->MS_VBAK_COM-VISIT_START_DATE+6(2)
                                                         IV_HOUR   = ORDER->MS_VBAK_COM-VISIT_START_TIME(2)
                                                         IV_MINUTE = ORDER->MS_VBAK_COM-VISIT_START_TIME+2(2)
                                                         IV_SECOND = ORDER->MS_VBAK_COM-VISIT_START_TIME+4(2)
                                                       )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }|.
      ELSEIF ORDER->MS_VBAK_COM-VISIT_END_DATE IS NOT INITIAL AND ORDER->MS_VBAK_COM-VISIT_START_DATE IS INITIAL.
        ACCEPTANCE_DATE_TS         = 'null'.
      ELSE.
        ACCEPTANCE_DATE_TS         = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }|.
*         Fill up order header detail
        ORDER->MS_HEADER_DETAIL = VALUE #( BASE ORDER->MS_VBAK_COM
                                              CHGND             = 'U'
                                              SLCTD             = 'X'
                                              VISIT_START_DATE  = COND #( WHEN ORDER->MS_VBAK_COM-VISIT_START_DATE IS INITIAL
                                                                          THEN |{ XCO_CP=>SY->MOMENT( )->DATE->AS( IO_FORMAT = XCO_CP_TIME=>FORMAT->ABAP )->VALUE }|
                                                                        )
                                              VISIT_START_TIME  = COND #( WHEN ORDER->MS_VBAK_COM-VISIT_START_DATE IS INITIAL
                                                                          THEN |{ XCO_CP=>SY->MOMENT( )->TIME->AS( IO_FORMAT = XCO_CP_TIME=>FORMAT->ABAP )->VALUE }|
                                                                        )
        ).
        ORDER->HEADER_CHANGE( ).
      ENDIF.

      IF ORDER->MS_VBAK_COM-VISIT_END_DATE IS NOT INITIAL.
        DELIVERY_DATE_TS       = |{ XCO_CP_TIME=>MOMENT( IV_YEAR   = ORDER->MS_VBAK_COM-VISIT_END_DATE(4)
                                                         IV_MONTH  = ORDER->MS_VBAK_COM-VISIT_END_DATE+4(2)
                                                         IV_DAY    = ORDER->MS_VBAK_COM-VISIT_END_DATE+6(2)
                                                         IV_HOUR   = ORDER->MS_VBAK_COM-VISIT_END_TIME(2)
                                                         IV_MINUTE = ORDER->MS_VBAK_COM-VISIT_END_TIME+2(2)
                                                         IV_SECOND = ORDER->MS_VBAK_COM-VISIT_END_TIME+4(2)
                                                       )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }|.

      ELSEIF ORDER->MS_VBAK_COM-VISIT_START_DATE IS NOT INITIAL AND ORDER->MS_VBAK_COM-VISIT_END_DATE IS INITIAL.

        DELIVERY_DATE_TS       = 'null'.
*
*        DELIVERY_DATE_TS     = XCO_CP_TIME=>MOMENT( IV_YEAR   = ORDER->MS_VBAK_COM-VISIT_START_DATE(4)
*                                                    IV_MONTH  = ORDER->MS_VBAK_COM-VISIT_START_DATE+4(2)
*                                                    IV_DAY    = ORDER->MS_VBAK_COM-VISIT_START_DATE+6(2)
*                                                    IV_HOUR   = ORDER->MS_VBAK_COM-VISIT_START_TIME(2)
*                                                    IV_MINUTE = ORDER->MS_VBAK_COM-VISIT_START_TIME+2(2)
*                                                    IV_SECOND = ORDER->MS_VBAK_COM-VISIT_START_TIME+4(2)
*                                                  )->ADD( IV_DAY         = 1
*                                                          IO_CALCULATION = XCO_CP_TIME=>DATE_CALCULATION->ULTIMO
*                                                        )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE.
*
**         Fill up order header detail
*        ORDER->MS_HEADER_DETAIL = VALUE #( BASE ORDER->MS_VBAK_COM
*                                              CHGND             = 'U'
*                                              SLCTD             = 'X'
*                                              VISIT_END_DATE    = COND #( WHEN ORDER->MS_VBAK_COM-VISIT_END_DATE IS INITIAL
*                                                                          THEN XCO_CP_TIME=>MOMENT( IV_YEAR   = ORDER->MS_VBAK_COM-VISIT_START_DATE(4)
*                                                                                                    IV_MONTH  = ORDER->MS_VBAK_COM-VISIT_START_DATE+4(2)
*                                                                                                    IV_DAY    = ORDER->MS_VBAK_COM-VISIT_START_DATE+6(2)
*                                                                                                    IV_HOUR   = ORDER->MS_VBAK_COM-VISIT_START_TIME(2)
*                                                                                                    IV_MINUTE = ORDER->MS_VBAK_COM-VISIT_START_TIME+2(2)
*                                                                                                    IV_SECOND = ORDER->MS_VBAK_COM-VISIT_START_TIME+4(2)
*                                                                                                  )->ADD( IV_DAY         = 1
*                                                                                                          IO_CALCULATION = XCO_CP_TIME=>DATE_CALCULATION->ULTIMO
*                                                                                                        )->DATE->AS( IO_FORMAT = XCO_CP_TIME=>FORMAT->ABAP )->VALUE
*                                                                        )
*                                              VISIT_END_TIME    = COND #( WHEN ORDER->MS_VBAK_COM-VISIT_END_DATE IS INITIAL
*                                                                          THEN XCO_CP_TIME=>MOMENT( IV_YEAR   = ORDER->MS_VBAK_COM-VISIT_START_DATE(4)
*                                                                                                    IV_MONTH  = ORDER->MS_VBAK_COM-VISIT_START_DATE+4(2)
*                                                                                                    IV_DAY    = ORDER->MS_VBAK_COM-VISIT_START_DATE+6(2)
*                                                                                                    IV_HOUR   = ORDER->MS_VBAK_COM-VISIT_START_TIME(2)
*                                                                                                    IV_MINUTE = ORDER->MS_VBAK_COM-VISIT_START_TIME+2(2)
*                                                                                                    IV_SECOND = ORDER->MS_VBAK_COM-VISIT_START_TIME+4(2)
*                                                                                                  )->ADD( IV_DAY         = 1
*                                                                                                          IO_CALCULATION = XCO_CP_TIME=>DATE_CALCULATION->ULTIMO
*                                                                                                        )->TIME->AS( IO_FORMAT = XCO_CP_TIME=>FORMAT->ABAP )->VALUE
*                                                                        )
*        ).

      ELSE.
        DELIVERY_DATE_TS           = |{ XCO_CP=>SY->MOMENT( )->ADD( IV_DAY         = 1
                                                                    IO_CALCULATION = XCO_CP_TIME=>DATE_CALCULATION->ULTIMO
                                                                  )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }|.
*         Fill up order header detail
        ORDER->MS_HEADER_DETAIL = VALUE #( BASE ORDER->MS_VBAK_COM
                                              CHGND             = 'U'
                                              SLCTD             = 'X'
                                              VISIT_END_DATE    = COND #( WHEN ORDER->MS_VBAK_COM-VISIT_END_DATE IS INITIAL
                                                                          THEN |{ XCO_CP=>SY->MOMENT( )->ADD( IV_DAY         = 1
                                                                                                              IO_CALCULATION = XCO_CP_TIME=>DATE_CALCULATION->ULTIMO
                                                                                                            )->DATE->AS( IO_FORMAT = XCO_CP_TIME=>FORMAT->ABAP )->VALUE }|
                                                                        )
                                              VISIT_END_TIME    = COND #( WHEN ORDER->MS_VBAK_COM-VISIT_END_DATE IS INITIAL
                                                                          THEN |{ XCO_CP=>SY->MOMENT( )->ADD( IV_DAY         = 1
                                                                                                              IO_CALCULATION = XCO_CP_TIME=>DATE_CALCULATION->ULTIMO
                                                                                                            )->TIME->AS( IO_FORMAT = XCO_CP_TIME=>FORMAT->ABAP )->VALUE }|
                                                                        )
        ).
        ORDER->HEADER_CHANGE( ).
      ENDIF.

      ORDER_REQUEST_BODY = VALUE #(
                                    ORDER_ID                 = |{ ORDER->MS_VBAK_COM-VBELN ALPHA = OUT }|

                                    ACCEPTANCE_DATE          = COND #( WHEN ACCEPTANCE_DATE_TS IS NOT INITIAL                                                   AND
                                                                            ( ORDER->MS_VBAK_COM-VISIT_START_DATE <> ORDER->MS_VBAK_DB-VISIT_START_DATE   OR
                                                                              ORDER->MS_VBAK_COM-VISIT_START_TIME <> ORDER->MS_VBAK_DB-VISIT_START_TIME )
                                                                       THEN |{ ACCEPTANCE_DATE_TS }Z| )   " date when order released --> H030)   " date when order released --> H030

*                                   The planned date and time, the customer can get back his car. The value must be after the acceptance date.
*                                   If an acceptance date is provided but not the delivery date, the delivery date is calculated from the acceptance date + 24h
                                    DELIVERY_DATE            = COND #( WHEN DELIVERY_DATE_TS IS NOT INITIAL                                                 AND
                                                                            ( ORDER->MS_VBAK_COM-VISIT_END_DATE <> ORDER->MS_VBAK_DB-VISIT_END_DATE   OR
                                                                              ORDER->MS_VBAK_COM-VISIT_END_TIME <> ORDER->MS_VBAK_DB-VISIT_END_TIME )
                                                                       THEN |{ DELIVERY_DATE_TS }Z| )     " order drop off date

                                    " The timestamp, when the work on the vehicle was finished.
*                                   WORK_COMPLETED_DATE      = |{ ORDER->MS_VBAK_COM- }| " date when order teco --> H050

                                    " The timestamp when the vehicle starts being in the responsibility of the retailer. This can be the signature of the order or dropping the keys or other.
                                    RECEPTION_COMPLETED_DATE = ''  " no

                                    " The timestamp when the vehicle ends being in the responsibility of the retailer. This is when the vehicle is returned to the customer.
                                    VEHICLE_HANDOVER_DATE    = ''  " no

                                    " true if the [orderAcceptanceDate] and [orderDeliveryDate] have been transferred to the DMS automatically or manually by showing
                                    " the user a popup message to copy the dates. Default: null which is the same as false.
                                    DATES_TRANSFERRED_TO_DMS = ''  " no

*                                   " Information about the type of the service reception process, e.g. PICKUP_RETURN. Introduced with DMS Interface V1.4.
                                    " Valid values: RECEPTION_WITH_ADVISOR,WALK_IN,DROP_KEYS,PICKUP_RETURN,DROPOFF,MOBILE_SERVICE,D,N
                                    RECEPTION_TYPE           = ''

                                    " The private payment method of the order.
                                    " Currently No payment methods are stored in the XENTRY Order operating settings
                                    PAYMENT_METHOD           = ''

                                    " The company payment method of the order.
                                    COMPANY_PAYMENT_METHOD   = ''  " no

                                    " Cost limit given by the customer. Introduced with DMS Interface V1.4.
                                    COST_LIMIT               = COND #( WHEN ORDER->MS_VBAK_COM-PRICE_LIMIT IS NOT INITIAL
                                                                       THEN CONDENSE( CONV STRING( ORDER->MS_VBAK_COM-PRICE_LIMIT ) ) ) " no

                                    " Information about the approximate costs for the order. Based on an estimation of the service advisor or outlet master,
                                    " if a system-based cost information is not possible (e.g. for diagnosis or repairs that are deposited in the ASRA with "ZM")
                                    " Estimated data are not binding and should always be avoided. Alternatively, a complete price could be offered to the customer to remove the risk of inaccuracy.
                                    COST_ESTIMATE            = ''  " no

                                    " Indicator whether a customer wants or requires (public service) a separate cost estimate. This flag causes the service advisor to create an costEstimate.
                                    COST_ESTIMATE_MARKER     = ''  " no

                                    " Note on the costEstimateMarker. Introduced with DMS Interface V1.4.
                                    COST_ESTIMATE_NOTE       = ''  " no

                                    " With XJS4D we will have the situation that there is parallel work in DMS and XENTRY Order, which is not matching the UX of some DMS like
                                    " AutolineAs parallel work is the essential benefit of the new interface, the field will provide the possibility for the DMS to inform XENTRY users
                                    " that there is someone working in the DMS in parallel and that the changes made in XENTRY might be discarded by a DMS user.
                                    DMS_ORDER_INFORMATION    = ''  " no

                                    " true if the customer requests mobility. Default: false. Introduced with DMS Interface V1.4.
                                    COURTESY_MOBILITY_MARKER = ''  " no

                                    " Note on the courtesyMobilityMarker. Introduced with DMS Interface V1.4.
                                    COURTESY_MOBILITY_NOTE   = ''  " no
      ).
*& -------------------------------------------------------------------------- *
    ENDIF.
  ENDMETHOD.


  METHOD GET_VSS_ORDER_VEHICLE.
*& -------------------------------------------------------------------------- *
*&  Date:  10.04.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*&
*& -------------------------------------------------------------------------- *
    DATA:
      ES_VBAK_RFC      TYPE /DBE/VBAK_COM_RFC,
      ET_JOB_RFC       TYPE TABLE OF /DBE/JOB_COM_RFC,
      ET_TASK_RFC      TYPE TABLE OF /DBE/TASK_COM_RFC,
      ET_TASKSCH_RFC   TYPE TABLE OF /DBE/TASKSCH_COM_RFC,
      ET_VBAP_RFC      TYPE TABLE OF /DBE/VBAP_COM_RFC,
      ET_VBEP_RFC      TYPE TABLE OF /DBE/VBEP_COM_RFC,
      ET_SPLHDR_RFC    TYPE TABLE OF /DBE/SPLHDR_COM_RFC,
      ET_SPLIT_RFC     TYPE TABLE OF /DBE/SPLIT_COM_RFC,
      ET_VBPA_RFC      TYPE TABLE OF /DBE/VBPA_COM_RFC,
      ET_LTEXT_RFC     TYPE TABLE OF /DBE/LT_LTEXT_RFC,
      ET_EXTENSION_OUT TYPE TABLE OF BAPIPAREX,
      ET_RETURN        TYPE TABLE OF BAPIRET2.
*& -------------------------------------------------------------------------- *
    IF ORDER IS NOT BOUND AND ORDER_NUMBER IS NOT INITIAL.
      CALL FUNCTION '/DBE/ORD_RFC_GETDETAIL'
        EXPORTING
          IV_VBELN         = ORDER_NUMBER
        IMPORTING
          ES_VBAK_RFC      = ES_VBAK_RFC
        TABLES
          ET_JOB_RFC       = ET_JOB_RFC
          ET_TASK_RFC      = ET_TASK_RFC
          ET_TASKSCH_RFC   = ET_TASKSCH_RFC
          ET_VBAP_RFC      = ET_VBAP_RFC
          ET_VBEP_RFC      = ET_VBEP_RFC
          ET_SPLHDR_RFC    = ET_SPLHDR_RFC
          ET_SPLIT_RFC     = ET_SPLIT_RFC
          ET_VBPA_RFC      = ET_VBPA_RFC
          ET_LTEXT_RFC     = ET_LTEXT_RFC
          ET_EXTENSION_OUT = ET_EXTENSION_OUT
          ET_RETURN        = ET_RETURN.
*& -------------------------------------------------------------------------- *
      IF ES_VBAK_RFC-VHVIN IS NOT INITIAL OR
         ES_VBAK_RFC-LICPL IS NOT INITIAL.
        VEHICLE_REQUEST_BODY = VALUE #(

                                      VIN                            = CONDENSE( |{ ES_VBAK_RFC-VHVIN ALPHA = OUT }| )
                                      FIN                            = ''
                                      WARRANTY_START_DATE            = '' " no

                                      NO_INITIAL_REGISTRATION        = COND #( WHEN ES_VBAK_RFC-REGDATE_FI IS NOT INITIAL THEN 'true' ELSE  'false' )
                                      TAXI                           = 'false'

                                      REGULAR_SERVICE_AT_AUTHORIZED_ = '' " no
                                      REGULAR_SERVICE_OEM_SPECIFICAT = '' " no
                                      PLUS_PACKAGE_AVAILABLE         = '' " no
                                      DETERMINATION_SUCCESSFUL       = '' " no

                                      ENGINE_TYPE                    = '' " Valid values: OTTOENGINE, DIESELENGINE, ELECTRICENGIN
                                      ENGINE_FUEL_TYPE_TAG           = '' " no

                                      VEHICLE_TYPE                   = '' " Valid values: TRUCK, MERCEDES_CAR, SMART, OFF_ROAD, VAN, BUS, SUPER_CAR
                                      VEHICLE_DIVISION               = '' " Valid values: PKW, SMART, VAN, TRUCK

                                      RUST_THROUGH_WARRANTY          = '' " no
                                      DPF                            = '' " no

*                                    Valid values: A, B, FIRST_SERVICE, LAST_SERVICE_A, LAST_SERVICE_B, OIL_SERVICE_PLUS, OIL_SERVICE_PLUS_SERVICE_A, MAINTENANCE, MAINTENANCE_SERVICE_B, SERVICE_A, SERVICE_B, SERVICE_SMALL, SERVICE_LARGE, SERVICE,
*                                                  GENERAL_MAINTENANCE, ENGINE_MAINTENANCE, ADDITIONAL_SCOPE
                                      SERVICE_SCOPES                 = VALUE #( ) " no

*                                    Valid values: ASSYST_PLUS, ASSYST_WITHOUT_SERVICE_DISPLAY, ASSYST_WITH_SERVICE_DISPLAY, SMART, TRANSPORTER, TRUCK, YOUNGTIMER, OLDTIMER, OFFROAD, ASSYST_A_LEGACY, ASSYST_B_LEGACY, ASSYST_WITHOUT_DISPLAY_LEGACY,
*                                                  MAINTENANCE_SERVICES_LEGACY
                                      MAINTENANCE_CONCEPT            = '' " no
                                      MAINTENANCE_CONCEPT_WRK        = '' " no

                                      PRODUCT_GROUP                  = '' " no
                                      PRODUCT_GROUP_PUE_ID           = '' " no

                                      TYPE_CODE                      = '' " no
                                      TYPE_TEXT                      = '' " no

                                      BRAND                          = '' " no
                                      BRAND_PUE_ID                   = '' " no

                                      FAMILY_CODE                    = '' " no
                                      FAMILY_TEXT                    = '' " no

                                      MODEL_TYPE                     = '' " no
                                      MODEL_TYPE_PUE_ID              = '' " no
                                      MODEL_RANGE                    = '' " no
                                      MODEL_RANGE_PUE_ID             = '' " no

                                      GROUP_CODE                     = '' " no
                                      SERVICE_CONTRACT_MAINTENANCE_E = '' " no
                                      RE_ENTRY_FLAG                  = '' " no

                                      DIGITAL_SERVICE_BOOKLET        = '' " no

                                      COMPANY_ID                     = '' " no

                                      SALES_DESIGNATION              = '' " no
                                      MOBILO_WARRANTY                = '' " no
        ).
      ELSE.

      ENDIF.
    ELSEIF ORDER IS BOUND.

      IF ORDER->MS_VBAK_COM-VHVIN IS NOT INITIAL OR
         ORDER->MS_VBAK_COM-LICPL IS NOT INITIAL.
        VEHICLE_REQUEST_BODY = VALUE #(

                                      VIN                            = CONDENSE( |{ ORDER->MS_VBAK_COM-VHVIN ALPHA = OUT }| )
                                      FIN                            = ''
                                      WARRANTY_START_DATE            = '' " no

                                      NO_INITIAL_REGISTRATION        = COND #( WHEN ORDER->MS_VBAK_COM-REGDATE_FI IS NOT INITIAL THEN 'true' ELSE  'false' )
                                      TAXI                           = 'false'

                                      REGULAR_SERVICE_AT_AUTHORIZED_ = '' " no
                                      REGULAR_SERVICE_OEM_SPECIFICAT = '' " no
                                      PLUS_PACKAGE_AVAILABLE         = '' " no
                                      DETERMINATION_SUCCESSFUL       = '' " no

                                      ENGINE_TYPE                    = '' " Valid values: OTTOENGINE, DIESELENGINE, ELECTRICENGIN
                                      ENGINE_FUEL_TYPE_TAG           = '' " no

                                      VEHICLE_TYPE                   = '' " Valid values: TRUCK, MERCEDES_CAR, SMART, OFF_ROAD, VAN, BUS, SUPER_CAR
                                      VEHICLE_DIVISION               = '' " Valid values: PKW, SMART, VAN, TRUCK

                                      RUST_THROUGH_WARRANTY          = '' " no
                                      DPF                            = '' " no

*                                     Valid values: A, B, FIRST_SERVICE, LAST_SERVICE_A, LAST_SERVICE_B, OIL_SERVICE_PLUS, OIL_SERVICE_PLUS_SERVICE_A, MAINTENANCE, MAINTENANCE_SERVICE_B, SERVICE_A, SERVICE_B, SERVICE_SMALL, SERVICE_LARGE, SERVICE,
*                                                   GENERAL_MAINTENANCE, ENGINE_MAINTENANCE, ADDITIONAL_SCOPE
                                      SERVICE_SCOPES                 = VALUE #( ) " no

*                                     Valid values: ASSYST_PLUS, ASSYST_WITHOUT_SERVICE_DISPLAY, ASSYST_WITH_SERVICE_DISPLAY, SMART, TRANSPORTER, TRUCK, YOUNGTIMER, OLDTIMER, OFFROAD, ASSYST_A_LEGACY, ASSYST_B_LEGACY, ASSYST_WITHOUT_DISPLAY_LEGACY,
*                                                   MAINTENANCE_SERVICES_LEGACY
                                      MAINTENANCE_CONCEPT            = '' " no
                                      MAINTENANCE_CONCEPT_WRK        = '' " no

                                      PRODUCT_GROUP                  = '' " no
                                      PRODUCT_GROUP_PUE_ID           = '' " no

                                      TYPE_CODE                      = '' " no
                                      TYPE_TEXT                      = '' " no

                                      BRAND                          = '' " no
                                      BRAND_PUE_ID                   = '' " no

                                      FAMILY_CODE                    = '' " no
                                      FAMILY_TEXT                    = '' " no

                                      MODEL_TYPE                     = '' " no
                                      MODEL_TYPE_PUE_ID              = '' " no
                                      MODEL_RANGE                    = '' " no
                                      MODEL_RANGE_PUE_ID             = '' " no

                                      GROUP_CODE                     = '' " no
                                      SERVICE_CONTRACT_MAINTENANCE_E = '' " no
                                      RE_ENTRY_FLAG                  = '' " no

                                      DIGITAL_SERVICE_BOOKLET        = '' " no

                                      COMPANY_ID                     = '' " no

                                      SALES_DESIGNATION              = '' " no
                                      MOBILO_WARRANTY                = '' " no
        ).
      ELSE.

      ENDIF.

    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD SEARCH_V2_JOBS_BY_ORDER.
*& -------------------------------------------------------------------------- *
*&  Date:  27.04.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&  Purpose of this method is to list jobs vss order order in alv dialog box container
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    TYPES: BEGIN OF TY_ALV,
             SEL_FIELD(1)       TYPE C,
*             CELL_COLOR         TYPE LVC_T_SCOL,
*             CELLSTYLES         TYPE LVC_T_STYL,
             MODIFIED           TYPE CHAR01,
             EXCEPTION(1)       TYPE C,

             XJS_ID             TYPE CHAR10,
             VSS_ORDER_ID       TYPE CHAR10,
             JOB_STATE          TYPE CHAR30,
             ACCEPTANCE_DATE    TYPE CHAR30,
             DELIVERY_DATE      TYPE CHAR30,
             HAS_ASRA_ZM        TYPE XFELD,
             FIN                TYPE CHAR20,
             VIN                TYPE CHAR20,
             LICENSE_PLATE_NO   TYPE CHAR20,
             MODEL              TYPE CHAR50,
             MODEL_TYPE         TYPE CHAR20,
             VEHICLE_TYPE       TYPE CHAR20,
             SERVICE_ADVISOR_FN TYPE CHAR30,
             SERVICE_ADVISOR_LN TYPE CHAR30.

*             INCLUDE TYPE ZXJS_TY_JOB_SRCH_POPUP.
    TYPES: END OF TY_ALV,
    TT_ALV TYPE TABLE OF TY_ALV WITH DEFAULT KEY.

    DATA:
      O_EVENT_HANDLER TYPE REF TO LCL_EVENT_HANDLER,
*      O_DIALOG        TYPE REF TO CL_GUI_DIALOGBOX_CONTAINER,   " Dialog Container
      O_DOCKING       TYPE REF TO CL_GUI_DOCKING_CONTAINER,     " Docking Container
      O_GRID          TYPE REF TO CL_GUI_ALV_GRID,              " Grid
      O_LOG           TYPE REF TO CL_ALV_CHANGED_DATA_PROTOCOL, " Message Log for Data Entry
      S_VARIANT       TYPE DISVARIANT,                          " Variant
      S_LAYOUT        TYPE LVC_S_LAYO,                          " Layout
      T_FIELDCAT      TYPE LVC_T_FCAT,                          " Field Catalog Table
      S_FIELDCAT      TYPE LVC_S_FCAT,                          " Field Catalog ALV_STRUCTure
      T_SORT          TYPE LVC_T_SORT,                          " SORT TABLE
      S_SORT          TYPE LVC_S_SORT,                          " SORT ALV_STRUCTURE
      T_FILTER        TYPE LVC_T_FILT,                          " FILTER TABLE
      S_FILTER        TYPE LVC_S_FILT,                          " FILTER ALV_STRUCTURE
      T_TOOLBAR       TYPE UI_FUNCTIONS,                        " excluding toolbar table
      S_TOOLBAR       TYPE UI_FUNC,                             " toolbar ALV_STRUCTure
      S_STABLE        TYPE LVC_S_STBL,                          " Refresh stability
      T_F4            TYPE LVC_T_F4,                            " ALV Control: Table of Fields Registered for F4 Handling
      OK_CODE         LIKE SY-UCOMM,
      MSG             TYPE STRING,
      INDEX           TYPE I,
      T_ROWS          TYPE LVC_T_ROW,
      S_ROWS          TYPE LVC_S_ROW,

      T_ALV           TYPE TT_ALV,
      S_ALV           TYPE TY_ALV.
*& -------------------------------------------------------------------------- *
    O_EVENT_HANDLER = NEW #( ).
*& -------------------------------------------------------------------------- *
    IF SY-UNAME = 'AHMED.NASR'.
      BREAK-POINT.
    ENDIF.
*& -------------------------------------------------------------------------- *
    ME->GET_V2_JOBS(
      EXPORTING
        COMPANY_CODE     = COMPANY_CODE
        SERVER           = SERVER
        IT_PARAMETERS    = VALUE #(                 " table for name value pairs
                                    ( NAME = 'freeTextSearchParam' VALUE = |{ ORDER_NUMBER ALPHA = OUT }| )
                                    ( NAME = 'limit'               VALUE = '1000' )
                                  ( NAME = 'orderBy'               VALUE = 'ORDER_ID_DESC, ACCEPTANCE_DATE_ASC' )
        )
      IMPORTING
        RESPONSE_SUCCESS = RESPONSE_SUCCESS
        RESPONSE_ERROR   = RESPONSE_ERROR
    ).
    IF RESPONSE_SUCCESS-ENTRIES IS NOT INITIAL.

      T_ALV[] = VALUE #(
                         FOR LINE IN RESPONSE_SUCCESS-ENTRIES
                           (
*                             READ               = ICON_EXECUTE_OBJECT
                             XJS_ID             = CONDENSE( LINE-IDENTIFIER )
                             VSS_ORDER_ID       = CONDENSE( LINE-ORDERID )
                             JOB_STATE          = CONDENSE( LINE-STATE )
                             ACCEPTANCE_DATE    = CONDENSE( LINE-ACCEPTANCEDATE )
                             DELIVERY_DATE      = CONDENSE( LINE-DELIVERYDATE   )
                             HAS_ASRA_ZM        = CONDENSE( LINE-CONTAINSZM )
                             FIN                = CONDENSE( LINE-FIN )
                             VIN                = CONDENSE( LINE-VIN )
                             LICENSE_PLATE_NO   = CONDENSE( LINE-LICENSEPLATENUMBER )
                             MODEL              = CONDENSE( LINE-MODEL )
                             MODEL_TYPE         = CONDENSE( LINE-MODELTYPE )
                             VEHICLE_TYPE       = CONDENSE( LINE-VEHICLETYPE )
                             SERVICE_ADVISOR_FN = CONDENSE( LINE-SERVICEADVISORFIRSTNAME )
                             SERVICE_ADVISOR_LN = CONDENSE( LINE-SERVICEADVISORLASTNAME )
                           )
                       ).
*    CALL DIALOG SCREEN AND DISPLAY NEW ALV CONTROL
*& -------------------------------------------------------------------------- *
*      " Create container
*      O_DIALOG = NEW #(
*        WIDTH                   = 30                                             " Width of This Container
*        HEIGHT                  = 30                                             " Height of This Container
**       STYLE                   =                                                " Windows Style Attributes Applied to this Container
*        REPID                   = SY-REPID                                       " Report to Which This Control is Linked
*        DYNNR                   = SY-DYNNR                                       " Screen to Which the Control is Linked
**       LIFETIME                = I                                               " lifetime_default Lifetime
*        TOP                     = 0                                              " Top Position of Dialog Box
*        LEFT                    = 0                                              " Left Position of Dialog Box
*        CAPTION                 = 'List of Xentry Jobs linked to a VSS Order ID' " Dialog Box Caption
*        NO_AUTODEF_PROGID_DYNNR = 'X'                                            " Don't Autodefined Progid and Dynnr?
*        METRIC                  = 0                                              " Metric
*        NAME                    = ''                                             " Name
*      ).


      IF  O_DOCKING IS INITIAL.
        O_DOCKING = NEW #( REPID     = SY-REPID                                   " Report to Which This Docking Control is Linked
                           DYNNR     = SY-DYNNR                                   " Screen to Which This Docking Control is Linked
                           SIDE      = CL_GUI_DOCKING_CONTAINER=>DOCK_AT_LEFT     " Side to Which Control is Docked
                           EXTENSION = 1700                                       " Control Extension
                           ).
      ENDIF.

      IF O_GRID IS INITIAL.
        O_GRID = NEW #( I_PARENT     = O_DOCKING ).
        O_LOG = NEW #( I_CONTAINER   = O_DOCKING
                       I_CALLING_ALV = O_GRID
                       ).
      ENDIF.

      T_SORT = VALUE #(
                         ( FIELDNAME = 'VSS_ORDER_ID'    SPOS = '1' SUBTOT = ' ' UP = 'X' GROUP = 'UL' EXPA = ' ' )
                         ( FIELDNAME = 'JOB_STATE'       SPOS = '2' SUBTOT = ' ' UP = 'X' GROUP = 'UL' EXPA = ' ' )
                         ( FIELDNAME = 'ACCEPTANCE_DATE' SPOS = '3' SUBTOT = ' ' UP = 'X' GROUP = 'UL' EXPA = ' ' )
                       ).

      T_FIELDCAT = VALUE #(
*        ( OUTPUTLEN = '10' FIELDNAME = 'READ'               SCRTEXT_L = 'Read XJS Job'               JUST = 'C' STYLE = CL_GUI_ALV_GRID=>MC_STYLE_BUTTON )
        ( OUTPUTLEN = '20' FIELDNAME = 'XJS_ID'             SCRTEXT_L = 'XJS Identifier'             JUST = 'C' KEY = 'X' )
        ( OUTPUTLEN = '20' FIELDNAME = 'VSS_ORDER_ID'       SCRTEXT_L = 'VSS Order Number'           JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'JOB_STATE'          SCRTEXT_L = 'Job State'                  JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'ACCEPTANCE_DATE'    SCRTEXT_L = 'Acceptance Date'            JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'DELIVERY_DATE'      SCRTEXT_L = 'Delivery Date'              JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'HAS_ASRA_ZM'        SCRTEXT_L = 'Has ASRA ZM'                JUST = 'C' CHECKBOX = 'X' )
        ( OUTPUTLEN = '20' FIELDNAME = 'FIN'                SCRTEXT_L = 'Fin'                        JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'VIN'                SCRTEXT_L = 'Vin'                        JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'LICENSE_PLATE_NO'   SCRTEXT_L = 'License Plate Number'       JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'MODEL'              SCRTEXT_L = 'Model'                      JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'MODEL_TYPE'         SCRTEXT_L = 'Model Type'                 JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'VEHICLE_TYPE'       SCRTEXT_L = 'Vehicle Type'               JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'SERVICE_ADVISOR_FN' SCRTEXT_L = 'Service Advisor First Name' JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'SERVICE_ADVISOR_LN' SCRTEXT_L = 'Service Advisor Last Name'  JUST = 'C' )
      ).

      IF SY-UNAME = 'AHMED.NASR'.
        BREAK-POINT.
      ENDIF.

      O_GRID->SET_TABLE_FOR_FIRST_DISPLAY(
        EXPORTING
          I_BUFFER_ACTIVE               = 'X'
          IS_VARIANT                    = VALUE #( REPORT = SY-REPID )
          I_SAVE                        = 'A'
          I_DEFAULT                     = 'X'
          IS_LAYOUT                     = VALUE #(
                                                   ZEBRA      = 'X'
                                                   SEL_MODE   = 'B'
*                                                 SEL_MODE   = COND #( WHEN SY-DYNNR = '2100' THEN 'B' ELSE 'A' )
                                                   BOX_FNAME  = 'SEL_FIELD'
                                                   COL_OPT    = 'X'
                                                   NO_VGRIDLN = 'X'
                                                   NO_HGRIDLN = 'X'
*                                                   CTAB_FNAME = 'CELL_COLOR'
*                                                 EXCP_FNAME = COND #( WHEN SY-DYNNR = '1000' THEN 'EXCEPTION' ELSE '' )
*                                                 EXCP_LED   = COND #( WHEN SY-DYNNR = '1000' THEN 'X'         ELSE '' )
*                                                   STYLEFNAME = 'CELLSTYLES'
                                                  )
*         IT_TOOLBAR_EXCLUDING          = T_TOOLBAR
        CHANGING
          IT_OUTTAB                     = T_ALV
          IT_FIELDCATALOG               = T_FIELDCAT
          IT_SORT                       = T_SORT
          IT_FILTER                     = T_FILTER
        EXCEPTIONS
          INVALID_PARAMETER_COMBINATION = 1
          PROGRAM_ERROR                 = 2
          TOO_MANY_LINES                = 3
          OTHERS                        = 4 ).
      IF SY-SUBRC <> 0.
        MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
          WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
      ENDIF.

*--Registering handler methods to handle ALV Grid events
      SET HANDLER O_EVENT_HANDLER->HANDLE_TOOLBAR               FOR O_GRID.
      SET HANDLER O_EVENT_HANDLER->HANDLE_USER_COMMAND          FOR O_GRID.
*    SET HANDLER O_EVENT_HANDLER->HANDLE_DATA_CHANGED          FOR O_GRID.
*    SET HANDLER O_EVENT_HANDLER->HANDLE_DATA_CHANGED_FINISHED FOR O_GRID.
*    SET HANDLER O_EVENT_HANDLER->HANDLE_BUTTON_CLICK          FOR O_GRID.
*    SET HANDLER O_EVENT_HANDLER->HANDLE_DOUBLE_CLICK          FOR O_GRID.
*    SET HANDLER O_EVENT_HANDLER->HANDLE_HOTSPOT_CLICK         FOR O_GRID.
*    SET HANDLER O_EVENT_HANDLER->HANDLE_F4_HELP               FOR O_GRID.
*    SET HANDLER O_EVENT_HANDLER->HANDLE_AFTER_REFRESH         FOR O_GRID.

* Call method 'set_toolbar_interactive' to raise event TOOLBAR.
      O_GRID->SET_TOOLBAR_INTERACTIVE( ).
      O_GRID->REGISTER_EDIT_EVENT( I_EVENT_ID = CL_GUI_ALV_GRID=>MC_EVT_MODIFIED ).
      CL_GUI_CONTROL=>SET_FOCUS( EXPORTING CONTROL = O_GRID ).

*      O_GRID->
*& -------------------------------------------------------------------------- *
      CALL METHOD O_GRID->GET_SELECTED_ROWS
        IMPORTING
          ET_INDEX_ROWS = T_ROWS.

      IF LINE_EXISTS( T_ROWS[ 1 ] ).
*        INDEX      = T_ROWS[ 1 ]-INDEX.
*        IDENTIFIER = T_ALV[ INDEX ]-XJS_ID.
      ENDIF.
*& -------------------------------------------------------------------------- *
    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD SHOW_LINKS_IN_BROWSER.
*& -------------------------------------------------------------------------- *
*&  Date:  07.04.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&  execute the get request for resource by id and apply head as the http method
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT TYPE REF TO IF_HTTP_CLIENT,
          EV_TOKEN_TYPE   TYPE STRING,
          EV_ACCESS_TOKEN TYPE STRING,
          LV_CODE         TYPE I,
          LV_REASON       TYPE STRING.
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA: L_PAT(500) TYPE C.
    DATA: IV_OK TYPE ABAP_BOOL.
    DATA IV_REG TYPE REF TO CL_ABAP_REGEX.
    DATA IV_URL TYPE STRING.

    IV_URL = URL.

    TRANSLATE IV_URL TO LOWER CASE.
*Regular expression according to RFC 3986
    L_PAT = '^(((http|https|file)(:\/\/)).*)+$'.
    CREATE OBJECT IV_REG EXPORTING PATTERN = L_PAT.
    CALL METHOD CL_HTTP_UTILITY=>IF_HTTP_UTILITY~IS_VALID_URL
      EXPORTING
        URL           = IV_URL
*       BLACK_PATTERN =
        WHITE_PATTERN = IV_REG
        RESTRICTIVE   = ABAP_TRUE
*       OPTIONS       = URLCHECK_DEFAULT
      RECEIVING
        IS_OK         = IV_OK.

    IF IV_OK IS INITIAL.
      MESSAGE I360(1R).
    ENDIF.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).

    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = VALUE #( SERVER       = SERVER
                                   API_RESOURCE = 'JOBS'
                                   CRUD_TYPE    = 'GET'
                                   BY_ID        = 'X'
                                   ACTION       = ''
                                   URL          = URL
                                 )
        IV_TOKEN        = EV_ACCESS_TOKEN
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->REQUEST->SET_METHOD( METHOD = 'HEAD' ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful

        DATA: LT_RHEADERFIELDS TYPE TIHTTPNVP.
        LIF_HTTP_CLIENT->RESPONSE->GET_HEADER_FIELDS(
          CHANGING
            FIELDS = LT_RHEADERFIELDS               " Header fields
        ).
      WHEN '4'.
      WHEN '5'.
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD TEST_VEGA_CALL.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,

          R_JSON                  TYPE STRING,
          EV_TOKEN_TYPE           TYPE STRING,
          EV_ACCESS_TOKEN         TYPE STRING,

          LV_CONTENT_LENGTH_VALUE TYPE I,
          LV_CODE                 TYPE I,
          LV_REASON               TYPE STRING,
          LV_STATE_FILTERS        TYPE STRING,
          LV_DUMMY                TYPE C,
          LO_AUTHENTICATE         TYPE REF TO ZCL_XP_AUTHENTICATE,
          LO_DATABASE             TYPE REF TO ZCL_XP_DATABASE.
*& -------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    CREATE OBJECT LO_AUTHENTICATE.
    LO_DATABASE = ZCL_XP_DATABASE=>GET_INSTANCE( ).

    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).

    IF SY-UNAME = 'AHMED.NASR'.
      BREAK-POINT.
    ENDIF.
*
    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
*        IS_API          = VALUE #(
*                                    SERVER       = 'PREPRO'
*                                    API_RESOURCE = 'JOB'
*                                    CRUD_TYPE    = 'GET'
*                                    BY_ID        = ''
*                                    ACTION       = ''
**                                    URL          = |https://vega-aftersales-int.mercedes-benz.com:443/guk/cesv2/v2/claim/23937756/damage?countryCode=00000&dealerCode=80701&language=en|
**                                    URL          = |https://vega-aftersales-int.mercedes-benz.com/guk/cesv2/v2/claim?countryCode=00000&dealerCode=80701&language=en&dealerClaimNumber=0048240&claimStatus=OPEN|
**                                    URL          = |https://vega-aftersales-int.mercedes-benz.com/guk/cesv2/v2/claim?countryCode=00000&dealerCode=80701&language=en&dealerClaimNumber=0048240&claimStatus=OPEN|
*                                    URL          = |https://vega-aftersales-int.mercedes-benz.com/guk/cesv2/v2/claim-clb/damages|
*        )
*        IT_PARAMETERS   = VALUE #(
*                                    ( NAME = 'countryCode' VALUE = '00000' )
*                                    ( NAME = 'dealerCode'  VALUE = '80701' )
*                                    ( NAME = 'dateFrom'    VALUE = '2025-02-10' )
*                                    ( NAME = 'dateTo'      VALUE = '2025-05-19' )
*                                    ( NAME = 'language'    VALUE = 'en' )
*                                    ( NAME = 'fin'         VALUE = 'GRTH6P3TFIPUSZOPU' )
*
*        )

        IS_API          = VALUE #(
                                    SERVER       = 'PREPRO'
                                    API_RESOURCE = 'JOB'
                                    CRUD_TYPE    = 'POST'
*                                    CRUD_TYPE    = 'GET'
                                    BY_ID        = ''
                                    ACTION       = ''
*                                    URL          = |https://vega-aftersales-int.mercedes-benz.com:443/guk/cesv2/v2/claim/23937756/damage?countryCode=00000&dealerCode=80701&language=en|
*                                    URL          = |https://vega-aftersales-int.mercedes-benz.com/guk/cesv2/v2/claim?countryCode=00000&dealerCode=80701&language=en&dealerClaimNumber=0048240&claimStatus=OPEN|
*                                    URL          = |https://vega-aftersales-int.mercedes-benz.com/guk/cesv2/v2/claim?countryCode=00000&dealerCode=80701&language=en&dealerClaimNumber=0048240&claimStatus=OPEN|
*                                    URL          = |https://vega-aftersales-int.mercedes-benz.com/guk/cesv2/v2/claim|
                                    URL          = |https://vega-aftersales-int.mercedes-benz.com/guk/cesv2/v2/claims?countryCode=00000&dealerCode=80701&language=en&dealerClaimNumber=0048242&claimStatus=OPEN|
        )
*        IT_PARAMETERS   = VALUE #(
*                                    ( NAME = 'countryCode' VALUE = '00000' )
*                                    ( NAME = 'dealerCode'  VALUE = '80701' )
*                                    ( NAME = 'language'    VALUE = 'en' )
*                                    ( NAME = 'claimStatus' VALUE = 'OPEN' )
*        )

        IV_TOKEN        = EV_ACCESS_TOKEN
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).
    LIF_HTTP_CLIENT->REQUEST->SET_HEADER_FIELDS(
      FIELDS = VALUE #(
                        ( NAME = 'Content-Type' VALUE = 'application/json; charset=utf-8' )

     )
    ).
*& -------------------------------------------------------------------------- *
*     Serialize the JSON string into the matching deep datatype
    TYPES: BEGIN OF TY_REQUEST_BODY,
             DEALER_CLAIM_NUMBER TYPE STRING,
           END   OF TY_REQUEST_BODY.
    DATA: REQUEST_BODY TYPE TY_REQUEST_BODY.


    REQUEST_BODY-DEALER_CLAIM_NUMBER = '0048242'.

    /UI2/CL_JSON=>SERIALIZE(
      EXPORTING
        DATA             = REQUEST_BODY                                                           " Data to serialize
        PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE                                   " Pretty Print property names
        COMPRESS         = COND #( WHEN REQUEST_BODY IS INITIAL THEN ABAP_FALSE ELSE ABAP_TRUE )  " Skip empty elements
        ASSOC_ARRAYS     = ABAP_TRUE                                                              " Serialize tables with unique keys as associative array
        ASSOC_ARRAYS_OPT = ABAP_TRUE                                                              " Optimize rendering of name-value maps
*       NAME_MAPPINGS    = VALUE #(
*                                    ( ABAP = '' JSON = '' )
*                                  )
      RECEIVING
        R_JSON           = R_JSON                                                                 " JSON string
    ).

    LV_CONTENT_LENGTH_VALUE = STRLEN( R_JSON ).

    LIF_HTTP_CLIENT->REQUEST->SET_CDATA(
      EXPORTING
        DATA   = R_JSON                      " Character data
        LENGTH = LV_CONTENT_LENGTH_VALUE     " Length of character data
    ).

    IF SY-UNAME = 'AHMED.NASR'.
      BREAK-POINT.
    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      IF SY-UNAME = 'AHMED.NASR'.
        BREAK-POINT.
      ENDIF.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
    IF SY-UNAME = 'AHMED.NASR'.
      BREAK-POINT.
    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON             = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-USER
*                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-NONE
                                             ASSOC_ARRAYS     = ABAP_TRUE
                                             ASSOC_ARRAYS_OPT = ABAP_TRUE
                                             NAME_MAPPINGS    = VALUE #(
*                                                                          BasicAndMaintenance
                                                                          ( ABAP = 'CUSTOMERCONCERNCONFIRMATIONSTA' JSON = 'customerConcernConfirmationStateOpen' )
                                                                       )
                                   CHANGING  DATA             = RESPONSE_SUCCESS ).

         ZCL_XP_HTTP_CLIENT=>DISPLAY_RESPONSE( IV_DATA =  CONV STRING( LIF_HTTP_CLIENT->RESPONSE->GET_DATA( ) ) ).

*         HTTP Code 200! Success!
*        MESSAGE S000(ZXJS).
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

         ZCL_XP_HTTP_CLIENT=>DISPLAY_RESPONSE( IV_DATA =  CONV STRING( LIF_HTTP_CLIENT->RESPONSE->GET_DATA( ) ) ).

*         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 500! Server Error!
*          MESSAGE E002(ZXJS).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
    DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

    REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

    LO_DATABASE->LOG_API_CALL(
      IV_LOG = VALUE #(
                        COMPANY_CODE       = COMPANY_CODE
                        SERVER             = SERVER
                        LOG_DATE           = SY-DATUM
                        LOG_TIME           = SY-UZEIT
                        LOG_LEVEL          = COND #( WHEN LV_CODE_S+0(1) = '2' THEN 'INFO'
                                                     WHEN LV_CODE_S+0(1) = '4' OR LV_CODE_S+0(1) = '5' THEN 'ERROR'
                                                   )
                        HTTP_METHOD        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_method' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_method' ]-VALUE )
                        REQUEST_URI        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ]    ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE )
                        SERVICE_NAME       = LV_URL
                        REQUEST_HEADERS    = /UI2/CL_JSON=>SERIALIZE( DATA = LT_HEADERFIELDS PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_PARAMETERS = /UI2/CL_JSON=>SERIALIZE( DATA = LT_FORMFIELDS   PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_BODY       = LIF_HTTP_CLIENT->REQUEST->GET_CDATA( )
                        RESPONSE_BODY      = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                        STATUS_CODE        = LV_CODE
                        LOG_TIMESTAMP      = XCO_CP=>SY->MOMENT( XCO_CP_TIME=>TIME_ZONE->USER )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE
                        CREATED_BY         = SY-UNAME
                    )
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4 INTO LV_DUMMY.
    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD GET_I01_BY_UUID.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    TYPES:
           BEGIN OF TY_STATUS_DETAILS,
             IMPORT_TIMESTAMP TYPE STRING,
             NUMBR_OF_CLAIMS_CREATED TYPE STRING,
             NUMBER_OF_CLAIMS_DELIVERED TYPE STRING,
             NUMBER_OF_CLAIMS_FAILED TYPE STRING,
             STATE TYPE STRING,
             VOLUME_ID TYPE STRING,
           END   OF TY_STATUS_DETAILS,
           TT_STATUS_DETAILS TYPE TABLE OF TY_STATUS_DETAILS WITH DEFAULT KEY,

           BEGIN OF TY_GET_I01,
             COUNTRY_CODE   TYPE STRING,
             DEALER_CODE    TYPE STRING,
             STATUS_DETAILS TYPE TT_STATUS_DETAILS,
             UUID           TYPE STRING,
           END   OF TY_GET_I01.
    DATA:
      FILE_CONTENT            TYPE XSTRING,
      FILE_LENGTH             TYPE I,

      LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,

      R_JSON                  TYPE STRING,
      EV_TOKEN_TYPE           TYPE STRING,
      EV_ACCESS_TOKEN         TYPE STRING,

      LV_CONTENT_LENGTH_VALUE TYPE I,
      LV_CODE                 TYPE I,
      LV_REASON               TYPE STRING,
      LV_STATE_FILTERS        TYPE STRING,
      LV_DUMMY                TYPE C,
      LO_AUTHENTICATE         TYPE REF TO ZCL_XP_AUTHENTICATE,
      LO_DATABASE             TYPE REF TO ZCL_XP_DATABASE,
      GET_I01_RESPONSE        TYPE TY_GET_I01.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    CREATE OBJECT LO_AUTHENTICATE.
    LO_DATABASE = ZCL_XP_DATABASE=>GET_INSTANCE( ).

    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).
*
    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = VALUE #(
                                    SERVER       = 'PREPROD'
                                    API_RESOURCE = 'JOB'
                                    CRUD_TYPE    = 'GET'
                                    BY_ID        = ''
                                    ACTION       = ''
                                    URL          = |https://vega-aftersales-int.mercedes-benz.com/guk/cesv2/v2/claims/i01/:uuid|
        )
        IT_PARAMETERS   = VALUE #(
                                    ( NAME = ':uuid'       VALUE = UUID )
                                    ( NAME = 'countryCode' VALUE = COUNTRY_CODE )
                                    ( NAME = 'dealerCode'  VALUE = DEALER_CODE )
                                    ( NAME = 'language'    VALUE = LANGUAGE )
        )
        IV_TOKEN        = EV_ACCESS_TOKEN
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).

    LIF_HTTP_CLIENT->REQUEST->SET_HEADER_FIELDS(
      FIELDS = VALUE #(
                        ( NAME = 'accept'        VALUE = '*/*' )
                        ( NAME = 'Content-Type'  VALUE = '' )
     )
    ).
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
    IF SY-UNAME = 'AHMED.NASR'.
      BREAK-POINT.
    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CBIN) = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( ).
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON             = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE
                                             ASSOC_ARRAYS     = ABAP_TRUE
                                             ASSOC_ARRAYS_OPT = ABAP_TRUE
                                   CHANGING  DATA             = GET_I01_RESPONSE ).

        ZCL_XP_HTTP_CLIENT=>DISPLAY_RESPONSE( IV_DATA = CONV STRING( LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( ) ) ).
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE
                                   CHANGING  DATA        = RESPONSE_ERROR ).

        ZCL_XP_HTTP_CLIENT=>DISPLAY_RESPONSE( IV_DATA = CONV STRING( LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( ) ) ).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE
                                   CHANGING  DATA        = RESPONSE_ERROR ).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
    DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

    REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

    LO_DATABASE->LOG_API_CALL(
      IV_LOG = VALUE #(
                        COMPANY_CODE       = COMPANY_CODE
                        SERVER             = SERVER
                        APPLICATION_TYPE   = 'CLAIMS'
                        LOG_DATE           = SY-DATUM
                        LOG_TIME           = SY-UZEIT
                        LOG_LEVEL          = COND #( WHEN LV_CODE_S+0(1) = '2' THEN 'INFO'
                                                     WHEN LV_CODE_S+0(1) = '4' OR LV_CODE_S+0(1) = '5' THEN 'ERROR'
                                                   )
                        HTTP_METHOD        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_method' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_method' ]-VALUE )
                        REQUEST_URI        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ]    ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE )
                        SERVICE_NAME       = LV_URL
                        REQUEST_HEADERS    = /UI2/CL_JSON=>SERIALIZE( DATA = LT_HEADERFIELDS PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_PARAMETERS = /UI2/CL_JSON=>SERIALIZE( DATA = LT_FORMFIELDS   PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_BODY       = LIF_HTTP_CLIENT->REQUEST->GET_CDATA( )
                        RESPONSE_BODY      = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                        STATUS_CODE        = LV_CODE
                        LOG_TIMESTAMP      = XCO_CP=>SY->MOMENT( XCO_CP_TIME=>TIME_ZONE->USER )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE
                        CREATED_BY         = SY-UNAME
                    )
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4 INTO LV_DUMMY.
    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD POST_I01_FILE.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    TYPES: BEGIN OF TY_POST_I01,
             UUID TYPE STRING,
           END   OF TY_POST_I01.
    DATA:
      FILE_CONTENT            TYPE XSTRING,
      FILE_LENGTH             TYPE I,

      LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,

      R_JSON                  TYPE STRING,
      EV_TOKEN_TYPE           TYPE STRING,
      EV_ACCESS_TOKEN         TYPE STRING,

      LV_CONTENT_LENGTH_VALUE TYPE I,
      LV_CODE                 TYPE I,
      LV_REASON               TYPE STRING,
      LV_STATE_FILTERS        TYPE STRING,
      LV_DUMMY                TYPE C,
      LO_AUTHENTICATE         TYPE REF TO ZCL_XP_AUTHENTICATE,
      LO_DATABASE             TYPE REF TO ZCL_XP_DATABASE,
      POST_I01_RESPONSE       TYPE TY_POST_I01.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    CREATE OBJECT LO_AUTHENTICATE.
    LO_DATABASE = ZCL_XP_DATABASE=>GET_INSTANCE( ).

    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).
*
    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = VALUE #(
                                    SERVER       = 'PREPROD'
                                    API_RESOURCE = 'JOB'
                                    CRUD_TYPE    = 'POST'
                                    BY_ID        = ''
                                    ACTION       = ''
                                    URL          = |https://vega-aftersales-int.mercedes-benz.com/guk/cesv2/v2/claims/i01|
        )
        IT_PARAMETERS   = VALUE #(
                                    ( NAME = 'countryCode' VALUE = COUNTRY_CODE )
                                    ( NAME = 'dealerCode'  VALUE = DEALER_CODE )
                                    ( NAME = 'language'    VALUE = |{ LANGUAGE CASE = LOWER }| )
        )
        IV_TOKEN        = EV_ACCESS_TOKEN
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).

    LIF_HTTP_CLIENT->REQUEST->SET_HEADER_FIELDS(
      FIELDS = VALUE #(
                        ( NAME = 'accept'        VALUE = '*/*' )
                        ( NAME = 'Content-Type'  VALUE = 'multipart/form-data' )
     )
    ).

    DATA(LO_MULTIPART) = LIF_HTTP_CLIENT->REQUEST->ADD_MULTIPART( ).
    CALL METHOD LO_MULTIPART->SET_HEADER_FIELD
      EXPORTING
        NAME  = IF_HTTP_HEADER_FIELDS=>CONTENT_DISPOSITION
        VALUE = |form-data; name="i01File"; filename="80701.I01"|.

    CALL METHOD LO_MULTIPART->SET_CONTENT_TYPE
      EXPORTING
        CONTENT_TYPE = 'application/I01'.

    READ_FILE(
      IMPORTING
        FILE_CONTENT = FILE_CONTENT
        FILE_LENGTH  = FILE_LENGTH
    ).

    CALL METHOD LO_MULTIPART->SET_DATA
      EXPORTING
        DATA   = FILE_CONTENT
        LENGTH = FILE_LENGTH.
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
    IF SY-UNAME = 'AHMED.NASR'.
      BREAK-POINT.
    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CBIN) = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( ).
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
    CASE LV_CODE_S+0(1).
      WHEN '2'.                                        " Successful

        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON             = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE
                                             ASSOC_ARRAYS     = ABAP_TRUE
                                             ASSOC_ARRAYS_OPT = ABAP_TRUE
                                   CHANGING  DATA             = POST_I01_RESPONSE ).

        IF SY-UNAME = 'AHMED.NASR'.
          BREAK-POINT.
        ENDIF.

*        ZCL_XP_HTTP_CLIENT=>DISPLAY_RESPONSE( IV_DATA = CONV STRING( LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( ) ) ).

        GET_I01_BY_UUID(
          EXPORTING
            COMPANY_CODE     = COMPANY_CODE
            SERVER           = SERVER
            COUNTRY_CODE     = COUNTRY_CODE
            DEALER_CODE      = DEALER_CODE
            LANGUAGE         = LANGUAGE
            UUID             = POST_I01_RESPONSE-UUID
          IMPORTING
            RESPONSE_SUCCESS = DATA(GET_I01_BYID_RESPONSE_SUCCESS)
            RESPONSE_ERROR   = DATA(GET_I01_BYID_RESPONSE_ERROR)
        ).
        IF GET_I01_BYID_RESPONSE_ERROR IS NOT INITIAL.
          IF SY-UNAME = 'AHMED.NASR'.
            BREAK-POINT.
          ENDIF.
        ELSE.
          IF SY-UNAME = 'AHMED.NASR'.
            BREAK-POINT.
          ENDIF.
          DATA(LV_CBIN_READ) = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( ).
        ENDIF.

      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE
                                   CHANGING  DATA        = RESPONSE_ERROR ).

        ZCL_XP_HTTP_CLIENT=>DISPLAY_RESPONSE( IV_DATA = CONV STRING( LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( ) ) ).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE
                                   CHANGING  DATA        = RESPONSE_ERROR ).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
    DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

    REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

    LO_DATABASE->LOG_API_CALL(
      IV_LOG = VALUE #(
                        COMPANY_CODE       = COMPANY_CODE
                        SERVER             = SERVER
                        APPLICATION_TYPE   = 'CLAIMS'
                        LOG_DATE           = SY-DATUM
                        LOG_TIME           = SY-UZEIT
                        LOG_LEVEL          = COND #( WHEN LV_CODE_S+0(1) = '2' THEN 'INFO'
                                                     WHEN LV_CODE_S+0(1) = '4' OR LV_CODE_S+0(1) = '5' THEN 'ERROR'
                                                   )
                        HTTP_METHOD        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_method' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_method' ]-VALUE )
                        REQUEST_URI        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ]    ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE )
                        SERVICE_NAME       = LV_URL
                        REQUEST_HEADERS    = /UI2/CL_JSON=>SERIALIZE( DATA = LT_HEADERFIELDS PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_PARAMETERS = /UI2/CL_JSON=>SERIALIZE( DATA = LT_FORMFIELDS   PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_BODY       = LIF_HTTP_CLIENT->REQUEST->GET_CDATA( )
                        RESPONSE_BODY      = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                        STATUS_CODE        = LV_CODE
                        LOG_TIMESTAMP      = XCO_CP=>SY->MOMENT( XCO_CP_TIME=>TIME_ZONE->USER )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE
                        CREATED_BY         = SY-UNAME
                    )
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4 INTO LV_DUMMY.
    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD READ_FILE.
*&-------------------------------------------------------------*
*& Declarations
*&-------------------------------------------------------------*
    DATA: LT_BIN_DATA    TYPE TABLE OF TABL1024,
*          LT_STRING_DATA TYPE FILETABLE,
          LT_STRING_DATA TYPE TABLE OF STRING,
          LT_FILETABLE   TYPE FILETABLE,
          LS_FILETABLE   TYPE FILE_TABLE,
          GV_RC          TYPE I,
          FILE_PATH      TYPE STRING.
*&-------------------------------------------------------------*
    CALL METHOD CL_GUI_FRONTEND_SERVICES=>FILE_OPEN_DIALOG
      EXPORTING
        WINDOW_TITLE            = 'Open file'
*       default_extension       =
*       default_filename        =
*       file_filter             =
*       with_encoding           =
*       initial_directory       =
*       multiselection          =
      CHANGING
        FILE_TABLE              = LT_FILETABLE
        RC                      = GV_RC
*       user_action             =
*       file_encoding           =
      EXCEPTIONS
        FILE_OPEN_DIALOG_FAILED = 1
        CNTL_ERROR              = 2
        ERROR_NO_GUI            = 3
        NOT_SUPPORTED_BY_GUI    = 4
        OTHERS                  = 5.
    IF SY-SUBRC <> 0.
* Implement suitable error handling here
    ELSE.
      READ TABLE LT_FILETABLE INTO LS_FILETABLE INDEX 1.
      FILE_PATH = LS_FILETABLE-FILENAME.
    ENDIF.
*&-------------------------------------------------------------*
    CALL METHOD CL_GUI_FRONTEND_SERVICES=>FILE_GET_SIZE
      EXPORTING
        FILE_NAME                 = FILE_PATH                  " File Name
      IMPORTING
        FILE_SIZE                 = DATA(CHECK_SIZE)           " File Size, -1 if an Error Occurred
      EXCEPTIONS
        FILE_GET_SIZE_FAILED      = 1                          " Could not get file size
        CNTL_ERROR                = 2                          " Control error
        ERROR_NO_GUI              = 3                          " Error: No GUI
        NOT_SUPPORTED_BY_GUI      = 4                          " GUI does not support this
        INVALID_DEFAULT_FILE_NAME = 5                          " Invalid default file name
        OTHERS                    = 6.
    IF SY-SUBRC <> 0.
*     MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*       WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*&-------------------------------------------------------------*
*&  READING THE FILE IN ASCI FORMAT TO COMPARE TO BIN FORMAT
*&-------------------------------------------------------------*
    CALL METHOD CL_GUI_FRONTEND_SERVICES=>GUI_UPLOAD
      EXPORTING
        FILENAME                = FILE_PATH
        FILETYPE                = 'ASC'
      IMPORTING
        FILELENGTH              = DATA(FILE_LENGTH_STRING)
      CHANGING
        DATA_TAB                = LT_STRING_DATA
      EXCEPTIONS
        FILE_OPEN_ERROR         = 1
        FILE_READ_ERROR         = 2
        NO_BATCH                = 3
        GUI_REFUSE_FILETRANSFER = 4
        INVALID_TYPE            = 5
        NO_AUTHORITY            = 6
        UNKNOWN_ERROR           = 7
        BAD_DATA_FORMAT         = 8
        HEADER_NOT_ALLOWED      = 9
        SEPARATOR_NOT_ALLOWED   = 10
        HEADER_TOO_LONG         = 11
        UNKNOWN_DP_ERROR        = 12
        ACCESS_DENIED           = 13
        DP_OUT_OF_MEMORY        = 14
        DISK_FULL               = 15
        DP_TIMEOUT              = 16
        NOT_SUPPORTED_BY_GUI    = 17
        ERROR_NO_GUI            = 18
        OTHERS                  = 19.
    IF SY-SUBRC <> 0.
* Implement suitable error handling here
    ELSE.
*&-------------------------------------------------------------*
*&  testing an alternative to read from file                   *
*&-------------------------------------------------------------*
      " Concatenating a string table into a string; specifying a delimiter
      DATA: FILE_STRING  TYPE STRING,
            FILE_XSTRING TYPE XSTRING.

      LOOP AT LT_STRING_DATA INTO DATA(LINE).
        CONCATENATE FILE_STRING LINE INTO FILE_STRING SEPARATED BY CL_ABAP_CHAR_UTILITIES=>CR_LF.
      ENDLOOP.
      FILE_XSTRING = CONV XSTRING( FILE_STRING ).

      DATA(XSTR)       = XCO_CP=>STRING( FILE_STRING )->AS_XSTRING( XCO_CP_CHARACTER=>CODE_PAGE->UTF_8 )->VALUE.
      DATA(LV_DISPLAY) = CL_ABAP_CONV_CODEPAGE=>CREATE_IN( )->CONVERT( XSTR ).
*&-------------------------------------------------------------*
    ENDIF.
*&-------------------------------------------------------------*
*&  READING FILE IN BIN FORMAT FOR COMPARISON
*&-------------------------------------------------------------*
    CLEAR FILE_LENGTH.
    CALL METHOD CL_GUI_FRONTEND_SERVICES=>GUI_UPLOAD
      EXPORTING
        FILENAME                = FILE_PATH
        FILETYPE                = 'BIN'
      IMPORTING
        FILELENGTH              = FILE_LENGTH
      CHANGING
        DATA_TAB                = LT_BIN_DATA
      EXCEPTIONS
        FILE_OPEN_ERROR         = 1
        FILE_READ_ERROR         = 2
        NO_BATCH                = 3
        GUI_REFUSE_FILETRANSFER = 4
        INVALID_TYPE            = 5
        NO_AUTHORITY            = 6
        UNKNOWN_ERROR           = 7
        BAD_DATA_FORMAT         = 8
        HEADER_NOT_ALLOWED      = 9
        SEPARATOR_NOT_ALLOWED   = 10
        HEADER_TOO_LONG         = 11
        UNKNOWN_DP_ERROR        = 12
        ACCESS_DENIED           = 13
        DP_OUT_OF_MEMORY        = 14
        DISK_FULL               = 15
        DP_TIMEOUT              = 16
        NOT_SUPPORTED_BY_GUI    = 17
        ERROR_NO_GUI            = 18
        OTHERS                  = 19.
    IF SY-SUBRC <> 0.
* Implement suitable error handling here
    ELSE.
      CALL FUNCTION 'SCMS_BINARY_TO_XSTRING'
        EXPORTING
          INPUT_LENGTH = FILE_LENGTH
        IMPORTING
          BUFFER       = FILE_CONTENT
        TABLES
          BINARY_TAB   = LT_BIN_DATA.

      DATA LV_DISPLAY1 TYPE STRING.
      LV_DISPLAY1 = CL_ABAP_CONV_CODEPAGE=>CREATE_IN( )->CONVERT( FILE_CONTENT ).
    ENDIF.
*& ---------------------------------------------------------------------------- *
  ENDMETHOD.
ENDCLASS.
