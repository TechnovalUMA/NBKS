class ZCL_XJS_PARTS definition
  public
  final
  create private .

public section.
  type-pools ZXJST .

  class-methods GET_INSTANCE
    returning
      value(RO_XJS_PARTS) type ref to ZCL_XJS_PARTS .
  methods CREATE_PARTS
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(REQUEST_BODY) type ZXJST_TT_PARTS_REQ
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_PARTS_RBP_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods UPDATE_PARTS
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING optional
      value(REQUEST_BODY) type ZXJST_T_PARTS_REQ
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_PARTS_RBI_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods GET_PARTS_BY_ID
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING optional
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_PARTS_RBI_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods DELETE_PARTS
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING optional
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type STRING
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods GET_ETAG
    importing
      !COMPANY_CODE type BUKRS default '2150'
      !SERVER type ZXP_DE_SERVER default 'PREPROD'
      !IDENTIFIER type STRING
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    returning
      value(ETAG) type STRING .
  class-methods CREATE_ITEMS2PARTS
    importing
      !JOBNR type /DBE/JOBNR
      !POSNR type /DBE/POSNR optional
      !ORDER type ref to /DBE/CL_ORDER
      !IS_UNREJECTED type XFELD optional
    returning
      value(PARTS) type ZXJST_TT_PARTS_REQ .
  class-methods UPDATE_ITEM2PART
    importing
      !ITEM type /DBE/VBAP_COM
    returning
      value(PART) type ZXJST_T_PARTS_REQ .
protected section.
private section.

  class-data MO_INSTANCE type ref to ZCL_XJS_PARTS .
  data LO_AUTHENTICATE type ref to ZCL_XP_AUTHENTICATE .
  data LO_DATABASE type ref to ZCL_XP_DATABASE .
  data LO_HTTP_CLIENT type ref to ZCL_XP_HTTP_CLIENT .

  methods CONSTRUCTOR .
ENDCLASS.



CLASS ZCL_XJS_PARTS IMPLEMENTATION.


  method CONSTRUCTOR.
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
  endmethod.


  method CREATE_PARTS.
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
                                                                             API_RESOURCE     = 'PARTS'
                                                                             CRUD_TYPE        = 'POST'
                                                                             BY_ID            = '' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'PARTS'
                                                                CRUD_TYPE        = 'POST'
                                                                BY_ID            = '' ]
                                )
        IT_PARAMETERS   = IT_PARAMETERS
        IV_TOKEN        = EV_ACCESS_TOKEN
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
                        ( NAME = 'Content-Type'   VALUE = 'application/json; charset=utf-8' )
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
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON              = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-USER
*                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-NONE
                                             ASSOC_ARRAYS      = ABAP_TRUE
                                              ASSOC_ARRAYS_OPT = ABAP_TRUE
                                             NAME_MAPPINGS     = VALUE #(
                                                                           ( ABAP = 'ACCEPTANCE_PERFORMED_AT_VEHICL' JSON = 'acceptancePerformedAtVehicle' )
                                                                        )
                                   CHANGING  DATA              = RESPONSE_SUCCESS ).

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
*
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
  endmethod.


  method DELETE_PARTS.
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
                                                                             API_RESOURCE     = 'PARTS'
                                                                             CRUD_TYPE        = 'DELETE'
                                                                             BY_ID            = 'X' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'PARTS'
                                                                CRUD_TYPE        = 'DELETE'
                                                                BY_ID            = 'X' ]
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
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON              = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-USER
*                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-NONE
                                             ASSOC_ARRAYS      = ABAP_TRUE
                                              ASSOC_ARRAYS_OPT = ABAP_TRUE
                                             NAME_MAPPINGS     = VALUE #(
                                                                           ( ABAP = 'ACCEPTANCE_PERFORMED_AT_VEHICL' JSON = 'acceptancePerformedAtVehicle' )
                                                                        )
                                   CHANGING  DATA              = RESPONSE_SUCCESS ).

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
*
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
  endmethod.


  method GET_ETAG.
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
    DATA: LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,
          EV_TOKEN_TYPE           TYPE STRING,
          EV_ACCESS_TOKEN         TYPE STRING,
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
                                                                             API_RESOURCE     = 'PARTS'
                                                                             CRUD_TYPE        = 'GET'
                                                                             BY_ID            = 'X' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'PARTS'
                                                                CRUD_TYPE        = 'GET'
                                                                BY_ID            = 'X' ]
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

        IF LINE_EXISTS( LT_RHEADERFIELDS[ NAME = 'etag' ] ) .
          ETAG = LT_RHEADERFIELDS[ NAME = 'etag' ]-VALUE.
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
  endmethod.


  method GET_INSTANCE.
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
    RO_XJS_PARTS = MO_INSTANCE.
