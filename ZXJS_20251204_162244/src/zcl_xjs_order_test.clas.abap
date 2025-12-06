class ZCL_XJS_ORDER_TEST definition
  public
  final
  create public .

public section.

  methods TEST_ORDER_CREATION .
protected section.
private section.
ENDCLASS.



CLASS ZCL_XJS_ORDER_TEST IMPLEMENTATION.


  METHOD TEST_ORDER_CREATION.

    DATA: LS_ORDER_CREATION TYPE /DBE/ORDER_CREATION,
          LS_DIALOG_CONTROL TYPE /DBE/OE_DIALOG_CONTROL,
          LO_ORDER          TYPE REF TO /DBE/CL_ORDER,
          JOB               LIKE LINE OF LO_ORDER->MT_JOB_DETAIL,
          ITEM              LIKE LINE OF LO_ORDER->MT_ITEM_DETAIL,
          LT_RETURN         TYPE BAPIRET2_T.

    FIELD-SYMBOLS <LS_ITEM_DETAIL> LIKE LINE OF LO_ORDER->MT_ITEM_DETAIL.

    LS_ORDER_CREATION = VALUE #(
                                 AUFART  = 2000
                                 PARTNER = '0000300019'
                                 VHVIN   = 'WDDGF4KB7AF466550'
                                 VKORG   = '2151'
                                 VTWEG   = 'Q3'
                                 SPART   = 'PC'
                                 WERKS   = '2151'
    ).

*& ---- CREATE A NEW ORDER ----- *
    LS_DIALOG_CONTROL-DIALOG = ABAP_FALSE.
    LS_DIALOG_CONTROL-ACTVT  = /DBE/CL_ORDER_ENGINE=>C_ACTVT_CREATE.

    CALL FUNCTION '/DBE/OE_MAIN_CREATE'
      EXPORTING
        IS_ORDER_CREATION = LS_ORDER_CREATION
        IS_DIALOG_CONTROL = LS_DIALOG_CONTROL
      IMPORTING
        EO_ORDER          = LO_ORDER
      EXCEPTIONS
        INTERNAL_ERROR    = 1
        NOTHING_SELECTED  = 2
        ACTION_ERROR      = 3
        OTHERS            = 4.
    IF SY-SUBRC <> 0.
      LT_RETURN = LO_ORDER->BAL_EXPORT( ).
      RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
    ENDIF.
*& ---- CREATE A NEW ORDER ----- *

*& ---- ASSIGN A VEHICLE ----- *
    DATA: ES_VEHORDCOM TYPE /DBE/VEHORDCOM,
          ET_RETURN	       TYPE	BAPIRET2_TAB.
*       Get order-relevant vehicle data
    CALL FUNCTION '/DBE/VSALES_UI_VEHICLE_SEARCH'
      EXPORTING
        IV_CUSTID                = LS_ORDER_CREATION-PARTNER
        IV_VIN                   = LS_ORDER_CREATION-VHVIN
        IV_UI_DISPLAY            = SPACE
        IV_NO_ARCHIVE_SEARCH     = ABAP_TRUE
      IMPORTING
        ES_VEHORDCOM             = ES_VEHORDCOM
      TABLES
        ET_RETURN                = ET_RETURN
      EXCEPTIONS
        ERROR_NO_VEHICLE_FOUND   = 1
        ERROR_NO_CUSTOMER_FOUND  = 2
        ERROR_MISSING_PARAMETERS = 3
        ACTION_CANCELLED         = 4
        ERROR_ARCHIVE_FLAG_SET   = 5
        OTHERS                   = 6.
    IF SY-SUBRC = 0.
*         Fill up order header detail
      MOVE LO_ORDER->MS_VBAK_COM TO LO_ORDER->MS_HEADER_DETAIL.

      LO_ORDER->MS_HEADER_DETAIL = VALUE #( BASE LO_ORDER->MS_HEADER_DETAIL
                                            CHGND        = 'U'
                                            SLCTD        = 'X'
*                                            LABVAL_TYPE  = ES_VEHORDCOM-LABVAL_TYPE
                                            VGUID        = ES_VEHORDCOM-VGUID
                                            VHVIN        = ES_VEHORDCOM-VHVIN
                                            COUNTRY      = ES_VEHORDCOM-PCOUNT
