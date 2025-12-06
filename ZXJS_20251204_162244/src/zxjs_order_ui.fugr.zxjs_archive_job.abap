FUNCTION ZXJS_ARCHIVE_JOB.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(IO_ORDER_NUMBER) TYPE  /DBE/VBELN_VA
*"     VALUE(IO_ORDER_IDENTIFIER) TYPE  STRING OPTIONAL
*"     REFERENCE(IO_ORDER) TYPE REF TO  /DBE/CL_ORDER OPTIONAL
*"  EXPORTING
*"     VALUE(RESPONSE_SUCCESS) TYPE  STRING
*"     VALUE(RESPONSE_ERROR) TYPE  ZXJST_TY_STD_RES_ERROR
*"  EXCEPTIONS
*"      SYSTEM_MAPPING_NOT_FOUND
*"      NO_LINE_SELECTED
*"----------------------------------------------------------------------
  DATA: ET_IDENTIFIER TYPE TABLE_OF_STRINGS .
  CLEAR: LT_ALV_2100[], LS_ALV_2100, ET_IDENTIFIER.

  IF IO_ORDER IS BOUND.
    GO_ORDER   = IO_ORDER.
  ENDIF.

  PERFORM INITIALIZE_XJS.
  LO_XJS_JOB = ZCL_XJS_JOB=>GET_INSTANCE( ).


  IF IO_ORDER_IDENTIFIER IS NOT INITIAL.

    LO_XJS_JOB->ARCHIVE_V2_JOB_BY_ID(
      EXPORTING
        COMPANY_CODE     = S_SYSTEM_MAP-BUKRS
        SERVER           = S_SYSTEM_MAP-SERVER
        IDENTIFIER       = IO_ORDER_IDENTIFIER
      IMPORTING
        RESPONSE_SUCCESS = ARCHIVE_RESPONSE_SUCCESS
        RESPONSE_ERROR   = ARCHIVE_RESPONSE_ERROR
    ).
    IF ARCHIVE_RESPONSE_ERROR IS NOT INITIAL.
      MESSAGE |{ ARCHIVE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { ARCHIVE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
    ELSE.
      GO_ORDER->MS_HEADER_DETAIL = GO_ORDER->MS_VBAK_COM.
      GO_ORDER->MS_HEADER_DETAIL = VALUE #( BASE GO_ORDER->MS_HEADER_DETAIL
                                            ZZ_JOB_IDENTIFIER = IO_ORDER_IDENTIFIER
                                            ZZ_JOB_ETAG       = ARCHIVE_RESPONSE_SUCCESS
      ).
      GO_ORDER->HEADER_CHANGE( ).
    ENDIF.

  ELSE.

    CALL FUNCTION 'ZXJS_DISPLAY_JOB_LIST'
      EXPORTING
*       IV_TITLE1                = |to sync with order { GO_ORDER->MS_VBAK_DB-VBELN ALPHA = OUT }|
*       IV_TITLE2                = |to sync with order { GO_ORDER->MS_VBAK_DB-VBELN ALPHA = OUT }|
        IV_TITLE3                = |archive VSS Order { IO_ORDER_NUMBER ALPHA = OUT }|
        IV_TITLE4                = | from|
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
            LO_XJS_JOB->ARCHIVE_V2_JOB_BY_ID(
              EXPORTING
                COMPANY_CODE     = S_SYSTEM_MAP-BUKRS
                SERVER           = S_SYSTEM_MAP-SERVER
                IDENTIFIER       = IDENTIFIER
              IMPORTING
                RESPONSE_SUCCESS = ARCHIVE_RESPONSE_SUCCESS
                RESPONSE_ERROR   = ARCHIVE_RESPONSE_ERROR
            ).
            IF ARCHIVE_RESPONSE_ERROR IS NOT INITIAL.
              MESSAGE |{ ARCHIVE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { ARCHIVE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
            ELSE.
              GO_ORDER->MS_HEADER_DETAIL = GO_ORDER->MS_VBAK_COM.
              GO_ORDER->MS_HEADER_DETAIL = VALUE #( BASE GO_ORDER->MS_HEADER_DETAIL
                                                    ZZ_JOB_IDENTIFIER = IDENTIFIER
                                                    ZZ_JOB_ETAG       = ARCHIVE_RESPONSE_SUCCESS
              ).
              GO_ORDER->HEADER_CHANGE( ).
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

  RESPONSE_SUCCESS = ARCHIVE_RESPONSE_SUCCESS.
  RESPONSE_ERROR   = ARCHIVE_RESPONSE_ERROR.

ENDFUNCTION.
