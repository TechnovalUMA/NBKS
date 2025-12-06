class ZCL_XJS_CUSTOMER_CONCERNS definition
  public
  final
  create private .

public section.
  type-pools ZXJST .

  class-methods GET_INSTANCE
    returning
      value(RO_XJS_CUSTOMER_CONCERNS) type ref to ZCL_XJS_CUSTOMER_CONCERNS .
  methods CREATE_CC
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(REQUEST_BODY) type ZXJST_TT_CC_REQ
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_CC_RBP_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods GET_CC_BY_ID
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING optional
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_CC_RBI_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods UPDATE_CC
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING optional
      value(REQUEST_BODY) type ZXJST_T_CC_UDPT_REQ
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_CC_UDPT_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods DELETE_CC
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING optional
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type STRING
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods MOVE_CC
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING optional
      value(REQUEST_BODY) type ZXJST_T_CC_MOVE_REQ
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_CC_MOVE_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods REJECT_CC
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING
      value(REQUEST_BODY) type ZXJST_T_CC_REJECT_REQ
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_CC_REJECT_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods REJECT_TO_OPEN_CC
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(IDENTIFIER) type STRING
      value(REQUEST_BODY) type ZXJST_T_CC_REJECT_REQ
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_T_CC_REJECT_RES
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  methods GET_ETAG
    importing
      !COMPANY_CODE type BUKRS default '2150'
      !SERVER type ZXP_DE_SERVER default 'PREPROD'
      !IDENTIFIER type STRING
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    returning
      value(ETAG) type STRING .
  class-methods UPDATE_JOB2CC
    importing
      !JOB type /DBE/JOB_COM
    returning
      value(CC) type ZXJST_T_CC_UDPT_REQ .
  class-methods GET_LONGTEXT
    importing
      !IV_ORDERID type /DBE/VBELN_VA
      !IV_JOBNR type /DBE/JOBNR
      !IV_TDID type TDID
      !IV_ALL_LANG type ABAP_BOOL default ABAP_FALSE
      !IV_TDOBJECT type TDOBJECT
    returning
      value(RV_STRING) type STRING .
  class-methods CREATE_JOB2CC
    importing
      !JOBNR type /DBE/JOBNR
      !ORDER type ref to /DBE/CL_ORDER
      !WITH_PARTS_OPERATIONS type XFELD default ABAP_TRUE
    returning
      value(CC) type ZXJST_T_CC_REQ .
protected section.
private section.

  class-data MO_INSTANCE type ref to ZCL_XJS_CUSTOMER_CONCERNS .
  data LO_AUTHENTICATE type ref to ZCL_XP_AUTHENTICATE .
  data LO_DATABASE type ref to ZCL_XP_DATABASE .
  data LO_HTTP_CLIENT type ref to ZCL_XP_HTTP_CLIENT .

  methods CONSTRUCTOR .
ENDCLASS.



