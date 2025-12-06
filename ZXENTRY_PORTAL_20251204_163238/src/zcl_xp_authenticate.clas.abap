class ZCL_XP_AUTHENTICATE definition
  public
  final
  create public .

public section.
  type-pools ZXJST .
  type-pools ZXPT .

  methods LOGIN
    importing
      value(IV_COMPANY_CODE) type BUKRS default '2150'
      value(IV_SERVER) type ZXP_DE_SERVER default 'PREPROD'
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    exporting
      value(EV_TOKEN_TYPE) type STRING
      value(EV_ACCESS_TOKEN) type STRING .
protected section.
private section.

  data LO_HTTP_CLIENT type ref to ZCL_XP_HTTP_CLIENT .
  data LO_DATABASE type ref to ZCL_XP_DATABASE .
  constants MC_AES_KEY type XSTRING value '603DEB1015CA71BE2B73AEF0857D77811F352C073B6108D72D9810A30914DFF4' ##NO_TEXT.
  data LO_ORDER type ref to /DBE/CL_ORDER .
ENDCLASS.



CLASS ZCL_XP_AUTHENTICATE IMPLEMENTATION.


  METHOD LOGIN.
*& -------------------------------------------------------------------------- *
*&  Date:  13.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&  This API can be used to Authenticate Company Code Account in Xentry Portal
*&
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,
          LV_CURRENT_TIME         TYPE UTCLONG,
          LV_CODE                 TYPE I,
          LV_REASON               TYPE STRING,

          LOGIN_RESPONSE_SUCCESS  TYPE ZXPT_LOGIN_TY_RES_SUCCESS,
          LOGIN_RESPONSE_ERROR    TYPE ZXPT_LOGIN_TY_RES_ERROR,
          TOKEN                   TYPE ZXP_TOKEN,

          I_KEY                   TYPE XSTRING,
          I_KEY_PEM               TYPE XSTRING,
          I_DATA_XSTR             TYPE XSTRING,
          I_INITIALIZATION_VECTOR TYPE XSTRING,
          I_PADDING_STANDARD      TYPE ZCL_BYTE_PADDING_UTILITY=>MTY_PADDING_STANDARD,
          I_ENCRYPTION_MODE       TYPE ZCL_AES_UTILITY=>MTY_ENCRYPTION_MODE,
          E_DATA_ENCRYPT          TYPE XSTRING,
          E_DATA_DECRYPT          TYPE XSTRING,
          LV_BODY_CP              TYPE ABAP_ENCOD VALUE '4110'.
*& -------------------------------------------------------------------------- *
    CLEAR: LOGIN_RESPONSE_SUCCESS, LOGIN_RESPONSE_ERROR.
*& -------------------------------------------------------------------------- *
    IF LO_DATABASE IS NOT BOUND.
      LO_DATABASE = ZCL_XP_DATABASE=>GET_INSTANCE( ).
    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(UTC_STRING) = |{ UTCLONG_CURRENT( ) TIMESTAMP = ENVIRONMENT TIMEZONE = 'UTC+3' }|.
    TRY.
        CL_ABAP_UTCLONG=>READ( EXPORTING STRING = UTC_STRING
                               IMPORTING VALUE  = LV_CURRENT_TIME ).
      CATCH CX_ABAP_UTCLONG_INVALID.
    ENDTRY.

