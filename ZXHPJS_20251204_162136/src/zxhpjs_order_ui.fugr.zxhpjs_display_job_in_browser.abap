FUNCTION ZXHPJS_DISPLAY_JOB_IN_BROWSER.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(IO_ORDER_NUMBER) TYPE  /DBE/VBELN_VA
*"     REFERENCE(IO_ORDER) TYPE REF TO  /DBE/CL_ORDER OPTIONAL
*"  EXCEPTIONS
*"      SYSTEM_MAPPING_NOT_FOUND
*"      NO_LINE_SELECTED
*"----------------------------------------------------------------------
  DATA: ET_IDENTIFIER TYPE TABLE_OF_STRINGS,
        BROWSER_URL_C TYPE C LENGTH 1024.

  IF IO_ORDER IS BOUND.
    GO_ORDER = IO_ORDER.
  ELSE.

  ENDIF.

  PERFORM INITIALIZE_XHPJS.
  LO_XHPJS_JOB = ZCL_XHPJS_JOB=>GET_INSTANCE( ).

  IF GO_ORDER->MS_VBAK_COM-ZZ_JOB_PJS_URL IS NOT INITIAL.
      DATA(BROWSER_URL) = GO_ORDER->MS_VBAK_COM-ZZ_JOB_PJS_URL.
      BROWSER_URL_C     = BROWSER_URL.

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
  ELSEIF GO_ORDER->MS_VBAK_COM-ZZ_JOB_PJS_URL IS INITIAL AND GO_ORDER->MS_VBAK_COM-ZZ_JOB_ID IS NOT INITIAL.
    LO_XHPJS_JOB->GET_JOB_BY_ID(
      EXPORTING
        COMPANY_CODE     = S_SYSTEM_MAP-BUKRS                 " Company Code
        SERVER           = S_SYSTEM_MAP-SERVER                 " Server
        IDENTIFIER       = CONV STRING( GO_ORDER->MS_VBAK_COM-ZZ_JOB_ID )
      IMPORTING
        RESPONSE_SUCCESS = GETBYID_RESPONSE_SUCCESS
        RESPONSE_ERROR   = GETBYID_RESPONSE_ERROR
    ).
    IF GETBYID_RESPONSE_ERROR IS NOT INITIAL.
      MESSAGE |{ GETBYID_RESPONSE_ERROR-ERROR_INFO-APPLICATION_NAME } - { GETBYID_RESPONSE_ERROR-ERROR_INFO-ERROR_DESCRIPTION } - { GETBYID_RESPONSE_ERROR-ERROR_INFO-DEVELOPER_MESSAGE }|
      TYPE 'I' DISPLAY LIKE 'E'.
    ELSE.

*      Successful, Now fetch Job URL and remove templating and initiate a tokenized browser call. in a gibberish way and we'll systemize it later
*      IF SY-UNAME = 'AHMED.NASR'.
*        BREAK-POINT.
*      ENDIF.

      BROWSER_URL   = GETBYID_RESPONSE_SUCCESS-XHPI_URL.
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
    ENDIF.
  ENDIF.

ENDFUNCTION.
