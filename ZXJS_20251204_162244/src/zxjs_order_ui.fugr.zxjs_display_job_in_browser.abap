FUNCTION ZXJS_DISPLAY_JOB_IN_BROWSER.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(IO_ORDER_NUMBER) TYPE  /DBE/VBELN_VA
*"     REFERENCE(IO_ORDER) TYPE REF TO  /DBE/CL_ORDER OPTIONAL
*"  EXCEPTIONS
*"      SYSTEM_MAPPING_NOT_FOUND
*"      NO_LINE_SELECTED
*"----------------------------------------------------------------------
  DATA: ET_IDENTIFIER TYPE TABLE OF STRING,
        BROWSER_URL_C TYPE C LENGTH 1024.

  IF IO_ORDER IS BOUND.
    GO_ORDER   = IO_ORDER.
  ENDIF.

  PERFORM INITIALIZE_XJS.
  LO_XJS_JOB = ZCL_XJS_JOB=>GET_INSTANCE( ).

  IF GO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER IS NOT INITIAL.
    IDENTIFIER = GO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER.
    LO_XJS_JOB->GET_V2_JOB_BY_ID(
      EXPORTING
        COMPANY_CODE     = S_SYSTEM_MAP-BUKRS
        SERVER           = S_SYSTEM_MAP-SERVER
        IDENTIFIER       = IDENTIFIER
      IMPORTING
        RESPONSE_SUCCESS = GETBYID_RESPONSE_SUCCESS
        RESPONSE_ERROR   = GETBYID_RESPONSE_ERROR
    ).
    IF GETBYID_RESPONSE_ERROR IS NOT INITIAL.
      MESSAGE |{ GETBYID_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { GETBYID_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
    ELSE.
*      Successful, Now fetch Job URL and remove templating and initiate a tokenized browser call. in a gibberish way and we'll systemize it later
*      IF SY-UNAME = 'AHMED.NASR'.
*        BREAK-POINT.
*      ENDIF.

      DATA(BROWSER_URL) = GETBYID_RESPONSE_SUCCESS-_LINKS-ORDER_UI-HREF.
      BROWSER_URL_C = BROWSER_URL.

      CALL FUNCTION 'CALL_BROWSER'
        EXPORTING
          URL                    = BROWSER_URL_C
*         WINDOW_NAME            = ' '
          NEW_WINDOW             = 'X'
          BROWSER_TYPE           = ''
*         CONTEXTSTRING          =
        EXCEPTIONS
          FRONTEND_NOT_SUPPORTED = 1
          FRONTEND_ERROR         = 2
          PROG_NOT_FOUND         = 3
          NO_BATCH               = 4
          UNSPECIFIED_ERROR      = 5
          OTHERS                 = 6.
      IF SY-SUBRC <> 0.
* Implement suitable error handling here
      ENDIF.

*      CALL METHOD CL_ABAP_BROWSER=>SHOW_URL
*        EXPORTING
*          URL         = BROWSE_URL
*          TITLE       = |Display Job { IDENTIFIER }|
*          SIZE        = CL_ABAP_BROWSER=>XLARGE
*          MODAL       = ABAP_FALSE
*          PRINTING    = ABAP_FALSE
**         BUTTONS     = CL_ABAP_BROWSER=>NAVIGATE_OFF
*          FORMAT      = CL_ABAP_BROWSER=>LANDSCAPE
*          POSITION    = CL_ABAP_BROWSER=>TOPLEFT
**         CONTAINER   = ABAP_FALSE
*         CONTEXT_MENU = ABAP_TRUE
*          DIALOG      = ABAP_FALSE.
    ENDIF.

  ELSE.

    CALL FUNCTION 'ZXJS_DISPLAY_JOB_LIST'
      EXPORTING
*       IV_TITLE1                = |to sync with order { GO_ORDER->MS_VBAK_DB-VBELN ALPHA = OUT }|
*       IV_TITLE2                = |to sync with order { GO_ORDER->MS_VBAK_DB-VBELN ALPHA = OUT }|
        IV_TITLE3                = |Display in Browser for VSS Order { IO_ORDER_NUMBER ALPHA = OUT }|
*       IV_TITLE4                = | from|
        IO_ORDER_NUMBER          = IO_ORDER_NUMBER
      IMPORTING
        ET_IDENTIFIER            = ET_IDENTIFIER
      EXCEPTIONS
        SYSTEM_MAPPING_NOT_FOUND = 1
        NO_LINE_SELECTED         = 2
        OTHERS                   = 3.
    CASE SY-SUBRC.
      WHEN '0'.

*   1. Order is linked to multiple xentry jobs
        IF LINES( ET_IDENTIFIER ) > 0.
          LOOP AT ET_IDENTIFIER INTO DATA(LS_IDENTIFIER).
*        LOOP AT EACH LINE AND LINK TO ORDER
            LO_XJS_JOB->GET_V2_JOB_BY_ID(
              EXPORTING
                COMPANY_CODE     = S_SYSTEM_MAP-BUKRS
                SERVER           = S_SYSTEM_MAP-SERVER
                IDENTIFIER       = LS_IDENTIFIER
              IMPORTING
                RESPONSE_SUCCESS = GETBYID_RESPONSE_SUCCESS
                RESPONSE_ERROR   = GETBYID_RESPONSE_ERROR
            ).
            IF GETBYID_RESPONSE_ERROR IS NOT INITIAL.
              MESSAGE |{ GETBYID_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { GETBYID_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
            ELSE.
*            Successful, Now fetch Job URL and remove templating and initiate a tokenized browser call. in a gibberish way and we'll systemize it later
*              IF SY-UNAME = 'AHMED.NASR'.
*                BREAK-POINT.
*              ENDIF.

              BROWSER_URL = GETBYID_RESPONSE_SUCCESS-_LINKS-ORDER_UI-HREF.
              BROWSER_URL_C = BROWSER_URL.

              CALL FUNCTION 'CALL_BROWSER'
                EXPORTING
                  URL                    = BROWSER_URL_C
*                 WINDOW_NAME            = ' '
                  NEW_WINDOW             = 'X'
                  BROWSER_TYPE           = ''
*                 CONTEXTSTRING          =
                EXCEPTIONS
                  FRONTEND_NOT_SUPPORTED = 1
                  FRONTEND_ERROR         = 2
                  PROG_NOT_FOUND         = 3
                  NO_BATCH               = 4
                  UNSPECIFIED_ERROR      = 5
                  OTHERS                 = 6.
              IF SY-SUBRC <> 0.
* Implement suitable error handling here
              ENDIF.

*              CALL METHOD CL_ABAP_BROWSER=>SHOW_URL
*                EXPORTING
*                  URL          = BROWSE_URL
*                  TITLE        = |Display Job { IDENTIFIER }|
*                  SIZE         = CL_ABAP_BROWSER=>XLARGE
*                  MODAL        = ABAP_FALSE
*                  PRINTING     = ABAP_FALSE
**                 BUTTONS      = CL_ABAP_BROWSER=>NAVIGATE_OFF
*                  FORMAT       = CL_ABAP_BROWSER=>LANDSCAPE
*                  POSITION     = CL_ABAP_BROWSER=>TOPLEFT
**                 CONTAINER    = ABAP_FALSE
**                 CONTEXT_MENU = ABAP_FALSE
*                  DIALOG       = ABAP_FALSE.
            ENDIF.
          ENDLOOP.
*   2. Order Is not Linked to any xentry job
        ELSEIF LINES( ET_IDENTIFIER ) = 0.
**     Unable to read Job data from XENTRY ,Portal.Order & is not linked to ,a Job
*        MESSAGE I009(ZXJS) WITH |{ GO_ORDER->MS_VBAK_DB-VBELN ALPHA = OUT }| INTO DATA(LV_DUMMY).
*        GO_ORDER->MO_BAL->ADD_SYMESSAGE( ).
*        GO_ORDER->MO_BAL->SAVE( ).
*        GO_ORDER->BAL_SHOW( ).
          RETURN.
        ENDIF.

      WHEN '1'.
*       System Mapping is missing, Please Perform this Configuration First!
        MESSAGE I003(ZXJS) INTO DATA(LV_DUMMY).
*        MESSAGE I003(ZXJS) DISPLAY LIKE 'E'.
        GO_ORDER->MO_BAL->ADD_SYMESSAGE( ).
        GO_ORDER->MO_BAL->SAVE( ).
        RETURN.
      WHEN '2'.
*       System Mapping is missing, Please Perform this Configuration First!
        MESSAGE I014(ZXJS) INTO LV_DUMMY.
*        MESSAGE I014(ZXJS) DISPLAY LIKE 'E'.
        GO_ORDER->MO_BAL->ADD_SYMESSAGE( ).
        GO_ORDER->MO_BAL->SAVE( ).
        RETURN.
      WHEN '3'.
        RETURN.
    ENDCASE.

  ENDIF.

ENDFUNCTION.
