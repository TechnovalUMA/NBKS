class ZCL_XP_HTTP_CLIENT definition
  public
  final
  create private .

public section.
  type-pools ZXJST .

  class-data MO_INSTANCE type ref to IF_HTTP_CLIENT .

  class-methods GET_INSTANCE
    importing
      value(IS_API) type ZXP_API_URL
      value(IV_TOKEN) type STRING default ' '
      value(IT_PARAMETERS) type /IWBEP/T_MGW_NAME_VALUE_PAIR optional
    changing
      !IO_DATABASE type ref to ZCL_XP_DATABASE optional
    returning
      value(RO_HTTP_CLIENT) type ref to IF_HTTP_CLIENT .
  class-methods DISPLAY_RESPONSE
    importing
      value(IV_DATA) type STRING .
  class-methods DISPLAY_LOG .
  PROTECTED SECTION.
  PRIVATE SECTION.

    CLASS-METHODS HANDLE_BROWSER_CLOSED FOR EVENT CLOSED OF CL_ABAP_BROWSER.
    METHODS CONSTRUCTOR .
ENDCLASS.



CLASS ZCL_XP_HTTP_CLIENT IMPLEMENTATION.


  METHOD CONSTRUCTOR.
  ENDMETHOD.


  METHOD DISPLAY_LOG.
**& -------------------------------------------------------------------------- *
**&  Date:  13.02.2025
**&  Technical Consultant: Ahmed Hassanein
**& -------------------------------------------------------------------------- *
**&  Purpose of this Method:
**& --------------------------
**&
**&
**&
**& -------------------------------------------------------------------------- *
**&                      D A T A     D E C L A R A T I O N
**& -------------------------------------------------------------------------- *
*    DATA: LOG         TYPE REF TO ZIF_LOGGER,                 "#EC NEEDED
*          ERROR       TYPE REF TO ZCX_LOGGER_DISPLAY_PROFILE, "#EC NEEDED
*          MY_PROFILE  TYPE REF TO ZIF_LOGGER_DISPLAY_PROFILE, "#EC NEEDED
*          MY_SETTINGS TYPE REF TO ZIF_LOGGER_SETTINGS.        "#EC NEEDED
**& -------------------------------------------------------------------------- *
*    " Create display profile
*    MY_PROFILE = ZCL_LOGGER_FACTORY=>CREATE_DISPLAY_PROFILE(
*      I_SINGLE_LOG = ABAP_TRUE )->SET_GRID( ABAP_TRUE ).
*
*    " Create settings
*    MY_SETTINGS = ZCL_LOGGER_FACTORY=>CREATE_SETTINGS( ).
*    MY_SETTINGS->SET_EXPIRY_DATE( SY-DATUM )->SET_AUTOSAVE( ABAP_FALSE ).
*
*    LOG = ZCL_LOGGER_FACTORY=>CREATE_LOG( OBJECT   = 'ZMC'
*                                          DESC     = 'Xentry Portal Integration with SAP VSS'
*                                          SETTINGS = ZCL_LOGGER_FACTORY=>CREATE_SETTINGS( ) ) ##no_text.
**& -------------------------------------------------------------------------- *
*    LOOP AT IT_RESPONSE INTO DATA(IS_RESPONSE).
*      CASE IS_RESPONSE-STATUS.
*        WHEN 'REJECTED' OR 'INVALID'.
*          LOG->E( OBJ_TO_LOG = | Document: { IS_RESPONSE-INTERNALID } - { IS_RESPONSE-MESSAGE }| ).
*        WHEN 'VALID'.
*          LOG->S( OBJ_TO_LOG = | Document: { IS_RESPONSE-INTERNALID } successfully submitted to Xentry portal!| ).
*      ENDCASE.
*    ENDLOOP.
**& -------------------------------------------------------------------------- *
*    " Display messages in popup
*    IF DISPLAY_POPUP = 'X'.
*      LOG->POPUP( MY_PROFILE->GET( ) ).
*    ENDIF.
**& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD DISPLAY_RESPONSE.
*& -------------------------------------------------------------------------- *
*&  Date:  13.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& -------------------------------------------------------------------------- *
    IF /UI5/CL_JSON_UTIL=>IS_WELLFORMED( IV_JSON = IV_DATA ).
      CALL TRANSFORMATION SJSON2HTML SOURCE XML IV_DATA
                                     RESULT XML DATA(HTML).
      CL_ABAP_BROWSER=>SHOW_HTML( HTML_STRING = CL_ABAP_CODEPAGE=>CONVERT_FROM( SOURCE      = HTML
                                                                                CODEPAGE    = `UTF-8`
*                                                                                ENDIAN      =
                                                                                REPLACEMENT = '#'
                                                                                IGNORE_CERR = ABAP_FALSE
                                                                              )
                                ).
    ELSE.
      CL_ABAP_BROWSER=>SHOW_HTML( HTML_STRING = IV_DATA ).
    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD GET_INSTANCE.
*& -------------------------------------------------------------------------- *
*&  Date:  13.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*&
*&
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: TOKEN      TYPE STRING,
          I_FIELDS_H TYPE TIHTTPNVP,
          I_FIELDS   TYPE TIHTTPNVP,
          BUKRS      TYPE BUKRS.

    DATA: API_URL         TYPE STRING,
          PARAMETER_NAMES TYPE TABLE OF STRING,
          LT_RESULT       TYPE MATCH_RESULT_TAB,
          PARAM_NAME      TYPE STRING,
          PARAM_VALUE     TYPE STRING,
          MATCH           TYPE STRING,
          COUNT           TYPE I,
          OFFSET          TYPE I,
          LENGTH          TYPE I.