*  Check for a valid token
    SELECT SINGLE 'Bearer' AS EV_TOKEN_TYPE, TOKEN
    FROM ZXP_TOKEN
    INTO ( @EV_TOKEN_TYPE, @EV_ACCESS_TOKEN )
   WHERE BUKRS    EQ @IV_COMPANY_CODE
     AND SERVER   EQ @IV_SERVER
     AND VALID_TO GE @LV_CURRENT_TIME.
    IF SY-SUBRC = 0 AND EV_ACCESS_TOKEN IS NOT INITIAL.
      RETURN.
    ELSE.

      BREAK-POINT ID ZXP.

      LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE( EXPORTING
                                                            IS_API           = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER       = IV_SERVER
                                                                                                                                  API_RESOURCE = 'LOGIN'
                                                                                                                                  CRUD_TYPE    = 'POST' ] )
                                                                                       THEN LO_DATABASE->MT_API_URL[ SERVER       = IV_SERVER
                                                                                                                     API_RESOURCE = 'LOGIN'
                                                                                                                     CRUD_TYPE    = 'POST' ]
                                                                                             )
                                                            IT_PARAMETERS    = VALUE #(
                                                                                        ( NAME = 'grant_type' VALUE = 'client_credentials' )
                                                                                      )
                                                         ).

      IF LINE_EXISTS( LO_DATABASE->MT_LOGIN[ BUKRS  = IV_COMPANY_CODE
                                             SERVER = IV_SERVER ] ).
        DATA(LS_LOGIN_KEYS) = LO_DATABASE->MT_LOGIN[ BUKRS  = IV_COMPANY_CODE
                                                     SERVER = IV_SERVER ].
        " Decrypt first
        I_KEY                   = '603DEB1015CA71BE2B73AEF0857D77811F352C073B6108D72D9810A30914DFF4'.
        I_INITIALIZATION_VECTOR = '000102030405060708090A0B0C0D0E0F'.
        I_ENCRYPTION_MODE       = ZCL_AES_UTILITY=>MC_ENCRYPTION_MODE_CBC.
        I_DATA_XSTR             = CL_WEB_HTTP_UTILITY=>DECODE_X_BASE64( ENCODED = CONV STRING( LS_LOGIN_KEYS-CLIENT_SECRET ) ).

        ZCL_AES_UTILITY=>DECRYPT_XSTRING(
          EXPORTING
            I_KEY                   = I_KEY
            I_DATA                  = I_DATA_XSTR
            I_INITIALIZATION_VECTOR = I_INITIALIZATION_VECTOR
            I_ENCRYPTION_MODE       = I_ENCRYPTION_MODE
          IMPORTING
            E_DATA                  = E_DATA_DECRYPT ).

        DATA(E_DATA_DECRYPT_STR) = CL_BCS_CONVERT=>XSTRING_TO_STRING( IV_XSTR = E_DATA_DECRYPT
                                                                      IV_CP   = 4110                 " SAP character set identification
                                                                      ).

        LIF_HTTP_CLIENT->REQUEST->SET_HEADER_FIELDS(
          FIELDS = VALUE #(
                            ( NAME = 'Authorization'  VALUE = |Basic { CL_WEB_HTTP_UTILITY=>ENCODE_BASE64( UNENCODED = |{ LS_LOGIN_KEYS-CLIENT_ID }:{ E_DATA_DECRYPT_STR }| ) }| )
         )
        ).
      ELSE.
*       MESSAGE 'Login Error: No Base64 encoding in authorization' TYPE 'E'.
*       Login Error: No Base64 encoding in authorization
        MESSAGE W014(ZXP) INTO DATA(LV_DUMMY).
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
        MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
          WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
      ENDIF.
      BREAK-POINT ID ZXP.
*& -------------------------------------------------------------------------- *
      LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
        IMPORTING
          CODE   = LV_CODE                                 " HTTP Status Code
          REASON = LV_REASON                               " HTTP status description
      ).
*& -------------------------------------------------------------------------- *
*      IF SY-UNAME = 'AHMED.NASR'.
*        BREAK-POINT.
*      ENDIF.
*& -------------------------------------------------------------------------- *
      DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
      CASE LV_CODE_S+0(1).
        WHEN '2'.                                        " Successful
          /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                               PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-NONE
                                     CHANGING  DATA        = LOGIN_RESPONSE_SUCCESS ).

          EV_TOKEN_TYPE   = `Bearer`.
          EV_ACCESS_TOKEN = LOGIN_RESPONSE_SUCCESS-ACCESS_TOKEN.
          TOKEN-BUKRS     = IV_COMPANY_CODE.
          TOKEN-SERVER    = IV_SERVER.
          TOKEN-TOKEN     = EV_ACCESS_TOKEN.

*          LV_CURRENT_TIME = UTCLONG_CURRENT( ).
          DATA(UTC_STRING_VT) = |{ UTCLONG_CURRENT( ) TIMESTAMP = ENVIRONMENT TIMEZONE = 'UTC+3' }|.
          TRY.
              CL_ABAP_UTCLONG=>READ( EXPORTING STRING = UTC_STRING_VT
                                     IMPORTING VALUE  = LV_CURRENT_TIME ).
            CATCH CX_ABAP_UTCLONG_INVALID.
          ENDTRY.

          TOKEN-VALID_TO = UTCLONG_ADD( VAL     = LV_CURRENT_TIME
                                        SECONDS = CONV #( LOGIN_RESPONSE_SUCCESS-EXPIRES_IN ) ).

          LO_DATABASE    = ZCL_XP_DATABASE=>GET_INSTANCE( ).
          LO_DATABASE->SAVE_TOKEN( TOKEN = TOKEN ).

*         HTTP Code 200! Success!
*          MESSAGE S000(ZXP).
        WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
          /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                               PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-NONE
                                     CHANGING  DATA        = LOGIN_RESPONSE_ERROR ).
*         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXP).
        WHEN '5'.                                        " Internal server error or technical error
          /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                               PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-NONE
                                     CHANGING  DATA        = LOGIN_RESPONSE_ERROR ).
*       HTTP Code 500! Server Error!
*          MESSAGE E002(ZXP).
        WHEN OTHERS.
      ENDCASE.
*& -------------------------------------------------------------------------- *
      DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
      DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

      REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

      LO_DATABASE->LOG_API_CALL(
        IV_LOG = VALUE #(
                          COMPANY_CODE       = IV_COMPANY_CODE
                          SERVER             = IV_SERVER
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
    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.
ENDCLASS.
