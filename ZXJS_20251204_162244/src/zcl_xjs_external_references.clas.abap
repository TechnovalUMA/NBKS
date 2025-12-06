class ZCL_XJS_EXTERNAL_REFERENCES definition
  public
  final
  create private .

public section.
  type-pools ZXJST .

  class-methods GET_INSTANCE
    returning
      value(RO_XJS_EXTERNAL_REF) type ref to ZCL_XJS_EXTERNAL_REFERENCES .
  methods CREATE_EXTERNAL_REFERENCE
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(JOB_IDENTIFIER) type STRING optional
      value(CC_IDENTIFIER) type STRING optional
      value(ATT_IDENTIFIER) type STRING optional
      value(SM_IDENTIFIER) type STRING optional
      value(REQUEST_BODY) type ZXJST_T_EXTREF_REQ
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_EXTREF_RBP_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods GET_EXTERNAL_REFERENCE
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(JOB_IDENTIFIER) type STRING default '3000543503'
      value(CC_IDENTIFIER) type STRING optional
      value(ATT_IDENTIFIER) type STRING optional
      value(SM_IDENTIFIER) type STRING optional
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_EXTREF_RBP_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods GET_EXTERNAL_REFERENCE_BY_ID
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING optional
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_EXTREF_RBI_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods DELETE_EXTERNAL_REFERENCE
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING optional
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_EXTREF_RBI_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods GET_ETAG
    importing
      !COMPANY_CODE type BUKRS default '2150'
      !SERVER type ZXP_DE_SERVER default 'PREPROD'
      !IDENTIFIER type STRING
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    returning
      value(ETAG) type STRING .
  PROTECTED SECTION.
  PRIVATE SECTION.

    CLASS-DATA MO_INSTANCE TYPE REF TO ZCL_XJS_EXTERNAL_REFERENCES .
    DATA LO_AUTHENTICATE TYPE REF TO ZCL_XP_AUTHENTICATE .
    DATA LO_DATABASE TYPE REF TO ZCL_XP_DATABASE .
    DATA LO_HTTP_CLIENT TYPE REF TO ZCL_XP_HTTP_CLIENT .

    METHODS CONSTRUCTOR .
ENDCLASS.



CLASS ZCL_XJS_EXTERNAL_REFERENCES IMPLEMENTATION.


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


  METHOD CREATE_EXTERNAL_REFERENCE.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&  this get api has 3 parameters:
*&      1. customerConcern|dentifier
*&      2. jobldentifier
*&      3. serviceMeasureldentifier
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
          LT_PARAMETERS           TYPE /IWBEP/T_MGW_NAME_VALUE_PAIR,
          LS_PARAMETER            TYPE /IWBEP/S_MGW_NAME_VALUE_PAIR.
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

    IF JOB_IDENTIFIER IS NOT INITIAL.
      APPEND VALUE #( NAME = |jobIdentifier|             VALUE = |{ JOB_IDENTIFIER }| ) TO LT_PARAMETERS.
    ELSEIF CC_IDENTIFIER IS NOT INITIAL.
      APPEND VALUE #( NAME = |customerConcernIdentifier| VALUE = |{ CC_IDENTIFIER }| ) TO LT_PARAMETERS.
    ELSEIF ATT_IDENTIFIER IS NOT INITIAL.
      APPEND VALUE #( NAME = |attachmentIdentifier|      VALUE = |{ ATT_IDENTIFIER }| ) TO LT_PARAMETERS.
    ELSEIF SM_IDENTIFIER IS NOT INITIAL.
      APPEND VALUE #( NAME = |serviceMeasureIdentifier|  VALUE = |{ SM_IDENTIFIER }| ) TO LT_PARAMETERS.
    ENDIF.

    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                             APPLICATION_TYPE = 'XJS'
                                                                             API_RESOURCE     = 'EXTERNALREFERENCES'
                                                                             CRUD_TYPE        = 'POST'
                                                                             BY_ID            = '' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'EXTERNALREFERENCES'
                                                                CRUD_TYPE        = 'POST'
                                                                BY_ID            = '' ]
                                )
        IV_TOKEN        = EV_ACCESS_TOKEN
        IT_PARAMETERS   = LT_PARAMETERS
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
**    REQUEST_BODY = VALUE #(
**    ).
*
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

**         HTTP Code 200! Success!
*          MESSAGE S000(ZXJS).
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).
*
**         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).
*
**         HTTP Code 500! Server Error!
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


  METHOD DELETE_EXTERNAL_REFERENCE.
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
          LS_PARAMETER            TYPE /IWBEP/S_MGW_NAME_VALUE_PAIR.