*& -------------------------------------------------------------------------- *
    IF IO_DATABASE IS NOT BOUND.
      IO_DATABASE = ZCL_XP_DATABASE=>GET_INSTANCE( ).
    ENDIF.

    IF IS_API IS NOT INITIAL.

      DATA(LV_URL) = TO_LOWER( |{ IS_API-URL }| ).

      SORT IT_PARAMETERS ASCENDING.
      DELETE ADJACENT DUPLICATES FROM IT_PARAMETERS.

      LOOP AT IT_PARAMETERS INTO DATA(IS_PARAMETER) WHERE VALUE IS NOT INITIAL.
        CLEAR PARAM_NAME.
        PARAM_NAME = IS_PARAMETER-NAME.

        FIND FIRST OCCURRENCE OF PARAM_NAME IN LV_URL MATCH COUNT COUNT.
        IF COUNT EQ 1.
          REPLACE ALL OCCURRENCES OF IS_PARAMETER-NAME IN LV_URL WITH IS_PARAMETER-VALUE.
        ELSE.
          CLEAR COUNT.
          FIND FIRST OCCURRENCE OF '?' IN LV_URL MATCH COUNT COUNT.
          IF COUNT EQ 1.
            " Parameter not found, concatenate the variable to the API URL and add the value
            CONCATENATE LV_URL
                        '&'
                        PARAM_NAME
                        '='
                        IS_PARAMETER-VALUE
                   INTO LV_URL.
          ELSE.
            " Parameter not found, concatenate the variable to the API URL and add the value
            CONCATENATE LV_URL
                        '?'
                        PARAM_NAME
                        '='
                        IS_PARAMETER-VALUE
                   INTO LV_URL.
          ENDIF.
        ENDIF.
      ENDLOOP.

      BREAK-POINT ID ZXP.

*      IF LV_URL CP 'rejecttoopen'.
        REPLACE `rejecttoopen` IN LV_URL WITH `rejectToOpen`.
*      ELSEIF LV_URL CP 'accepttoopen'.
        REPLACE `accepttoopen` IN LV_URL WITH `acceptToOpen`.
*      ENDIF.

      CALL METHOD CL_HTTP_CLIENT=>CREATE_BY_URL
        EXPORTING
          URL                = LV_URL                         " URL
        IMPORTING
          CLIENT             = MO_INSTANCE                    " HTTP Client Abstraction
        EXCEPTIONS
          ARGUMENT_NOT_FOUND = 1                              " Communication parameter (host or service) not available
          PLUGIN_NOT_ACTIVE  = 2                              " HTTP/HTTPS communication not available
          INTERNAL_ERROR     = 3                              " Internal error (e.g. name too long)
          PSE_NOT_FOUND      = 4                              " PSE not found
          PSE_NOT_DISTRIB    = 5                              " PSE not distributed
          PSE_ERRORS         = 6                              " General PSE error
          OTHERS             = 7.
      IF SY-SUBRC <> 0.
        MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
          WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
      ENDIF.

      CASE IS_API-CRUD_TYPE.
        WHEN 'POST'.
          MO_INSTANCE->REQUEST->SET_METHOD( METHOD = MO_INSTANCE->REQUEST->CO_REQUEST_METHOD_POST ).
        WHEN 'GET'.
          MO_INSTANCE->REQUEST->SET_METHOD( METHOD = MO_INSTANCE->REQUEST->CO_REQUEST_METHOD_GET ).
        WHEN 'PATCH'.
          MO_INSTANCE->REQUEST->SET_METHOD( METHOD = 'PATCH' ).
        WHEN 'PUT'.
          MO_INSTANCE->REQUEST->SET_METHOD( METHOD = 'PUT' ).
        WHEN 'DELETE'.
          MO_INSTANCE->REQUEST->SET_METHOD( METHOD = 'DELETE' ).
        WHEN OTHERS.
      ENDCASE.

*     SET REQUEST VERSION TO 1.1
      MO_INSTANCE->REQUEST->SET_VERSION( VERSION = MO_INSTANCE->REQUEST->CO_PROTOCOL_VERSION_1_1 ).

*     Disable SAP's pop-up for user id and password:
      MO_INSTANCE->PROPERTYTYPE_LOGON_POPUP = MO_INSTANCE->CO_DISABLED.

      MO_INSTANCE->REQUEST->SET_HEADER_FIELDS(
        FIELDS = VALUE #(
                           ( NAME = 'X-From'           VALUE = |SAP { UTCLONG_CURRENT( ) TIMESTAMP = ENVIRONMENT TIMEZONE = XCO_CP_TIME=>TIME_ZONE->UTC->VALUE } { SY-UNAME }| )
                           ( NAME = 'Connection'       VALUE = 'keep-alive' )
                           ( NAME = 'Accept'           VALUE = '*/*' )
                           ( NAME = 'Authorization'    VALUE = |Bearer { IV_TOKEN }| )
                           ( NAME = 'Content-Language' VALUE = |en_EN| )
                           ( NAME = 'Content-Type'     VALUE = |application/json; charset=utf-8| )
                        )
      ).
    ENDIF.
*& -------------------------------------------------------------------------- *
    RO_HTTP_CLIENT = MO_INSTANCE.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD HANDLE_BROWSER_CLOSED.
*& -------------------------------------------------------------------------- *
*&  Date:  13.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
    CL_ABAP_BROWSER=>CLOSE_BROWSER( ).
*& -------------------------------------------------------------------------- *
  ENDMETHOD.
ENDCLASS.
