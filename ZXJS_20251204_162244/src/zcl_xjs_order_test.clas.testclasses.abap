*"* use this source file for your ABAP unit test classes

*"* use this source file for your ABAP unit test classes
CLASS LTC_XJS_ORDER_TEST DEFINITION DEFERRED.
CLASS ZCL_XJS_ORDER_TEST DEFINITION LOCAL FRIENDS LTC_XJS_ORDER_TEST.
*----------------------------------------------------------------------*
*       CLASS ltc_performce_test_dbm_order DEFINITION
*----------------------------------------------------------------------*
*
*----------------------------------------------------------------------*
CLASS LTC_XJS_ORDER_TEST DEFINITION FOR TESTING
                         RISK LEVEL HARMLESS
*                         RISK LEVEL DANGEROUS
*                         DURATION SHORT
                         DURATION LONG
                         INHERITING FROM ZCL_XJS_ABSTR_TEST_HELPER.
*                         INHERITING FROM /DBE/CL_ABSTR_TEST_HELPER.

  PRIVATE SECTION.
* ================
    CLASS-DATA:

                C_EX_MATERIAL  TYPE MATNR VALUE 'Z_PERF_EX1',
                C_USD_MATERIAL TYPE MATNR VALUE 'Z_PERF_USED1',
*                C_EX_MATERIAL  TYPE MATNR VALUE 'A00071205789K30',
*                C_USD_MATERIAL TYPE MATNR VALUE 'A16668043487M31',
                LV_2SEC        TYPE I VALUE  2000000,
                LV_3SEC        TYPE I VALUE  3000000.
    DATA:
      CUT        TYPE REF TO /DBE/CL_ORDER,
      MC_PARTNER TYPE /DBE/CU_PARTNER VALUE 'XJS_UNIT_TEST'.
*      MC_PARTNER TYPE /DBE/CU_PARTNER VALUE '0000300019'.
    CLASS-METHODS: CLASS_SETUP.

    METHODS: SETUP,
             TEARDOWN,
             ADD_ITEMS_TO_ORDER.

    METHODS: SMALL_ORDER_20_ITEMS_SAVE FOR TESTING.
*             MEDIUM_ORDER_40_ITEMS_SAVE FOR TESTING,
*             LARGE_ORDER_160_ITEMS_SAVE FOR TESTING,
*             XXXXL_ORDER_400_ITEMS_SAVE FOR TESTING.

ENDCLASS.                    "ltc_performce_test_dbm_order DEFINITION

*----------------------------------------------------------------------*
*       CLASS ltc_performce_test_dbm_order IMPLEMENTATION
*----------------------------------------------------------------------*
*
*----------------------------------------------------------------------*
CLASS LTC_XJS_ORDER_TEST IMPLEMENTATION.

  METHOD CLASS_SETUP.

    DATA LO_SETUP TYPE REF TO LTC_XJS_ORDER_TEST.
    DATA LV_DONE  TYPE BOOLE_D.
    CREATE OBJECT LO_SETUP.