*                                            PCOUNT_U     = ES_VEHORDCOM-PCOUNT_U
*                                            /DBE/LICEXT  = ES_VEHORDCOM-/DBE/LICEXT
*                                            /DBE/COUNTRY = ES_VEHORDCOM-/DBE/COUNTRY
                                            MCODESD      = ES_VEHORDCOM-MCODESD
                                            MCODECS      = ES_VEHORDCOM-MCODECS
                                            MILEAGE      = 50000
                                            MILEAGE_UOM  = 'KM'
      ).
      IF SY-UNAME = 'AHMED.NASR'.
        BREAK-POINT.
      ENDIF.
*      LO_ORDER->HEADER_CHANGE( ).
      TRY.
          CALL METHOD /DBE/CL_ORDER_ENGINE=>RUN
            EXPORTING
              IV_EVENT      = /DBE/CL_ORDER_ENGINE=>C_ORD_CHANGE
              IO_ORD_OBJECT = LO_ORDER.

        CATCH /DBE/CX_OE_NOTHING_SELECTED /DBE/CX_OE_USER_ABORT /DBE/CX_OE_EVENT_DENIED /DBE/CX_OE_ACTION_ERROR /DBE/CX_OE_INTERNAL_ERROR.
          LT_RETURN = LO_ORDER->BAL_EXPORT( ).
          RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
      ENDTRY.
    ENDIF.
*& ---- ASSIGN A VEHICLE ----- *




*& ---- INSERT A NEW JOB ----- *
    JOB = VALUE #(
                    CHGND            = 'I'
                    SLCTD_EXT        = 'X'
                    SLCTD            = 'X'

                    VBELN            = LO_ORDER->MS_VBAK_COM-VBELN
                    JOBNR            = LO_ORDER->GET_NEXT_JOBNR( )
                    SYNC_JOB_TASK    = 'X'                            " Synchronize Job and Task FLAG
                    DESCR1           = 'SAP JOB 1 BY AHMED'
                    DESCR2           = 'THAT HAS 1 OPERATION'
                    DESCR3           = 'AND 1 PART'
                    DESCR4           = ''
                    ZZ_CC_TYPE       = '3'
    ).
    APPEND JOB TO LO_ORDER->MT_JOB_DETAIL.
    TRY.
        CALL METHOD /DBE/CL_ORDER_ENGINE=>RUN
          EXPORTING
            IV_EVENT      = /DBE/CL_ORDER_ENGINE=>C_ORD_JOB_NEW
            IO_ORD_OBJECT = LO_ORDER.

      CATCH /DBE/CX_OE_NOTHING_SELECTED /DBE/CX_OE_USER_ABORT /DBE/CX_OE_EVENT_DENIED /DBE/CX_OE_ACTION_ERROR /DBE/CX_OE_INTERNAL_ERROR.
        LT_RETURN = LO_ORDER->BAL_EXPORT( ).
        RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
    ENDTRY.

*& ---- INSERT A NEW JOB ----- *

*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.

*& ---- INSERT A NEW ITEM UNDER ABOVE JOB ----- *
    ITEM = CORRESPONDING #( LO_ORDER->MS_VBAK_COM ).
    ITEM = VALUE #( BASE ITEM
                    CHGND            = 'I'
                    SLCTD_EXT        = 'X'
                    SLCTD            = 'X'

                    JOBS             = JOB-JOBNR
                    TASKNR           = JOB-JOBNR
                    POSNR            = LO_ORDER->GET_NEXT_POSNR( )
                    SORT_NR          = 1

                    ITCAT            = 'P001'
                    PSTYV            = '0001'
                    ITOBJID          = 'AC'
                    LABVAL           = 'AC'
                    MATNR18          = |LABOUR|
                    MATNR40          = |LABOUR|
                    ARKTX            = 'Air Conditioning Service'
                    DESCR1           = 'Air Conditioning Service'

*                    NETWR            =
*                    BRTWR            =
                    ZMENG            = '1'
                    ZIEME            = 'STD'

                    TARGET_TIME      = '1'
                    MEINS            = 'STD'

                    KWMENG           = '1'
                    KBMENG           = '1'
                    VRKME            = 'STD'
                    KMEIN            = 'STD'
                    GEWEI            = 'KG'      " WEIGHT UNIT
                    SKTOF            = 'X'       " CASH DISCOUNT
                    PRSOK            = 'X'       " PRICING
                    MATKL            = '90'      " VSS LABOUR VALUE
                    KTGRM            = 'LA'      " LA  Labour
    ).
    APPEND ITEM TO LO_ORDER->MT_ITEM_DETAIL.
    TRY.
        CALL METHOD /DBE/CL_ORDER_ENGINE=>RUN
          EXPORTING
            IV_EVENT      = /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_NEW
            IO_ORD_OBJECT = LO_ORDER.

      CATCH /DBE/CX_OE_NOTHING_SELECTED /DBE/CX_OE_USER_ABORT /DBE/CX_OE_EVENT_DENIED /DBE/CX_OE_ACTION_ERROR /DBE/CX_OE_INTERNAL_ERROR.
        LT_RETURN = LO_ORDER->BAL_EXPORT( ).
        RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
    ENDTRY.