*& -------------------------------------------------------------------------- *
    IF SY-UNAME = 'AHMED.NASR'.
      BREAK-POINT.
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
                                                                             API_RESOURCE     = 'EXTERNALREFERENCES'
                                                                             CRUD_TYPE        = 'DELETE'
                                                                             BY_ID            = 'X' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'EXTERNALREFERENCES'
                                                                CRUD_TYPE        = 'DELETE'
                                                                BY_ID            = 'X'  ]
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

**         HTTP Code 200! Success!
*          MESSAGE S000(ZXJS).
*        WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
*          /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
*                                               PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
*                                     CHANGING  DATA        = RESPONSE_ERROR ).
*
**         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).
*
**         HTTP Code 500! Server Error!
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
                                                                             API_RESOURCE     = 'EXTERNALREFERENCES'
                                                                             CRUD_TYPE        = 'GET'
                                                                             BY_ID            = 'X' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'EXTERNALREFERENCES'
                                                                CRUD_TYPE        = 'GET'
                                                                BY_ID            = 'X'  ]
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
  ENDMETHOD.


  METHOD GET_EXTERNAL_REFERENCE.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&  this get api has 3 parameters:
*&      1. customerConcern|dentifier
*&      2. jobldentifier
*&      3. serviceMeasureldentifier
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
          LT_PARAMETERS           TYPE /IWBEP/T_MGW_NAME_VALUE_PAIR,
          LS_PARAMETER            TYPE /IWBEP/S_MGW_NAME_VALUE_PAIR.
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

    IF JOB_IDENTIFIER IS NOT INITIAL.
      APPEND VALUE #( NAME = |jobIdentifier|             VALUE = |{ JOB_IDENTIFIER }| ) TO LT_PARAMETERS.
    ELSEIF CC_IDENTIFIER IS NOT INITIAL.
      APPEND VALUE #( NAME = |customerConcernIdentifier| VALUE = |{ CC_IDENTIFIER }| ) TO LT_PARAMETERS.
    ELSEIF ATT_IDENTIFIER IS NOT INITIAL.
      APPEND VALUE #( NAME = |attachmentIdentifier|      VALUE = |{ ATT_IDENTIFIER }| ) TO LT_PARAMETERS.
    ELSEIF SM_IDENTIFIER IS NOT INITIAL.
      APPEND VALUE #( NAME = |serviceMeasureIdentifier|  VALUE = |{ SM_IDENTIFIER }| ) TO LT_PARAMETERS.
    ENDIF.

    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                             APPLICATION_TYPE = 'XJS'
                                                                             API_RESOURCE     = 'EXTERNALREFERENCES'
                                                                             CRUD_TYPE        = 'GET'
                                                                             BY_ID            = '' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'EXTERNALREFERENCES'
                                                                CRUD_TYPE        = 'GET'
                                                                BY_ID            = '' ]
                                )
        IV_TOKEN        = EV_ACCESS_TOKEN
        IT_PARAMETERS   = LT_PARAMETERS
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

**         HTTP Code 200! Success!
        MESSAGE S000(ZXJS).
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).
*
**         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).
*
**         HTTP Code 500! Server Error!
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


  METHOD GET_EXTERNAL_REFERENCE_BY_ID.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&  this get api has 3 parameters:
*&      1. customerConcern|dentifier
*&      2. jobldentifier
*&      3. serviceMeasureldentifier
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
          LS_PARAMETER            TYPE /IWBEP/S_MGW_NAME_VALUE_PAIR.
*& -------------------------------------------------------------------------- *
    IF SY-UNAME = 'AHMED.NASR'.
      BREAK-POINT.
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
                                                                             API_RESOURCE     = 'EXTERNALREFERENCES'
                                                                             CRUD_TYPE        = 'GET'
                                                                             BY_ID            = 'X' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'EXTERNALREFERENCES'
                                                                CRUD_TYPE        = 'GET'
                                                                BY_ID            = 'X'  ]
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

**         HTTP Code 200! Success!
*          MESSAGE S000(ZXJS).
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).

**         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
      WHEN '5'.                                        " Internal server error or technical error
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                   CHANGING  DATA        = RESPONSE_ERROR ).
*
**         HTTP Code 500! Server Error!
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
    RO_XJS_EXTERNAL_REF = MO_INSTANCE.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.
ENDCLASS.