*& -------------------------------------------------------------------------- *
  endmethod.


  method GET_PARTS_BY_ID.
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
                                                                             API_RESOURCE     = 'PARTS'
                                                                             CRUD_TYPE        = 'GET'
                                                                             BY_ID            = 'X' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'PARTS'
                                                                CRUD_TYPE        = 'GET'
                                                                BY_ID            = 'X' ]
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
                        ( NAME = 'Content-Type'   VALUE = 'application/json; charset=utf-8' )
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
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON              = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-USER
*                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-USER
*                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-NONE
                                             ASSOC_ARRAYS      = ABAP_TRUE
                                             ASSOC_ARRAYS_OPT  = ABAP_TRUE
                                             NAME_MAPPINGS     = VALUE #(
                                                                           ( ABAP = 'ACCEPTANCE_PERFORMED_AT_VEHICL' JSON = 'acceptancePerformedAtVehicle' )
                                                                        )
                                   CHANGING  DATA              = RESPONSE_SUCCESS ).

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
*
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
  endmethod.


  method UPDATE_PARTS.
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
                                                                             API_RESOURCE     = 'PARTS'
                                                                             CRUD_TYPE        = 'PATCH'
                                                                             BY_ID            = 'X' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'PARTS'
                                                                CRUD_TYPE        = 'PATCH'
                                                                BY_ID            = 'X' ]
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
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON              = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-USER
*                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-USER
*                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-NONE
                                             ASSOC_ARRAYS      = ABAP_TRUE
                                             ASSOC_ARRAYS_OPT = ABAP_TRUE
                                             NAME_MAPPINGS     = VALUE #(
                                                                           ( ABAP = 'ACCEPTANCE_PERFORMED_AT_VEHICL' JSON = 'acceptancePerformedAtVehicle' )
                                                                        )
                                   CHANGING  DATA              = RESPONSE_SUCCESS ).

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
*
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
  endmethod.


  METHOD CREATE_ITEMS2PARTS.

    IF ORDER IS BOUND       AND
       JOBNR IS NOT INITIAL AND
       JOBNR NE '00000'     AND
       LINE_EXISTS( ORDER->MT_JOB_COM[ JOBNR = JOBNR ] ).

      SELECT
        FROM MARA
      FIELDS MATNR, ZZPART_NUMBER
         FOR ALL ENTRIES IN @ORDER->MT_VBAP_COM
       WHERE MATNR = @ORDER->MT_VBAP_COM-MATNR18
         AND ZZPART_NUMBER IS NOT INITIAL
        INTO TABLE @DATA(LT_MATERIALS).

      DATA(JOB) = ORDER->MT_JOB_COM[ JOBNR = JOBNR ].

      DATA: R_POSNR TYPE RANGE OF /DBE/VBAP-POSNR.

      IF POSNR IS NOT INITIAL.
        APPEND VALUE #( SIGN = 'I' OPTION = 'EQ' LOW = POSNR ) TO R_POSNR.
      ENDIF.

      IF IS_UNREJECTED = ABAP_TRUE .

        PARTS = VALUE #( FOR PART IN ORDER->MT_VBAP_COM
                         WHERE ( JOBS = JOB-JOBNR AND ITCANC = SPACE AND CHGND = 'U' AND ( ITCAT = 'P002' OR ITCAT = 'P009' ) AND POSNR IN R_POSNR )
                         (
                           DMS_EXTERNAL_ID         = PART-POSNR

                           " Central (Mercedes-Benz) or local (DMS) origin of the operation.
                           " Either the value transferred from DMS or the calculated from the operation number.
                           DMS_ORIGIN              = 'LOCAL'

                           " Defines the order in which the operations should be shown in the application, to have the same order in every application.
                           " If not provided by the consumer it is automatically calculated in the order a list of operations are provided.
                           SEQUENCE_NUMBER         = PART-POSNR

                           " The origin system of this operation.
                           " Valid values: EREPKO,SPPS,DMS,MEASURE,ASRA,OFFER,TIPS,IW,ORDER,ODUS,RPR,KDM,TIS,WX,RAPIT,XPS,XMP,FMPS,ATC
                           ORIGIN                  = 'DMS'

                           " The EPC/DMS compatible unique part number without ES1 and ES2.
                           " All of the official Mercedes-Benz part types (A, B, C, Q, X, .." + ".) are supported.
                           " The format that is accepted here of these types is the INSERT format.
                           "The part types and formats are " + "documented in the LogBus TNR structure excel file." + "If the format does not match the part is saved as an unidentified part.
                           PART_NUMBER             = CONDENSE( PART-ITOBJID )
*                         PART_NUMBER             = COND #( WHEN LINE_EXISTS( LT_MATERIALS[ MATNR = ITEM_P-MATNR18 ] )
*                                                           THEN LT_MATERIALS[ MATNR = ITEM_P-MATNR18 ]-ZZPART_NUMBER
*                                                           ELSE ITEM_P-MATNR18 )

                           " The EPC/DMS compatible unique part number without ES1 and ES2.
                           " All of the official Mercedes-Benz part types (A, B, C, Q, X, …​) are supported.
                           " The format that is accepted here of these types is the INSERT format.
                           " The part types and formats are documented in the LogBus TNR structure excel file.If the format does not match the part is saved as an unidentified part.
                           PART                    = VALUE #(
                                                              ES1    = '' " Either null or size exactly 2
                                                              ES2    = '' " Either null or size exactly 4
                                                              NUMBER = '' "
                                                            )

                           " A textual description of this part. Size must be between 0 and 150 inclusive
                           DESCRIPTION             = |{ PART-DESCR1 } { PART-DESCR2 } { PART-DESCR3 } { PART-DESCR4 }|

                           " The part’s name. Must match the regular expression ^((?!\$\{).)*$, Must not be null, Size must be between 0 and 100 inclusive
                           NAME                    = |{ PART-DESCR1 } { PART-DESCR2 } { PART-DESCR3 } { PART-DESCR4 }|

                           QUANTITY                = CONDENSE( CONV STRING( PART-ZMENG ) )

                           DAMAGE_CAUSING_PART     = COND #( WHEN PART-CAUSP = 'X' THEN 'true' ELSE 'false' )