CLASS ZCL_XJS_CUSTOMER_CONCERNS IMPLEMENTATION.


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


  METHOD CREATE_CC.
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
    LOOP AT REQUEST_BODY ASSIGNING FIELD-SYMBOL(<CC>).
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
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                             APPLICATION_TYPE = 'XJS'
                                                                             API_RESOURCE     = 'CUSTOMERCONCERNS'
                                                                             CRUD_TYPE        = 'POST'
                                                                             BY_ID            = ''
                                                                             ACTION           = '' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'CUSTOMERCONCERNS'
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
*
*     Serialize the JSON string into the matching deep datatype
    /UI2/CL_JSON=>SERIALIZE(
      EXPORTING
        DATA             = REQUEST_BODY                                 " Data to serialize
        PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE         " Pretty Print property names
        COMPRESS         = ABAP_TRUE                                    " Skip empty elements
        ASSOC_ARRAYS     = ABAP_TRUE                                    " Serialize tables with unique keys as associative array
        ASSOC_ARRAYS_OPT = ABAP_TRUE                                    " Optimize rendering of name-value maps
*       NAME_MAPPINGS    = VALUE #(
*                                    ( ABAP = '' JSON = '' )
*                                  )
      RECEIVING
        R_JSON           = R_JSON                                            " JSON string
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
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON             = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-USER
*                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-USER
*                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-NONE
                                             ASSOC_ARRAYS     = ABAP_TRUE
                                             ASSOC_ARRAYS_OPT = ABAP_TRUE
                                             NAME_MAPPINGS    = VALUE #(
                                                                          ( ABAP = 'ACCEPTANCE_PERFORMED_AT_VEHICL' JSON = 'acceptancePerformedAtVehicle' )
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
  ENDMETHOD.


  method DELETE_CC.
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
                                                                             API_RESOURCE     = 'CUSTOMERCONCERNS'
                                                                             CRUD_TYPE        = 'DELETE'
                                                                             BY_ID            = 'X'
                                                                             ACTION           = '' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'CUSTOMERCONCERNS'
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


  method GET_CC_BY_ID.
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
                                                                             API_RESOURCE     = 'CUSTOMERCONCERNS'
                                                                             CRUD_TYPE        = 'GET'
                                                                             BY_ID            = 'X'
                                                                             ACTION           = '' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'CUSTOMERCONCERNS'
                                                                CRUD_TYPE        = 'GET'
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
                                                                             API_RESOURCE     = 'CUSTOMERCONCERNS'
                                                                             CRUD_TYPE        = 'GET'
                                                                             BY_ID            = 'X'
                                                                             ACTION           = '' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'CUSTOMERCONCERNS'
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
    RO_XJS_CUSTOMER_CONCERNS = MO_INSTANCE.
*& -------------------------------------------------------------------------- *
  endmethod.


  method MOVE_CC.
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
                                                                             API_RESOURCE     = 'CUSTOMERCONCERNS'
                                                                             CRUD_TYPE        = 'POST'
                                                                             BY_ID            = 'X'
                                                                             ACTION           = 'MOVE' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'CUSTOMERCONCERNS'
                                                                CRUD_TYPE        = 'POST'
                                                                BY_ID            = 'X'
                                                                ACTION           = 'MOVE' ]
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
        DATA             = REQUEST_BODY                                 " Data to serialize
        PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE         " Pretty Print property names
        COMPRESS         = ABAP_TRUE                                    " Skip empty elements
        ASSOC_ARRAYS     = ABAP_TRUE                                    " Serialize tables with unique keys as associative array
        ASSOC_ARRAYS_OPT = ABAP_TRUE                                    " Optimize rendering of name-value maps
*        NAME_MAPPINGS    = VALUE #(
*                                    ( ABAP = '' JSON = '' )
*                                  )
      RECEIVING
        R_JSON      = R_JSON                                            " JSON string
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

    LIF_HTTP_CLIENT->REQUEST->SET_FORM_FIELDS(
      FIELDS = VALUE #( FOR PARAMETER IN IT_PARAMETERS
                        ( NAME = PARAMETER-NAME VALUE = PARAMETER-VALUE )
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


  method REJECT_CC.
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
                                                                             API_RESOURCE     = 'CUSTOMERCONCERNS'
                                                                             CRUD_TYPE        = 'POST'
                                                                             BY_ID            = 'X'
                                                                             ACTION           = 'REJECT' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER             = SERVER
                                                                  APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE       = 'CUSTOMERCONCERNS'
                                                                CRUD_TYPE          = 'POST'
                                                                BY_ID              = 'X'
                                                                ACTION             = 'REJECT' ]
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
        DATA             = REQUEST_BODY                                 " Data to serialize
        PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE         " Pretty Print property names
        COMPRESS         = ABAP_TRUE                                    " Skip empty elements
        ASSOC_ARRAYS     = ABAP_TRUE                                    " Serialize tables with unique keys as associative array
        ASSOC_ARRAYS_OPT = ABAP_TRUE                                    " Optimize rendering of name-value maps