*& ---- INSERT A NEW ITEM UNDER ABOVE JOB ----- *

*& ---- INSERT A NEW ITEM UNDER ABOVE JOB ----- *
    ITEM = CORRESPONDING #( LO_ORDER->MS_VBAK_COM ).
    ITEM = VALUE #( BASE ITEM
                    CHGND            = 'I'
                    SLCTD_EXT        = 'X'
                    SLCTD            = 'X'

                    JOBS             = JOB-JOBNR
                    TASKNR           = JOB-JOBNR
                    POSNR            = LO_ORDER->GET_NEXT_POSNR( )
                    SORT_NR          = 2

                    ITCAT            = 'P002'
                    PSTYV            = '0002'
                    ITOBJID          = 'A2401720442'

                    MATNR18          = 'A2042404217'
                    MATNR40          = 'A2042404217'
                    ARKTX            = 'ENGINE MOUNT'
                    DESCR1           = 'ENGINE MOUNT'

*                    NETWR            =
*                    BRTWR            =

                    ZMENG            = '5'
                    ZIEME            = 'EA'
                    VRKME            = 'EA'
                    MEINS            = 'EA'
                    KMEIN            = 'EA'
                    PRSOK            = 'X'
                    GEWEI            = 'KG'      " WEIGHT UNIT
                    SKTOF            = 'X'       " CASH DISCOUNT
                    MATKL            = '2000'    " Parts
                    KTGRM            = 'PT'      " Parts
    ).
    APPEND ITEM TO LO_ORDER->MT_ITEM_DETAIL.
    TRY.
        CALL METHOD /DBE/CL_ORDER_ENGINE=>RUN
          EXPORTING
            IV_EVENT      = /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_NEW
            IO_ORD_OBJECT = LO_ORDER.

      CATCH /DBE/CX_OE_NOTHING_SELECTED /DBE/CX_OE_USER_ABORT /DBE/CX_OE_EVENT_DENIED /DBE/CX_OE_ACTION_ERROR /DBE/CX_OE_INTERNAL_ERROR.
        LT_RETURN = LO_ORDER->BAL_EXPORT( ).
        RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
    ENDTRY.
*& ---- INSERT A NEW ITEM UNDER ABOVE JOB ----- *

*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.



*& ---- INSERT A NEW JOB ----- *
    JOB = VALUE #(
                    CHGND            = 'I'
                    SLCTD_EXT        = 'X'
                    SLCTD            = 'X'

                    VBELN            = LO_ORDER->MS_VBAK_COM-VBELN
                    JOBNR            = LO_ORDER->GET_NEXT_JOBNR( )
                    SYNC_JOB_TASK    = 'X'                            " Synchronize Job and Task FLAG
                    DESCR1           = '10K JOB FROM SAP'
                    DESCR2           = 'THAT HAS MULTIPLE OPERATIONS'
                    DESCR3           = 'AND PARTS'
                    DESCR4           = ''
                    ZZ_CC_TYPE       = '2'
    ).
    APPEND JOB TO LO_ORDER->MT_JOB_DETAIL.
    TRY.
        CALL METHOD /DBE/CL_ORDER_ENGINE=>RUN
          EXPORTING
            IV_EVENT      = /DBE/CL_ORDER_ENGINE=>C_ORD_JOB_NEW
            IO_ORD_OBJECT = LO_ORDER.

      CATCH /DBE/CX_OE_NOTHING_SELECTED /DBE/CX_OE_USER_ABORT /DBE/CX_OE_EVENT_DENIED /DBE/CX_OE_ACTION_ERROR /DBE/CX_OE_INTERNAL_ERROR.
        LT_RETURN = LO_ORDER->BAL_EXPORT( ).
        RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
    ENDTRY.

*& ---- INSERT A NEW JOB ----- *