*                        " The name of the price of this operation.
                           PRICE_NAME              = 'SAP Pricing'

                           " The gross-price (with VAT) of this operation.
                           PRICE_GROSS_VALUE       = CONDENSE( CONV STRING( PART-BRTWR ) )

                           " The net-price (without VAT) of this operation.
                           PRICE_NET_VALUE         = CONDENSE( CONV STRING( PART-NETWR ) )

                           " The date and time on which the dms price was changed the last time. The value is only update if a price is provided in the same request.
                           LAST_DMS_PRICE_UPDATE   = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }Z|

                           " Flag indicating whether this part is critical. Defaults to 'false'.
                           CRITICAL                = 'true'

                           " Defines all possible (and RETACC relevant) stages for the availability of a part.
                           " Valid values: AVAILABLE_IMMEDIATELY, AVAILABLE_IN_1_TO_2_DAYS, NOT_AVAILABLE, NOT_AVAILABLE_DUE_TO_ERROR
                           AVAILABILITY_LEVEL      = 'AVAILABLE_IMMEDIATELY'

                           " The date and time on which the availability determination was done.
                           " Valid values: Date and time strings formatted according to ISO-8601, e.g. "2014-02-07T14:58:48.723Z"
                           AVAILABILITY_DATE       = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }Z|

                           " Flag indicating whether this operation is completed. Defaults to 'false'.
                           COMPLETED               = 'false'

                           " Flag indicating whether this operation is a refund. Defaults to 'false'.
                           REFUND                  = COND #( WHEN PART-/DBE/BACKLOG = 'X' THEN 'true' )

                           " The code of invoice this operation belongs to.
                           INVOICE_CODE            = COND #( WHEN PART-MBLNR IS NOT INITIAL THEN PART-MBLNR ELSE '' )