*        NAME_MAPPINGS    = VALUE #(
*                                    ( ABAP = '' JSON = '' )
*                                  )
      RECEIVING
        R_JSON      = R_JSON                                            " JSON string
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


  METHOD REJECT_TO_OPEN_CC.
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
                                                                             API_RESOURCE     = 'CUSTOMERCONCERNS'
                                                                             CRUD_TYPE        = 'POST'
                                                                             BY_ID            = 'X'
                                                                             ACTION           = 'REJECT_TO_OPEN' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'CUSTOMERCONCERNS'
                                                                CRUD_TYPE        = 'POST'
                                                                BY_ID            = 'X'
                                                                ACTION           = 'REJECT_TO_OPEN' ]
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
        DATA             = REQUEST_BODY                                 " Data to serialize
        PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE         " Pretty Print property names
        COMPRESS         = ABAP_TRUE                                    " Skip empty elements
        ASSOC_ARRAYS     = ABAP_TRUE                                    " Serialize tables with unique keys as associative array
        ASSOC_ARRAYS_OPT = ABAP_TRUE                                    " Optimize rendering of name-value maps
*       NAME_MAPPINGS    = VALUE #(
*                                    ( ABAP = '' JSON = '' )
*                                  )
      RECEIVING
        R_JSON           = R_JSON                                            " JSON string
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
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON             = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-USER
*                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-USER
*                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-NONE
                                             ASSOC_ARRAYS     = ABAP_TRUE
                                             ASSOC_ARRAYS_OPT = ABAP_TRUE
                                             NAME_MAPPINGS    = VALUE #(
                                                                          ( ABAP = 'ACCEPTANCE_PERFORMED_AT_VEHICL' JSON = 'acceptancePerformedAtVehicle' )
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
  ENDMETHOD.


  METHOD UPDATE_CC.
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
    DATA(CC_TITLE)                              = XCO_CP=>STRING( REQUEST_BODY-TITLE ).
    REQUEST_BODY-TITLE                          = CC_TITLE->FROM( 1 )->TO( 180 )->VALUE.

    DATA(CC_CSN)                                = XCO_CP=>STRING( REQUEST_BODY-CUSTOMER_STATEMENT_NOTE ).
    REQUEST_BODY-CUSTOMER_STATEMENT_NOTE        = CC_CSN->FROM( 1 )->TO( 300 )->VALUE.

    DATA(CC_COMMENT)                            = XCO_CP=>STRING( REQUEST_BODY-COMMENT ).
    REQUEST_BODY-COMMENT                        = CC_COMMENT->FROM( 1 )->TO( 300 )->VALUE.

    DATA(CC_CORRECTION)                         = XCO_CP=>STRING( REQUEST_BODY-CORRECTION ).
    REQUEST_BODY-CORRECTION                     = CC_CORRECTION->FROM( 1 )->TO( 300 )->VALUE.

    DATA(CC_CAUSE)                              = XCO_CP=>STRING( REQUEST_BODY-CAUSE ).
    REQUEST_BODY-CAUSE                          = CC_CAUSE->FROM( 1 )->TO( 4000 )->VALUE.

    DATA(CC_REMEDY)                             = XCO_CP=>STRING( REQUEST_BODY-REMEDY ).
    REQUEST_BODY-REMEDY                         = CC_REMEDY->FROM( 1 )->TO( 4000 )->VALUE.

    DATA(CC_DMGTXT)                             = XCO_CP=>STRING( REQUEST_BODY-DAMAGE_KEY_DEFECT_TYPE_DESCRIP ).
    REQUEST_BODY-DAMAGE_KEY_DEFECT_TYPE_DESCRIP = CC_DMGTXT->FROM( 1 )->TO( 100 )->VALUE.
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
                                                                             API_RESOURCE     = 'CUSTOMERCONCERNS'
                                                                             CRUD_TYPE        = 'PATCH'
                                                                             BY_ID            = 'X'
                                                                             ACTION           = '' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'CUSTOMERCONCERNS'
                                                                CRUD_TYPE        = 'PATCH'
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
        /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON             = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-USER
