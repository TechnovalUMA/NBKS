*&---------------------------------------------------------------------*
*& Report ZXJS_TEST_API_CALL
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZXJS_TEST_API_CALL.

DATA:
  LV_URL      TYPE STRING VALUE 'https://sso-int.mercedes-benz.com/as/token.oauth2?grant_type=client_credentials',
*  LV_URL      TYPE STRING VALUE 'http://httpbin.org/ip',
  LO_CLIENT   TYPE REF TO IF_HTTP_CLIENT,               " HTTP Client Abstraction
  LO_CONV     TYPE REF TO CL_ABAP_CONV_IN_CE,           " Code Page and Endian Conversion (External -> System Format)
  LV_RESPONSE TYPE STRING,
  LV_CODE     TYPE I,
  LV_REASON   TYPE STRING.

CL_HTTP_CLIENT=>CREATE_BY_URL(
  EXPORTING
    URL                        = LV_URL            " URL
  IMPORTING
    CLIENT                     = LO_CLIENT         " HTTP Client Abstraction
  EXCEPTIONS
    ARGUMENT_NOT_FOUND         = 1                 " Communication parameter (host or service) not available
    PLUGIN_NOT_ACTIVE          = 2                 " HTTP/HTTPS communication not available
    INTERNAL_ERROR             = 3                 " Internal error (e.g. name too long)
    PSE_NOT_FOUND              = 4                 " PSE not found
    PSE_NOT_DISTRIB            = 5                 " PSE not distributed
    PSE_ERRORS                 = 6                 " General PSE error
    OA2C_SET_TOKEN_ERROR       = 7                 " General error when setting OAuth token
    OA2C_MISSING_AUTHORIZATION = 8
    OA2C_INVALID_CONFIG        = 9
    OA2C_INVALID_PARAMETERS    = 10
    OA2C_INVALID_SCOPE         = 11
    OA2C_INVALID_GRANT         = 12
    OTHERS                     = 13
).
IF SY-SUBRC <> 0.
  MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
    WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.

CALL METHOD CL_HTTP_UTILITY=>IF_HTTP_UTILITY~ENCODE_BASE64
  EXPORTING
    UNENCODED = |2fb47f94-3354-49cb-9571-5334016b230c:egwHBidwkzlbZmRrqAaffEJFqjCrYzZZDtOrfgpePlbOeLHQnHhTVRjzCUSgycLY|
  RECEIVING
    ENCODED   = DATA(TPCREDENTIALS).

CALL METHOD LO_CLIENT->REQUEST->SET_HEADER_FIELD
  EXPORTING
    NAME  = 'Authorization'
    VALUE = |Basic { TPCREDENTIALS }|.

CALL METHOD LO_CLIENT->REQUEST->SET_HEADER_FIELD
  EXPORTING
    NAME  = 'Accept'
    VALUE = '*/*'.

CALL METHOD LO_CLIENT->REQUEST->SET_HEADER_FIELD
  EXPORTING
    NAME  = 'Connection'
    VALUE = 'keep-alive'.

CALL METHOD LO_CLIENT->REQUEST->SET_HEADER_FIELD
  EXPORTING
    NAME  = 'Content-Length'
    VALUE = '0'.

LO_CLIENT->REQUEST->SET_METHOD( METHOD = LO_CLIENT->REQUEST->CO_REQUEST_METHOD_POST ).

DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
LO_CLIENT->REQUEST->GET_FORM_FIELDS(
 CHANGING
    FIELDS = LT_FORMFIELDS                 " Form fields
).

DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
LO_CLIENT->REQUEST->GET_HEADER_FIELDS(
  CHANGING
    FIELDS = LT_HEADERFIELDS                 " Header fields
).

IF SY-UNAME = 'AHMED.NASR'.
  BREAK-POINT.
ENDIF.

LO_CLIENT->SEND(
  EXPORTING
    TIMEOUT                    = 15                 " Timeout of Answer Waiting Time
  EXCEPTIONS
    HTTP_COMMUNICATION_FAILURE = 1                  " Communication Error
    HTTP_INVALID_STATE         = 2                  " Invalid state
    HTTP_PROCESSING_FAILED     = 3                  " Error when processing method
    HTTP_INVALID_TIMEOUT       = 4                  " Invalid Time Entry
    OTHERS                     = 5
).

IF SY-SUBRC <> 0.
  MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
    WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.

LO_CLIENT->RECEIVE(
  EXCEPTIONS
    HTTP_COMMUNICATION_FAILURE = 1                " Communication Error
    HTTP_INVALID_STATE         = 2                " Invalid state
    HTTP_PROCESSING_FAILED     = 3                " Error when processing method
    OTHERS                     = 4
).
IF SY-SUBRC <> 0.
  MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
    WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.

LO_CLIENT->RESPONSE->GET_STATUS(
  IMPORTING
    CODE   = LV_CODE                                 " HTTP Status Code
    REASON = LV_REASON                               " HTTP status description
).

IF SY-UNAME = 'AHMED.NASR'.
  BREAK-POINT.
ENDIF.

DATA(LV_BIN) = LO_CLIENT->RESPONSE->GET_DATA( ).

LO_CONV = CL_ABAP_CONV_IN_CE=>CREATE( INPUT = LV_BIN ).
LO_CONV->READ( IMPORTING DATA = LV_RESPONSE ).

IF SY-UNAME = 'AHMED.NASR'.
  BREAK-POINT.
ENDIF.