*                         INVOICE_CODE            = ''

                           " An array of fault location codes for this part.
                           FAULT_LOCATIONS         = VALUE #( )

                           " The name of the role who created this operation.
                           " Valid values: SERVICEADVISOR, TECHNICIAN
                           CREATED_BY_ROLE         = 'SERVICEADVISOR'

                           " Mark any editing restrictions for the position. Usually set by the DMS. When this is null NONE must be assumed.
                           " The DMS interface has different names for the values below

                           " |-------------------|----------------------------------------------------------------|
                           " | DMS    |  XJS     |               Description                                      |
                           " |-------------------|----------------------------------------------------------------|
                           " | DELETE |  NONE    | The position can be changed as the user likes                  |
                           " | EDIT   |  DELETE  | The position can be modified but can NOT be deleted            |
                           " | LOCK   |  LOCKED  | The position must be neither modified nor deleted              |
                           " |------------------------------------------------------------------------------------|
                           EDIT_RESTRICTED         = 'NONE'

                           " Optional status comment when an edit restriction is in place. Usually set by the DMS.
                           EDIT_RESTRICTED_COMMENT = ''

                         )
                       ).

      ELSE.


        PARTS = VALUE #( FOR PART IN ORDER->MT_VBAP_COM
                         WHERE ( JOBS = JOB-JOBNR AND ITCANC = SPACE AND ( CHGND = 'I' OR CHGND = ' ' ) AND ( ITCAT = 'P002' OR ITCAT = 'P009' ) AND POSNR IN R_POSNR )
                         (
                           DMS_EXTERNAL_ID         = PART-POSNR

                           " Central (Mercedes-Benz) or local (DMS) origin of the operation.
                           " Either the value transferred from DMS or the calculated from the operation number.
                           DMS_ORIGIN              = 'LOCAL'

                           " Defines the order in which the operations should be shown in the application, to have the same order in every application.
                           " If not provided by the consumer it is automatically calculated in the order a list of operations are provided.
                           SEQUENCE_NUMBER         = PART-POSNR

                           " The origin system of this operation.
                           " Valid values: EREPKO,SPPS,DMS,MEASURE,ASRA,OFFER,TIPS,IW,ORDER,ODUS,RPR,KDM,TIS,WX,RAPIT,XPS,XMP,FMPS,ATC
                           ORIGIN                  = 'DMS'

                           " The EPC/DMS compatible unique part number without ES1 and ES2.
                           " All of the official Mercedes-Benz part types (A, B, C, Q, X, .." + ".) are supported.
                           " The format that is accepted here of these types is the INSERT format.
                           "The part types and formats are " + "documented in the LogBus TNR structure excel file." + "If the format does not match the part is saved as an unidentified part.
                           PART_NUMBER             = CONDENSE( PART-ITOBJID )
*                         PART_NUMBER             = COND #( WHEN LINE_EXISTS( LT_MATERIALS[ MATNR = ITEM_P-MATNR18 ] )
*                                                           THEN LT_MATERIALS[ MATNR = ITEM_P-MATNR18 ]-ZZPART_NUMBER
*                                                           ELSE ITEM_P-MATNR18 )

                           " The EPC/DMS compatible unique part number without ES1 and ES2.
                           " All of the official Mercedes-Benz part types (A, B, C, Q, X, …​) are supported.
                           " The format that is accepted here of these types is the INSERT format.
                           " The part types and formats are documented in the LogBus TNR structure excel file.If the format does not match the part is saved as an unidentified part.
                           PART                    = VALUE #(
                                                              ES1    = '' " Either null or size exactly 2
                                                              ES2    = '' " Either null or size exactly 4
                                                              NUMBER = '' "
                                                            )

                           " A textual description of this part. Size must be between 0 and 150 inclusive
                           DESCRIPTION             = |{ PART-DESCR1 } { PART-DESCR2 } { PART-DESCR3 } { PART-DESCR4 }|

                           " The part’s name. Must match the regular expression ^((?!\$\{).)*$, Must not be null, Size must be between 0 and 100 inclusive
                           NAME                    = |{ PART-DESCR1 } { PART-DESCR2 } { PART-DESCR3 } { PART-DESCR4 }|

                           QUANTITY                = CONDENSE( CONV STRING( PART-ZMENG ) )

                           DAMAGE_CAUSING_PART     = COND #( WHEN PART-CAUSP = 'X' THEN 'true' ELSE 'false' )