*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.

*& ---- INSERT A NEW ITEM UNDER ABOVE JOB ----- *
    ITEM = CORRESPONDING #( LO_ORDER->MS_VBAK_COM ).
    ITEM = VALUE #( BASE ITEM
                    CHGND            = 'I'
                    SLCTD_EXT        = 'X'
                    SLCTD            = 'X'

                    JOBS             = JOB-JOBNR
                    TASKNR           = JOB-JOBNR
                    POSNR            = LO_ORDER->GET_NEXT_POSNR( )
                    SORT_NR          = 1

                    ITCAT            = 'P008'
                    PSTYV            = '0008'
                    ITOBJID          = '34700'
                    LABVAL           = '34700'
                    MATNR18          = |LABOUR|
                    MATNR40          = |LABOUR|
                    ARKTX            = 'Crankshaft bearing bores Measure'
                    DESCR1           = 'Crankshaft bearing bores Measure'

*                    NETWR            =
*                    BRTWR            =
                    ZMENG            = '1'
                    ZIEME            = 'STD'

                    TARGET_TIME      = '1'
                    MEINS            = 'STD'

                    KWMENG           = '1'
                    KBMENG           = '1'
                    VRKME            = 'STD'
                    KMEIN            = 'STD'
                    GEWEI            = 'KG'      " WEIGHT UNIT
                    SKTOF            = 'X'       " CASH DISCOUNT
                    PRSOK            = 'X'       " PRICING
                    MATKL            = '90'      " VSS LABOUR VALUE
                    KTGRM            = 'LA'      " LA  Labour
    ).
    APPEND ITEM TO LO_ORDER->MT_ITEM_DETAIL.
    TRY.
        CALL METHOD /DBE/CL_ORDER_ENGINE=>RUN
          EXPORTING
            IV_EVENT      = /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_NEW
            IO_ORD_OBJECT = LO_ORDER.

      CATCH /DBE/CX_OE_NOTHING_SELECTED /DBE/CX_OE_USER_ABORT /DBE/CX_OE_EVENT_DENIED /DBE/CX_OE_ACTION_ERROR /DBE/CX_OE_INTERNAL_ERROR.
        LT_RETURN = LO_ORDER->BAL_EXPORT( ).
        RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
    ENDTRY.
*& ---- INSERT A NEW ITEM UNDER ABOVE JOB ----- *


*& ---- INSERT A NEW ITEM UNDER ABOVE JOB ----- *
    ITEM = CORRESPONDING #( LO_ORDER->MS_VBAK_COM ).
    ITEM = VALUE #( BASE ITEM
                    CHGND            = 'I'
                    SLCTD_EXT        = 'X'
                    SLCTD            = 'X'

                    JOBS             = JOB-JOBNR
                    TASKNR           = JOB-JOBNR
                    POSNR            = LO_ORDER->GET_NEXT_POSNR( )
                    SORT_NR          = 2

                    ITCAT            = 'P008'
                    PSTYV            = '0008'
                    ITOBJID          = '34341'
                    LABVAL           = '34341'
                    MATNR18          = |LABOUR|
                    MATNR40          = |LABOUR|
                    ARKTX            = 'Crankshaft and connecting rod insert'
                    DESCR1           = 'Crankshaft and connecting rod insert'
                    DESCR2           = ' bearings replace (Engine removed, '
                    DESCR3           = 'output side exposed for access)'

*                    NETWR            =
*                    BRTWR            =
                    ZMENG            = '1'
                    ZIEME            = 'STD'

                    TARGET_TIME      = '1'
                    MEINS            = 'STD'

                    KWMENG           = '1'
                    KBMENG           = '1'
                    VRKME            = 'STD'
                    KMEIN            = 'STD'
                    GEWEI            = 'KG'      " WEIGHT UNIT
                    SKTOF            = 'X'       " CASH DISCOUNT
                    PRSOK            = 'X'       " PRICING
                    MATKL            = '90'      " VSS LABOUR VALUE
                    KTGRM            = 'LA'      " LA  Labour
    ).
    APPEND ITEM TO LO_ORDER->MT_ITEM_DETAIL.
    TRY.
        CALL METHOD /DBE/CL_ORDER_ENGINE=>RUN
          EXPORTING
            IV_EVENT      = /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_NEW
            IO_ORD_OBJECT = LO_ORDER.

      CATCH /DBE/CX_OE_NOTHING_SELECTED /DBE/CX_OE_USER_ABORT /DBE/CX_OE_EVENT_DENIED /DBE/CX_OE_ACTION_ERROR /DBE/CX_OE_INTERNAL_ERROR.
        LT_RETURN = LO_ORDER->BAL_EXPORT( ).
        RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
    ENDTRY.