**    c_usd_material = /DBE/cl_test_atp_dcore_with_dl=>get_next_matnr( ).
*    LO_SETUP->PREPARE_MATERIAL( C_USD_MATERIAL ).
*    LO_SETUP->UPDATE_MATERIAL( IV_MATERIAL = C_USD_MATERIAL IV_PART_TYPE = '1' ).
*
**   create exchange part.
**    c_ex_material = /DBE/cl_test_atp_dcore_with_dl=>get_next_matnr( ).
*    LO_SETUP->PREPARE_MATERIAL( C_EX_MATERIAL ).
*    LO_SETUP->UPDATE_MATERIAL( IV_MATERIAL = C_EX_MATERIAL IV_PART_TYPE = '2' IV_USED_PART = C_USD_MATERIAL ).
*
*    WHILE LV_DONE = ABAP_FALSE.
*      TRY.
*          CREATE_ITEM_CONDTION_RECORD( IV_MATNR = C_EX_MATERIAL IV_KBETR = 1 IV_DATE = SY-DATUM ).
*          WAIT UP TO 3 SECONDS.
*          CREATE_ITEM_CONDTION_RECORD( IV_MATNR = C_USD_MATERIAL IV_KBETR = 2 IV_DATE = SY-DATUM ).
*        CATCH /DBE/CX_OE_INTERNAL_ERROR.
*          IF SY-INDEX > 8.
*            LV_DONE = ABAP_TRUE.
*          ENDIF.
*          CONTINUE.
*      ENDTRY.
*      LV_DONE = ABAP_TRUE.
*    ENDWHILE.

  ENDMETHOD.                    "class_setup

  METHOD SETUP.

    DATA LS_ORDER_CREATION  TYPE /DBE/ORDER_CREATION.

    LS_ORDER_CREATION-AUFART  = 2000.
    LS_ORDER_CREATION-PARTNER = '0000300019'.
    LS_ORDER_CREATION-VKORG   = '2151'.
    LS_ORDER_CREATION-VTWEG   = 'Q3'.
    LS_ORDER_CREATION-SPART   = 'PC'.
    LS_ORDER_CREATION-WERKS   = '2151'.
    CUT = CREATE_DBM_ORDER( IS_ORDER_CREATION = LS_ORDER_CREATION ).
    CREATE_JOB_VIA_EVENT( IO_ORDER = CUT ).

  ENDMETHOD.                    "setup
  METHOD TEARDOWN.
    CHECK CUT IS BOUND.
    IF CUT->MS_VBAK_COM-VBELN IS NOT INITIAL.
      CALL METHOD /DBE/CL_ORDER_ENGINE=>RUN
        EXPORTING
          IV_EVENT      = /DBE/CL_ORDER_ENGINE=>C_ORD_DELETE
          IO_ORD_OBJECT = CUT.
    ENDIF.
    CUT->FREE( ).
  ENDMETHOD.                    "teardown
  METHOD ADD_ITEMS_TO_ORDER.

    DATA LS_ITEM_DETAIL TYPE /DBE/S_POS.
    DATA LS_JOB_COM	    TYPE /DBE/JOB_COM.
    DATA LV_START       TYPE I.
    DATA LV_END         TYPE I.

    IF LINES( CUT->MT_VBAP_COM ) MOD 5 = 0.
      CREATE_JOB_VIA_EVENT( IO_ORDER = CUT ).
      LS_ITEM_DETAIL-ADD_USD_PRT = 'X'.
    ENDIF.

    READ TABLE CUT->MT_JOB_COM INTO LS_JOB_COM INDEX LINES( CUT->MT_JOB_COM ).
    IF LINES( CUT->MT_VBAP_COM ) MOD 2 = 0.
      LS_ITEM_DETAIL-ITCAT   = 'P002'.
*      LS_ITEM_DETAIL-ITCAT   = /DBE/CL_TEST_ATP_CHECK_WITH_DL=>C_DLV_ITEM_CATEGORY.
    ELSE.
      LS_ITEM_DETAIL-ITCAT   = 'P002'.
    ENDIF.

    LS_ITEM_DETAIL-MATNR40        = LS_ITEM_DETAIL-ITOBJID = 'A00071205789K30'.
*    LS_ITEM_DETAIL-MATNR40        = LS_ITEM_DETAIL-ITOBJID = C_EX_MATERIAL.
    LS_ITEM_DETAIL-ALTER_QUANTITY = 1.
    LS_ITEM_DETAIL-ZMENG          = 1.
    LS_ITEM_DETAIL-JOBS           = LS_JOB_COM-JOBNR.
    LS_ITEM_DETAIL-KBETM          = '1000'.

    GET RUN TIME FIELD LV_START.

    CALL METHOD CREATE_ORDER_ITEM_VIA_EVENT
      EXPORTING
        IO_ORDER       = CUT
        IS_ITEM_DETAIL = LS_ITEM_DETAIL.

    GET RUN TIME FIELD LV_END.

    CL_ABAP_UNIT_ASSERT=>ASSERT_NUMBER_BETWEEN( LOWER = 0 UPPER = LV_2SEC NUMBER = ( LV_END - LV_START ) ). "between 1-2 sec

  ENDMETHOD.                    "add_items_to_order

  METHOD SMALL_ORDER_20_ITEMS_SAVE.

    DATA LV_START       TYPE I.
    DATA LV_END         TYPE I.

    CL_ABAP_UNIT_ASSERT=>ASSERT_BOUND( ACT = CUT ).
    SAVE_ORDER( CUT ).

    DO 16 TIMES. "we add each fives iteratation a new job and a used part!
      ADD_ITEMS_TO_ORDER( ).
    ENDDO.

    CL_ABAP_UNIT_ASSERT=>ASSERT_EQUALS( EXP = 20 ACT = LINES( CUT->MT_VBAP_COM ) ). "to less items->used parts maybe not correct set up
    CL_ABAP_UNIT_ASSERT=>ASSERT_EQUALS( EXP = 6  ACT = LINES( CUT->MT_JOB_COM ) ).
    GET RUN TIME FIELD LV_START.
    SAVE_ORDER( CUT ).
    GET RUN TIME FIELD LV_END.

    CL_ABAP_UNIT_ASSERT=>ASSERT_NUMBER_BETWEEN( LOWER = 0 UPPER = LV_2SEC NUMBER = ( LV_END - LV_START ) ). "between 1-2 sec

  ENDMETHOD.                    "small_order_20_items_save

ENDCLASS.                    "ltc_performce_test_dbm_order IMPLEMENTATION
