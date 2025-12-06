class ZCL_XP_DATABASE definition
  public
  final
  create private .

public section.
  type-pools ZXJST .

  class-data MO_INSTANCE type ref to ZCL_XP_DATABASE .
  data:
    MT_API_URL           TYPE TABLE OF ZXP_API_URL .
  data:
    MT_LOGIN             TYPE TABLE OF ZXP_LOGIN .
  data:
    MT_SYSTEM_MAP        TYPE TABLE OF ZXP_SYSTEM_MAP .
  data:
    MT_SUBOUTLET         TYPE TABLE OF ZXP_SUBOUTLET .
  data:
    MT_RANGES            TYPE TABLE OF ZXJS_RANGES .

  class-methods GET_INSTANCE
    returning
      value(RO_DATABASE) type ref to ZCL_XP_DATABASE .
  methods SAVE_TOKEN
    importing
      value(TOKEN) type ZXP_TOKEN .
  methods LOG_API_CALL
    importing
      value(IV_LOG) type ZXP_API_LOG .
  class-methods CALL_ORDER_ENGINE
    importing
      !IO_ORDER type ref to /DBE/CL_ORDER
      !IV_EVENT type /DBE/OE_EVENT
      !IV_NO_COMMIT type ABAP_BOOL default ABAP_FALSE .
  PROTECTED SECTION.
  PRIVATE SECTION.

    METHODS CONSTRUCTOR .
ENDCLASS.



CLASS ZCL_XP_DATABASE IMPLEMENTATION.


  METHOD CALL_ORDER_ENGINE.
*& ------------------------------------------------------------------- *
    DATA:
      LV_NO_CLONE        LIKE IO_ORDER->MS_DIALOG_CONTROL-NO_CLONE,
      LV_RECURSION_DEPTH LIKE IO_ORDER->MS_OE_CONTROL-RECURSION_DEPTH,
      LV_DIALOG          LIKE IO_ORDER->MS_DIALOG_CONTROL-DIALOG,
      LS_BAPIRET         TYPE BAPIRET2,
      LT_BAPIRET         TYPE BAPIRET2_T,
      LV_ERROR           TYPE ABAP_BOOL.
*& ------------------------------------------------------------------- *
    IF IO_ORDER IS BOUND.
*& ------------------------------------------------------------------- *
*    MO_LOG->CLEAR( ).
*& ------------------------------------------------------------------- *
* Remember old values
*& ------------------------------------------------------------------- *
      LV_RECURSION_DEPTH        = IO_ORDER->MS_OE_CONTROL-RECURSION_DEPTH.
      LV_NO_CLONE               = IO_ORDER->MS_DIALOG_CONTROL-NO_CLONE.
      LV_DIALOG                 = IO_ORDER->MS_DIALOG_CONTROL-DIALOG.

      DATA(LV_NO_COMMIT)        = IO_ORDER->MS_OE_CONTROL-NO_COMMIT.
      DATA(LV_DIALOG_NO_COMMIT) = IO_ORDER->MS_DIALOG_CONTROL-NO_COMMIT.
*& ------------------------------------------------------------------- *
* Set the action specific settings
*& ------------------------------------------------------------------- *
      IF IV_EVENT = /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_NEW.
        IO_ORDER->MS_DIALOG_CONTROL-NO_CLONE = ABAP_TRUE.
      ENDIF.
      IO_ORDER->MS_DIALOG_CONTROL-DIALOG     = ABAP_FALSE.
      IO_ORDER->MS_OE_CONTROL-NO_COMMIT      = IV_NO_COMMIT.
      IO_ORDER->MS_DIALOG_CONTROL-NO_COMMIT  = IV_NO_COMMIT.
*& ------------------------------------------------------------------- *
* Call the order engine
*& ------------------------------------------------------------------- *
      IO_ORDER->BAL_TMP_REFRESH( ).

      CALL FUNCTION '/DBE/OE_MAIN_CONTROL'
        EXPORTING
          IV_EVENT         = IV_EVENT
          IO_ORDER         = IO_ORDER
        EXCEPTIONS
          INTERNAL_ERROR   = 1
          NOTHING_SELECTED = 2
          ACTION_ERROR     = 3
          OTHERS           = 4.
      IF SY-SUBRC <> 0.
        LV_ERROR = ABAP_TRUE.
      ENDIF.

      LT_BAPIRET[] = IO_ORDER->BAL_EXPORT( ).
      IF LS_BAPIRET-ID IS NOT INITIAL.
        INSERT LS_BAPIRET INTO LT_BAPIRET[] INDEX 1.
      ENDIF.