*& ---- INSERT A NEW ITEM UNDER ABOVE JOB ----- *

*A0009981977
*A0009865500
*A2138200540


*& ---- INSERT A NEW ITEM UNDER ABOVE JOB ----- *
    ITEM = CORRESPONDING #( LO_ORDER->MS_VBAK_COM ).
    ITEM = VALUE #( BASE ITEM
                    CHGND            = 'I'
                    SLCTD_EXT        = 'X'
                    SLCTD            = 'X'

                    JOBS             = JOB-JOBNR
                    TASKNR           = JOB-JOBNR
                    POSNR            = LO_ORDER->GET_NEXT_POSNR( )
                    SORT_NR          = 3

                    ITCAT            = 'P009'
                    PSTYV            = '0009'
                    ITOBJID          = 'A0009981977'
                    MATNR18          = '112233:MB'
                    MATNR40          = '112233:MB'
                    ARKTX            = 'SNAP FASTENER'
                    DESCR1           = 'SNAP FASTENER'

*                    NETWR            =
*                    BRTWR            =

                    ZMENG            = '5'
                    ZIEME            = 'EA'
                    VRKME            = 'EA'
                    MEINS            = 'EA'
                    KMEIN            = 'EA'
                    PRSOK            = 'X'
                    GEWEI            = 'KG'      " WEIGHT UNIT
                    SKTOF            = 'X'       " CASH DISCOUNT
                    MATKL            = '2000'    " Parts
                    KTGRM            = 'PT'      " Parts
    ).
    APPEND ITEM TO LO_ORDER->MT_ITEM_DETAIL.
    TRY.
        CALL METHOD /DBE/CL_ORDER_ENGINE=>RUN
          EXPORTING
            IV_EVENT      = /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_NEW
            IO_ORD_OBJECT = LO_ORDER.

      CATCH /DBE/CX_OE_NOTHING_SELECTED /DBE/CX_OE_USER_ABORT /DBE/CX_OE_EVENT_DENIED /DBE/CX_OE_ACTION_ERROR /DBE/CX_OE_INTERNAL_ERROR.
        LT_RETURN = LO_ORDER->BAL_EXPORT( ).
        RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
    ENDTRY.
*& ---- INSERT A NEW ITEM UNDER ABOVE JOB ----- *


*& ---- INSERT A NEW ITEM UNDER ABOVE JOB ----- *
    ITEM = CORRESPONDING #( LO_ORDER->MS_VBAK_COM ).
    ITEM = VALUE #( BASE ITEM
                    CHGND            = 'I'
                    SLCTD_EXT        = 'X'
                    SLCTD            = 'X'

                    JOBS             = JOB-JOBNR
                    TASKNR           = JOB-JOBNR
                    POSNR            = LO_ORDER->GET_NEXT_POSNR( )
                    SORT_NR          = 5

                    ITCAT            = 'P002'
                    PSTYV            = '0002'
                    ITOBJID          = 'A68048166359F44'

                    MATNR18          = 'A16668035489F44'
                    MATNR40          = 'A16668035489F44'
*                    ARKTX            = 'FLOOR MAT'
                    DESCR1           = 'FLOOR MAT'

*                    NETWR            =
*                    BRTWR            =

                    ZMENG            = '5'
                    ZIEME            = 'EA'
                    VRKME            = 'EA'
                    MEINS            = 'EA'
                    KMEIN            = 'EA'
                    PRSOK            = 'X'
                    GEWEI            = 'KG'      " WEIGHT UNIT
                    SKTOF            = 'X'       " CASH DISCOUNT
                    MATKL            = '2000'    " Parts
                    KTGRM            = 'PT'      " Parts
    ).
    APPEND ITEM TO LO_ORDER->MT_ITEM_DETAIL.
    TRY.
        CALL METHOD /DBE/CL_ORDER_ENGINE=>RUN
          EXPORTING
            IV_EVENT      = /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_NEW
            IO_ORD_OBJECT = LO_ORDER.

      CATCH /DBE/CX_OE_NOTHING_SELECTED /DBE/CX_OE_USER_ABORT /DBE/CX_OE_EVENT_DENIED /DBE/CX_OE_ACTION_ERROR /DBE/CX_OE_INTERNAL_ERROR.
        LT_RETURN = LO_ORDER->BAL_EXPORT( ).
        RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
    ENDTRY.