*                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-USER
*                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-NONE
                                             ASSOC_ARRAYS     = ABAP_TRUE
                                             ASSOC_ARRAYS_OPT = ABAP_TRUE
                                             NAME_MAPPINGS    = VALUE #(
                                                                          ( ABAP = 'ACCEPTANCE_PERFORMED_AT_VEHICL' JSON = 'acceptancePerformedAtVehicle' )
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
  ENDMETHOD.


  METHOD CREATE_JOB2CC.

    IF ORDER IS BOUND       AND
       JOBNR IS NOT INITIAL AND
       JOBNR NE '00000'     AND
       LINE_EXISTS( ORDER->MT_JOB_COM[ JOBNR = JOBNR ] ).

      DATA(JOB) = ORDER->MT_JOB_COM[ JOBNR = JOBNR ].

      " CREATE JOB WITH PARTS AND OPERATIONS IF FOUND
      CC = VALUE #( LET DMG_TXT = XCO_CP=>STRING( JOB-Z_DMG_TEXT  )
                      IN

                      DMS_EXTERNAL_ID                = JOB-JOBNR            "
                      TITLE                          = |{ JOB-DESCR1 } { JOB-DESCR2 } { JOB-DESCR3 } { JOB-DESCR4 }|           "
                      TYPE                           = COND #(
                                                               WHEN JOB-ZZ_CC_TYPE = '1' THEN 'UNASSIGNED'
                                                               WHEN JOB-ZZ_CC_TYPE = '2' THEN 'MAINTENANCE'
                                                               WHEN JOB-ZZ_CC_TYPE = '3' THEN 'COMPLAINT'
                                                               WHEN JOB-ZZ_CC_TYPE = '4' THEN 'CUSTOMER_REQUEST'
                                                               ELSE 'UNASSIGNED'
                                                             ) " VALID VALUES: UNASSIGNED, COMPLAINT, MAINTENANCE, CUSTOMER_REQUEST
                      ORIGIN                         = 'DMS'                            "

                      " The application requested the change of concernType or confirmationStatus.
                      LAST_STATUS_ORIGIN             = ''

                      " Explanation a user enters for explaining why the state change was initiated.
                      LAST_STATUS_COMMENT            = ''

                      " Describes the state of the confirmation of the customer concern by the customer.
                      " Valid values: OPEN, REQUESTED, CONFIRMED, INFORMATION
                      " OPEN - initial state when creating a the customer concern. If nothing is stored in database, it is implicit OPEN when getting the customer concern
                      " REQUESTED - the customer is requested to confirm the customer concern
                      " CONFIRMED - the customer confirmed the customer customer concern (in case customer rejects, it is also confirmed
                      " INFORMATION:
                      "   1. when rejecting a customer concern during job merge use this state (OAB special merge)
                      "   2. when a completely signed order was sent to the customer a concern with this status should be created as a text position for the DMS user
                      "   3. when an order was completely rejected by a customer a concern with this status should be created as a text position for the DMS user
                      CONFIRMATION_STATUS            = 'OPEN'

                      " Describes the way the customer confirmed the customer concern, only set when confirmationStatus is CONFIRMED.
                      " Valid values: SIGNATURE, THIRD_PARTY, MANUAL
                      " SIGNATURE - digital signature implemented in XO/Mercedes-Me-App
                      " THIRD_PARTY - the confirmation was done by another application
                      " MANUAL - e.g. customer gave confirmation by PHONE
                      CONFIRMATION_METHOD            = ''

                      CUSTOMER_STATEMENT_NOTE        = GET_LONGTEXT( IV_ORDERID = JOB-VBELN IV_JOBNR = JOB-JOBNR IV_TDID = 'Z001' IV_TDOBJECT = '/DBE/O_JOB' )
                      CAUSE                          = GET_LONGTEXT( IV_ORDERID = JOB-VBELN IV_JOBNR = JOB-JOBNR IV_TDID = 'Z002' IV_TDOBJECT = '/DBE/O_JOB' )
                      REMEDY                         = GET_LONGTEXT( IV_ORDERID = JOB-VBELN IV_JOBNR = JOB-JOBNR IV_TDID = 'Z003' IV_TDOBJECT = '/DBE/O_JOB' )
                      CORRECTION                     = GET_LONGTEXT( IV_ORDERID = JOB-VBELN IV_JOBNR = JOB-JOBNR IV_TDID = 'Z003' IV_TDOBJECT = '/DBE/O_JOB' )
                      COMMENT                        = |Created by user: { TO_LOWER( SY-UNAME ) }|

                      DAMAGE_KEY_CODE                = |{ JOB-Z_WTY_TYPE }{ JOB-Z_DMG_CODE }|                               "
                      DAMAGE_KEY_DEFECT_TYPE_DESCRIP = DMG_TXT->FROM( 1 )->TO( 100 )->VALUE                                                              "

                      " The status of the work item.
                      " Valid values: OPEN, IN_PROGRESS, BLOCKED, COMPLETED, N_A
                      WORK_ITEM_STATUS               = 'OPEN'

                      " Repair is paused for dealer internal reasons, like waiting for availability of specialist, vehicle is not grounded.
                      " Valid Values: true, false
                      REPAIR_PAUSED                  = 'false'

                      CERTIFIED_TECHNICIAN_GROUP     = ''                              "
                      CERTIFIED_TECHNICIAN           = VALUE #(
                                                                IDENTIFICATION = ''
                                                                FIRST_NAME     = ''
                                                                LAST_NAME      = ''
                                                              )
                      EXTERNAL_REFERENCES            = VALUE ZXJST_TT_CC_REQ_EXTREF(
*                                                                                    ( ORIGIN = '' REFERENCE = '' )
                                                                                   )
                      ESKULAB_DECISION               = VALUE ZXJST_T_CC_REQ_ESKLBD(
                                                                                    AUTHORIZATION_NUMBER   = ''
                                                                                    VALID_TO_MILEAGE_UNIT  = ''
                                                                                    VALID_TO_MILEAGE       = ''
                                                                                    DAMAGE_POSITION_STATUS = ''
                                                                                    VALID_TO_DATE          = ''
                                                                                  )

                      OPERATIONS                     = COND #( WHEN WITH_PARTS_OPERATIONS = ABAP_TRUE THEN ZCL_XJS_OPERATIONS=>CREATE_ITEMS2OPERATIONS( JOBNR = JOB-JOBNR ORDER = ORDER ) )
                      PARTS                          = COND #( WHEN WITH_PARTS_OPERATIONS = ABAP_TRUE THEN ZCL_XJS_PARTS=>CREATE_ITEMS2PARTS( JOBNR = JOB-JOBNR ORDER = ORDER ) )
