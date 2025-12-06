FUNCTION ZXJS_LINK_JOB.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(IO_ORDER_NUMBER) TYPE  /DBE/VBELN_VA
*"     REFERENCE(IO_ORDER) TYPE REF TO  /DBE/CL_ORDER OPTIONAL
*"  EXPORTING
*"     VALUE(RESPONSE_SUCCESS) TYPE  ZXJST_T_ORDER_UPDT_RES
*"     VALUE(RESPONSE_ERROR) TYPE  ZXJST_TY_STD_RES_ERROR
*"  EXCEPTIONS
*"      SYSTEM_MAPPING_NOT_FOUND
*"      NO_LINE_SELECTED
*"      MULTIPLE_LINE_SELECTED
*"      XJS_JOB_ALREADY_EXISTS
*"----------------------------------------------------------------------
  DATA: ET_IDENTIFIER TYPE TABLE_OF_STRINGS,
        LV_DUMMY      TYPE C.

  CLEAR: LT_ALV_2100[], LS_ALV_2100, ET_IDENTIFIER.

  IF IO_ORDER IS BOUND.
    IF IO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER IS INITIAL.
      GO_ORDER   = IO_ORDER.
    ELSE.
      RAISE XJS_JOB_ALREADY_EXISTS.
    ENDIF.
  ENDIF.

  PERFORM INITIALIZE_XJS.
  LO_XJS_JOB = ZCL_XJS_JOB=>GET_INSTANCE( ).

  DO.

    REFRESH: ET_IDENTIFIER.
    CALL FUNCTION 'ZXJS_DISPLAY_JOB_LIST'
      EXPORTING
*       IV_TITLE1                = |to sync with order { GO_ORDER->MS_VBAK_DB-VBELN ALPHA = OUT }|
*       IV_TITLE2                = |to sync with order { GO_ORDER->MS_VBAK_DB-VBELN ALPHA = OUT }|
        IV_TITLE3                = |link VSS Order { IO_ORDER_NUMBER ALPHA = OUT }|              " 'Link VSS Order '
        IV_TITLE4                = | to|
        IO_ORDER_NUMBER          = IO_ORDER_NUMBER
      IMPORTING
        ET_IDENTIFIER            = ET_IDENTIFIER
      EXCEPTIONS
        SYSTEM_MAPPING_NOT_FOUND = 1
        NO_LINE_SELECTED         = 2
        OTHERS                   = 3.
    CASE SY-SUBRC.
      WHEN '0'.

        IF SY-UCOMM = 'CANCEL'.
          EXIT.
        ENDIF.

*   1. Order is linked to multiple xentry jobs
        IF LINES( ET_IDENTIFIER ) > 1.

          GO_ORDER->BAL_TMP_REFRESH( ).
          GO_ORDER->/DBE/IF_OE_OBJECT~BAL_ADD_BAPIRET2( IT_BAPIRET2 = VALUE #( ( TYPE = 'E' ID = 'ZXJS' NUMBER = '021' ) ) ).
*        GO_ORDER->MO_BAL->ADD_BAPIRET2( IT_BAPIRET2 = VALUE #( ( TYPE = 'E' ID = 'ZXJS' NUMBER = '021' ) ) ).
*        GO_ORDER->MO_BAL->SAVE( ).
          GO_ORDER->BAL_SHOW( ).
          CONTINUE.         " <== REPEAT THE SELECTION SCREEN
*        RAISE MULTIPLE_LINE_SELECTED.

        ELSEIF LINES( ET_IDENTIFIER ) = 1.

          LOOP AT ET_IDENTIFIER INTO DATA(LS_IDENTIFIER).
*        LOOP AT EACH LINE AND LINK TO ORDER
            LO_XJS_JOB->GET_VSS_ORDER_HEADER(
              EXPORTING
                ORDER_NUMBER       = IO_ORDER_NUMBER     " VSS Order Number
                ORDER              = GO_ORDER
              RECEIVING
                ORDER_REQUEST_BODY = DATA(ORDER_REQUEST_BODY)
            ).

            LO_XJS_JOB->ORDER_V2_JOB_BY_ID(
              EXPORTING
                COMPANY_CODE     = S_SYSTEM_MAP-BUKRS
                SERVER           = S_SYSTEM_MAP-SERVER
                IDENTIFIER       = IDENTIFIER
                REQUEST_BODY     = VALUE #( ORDER_ID = CONDENSE( |{ GO_ORDER->MS_VBAK_COM-VBELN ALPHA = OUT }| ) )
              IMPORTING
                RESPONSE_SUCCESS = DATA(ORDER_RESPONSE_SUCCESS)
                RESPONSE_ERROR   = DATA(ORDER_RESPONSE_ERROR)
            ).
            IF ORDER_RESPONSE_SUCCESS IS NOT INITIAL.

              GO_ORDER->MS_HEADER_DETAIL = GO_ORDER->MS_VBAK_COM.
              GO_ORDER->MS_HEADER_DETAIL = VALUE #( BASE GO_ORDER->MS_HEADER_DETAIL
                                                    ZZ_JOB_IDENTIFIER = ORDER_RESPONSE_SUCCESS-IDENTIFIER
                                                    ZZ_JOB_ETAG       = REPLACE( VAL = ORDER_RESPONSE_SUCCESS-ETAG PCRE = '"' WITH = '' OCC = 0 )
                                                    ZZ_JOB_ORIGIN     = ORDER_RESPONSE_SUCCESS-INITIATOR
              ).
*              GO_ORDER->HEADER_CHANGE( ).
              PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_CHANGE ABAP_TRUE.

            ELSE.
              MESSAGE |{ ORDER_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { ORDER_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
            ENDIF.

          ENDLOOP.

          EXIT.

          " 2. Order Is not Linked to any xentry job
        ELSEIF LINES( ET_IDENTIFIER ) = 0.
          " Unable to read Job data from XENTRY ,Portal.Order & is not linked to ,a Job
          MESSAGE I009(ZXJS) WITH |{ GO_ORDER->MS_VBAK_DB-VBELN ALPHA = OUT }| INTO LV_DUMMY.
          GO_ORDER->MO_BAL->ADD_SYMESSAGE( ).
          GO_ORDER->MO_BAL->SAVE( ).
          GO_ORDER->BAL_SHOW( ).
          RAISE NO_LINE_SELECTED.
        ENDIF.

      WHEN '1'.
        " System Mapping is missing, Please Perform this Configuration First!
        MESSAGE I003(ZXJS) INTO LV_DUMMY.
*        MESSAGE I003(ZXJS) DISPLAY LIKE 'E'.
        GO_ORDER->MO_BAL->ADD_SYMESSAGE( ).
        GO_ORDER->MO_BAL->SAVE( ).
        RETURN.
      WHEN '2'.
        " Login Error: No Base64 encoding in authorization
        MESSAGE I014(ZXJS) INTO LV_DUMMY.
*        MESSAGE I014(ZXJS) DISPLAY LIKE 'E'.
        GO_ORDER->MO_BAL->ADD_SYMESSAGE( ).
        GO_ORDER->MO_BAL->SAVE( ).
        RAISE NO_LINE_SELECTED.
      WHEN '3'.
        RETURN.
    ENDCASE.

  ENDDO.


  " COMMIT THE NEW JOB DETAIL ON ORDER HEADER
*  PERFORM CALL_EVENT USING /DBE/CL_ORDER_ENGINE=>C_ORD_SAVE.

  RESPONSE_SUCCESS = ORDER_RESPONSE_SUCCESS.
  RESPONSE_ERROR   = ORDER_RESPONSE_ERROR.

ENDFUNCTION.