*& ---- INSERT A NEW ITEM UNDER ABOVE JOB ----- *


*& ---- INSERT A NEW ITEM UNDER ABOVE JOB ----- *
    ITEM = CORRESPONDING #( LO_ORDER->MS_VBAK_COM ).
    ITEM = VALUE #( BASE ITEM
                    CHGND            = 'I'
                    SLCTD_EXT        = 'X'
                    SLCTD            = 'X'

                    JOBS             = JOB-JOBNR
                    TASKNR           = JOB-JOBNR
                    POSNR            = LO_ORDER->GET_NEXT_POSNR( )
                    SORT_NR          = 6

                    ITCAT            = 'P009'
                    PSTYV            = '0009'
                    ITOBJID          = 'A2138200540'
                    MATNR18          = '112233:MB'
                    MATNR40          = '112233:MB'
                    ARKTX            = 'WIPER SYSTEM'
                    DESCR1           = 'WIPER SYSTEM'

*                    NETWR            =
*                    BRTWR            =

                    ZMENG            = '5'
                    ZIEME            = 'EA'
                    VRKME            = 'EA'
                    MEINS            = 'EA'
                    KMEIN            = 'EA'
                    PRSOK            = 'X'
                    GEWEI            = 'KG'      " WEIGHT UNIT
                    SKTOF            = 'X'       " CASH DISCOUNT
                    MATKL            = '2000'    " Parts
                    KTGRM            = 'PT'      " Parts
    ).
    APPEND ITEM TO LO_ORDER->MT_ITEM_DETAIL.
    TRY.
        CALL METHOD /DBE/CL_ORDER_ENGINE=>RUN
          EXPORTING
            IV_EVENT      = /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_NEW
            IO_ORD_OBJECT = LO_ORDER.

      CATCH /DBE/CX_OE_NOTHING_SELECTED /DBE/CX_OE_USER_ABORT /DBE/CX_OE_EVENT_DENIED /DBE/CX_OE_ACTION_ERROR /DBE/CX_OE_INTERNAL_ERROR.
        LT_RETURN = LO_ORDER->BAL_EXPORT( ).
        RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
    ENDTRY.
*& ---- INSERT A NEW ITEM UNDER ABOVE JOB ----- *

    IF SY-UNAME = 'AHMED.NASR'.
      BREAK-POINT.
    ENDIF.

*& ---- SAVE CREATED ORDER ----- *
    CHECK LO_ORDER IS BOUND.
    TRY.
        CALL METHOD /DBE/CL_ORDER_ENGINE=>RUN
          EXPORTING
            IV_EVENT      = /DBE/CL_ORDER_ENGINE=>C_ORD_SAVE
            IO_ORD_OBJECT = LO_ORDER.

      CATCH /DBE/CX_OE_NOTHING_SELECTED /DBE/CX_OE_USER_ABORT /DBE/CX_OE_EVENT_DENIED /DBE/CX_OE_ACTION_ERROR /DBE/CX_OE_INTERNAL_ERROR.
        LT_RETURN = LO_ORDER->BAL_EXPORT( ).
        IF SY-UNAME = 'AHMED.NASR'.
          BREAK-POINT.
        ENDIF.
        RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
    ENDTRY.
*& ---- SAVE CREATED ORDER ----- *

    IF SY-UNAME = 'AHMED.NASR'.
      BREAK-POINT.
    ENDIF.

    SET PARAMETER ID '/DBE/ORDER_NUMBER' FIELD LO_ORDER->MS_VBAK_COM-VBELN.

*& ---- DELETE CREATED ORDER ----- *
*    CHECK LO_ORDER IS BOUND.
*    IF LO_ORDER->MS_VBAK_COM-VBELN IS NOT INITIAL.
*      CALL METHOD /DBE/CL_ORDER_ENGINE=>RUN
*        EXPORTING
*          IV_EVENT      = /DBE/CL_ORDER_ENGINE=>C_ORD_DELETE
*          IO_ORD_OBJECT = LO_ORDER.
*      LO_ORDER->FREE( ).
*    ENDIF.
*& ---- DELETE CREATED ORDER ----- *

  ENDMETHOD.
ENDCLASS.