*                        " The name of the price of this operation.
                           PRICE_NAME              = 'SAP Pricing'

                           " The gross-price (with VAT) of this operation.
                           PRICE_GROSS_VALUE       = CONDENSE( CONV STRING( PART-BRTWR ) )

                           " The net-price (without VAT) of this operation.
                           PRICE_NET_VALUE         = CONDENSE( CONV STRING( PART-NETWR ) )

                           " The date and time on which the dms price was changed the last time. The value is only update if a price is provided in the same request.
                           LAST_DMS_PRICE_UPDATE   = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }Z|

                           " Flag indicating whether this part is critical. Defaults to 'false'.
                           CRITICAL                = 'true'

                           " Defines all possible (and RETACC relevant) stages for the availability of a part.
                           " Valid values: AVAILABLE_IMMEDIATELY, AVAILABLE_IN_1_TO_2_DAYS, NOT_AVAILABLE, NOT_AVAILABLE_DUE_TO_ERROR
                           AVAILABILITY_LEVEL      = 'AVAILABLE_IMMEDIATELY'

                           " The date and time on which the availability determination was done.
                           " Valid values: Date and time strings formatted according to ISO-8601, e.g. "2014-02-07T14:58:48.723Z"
                           AVAILABILITY_DATE       = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }Z|

                           " Flag indicating whether this operation is completed. Defaults to 'false'.
                           COMPLETED               = 'false'

                           " Flag indicating whether this operation is a refund. Defaults to 'false'.
                           REFUND                  = COND #( WHEN PART-/DBE/BACKLOG = 'X' THEN 'true' )

                           " The code of invoice this operation belongs to.
                           INVOICE_CODE            = COND #( WHEN PART-MBLNR IS NOT INITIAL THEN PART-MBLNR ELSE '' )
*                         INVOICE_CODE            = ''

                           " An array of fault location codes for this part.
                           FAULT_LOCATIONS         = VALUE #( )

                           " The name of the role who created this operation.
                           " Valid values: SERVICEADVISOR, TECHNICIAN
                           CREATED_BY_ROLE         = 'SERVICEADVISOR'

                           " Mark any editing restrictions for the position. Usually set by the DMS. When this is null NONE must be assumed.
                           " The DMS interface has different names for the values below

                           " |-------------------|----------------------------------------------------------------|
                           " | DMS    |  XJS     |               Description                                      |
                           " |-------------------|----------------------------------------------------------------|
                           " | DELETE |  NONE    | The position can be changed as the user likes                  |
                           " | EDIT   |  DELETE  | The position can be modified but can NOT be deleted            |
                           " | LOCK   |  LOCKED  | The position must be neither modified nor deleted              |
                           " |------------------------------------------------------------------------------------|
                           EDIT_RESTRICTED         = 'NONE'

                           " Optional status comment when an edit restriction is in place. Usually set by the DMS.
                           EDIT_RESTRICTED_COMMENT = ''

                         )
                       ).

      ENDIF.
    ENDIF.

  ENDMETHOD.


  METHOD UPDATE_ITEM2PART.

    IF ITEM IS NOT INITIAL AND ( ITEM-ITCAT = 'P002' OR ITEM-ITCAT = 'P009' ).

      PART = VALUE #(
                      DMS_EXTERNAL_ID         = ITEM-POSNR

                      " The origin system of this operation.
                      " Valid values: EREPKO,SPPS,DMS,MEASURE,ASRA,OFFER,TIPS,IW,ORDER,ODUS,RPR,KDM,TIS,WX,RAPIT,XPS,XMP,FMPS,ATC
                      ORIGIN                  = COND #( WHEN ITEM-ZZ_ITEM_ORIGIN IS NOT INITIAL THEN ITEM-ZZ_ITEM_ORIGIN ELSE 'DMS' )

                      " Central (Mercedes-Benz) or local (DMS) origin of the operation.
                      " Either the value transferred from DMS or the calculated from the operation number.
                      DMS_ORIGIN              = COND #( WHEN ITEM-ZZ_ITEM_DMS_ORIGIN IS NOT INITIAL THEN ITEM-ZZ_ITEM_DMS_ORIGIN ELSE 'LOCAL' )

                      " Defines the order in which the operations should be shown in the application, to have the same order in every application.
                      " If not provided by the consumer it is automatically calculated in the order a list of operations are provided.
                      SEQUENCE_NUMBER         = ITEM-POSNR

                      " The EPC/DMS compatible unique part number without ES1 and ES2.
                      " All of the official Mercedes-Benz part types (A, B, C, Q, X, .." + ".) are supported.
                      " The format that is accepted here of these types is the INSERT format.
                      "The part types and formats are " + "documented in the LogBus TNR structure excel file." + "If the format does not match the part is saved as an unidentified part.
                      PART_NUMBER             = CONDENSE( ITEM-ITOBJID )