*                      SERVICE_PACKAGES               = COND #( WHEN WITH_PARTS_OPERATIONS = ABAP_TRUE THEN ZCL_XJS_SERVICE_PACKAGES=>CREATE_ITEMS2SERVICEPACKAGES( JOBNR = JOB-JOBNR ORDER = ORDER ) )
      ).
    ELSE.
    ENDIF.

  ENDMETHOD.


  METHOD GET_LONGTEXT.

    DATA:
      LV_OBJECTNAME TYPE THEAD-TDNAME,
      LT_LINES      TYPE STANDARD TABLE OF TLINE,
      LS_COMMENT    TYPE /DBE/DAMA_STR_JOBLTEXT_COMMENT,
      LV_LANG       TYPE SPRAS.

    CASE IV_TDOBJECT.
      WHEN  /DBE/CL_LTEXT=>C_TDOBJECT_OHDR.
        LV_OBJECTNAME = IV_ORDERID.
      WHEN  /DBE/CL_LTEXT=>C_TDOBJECT_OJOB.
        LV_OBJECTNAME = IV_ORDERID && IV_JOBNR.
    ENDCASE.

    IF IV_ALL_LANG = ABAP_TRUE.

      SELECT TDSPRAS FROM STXH INTO TABLE @DATA(LT_LANGS)
       WHERE TDOBJECT = @IV_TDOBJECT
         AND TDNAME = @LV_OBJECTNAME
         AND TDID = @IV_TDID.

    ENDIF.

    IF LT_LANGS IS INITIAL.

      LT_LANGS = VALUE #( ( CONV #( SY-LANGU ) ) ).

    ENDIF.

    LOOP AT LT_LANGS ASSIGNING FIELD-SYMBOL(<LV_LANG>).

      CLEAR: LT_LINES.
      LV_LANG = <LV_LANG>.

      CALL FUNCTION 'READ_TEXT'
        EXPORTING
          ID                      = IV_TDID
          LANGUAGE                = LV_LANG
          NAME                    = LV_OBJECTNAME
          OBJECT                  = IV_TDOBJECT
        TABLES
          LINES                   = LT_LINES
        EXCEPTIONS
          ID                      = 1
          LANGUAGE                = 2
          NAME                    = 3
          NOT_FOUND               = 4
          OBJECT                  = 5
          REFERENCE_CHECK         = 6
          WRONG_ACCESS_TO_ARCHIVE = 7
          OTHERS                  = 8.
      IF SY-SUBRC <> 0.