*& ------------------------------------------------------------------- *
* Set back the previous values
* set back the recursion depth. Unfortunatelly /DBE/ORD_INT_ORDER_ENGINE_CALL resets it
*& ------------------------------------------------------------------- *
      IO_ORDER->MS_OE_CONTROL-RECURSION_DEPTH = LV_RECURSION_DEPTH.
      IO_ORDER->MS_DIALOG_CONTROL-NO_CLONE    = LV_NO_CLONE.
      IO_ORDER->MS_DIALOG_CONTROL-DIALOG      = LV_DIALOG.

      IO_ORDER->MS_OE_CONTROL-NO_COMMIT       = LV_NO_COMMIT.
      IO_ORDER->MS_DIALOG_CONTROL-NO_COMMIT   = LV_DIALOG_NO_COMMIT.
*& ------------------------------------------------------------------- *
* Do the clean up
* in some scenarios the positions remail in the Item Detail (e.g. using Rejected Jobs).
* This blocks the further usage of the order
*& ------------------------------------------------------------------- *
      CLEAR: IO_ORDER->MT_ITEM_DETAIL[],
             IO_ORDER->MT_JOB_DETAIL[],
             IO_ORDER->MT_TASK_DETAIL[].
      IO_ORDER->BAL_TMP_REFRESH( ).
*& ------------------------------------------------------------------- *
* Raise the exception if the error occured
*& ------------------------------------------------------------------- *
*    MO_LOG->ADD_FROM_BAPI( IT_BAPIRET = LT_BAPIRET[] ).
      IF LV_ERROR = ABAP_TRUE AND LT_BAPIRET IS NOT INITIAL.
        IF SY-UNAME = 'AHMED.NASR'.
          BREAK-POINT.
        ENDIF.

*      IO_ORDER->BAL_ADD_BAPIRET2( LT_BAPIRET ).
*      IO_ORDER->MO_BAL->SAVE( ).
*      IO_ORDER->ROLLBACK_INT( ).
      ENDIF.
*& ------------------------------------------------------------------- *
    ENDIF.
  ENDMETHOD.


  METHOD CONSTRUCTOR.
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
*    BREAK-POINT ID ZXP.
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    SELECT * FROM ZXP_API_URL     INTO CORRESPONDING FIELDS OF TABLE @MT_API_URL.
    SELECT * FROM ZXP_LOGIN       INTO CORRESPONDING FIELDS OF TABLE @MT_LOGIN.
    SELECT * FROM ZXP_SYSTEM_MAP  INTO CORRESPONDING FIELDS OF TABLE @MT_SYSTEM_MAP.
    SELECT * FROM ZXP_SUBOUTLET   INTO CORRESPONDING FIELDS OF TABLE @MT_SUBOUTLET.
    SELECT * FROM ZXJS_RANGES     INTO CORRESPONDING FIELDS OF TABLE @MT_RANGES.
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

*& -------------------------------------------------------------------------- *
    IF MO_INSTANCE IS NOT BOUND.
      MO_INSTANCE = NEW #( ).
    ENDIF.
    RO_DATABASE = MO_INSTANCE.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD LOG_API_CALL.
*& -------------------------------------------------------------------------- *
*&  Date:  18.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*&
*&
*& -------------------------------------------------------------------------- *
*    BREAK-POINT ID ZXP.
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA: LV_LOG_ID TYPE ZXP_DE_LOG_ID.

    CALL FUNCTION 'NUMBER_GET_NEXT'
      EXPORTING
        NR_RANGE_NR = '01'
        OBJECT      = 'ZXP_LOG'
      IMPORTING
        NUMBER      = LV_LOG_ID.

    IV_LOG-LOG_ID = |{ LV_LOG_ID ALPHA = IN WIDTH = 20 }|.
    INSERT ZXP_API_LOG FROM IV_LOG.
    IF SY-SUBRC = 0.
      SET PARAMETER ID 'ZXP_LOGID' FIELD LV_LOG_ID.
    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD SAVE_TOKEN.
*& -------------------------------------------------------------------------- *
*&  Date:  13.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& -------------------------------------------------------------------------- *
    MODIFY ZXP_TOKEN FROM @( VALUE #(
                                      BUKRS    = TOKEN-BUKRS
                                      SERVER   = TOKEN-SERVER
                                      VALID_TO = TOKEN-VALID_TO
                                      TOKEN    = TOKEN-TOKEN
                                    )
                           ).
*    COMMIT WORK.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.
ENDCLASS.
