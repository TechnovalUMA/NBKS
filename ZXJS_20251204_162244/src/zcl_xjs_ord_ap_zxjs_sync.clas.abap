CLASS ZCL_XJS_ORD_AP_ZXJS_SYNC DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPE-POOLS /DBE/ .

    INTERFACES IF_BADI_INTERFACE .
    INTERFACES /DBE/IF_OE_ACTION_PRE .

    DATA MT_BAPIRET2 TYPE BAPIRET2_T .
    DATA MO_ORDER TYPE REF TO /DBE/CL_ORDER .
    DATA:
      MT_JOB_TYPE TYPE TABLE OF ZXJS_JOB_TYPE .
    DATA MS_JOB_TYPE TYPE ZXJS_JOB_TYPE .
    DATA:
      MR_CC_JOB_TYPE TYPE RANGE OF /DBE/ORD_JOB_TYPE .
    DATA:
      MR_SM_JOB_TYPE TYPE RANGE OF /DBE/ORD_JOB_TYPE .
    DATA:
      MT_SYSTEM_MAP TYPE TABLE OF ZXP_SYSTEM_MAP .
    DATA MS_SYSTEM_MAP TYPE ZXP_SYSTEM_MAP .
    DATA OWN_LOGICAL_SYSTEM TYPE TBDLS-LOGSYS .
    DATA MO_LOG TYPE REF TO /DBME/CMA_CL_X_LOG .
    DATA SUCCESS TYPE XFELD .
  PROTECTED SECTION.
  PRIVATE SECTION.

    METHODS VALIDATE_DEFAULT_JOB .
    METHODS ROLLBACK
      IMPORTING
        VALUE(BAPIRET2) TYPE BAPIRET2_T OPTIONAL .
    METHODS VALIDATE_SERVICE_MEASURE .
    METHODS VALIDATE_SERVICE_PACKAGE .
    METHODS INITIALIZE_XJS_WORKSPACE .
ENDCLASS.



CLASS ZCL_XJS_ORD_AP_ZXJS_SYNC IMPLEMENTATION.


  METHOD /DBE/IF_OE_ACTION_PRE~PREPARE.
*& ----------------------------------------------------------------------------- *
    DATA: LV_DUMMY  TYPE C,
          LT_RETURN TYPE BAPIRET2_T.
*& ----------------------------------------------------------------------------- *
    BREAK-POINT ID ZXJS.

    CHECK SY-UCOMM <> 'BACK1'.
    CHECK SY-UCOMM <> 'EXIT1'.
    CHECK SY-UCOMM <> 'CANCEL1'.
*& ----------------------------------------------------------------------------- *
    MO_ORDER ?= IO_ORD_OBJECT.
    MO_LOG    = /DBME/CMA_CL_X_LOG=>CREATE( ).

    INITIALIZE_XJS_WORKSPACE( ).

    SELECT SINGLE
      FROM ZXP_INT_SCENARIO
    FIELDS *
      WHERE ORDER_TYPE = @MO_ORDER->MS_VBAK_COM-H_AUFART
      INTO @DATA(INTEGRATION_SCENARIO).
    CASE INTEGRATION_SCENARIO-APPLICATION_TYPE.
      WHEN 'XJS'.
        IF ( MO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_CREATE OR
             MO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_CHANGE OR
             MO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_COPY ).

          " Validate no items exist on default job
          VALIDATE_DEFAULT_JOB( ).
*****enabled on 17-09-2025
          " Validate no item move or item reject happens on service measures or on service measure package of service measures
          VALIDATE_SERVICE_MEASURE( ).

          " Validate no item move or item reject happens on service packages of customer concerns
          VALIDATE_SERVICE_PACKAGE( ).

          IF SUCCESS = ABAP_FALSE.
            RAISE EXCEPTION TYPE /DBE/CX_OE_ACTION_DENIED.
          ENDIF.
*****enabled on 17-09-2025

        ENDIF.
      WHEN OTHERS.
    ENDCASE.