*        /DBME/CX_CMA_APP_ERROR=>RAISE_SY_MSG( ).

      ELSEIF LT_LINES IS NOT INITIAL.
        LOOP AT LT_LINES INTO DATA(LINE) WHERE TDFORMAT EQ '*'.
          IF RV_STRING IS INITIAL.
            CONCATENATE RV_STRING LINE-TDLINE INTO RV_STRING.
          ELSE.
            CONCATENATE RV_STRING LINE-TDLINE INTO RV_STRING SEPARATED BY '0D0A'.  " Hex for newline
          ENDIF.
          CLEAR: LINE.
        ENDLOOP.
      ENDIF.

    ENDLOOP.

  ENDMETHOD.


  METHOD UPDATE_JOB2CC.

    CC = VALUE #(
                  DMS_EXTERNAL_ID                = JOB-JOBNR
                  ORIGIN                         = JOB-ZZ_CC_ORIGIN
                  TYPE                           = COND #(
                                                           WHEN JOB-ZZ_CC_TYPE = '1' THEN 'UNASSIGNED'
                                                           WHEN JOB-ZZ_CC_TYPE = '2' THEN 'MAINTENANCE'
                                                           WHEN JOB-ZZ_CC_TYPE = '3' THEN 'COMPLAINT'
                                                           WHEN JOB-ZZ_CC_TYPE = '4' THEN 'CUSTOMER_REQUEST'
                                                           ELSE 'UNASSIGNED'
                                                         ) " VALID VALUES: UNASSIGNED, COMPLAINT, MAINTENANCE, CUSTOMER_REQUEST
                  TITLE                          = CONDENSE( |{ JOB-DESCR1 } { JOB-DESCR2 } { JOB-DESCR3 } { JOB-DESCR4 }| )
                  CUSTOMER_STATEMENT_NOTE        = GET_LONGTEXT( IV_ORDERID = JOB-VBELN IV_JOBNR = JOB-JOBNR IV_TDID = 'Z001' IV_TDOBJECT = '/DBE/O_JOB' )
                  CAUSE                          = GET_LONGTEXT( IV_ORDERID = JOB-VBELN IV_JOBNR = JOB-JOBNR IV_TDID = 'Z002' IV_TDOBJECT = '/DBE/O_JOB' )
                  REMEDY                         = GET_LONGTEXT( IV_ORDERID = JOB-VBELN IV_JOBNR = JOB-JOBNR IV_TDID = 'Z003' IV_TDOBJECT = '/DBE/O_JOB' )
                  CORRECTION                     = GET_LONGTEXT( IV_ORDERID = JOB-VBELN IV_JOBNR = JOB-JOBNR IV_TDID = 'Z003' IV_TDOBJECT = '/DBE/O_JOB' )
                  COMMENT                        = |Updated by user: { TO_LOWER( SY-UNAME ) }|
                  DAMAGE_KEY_CODE                = COND #( WHEN JOB-Z_WTY_TYPE IS NOT INITIAL AND JOB-Z_DMG_CODE IS NOT INITIAL
                                                           THEN |{ JOB-Z_DMG_CODE }| ELSE '' )