*                      PART_NUMBER             = COND #( WHEN LINE_EXISTS( LT_MATERIALS[ MATNR = ITEM_P-MATNR18 ] )
*                                                        THEN LT_MATERIALS[ MATNR = ITEM_P-MATNR18 ]-ZZPART_NUMBER
*                                                        ELSE ITEM_P-MATNR18 )

                      " The EPC/DMS compatible unique part number without ES1 and ES2.
                      " All of the official Mercedes-Benz part types (A, B, C, Q, X, …​) are supported.
                      " The format that is accepted here of these types is the INSERT format.
                      " The part types and formats are documented in the LogBus TNR structure excel file.If the format does not match the part is saved as an unidentified part.
                      PART                    = VALUE #(
                                                         ES1    = '' " Either null or size exactly 2
                                                         ES2    = '' " Either null or size exactly 4
                                                         NUMBER = '' "
                                                       )

                      " A textual description of this part. Size must be between 0 and 150 inclusive
                      DESCRIPTION             = |{ ITEM-DESCR1 } { ITEM-DESCR2 } { ITEM-DESCR3 } { ITEM-DESCR4 }|

                      " The part’s name. Must match the regular expression ^((?!\$\{).)*$, Must not be null, Size must be between 0 and 100 inclusive
                      NAME                    = |{ ITEM-DESCR1 } { ITEM-DESCR2 } { ITEM-DESCR3 } { ITEM-DESCR4 }|

                      QUANTITY                = CONDENSE( CONV STRING( ITEM-ZMENG ) )

                      DAMAGE_CAUSING_PART     = COND #( WHEN ITEM-CAUSP = 'X' THEN 'true' ELSE 'false' )

*                     " The name of the price of this operation.
                      PRICE_NAME              = 'SAP Pricing'

                      " The gross-price (with VAT) of this operation.
                      PRICE_GROSS_VALUE       = CONDENSE( CONV STRING( ITEM-BRTWR ) )

                      " The net-price (without VAT) of this operation.
                      PRICE_NET_VALUE         = CONDENSE( CONV STRING( ITEM-NETWR ) )

                      " The date and time on which the dms price was changed the last time. The value is only update if a price is provided in the same request.
                      LAST_DMS_PRICE_UPDATE   = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }Z|

                      " Flag indicating whether this part is critical. Defaults to 'false'.
                      CRITICAL                = 'true'

                      " Defines all possible (and RETACC relevant) stages for the availability of a part.
                      " Valid values: AVAILABLE_IMMEDIATELY, AVAILABLE_IN_1_TO_2_DAYS, NOT_AVAILABLE, NOT_AVAILABLE_DUE_TO_ERROR
                      AVAILABILITY_LEVEL      = 'AVAILABLE_IMMEDIATELY'

                      " The date and time on which the availability determination was done.
                      " Valid values: Date and time strings formatted according to ISO-8601, e.g. "2014-02-07T14:58:48.723Z"
                      AVAILABILITY_DATE       = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }Z|

                      " Flag indicating whether this operation is completed. Defaults to 'false'.
                      COMPLETED               = 'false'

                      " Flag indicating whether this operation is a refund. Defaults to 'false'.
                      REFUND                  = COND #( WHEN ITEM-/DBE/BACKLOG = 'X' THEN 'true' )

                      " The code of invoice this operation belongs to.
                      INVOICE_CODE            = COND #( WHEN ITEM-MBLNR IS NOT INITIAL THEN ITEM-MBLNR ELSE '' )
*                      INVOICE_CODE            = ''

                      " An array of fault location codes for this part.
                      FAULT_LOCATIONS         = VALUE #( )

                      " The name of the role who created this operation.
                      " Valid values: SERVICEADVISOR, TECHNICIAN
                      CREATED_BY_ROLE         = 'SERVICEADVISOR'

                      " Mark any editing restrictions for the position. Usually set by the DMS. When this is null NONE must be assumed.
                      " The DMS interface has different names for the values below

                      " |--------|-----------|----------------------------------------------------------------|
                      " | DMS    |  XJS      |               Description                                      |
                      " |--------|-----------|----------------------------------------------------------------|
                      " | DELETE |  NONE     | The position can be changed as the user likes                  |
                      " | EDIT   |  DELETE   | The position can be modified but can NOT be deleted            |
                      " | LOCK   |  LOCKED   | The position must be neither modified nor deleted              |
                      " |--------|-----------|----------------------------------------------------------------|
                      EDIT_RESTRICTED         = 'NONE'

                      " Optional status comment when an edit restriction is in place. Usually set by the DMS.
                      EDIT_RESTRICTED_COMMENT = ''
      ).

    ENDIF.

  ENDMETHOD.
ENDCLASS.