*& ----------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD INITIALIZE_XJS_WORKSPACE.

    CALL FUNCTION 'OWN_LOGICAL_SYSTEM_GET'
      IMPORTING
        OWN_LOGICAL_SYSTEM = OWN_LOGICAL_SYSTEM.

    SELECT
      FROM ZXP_SYSTEM_MAP
    FIELDS *
     WHERE SYSID = @OWN_LOGICAL_SYSTEM
       AND BUKRS = @MO_ORDER->MS_VBAK_COM-BUKRS_VF
      INTO CORRESPONDING FIELDS OF TABLE @MT_SYSTEM_MAP.
    IF MT_SYSTEM_MAP IS INITIAL.
*     System Mapping is missing, Please Perform this Configuration First!
      MESSAGE I003(ZXJS) DISPLAY LIKE 'W'.
*      Try to raise in the bal log
      MO_ORDER->MO_BAL->ADD_SYMESSAGE(
        EXPORTING
          IS_CONTEXT = VALUE #(
                                TABNAME = 'ZXP_SYSTEM_MAP'
                                VALUE   = |{ OWN_LOGICAL_SYSTEM }|
                              )
      ).
    ELSE.
      IF LINE_EXISTS( MT_SYSTEM_MAP[ IS_DEFAULT = 'X' ] ).
        MS_SYSTEM_MAP = MT_SYSTEM_MAP[ IS_DEFAULT = 'X' ].
      ELSEIF LINE_EXISTS( MT_SYSTEM_MAP[ IS_DEFAULT = ' ' ] ).
        MS_SYSTEM_MAP = MT_SYSTEM_MAP[ IS_DEFAULT = ' ' ].
      ENDIF.

      SELECT
        FROM ZXJS_JOB_TYPE
      FIELDS *
       WHERE COMPANY_CODE = @MO_ORDER->MS_VBAK_COM-BUKRS_VF
         AND SERVER       = @MS_SYSTEM_MAP-SERVER
        INTO CORRESPONDING FIELDS OF TABLE @MT_JOB_TYPE.

      MR_CC_JOB_TYPE = VALUE #( FOR LINE IN MT_JOB_TYPE
                                WHERE ( XJS_TYPE = 'CC' )
                                ( SIGN = 'I' OPTION = 'EQ' LOW = LINE-JOB_TYPE )
      ).

      MR_SM_JOB_TYPE = VALUE #( FOR LINE IN MT_JOB_TYPE
                                WHERE ( XJS_TYPE = 'SM' )
                                ( SIGN = 'I' OPTION = 'EQ' LOW = LINE-JOB_TYPE  )
      ).
    ENDIF.

  ENDMETHOD.


  METHOD ROLLBACK.

    MO_ORDER->MS_DIALOG_CONTROL-NO_COMMIT           = 'X'.
    MO_ORDER->MS_OE_CONTROL-NO_COMMIT               = 'X'.
    IF MO_ORDER->MO_WRAPPER IS BOUND.
      MO_ORDER->MO_WRAPPER->MS_OE_CONTROL-NO_COMMIT = 'X'.
      MO_ORDER->MO_WRAPPER->MS_OE_CONTROL-ACTION    = MO_ORDER->MS_OE_CONTROL-ACTION.
    ENDIF.

    MO_ORDER->BAL_TMP_REFRESH( ).
    MO_ORDER->/DBE/IF_OE_OBJECT~BAL_ADD_BAPIRET2( IT_BAPIRET2 = BAPIRET2 ).
    MO_ORDER->BAL_SHOW( ).

  ENDMETHOD.


  METHOD VALIDATE_DEFAULT_JOB.

    DATA: LT_BAPIRET2  TYPE BAPIRET2_T,
          LO_EXCEPTION TYPE REF TO /DBE/CX_OE_EXCEPTIONS.

    MO_ORDER->MO_BAL->TMP_REFRESH( ).

    IF LINE_EXISTS( MO_ORDER->MT_VBAP_COM[ JOBS = '000000' ] ).

      APPEND VALUE #( TYPE = 'E' ID = 'ZXJS' NUMBER = '017' ) TO LT_BAPIRET2.

      " Validate: Prevent Order Creation with items not being assigned on jobs
      LOOP AT MO_ORDER->MT_VBAP_COM INTO DATA(ITEM) WHERE JOBS = '000000'.
        " Refresh error messages to prevent blocking of actions in process action for further calls (event is triggered again)
        APPEND VALUE #( TYPE       = 'E'
                        ID         = 'ZXJS'
                        NUMBER     = '018'
                        MESSAGE_V1 = |{ ITEM-POSNR ALPHA = OUT }|
                        FIELD      = '/DBE/S_POS-JOBS'
                        ROW        = LINE_INDEX( MO_ORDER->MT_VBAP_COM[ POSNR = ITEM-POSNR ] )
                      ) TO LT_BAPIRET2.

        MO_ORDER->MS_DIALOG_CONTROL = VALUE #(
                                               CURSORFIELD = '/DBE/S_POS-JOBS'
                                               POSNR       = ITEM-POSNR
                                             ).

      ENDLOOP.

      ROLLBACK( BAPIRET2 = LT_BAPIRET2 ).
      SUCCESS = ABAP_FALSE.
    ENDIF.

  ENDMETHOD.


  METHOD VALIDATE_SERVICE_MEASURE.

    DATA: LT_BAPIRET2  TYPE BAPIRET2_T,
          LO_EXCEPTION TYPE REF TO /DBE/CX_OE_EXCEPTIONS.

    MO_ORDER->MO_BAL->TMP_REFRESH( ).

    LOOP AT MO_ORDER->MT_JOB_DB INTO DATA(OLD_JOB) WHERE JOBNR          NE '000000'
                                                     AND ZZ_SM_SELECTED EQ ABAP_TRUE
                                                     AND JOB_TYPE       IN MR_SM_JOB_TYPE.
      CASE OLD_JOB-ZZ_SP_SELECTED.
        WHEN ABAP_FALSE.

          " CHECK IF SERVICE MEASURE PACKAGE EXISTS
          READ TABLE MO_ORDER->MT_JOB_DB INTO DATA(OLD_SMP_JOB) WITH KEY ZZ_SP_PARENT_JOB = OLD_JOB-JOBNR.
          IF SY-SUBRC = 0.
            LOOP AT MO_ORDER->MT_VBAP_DB INTO DATA(OLD_SMP_ITEM) WHERE JOBS = OLD_SMP_JOB-JOBNR.
              " check if line was moved to another job
              IF LINE_EXISTS( MO_ORDER->MT_VBAP_COM[ POSNR = OLD_SMP_ITEM-POSNR ] ).
                DATA(SMP_ITEM) = MO_ORDER->MT_VBAP_COM[ POSNR = OLD_SMP_ITEM-POSNR ].
                IF OLD_SMP_ITEM-JOBS <> SMP_ITEM-JOBS.
                  DATA(MSG) = XCO_CP=>STRING( CONDENSE( |Moving Item { OLD_SMP_ITEM-POSNR ALPHA = OUT } of Service Measure Package { OLD_SMP_JOB-JOBNR ALPHA = OUT } is prohibited| ) ).
                  APPEND VALUE #( TYPE       = 'E'
                                  ID         = 'ZXJS'
                                  NUMBER     = '026'
                                  MESSAGE_V1 = MSG->FROM( 1   )->TO( 50  )->VALUE
                                  MESSAGE_V2 = MSG->FROM( 51  )->TO( 100 )->VALUE
                                  MESSAGE_V3 = MSG->FROM( 101 )->TO( 150  )->VALUE
                                  MESSAGE_V4 = MSG->FROM( 151 )->TO( 200  )->VALUE
                                 ) TO LT_BAPIRET2.
                  CLEAR MSG.
                ENDIF.
              ENDIF.
            ENDLOOP.
          ENDIF.

          LOOP AT MO_ORDER->MT_VBAP_DB INTO DATA(OLD_SM_ITEM) WHERE JOBS = OLD_JOB-JOBNR.
            " check if line was moved to another job
            IF LINE_EXISTS( MO_ORDER->MT_VBAP_COM[ POSNR = OLD_SM_ITEM-POSNR ] ).
              DATA(SM_ITEM) = MO_ORDER->MT_VBAP_COM[ POSNR = OLD_SM_ITEM-POSNR ].
              IF OLD_SM_ITEM-JOBS <> SM_ITEM-JOBS.
                MSG = XCO_CP=>STRING( CONDENSE( |Moving Item { OLD_SM_ITEM-POSNR ALPHA = OUT } of Service Measure { OLD_JOB-JOBNR ALPHA = OUT } is prohibited| ) ).
                APPEND VALUE #( TYPE       = 'E'
                                ID         = 'ZXJS'
                                NUMBER     = '026'
                                MESSAGE_V1 = MSG->FROM( 1   )->TO( 50  )->VALUE
                                MESSAGE_V2 = MSG->FROM( 51  )->TO( 100 )->VALUE
                                MESSAGE_V3 = MSG->FROM( 101 )->TO( 150  )->VALUE
                                MESSAGE_V4 = MSG->FROM( 151 )->TO( 200  )->VALUE
                               ) TO LT_BAPIRET2.
                CLEAR MSG.
              ENDIF.
            ENDIF.
          ENDLOOP.

      ENDCASE.
    ENDLOOP.

    IF LT_BAPIRET2 IS NOT INITIAL.
      ROLLBACK( BAPIRET2 = LT_BAPIRET2 ).
      SUCCESS = ABAP_FALSE.
    ELSE.
      SUCCESS = ABAP_TRUE.
    ENDIF.

  ENDMETHOD.


  METHOD VALIDATE_SERVICE_PACKAGE.

    DATA: LT_BAPIRET2  TYPE BAPIRET2_T,
          LO_EXCEPTION TYPE REF TO /DBE/CX_OE_EXCEPTIONS.

    MO_ORDER->MO_BAL->TMP_REFRESH( ).

    " LOOP AT SERVICE PACKAGES OF CUSTOMER CONCERNS TO CHECK IF THEIR ITEMS ARE MOVED
    LOOP AT MO_ORDER->MT_JOB_COM INTO DATA(SERVICE_PACKAGE) WHERE JOBNR          NE '000000'
                                                              AND ZZ_SM_SELECTED EQ ABAP_FALSE
                                                              AND ZZ_SP_SELECTED EQ ABAP_TRUE
                                                              AND JOB_TYPE       IN MR_CC_JOB_TYPE.
      LOOP AT MO_ORDER->MT_VBAP_DB INTO DATA(OLD_SP_ITEM) WHERE JOBS = SERVICE_PACKAGE-JOBNR.
        " check if line was moved to another job
        IF LINE_EXISTS( MO_ORDER->MT_VBAP_COM[ POSNR = OLD_SP_ITEM-POSNR ] ).
          DATA(SP_ITEM) = MO_ORDER->MT_VBAP_COM[ POSNR = OLD_SP_ITEM-POSNR ].
          IF OLD_SP_ITEM-JOBS <> SP_ITEM-JOBS.
            DATA(MSG) = XCO_CP=>STRING( |Moving Item { OLD_SP_ITEM-POSNR ALPHA = OUT } of Service Package { SERVICE_PACKAGE-JOBNR ALPHA = OUT } is prohibited| ).
            APPEND VALUE #( TYPE       = 'E'
                            ID         = 'ZXJS'
                            NUMBER     = '026'
                            MESSAGE_V1 = MSG->FROM( 1   )->TO( 50  )->VALUE
                            MESSAGE_V2 = MSG->FROM( 51  )->TO( 100 )->VALUE
                            MESSAGE_V3 = MSG->FROM( 101 )->TO( 150  )->VALUE
                            MESSAGE_V4 = MSG->FROM( 151 )->TO( 200  )->VALUE
                           ) TO LT_BAPIRET2.
            CLEAR MSG.
          ENDIF.
        ENDIF.
      ENDLOOP.
    ENDLOOP.

    IF LT_BAPIRET2 IS NOT INITIAL.
      ROLLBACK( BAPIRET2 = LT_BAPIRET2 ).
      SUCCESS = ABAP_FALSE.
    ENDIF.

  ENDMETHOD.
ENDCLASS.