*                  DAMAGE_KEY_CODE                = COND #( WHEN JOB-Z_WTY_TYPE IS NOT INITIAL AND JOB-Z_DMG_CODE IS NOT INITIAL
*                                                           THEN |{ JOB-Z_WTY_TYPE }{ JOB-Z_DMG_CODE }| ELSE '' )
                  DAMAGE_KEY_DEFECT_TYPE_DESCRIP = COND #( WHEN JOB-Z_WTY_TYPE IS NOT INITIAL AND JOB-Z_DMG_CODE IS NOT INITIAL
                                                           THEN |{ JOB-Z_DMG_TEXT }| ELSE '' )
                  CERTIFIED_TECHNICIAN_GROUP     = ''
                  CERTIFIED_TECHNICIAN           = VALUE #(
                                                            IDENTIFICATION = ''
                                                            FIRST_NAME     = ''
                                                            LAST_NAME      = ''
                                                          )

*                  " The application requested the change of concernType or confirmationStatus.
*                  LAST_STATUS_ORIGIN             = 'DMS'
*
*                  " Explanation a user enters for explaining why the state change was initiated.
*                  LAST_STATUS_COMMENT            = 'Updated from SAP'

                  "  Whether this complaint is reproducible.
                  REPRODUCIBLE                   = '' " Valid values: YES, NO, NA, MORE

                  " This field contains the information, which external impediment stops the work on the vehicle.
                  " The field must only be used for grounded vehicles, i.e. vehicle that cannot be operated safely without this repair and therefore cannot be returned to the customer.
                  " Valid values: PARTS_NOT_AVAILABLE,PENDING_TIPS_CASE,MISSING_SOFTWARE_UPDATE,MISSING_WORKSHOP_CAPACITY,PENDING_FINANCIAL_CONFIRMATION_FROM_INSURANCE,PENDING_FINANCIAL_CONFIRMATION_FROM_CUSTOMER
                  VEHICLE_REPAIR_IS_BLOCKED_BY   = ''

                  " The status of the work item.
                  " Valid values: OPEN, IN_PROGRESS, BLOCKED, COMPLETED, N_A
                  WORK_ITEM_STATUS               = 'OPEN'

                  " Repair is paused for dealer internal reasons, like waiting for availability of specialist, vehicle is not grounded.
                  " Valid Values: true, false
                  REPAIR_PAUSED                  = ''

                  " Describes the state of the confirmation of the customer concern by the customer.
                  " Valid values: OPEN, REQUESTED, CONFIRMED, INFORMATION
                  " OPEN - initial state when creating a the customer concern. If nothing is stored in database, it is implicit OPEN when getting the customer concern
                  " REQUESTED - the customer is requested to confirm the customer concern
                  " CONFIRMED - the customer confirmed the customer customer concern (in case customer rejects, it is also confirmed
                  " INFORMATION:
                  "   1. when rejecting a customer concern during job merge use this state (OAB special merge)
                  "   2. when a completely signed order was sent to the customer a concern with this status should be created as a text position for the DMS user
                  "   3. when an order was completely rejected by a customer a concern with this status should be created as a text position for the DMS user
                  CONFIRMATION_STATUS            = 'OPEN'

                  " Describes the way the customer confirmed the customer concern, only set when confirmationStatus is CONFIRMED.
                  " Valid values: SIGNATURE, THIRD_PARTY, MANUAL
                  " SIGNATURE - digital signature implemented in XO/Mercedes-Me-App
                  " THIRD_PARTY - the confirmation was done by another application
                  " MANUAL - e.g. customer gave confirmation by PHONE
                  CONFIRMATION_METHOD            = ''

                  ESKULAB_DECISION               = VALUE #(
                                                            AUTHORIZATION_NUMBER   = ''
                                                            VALID_TO_MILEAGE_UNIT  = ''
                                                            VALID_TO_MILEAGE       = ''
                                                            DAMAGE_POSITION_STATUS = ''
                                                            VALID_TO_DATE          = ''
                                                          )
                ).

  ENDMETHOD.
ENDCLASS.
