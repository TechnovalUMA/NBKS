class ZCL_XJS_ABSTR_TEST_HELPER definition
  public
  abstract
  create public

  global friends /DBE/CL_FSCM_CREDIT_LIMIT_IT .

public section.

  types:
    tt_reservation_items TYPE STANDARD TABLE OF bapi2093_res_item_detail .
  types:
    tt_goodsmvt_headret TYPE STANDARD TABLE OF bapi2017_gm_head_ret .

  constants MATERIAL_GROUP type MATKL value '01' ##NO_TEXT.
  constants C_POSNR type /DBE/POSNR value 10 ##NO_TEXT.
  constants C_ETENR type ETENR value 0001 ##NO_TEXT.
  constants C_PLANT type WERKS_D value '0001' ##NO_TEXT.
  constants C_SALES_ORG type VKORG value '0001' ##NO_TEXT.
  constants C_STGE_LOC type LGORT_D value '0001' ##NO_TEXT.
  constants C_MOV_TYPE type BWART value '501' ##NO_TEXT.
  data C_VBELN type VBELN value '0001' ##NO_TEXT.
  data C_MEINS type MEINS .
  data C_UNIT type VRKME .
  data C_UNIT_ISO type VRKME .
  data C_UMVKZ type UMVKZ value '1000' ##NO_TEXT.
  data C_BU_GROUP type BU_GROUP value '0002' ##NO_TEXT.
  data C_SPART type SPART read-only value 'M1' ##NO_TEXT.
  data C_BUSTYPE type /DBE/BUSTYPE value 'NEC' ##NO_TEXT.
  data C_VMAKE type /DBE/VEH_V_MAKE value 'VW' ##NO_TEXT.
  data C_MATKL type MATKL value '01' ##NO_TEXT.
  data C_MTART type MTART value 'VEHI' ##NO_TEXT.
  data C_VTWEG type VTWEG value 'Q3' ##NO_TEXT.
  data C_VKORG type VKORG value '0001' ##NO_TEXT.
  data C_BSART type BSART value 'NB' ##NO_TEXT.
  data C_BSTYP type BSTYP value 'F' ##NO_TEXT.
  data C_EKORG type EKORG value '0001' ##NO_TEXT.
  data C_EKGRP type EKGRP value '001' ##NO_TEXT.
  data C_BUKRS type BUKRS value '0001' ##NO_TEXT.
  data C_LGORT type LGORT_D value '0001' ##NO_TEXT.
  data C_BUPA type /DBE/CU_PARTNER read-only value 'UNIT_TEST1' ##NO_TEXT.
protected section.

  data MT_GOODSMVT_HEADRET type TT_GOODSMVT_HEADRET .
  data MV_MTVFP type MTVFP value 'Z1' ##NO_TEXT.
  data C_WERKS type WERKS_D value '0001' ##NO_TEXT.

  methods GET_NEXT_VIN
    changing
      !CV_VIN type VLC_VHVIN default 'ZZVIN' .
  class-methods PREPARE_MODEL
    importing
      !IS_MODEL type /DBE/V_MODEL
      !IS_MODEL_MAT type /DBE/V_MARA
      !IV_MODEL_MAT_MODE type CHAR1 default '3'
      !IS_MODEL_LTEXT type /DBE/LT_LTEXT_COM optional
      !IT_MODEL_OPT_LTEXT type /DBE/LT_LTEXT_COM_TT optional
      !IT_MODEL_TEXT type /DBE/V_MODELT_T optional
      !IT_MODEL_OPT type /DBE/V_MOPTIONS_T optional
      !IT_MODEL_OPTT type /DBE/V_MOPTIONST_T optional
    exporting
      !EV_MODEL_GUID type /DBE/MODEL_GUID
    raising
      /DBE/CX_UNIT_TEST .
  methods GET_MODEL
    importing
      !IV_MODEL_GUID type /DBE/MODEL_GUID
    exporting
      !ES_VMOD type /DBE/V_MODEL
      !ES_VMOD_MARA type /DBE/V_MARA
      !ES_VMOD_LT type /DBE/LT_LTEXT_COM
      !ET_VMOD_OPT_LT type /DBE/LT_LTEXT_COM_TT
      !ET_VMODT type /DBE/V_MODELT_T
      !ET_VMOD_OPT type /DBE/V_MOPTIONS_T
      !ET_VMOD_OPTT type /DBE/V_MOPTIONST_T .
  methods GET_VEHICLE
    importing
      !IV_VGUID type VLC_GUID
      !IV_VHVIN type VLC_VHVIN optional
    exporting
      !ES_VLCDIAVEHI type VLCDIAVEHI
      !ES_VLCACTDATA_HEAD type VLCACTDATA_HEAD_S
      !ES_VLCACTDATA_ITEM type VLCACTDATA_ITEM_S
      !ET_VLCADDDATA type VLCADDDATA_ITEM_T
      !EV_CATEGORY_ID type /DBE/EXTS_CATEGORY_ID
      !ES_IOBJ_DATA_SINGLE_COM type /DBE/IOBJ_DATA_SINGLE_COM_S
      !ES_IOBJ_DATA_MULTI_COM type /DBE/IOBJ_DATA_MULTI_COM_S .
  methods PREPARE_VEHICLE_QACU
    importing
      !IS_VLCACTDATA_HEAD type VLCACTDATA_HEAD_S
      !IS_VLCACTDATA_ITEM type VLCACTDATA_ITEM_S .
  methods PREPARE_VEHICLE_QMOD
    importing
      !IS_VLCACTDATA_HEAD type VLCACTDATA_HEAD_S
      !IS_VLCACTDATA_ITEM type VLCACTDATA_ITEM_S
      !IS_IOBJ_DATA_SINGLE_COM type /DBE/IOBJ_DATA_SINGLE_COM_S optional .
  methods PREPARE_VEHICLE_QGOR
    importing
      !IS_VLCACTDATA_HEAD type VLCACTDATA_HEAD_S
      !IS_VLCACTDATA_ITEM type VLCACTDATA_ITEM_S .
  methods PREPARE_VEHICLE_QORD
    importing
      !IS_VLCACTDATA_HEAD type VLCACTDATA_HEAD_S
      !IS_VLCACTDATA_ITEM type VLCACTDATA_ITEM_S .
  methods PREPARE_VEHICLE
    importing
      !IV_SPART type VLCACTDATA_HEAD_S-SPART optional
      !IV_VHVIN type VLC_VHVIN optional
      !IS_MODEL type /DBE/V_MODEL
      !IS_VLCACTDATA_H_RFC type /DBE/VLCACTDATA_HEAD_RFC
      !IT_VLCACTDATA_I_RFC type /DBE/T_RFC_VEH_VLCACTDATA_ITEM
      !IT_IOPTION type /DBE/T_RFC_VEH_IOPTION optional
      !IT_IOPTIONT type /DBE/T_RFC_VEH_IOPTIONT optional
    exporting
      !ET_VGUID type /DBE/T_RFC_VEH_VGUID_CREATED .
  methods CREATE_JOB_VIA_EVENT
    importing
      !IO_ORDER type ref to /DBE/CL_ORDER
      !IS_JOB_COM type /DBE/JOB_COM optional
    raising
      /DBE/CX_OE_INTERNAL_ERROR .
  methods PREPARE_ORDER
    importing
      !IO_ORDER type ref to /DBE/CL_ORDER
      !IV_AUFART type AUFART optional
      !IV_ZMENG type /DBE/AMOUNT
      !IV_ITCAT type /DBE/ITEM_CATEGORY optional
      !IV_ALTER_QUANTITY type /DBE/ALTER_QUANTITY optional
      !IV_CONFIRMED_QUANTITY type BMENG optional
      !IV_SALES_UNIT type VRKME optional .
  methods PREPARE_DELIVERY_TABLE
    importing
      !IO_ORDER type ref to /DBE/CL_ORDER
      !IS_LIPS type LIPS .
  methods PREPARE_JOB
    importing
      !IO_ORDER type ref to /DBE/CL_ORDER
      !IS_JOB_COM type /DBE/JOB_COM
      !IS_JOB_DB type /DBE/JOB_COM optional .
  methods PREPARE_ITEM
    importing
      !IO_ORDER type ref to /DBE/CL_ORDER
      !IS_VBAP_COM type /DBE/VBAP_COM
      !IS_VBAP_DB type /DBE/VBAP_COM optional .
  methods PREPARE_MATERIAL
    importing
      !IV_MATERIAL type MATNR
    raising
      /DBE/CX_OE_INTERNAL_ERROR .
  methods CREATE_GOODSMVT
    importing
      !IV_MATERIAL type MATNR optional
      !IV_QUANTITY type ERFMG optional
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    raising
      /DBE/CX_OE_INTERNAL_ERROR .
  methods CANCEL_GOODSMVT
    importing
      !IO_ORDER type ref to /DBE/CL_ORDER optional
    changing
      !CT_GOODSMVT_HEADRET type TT_GOODSMVT_HEADRET optional
    raising
      /DBE/CX_OE_INTERNAL_ERROR .
  methods PREPARE_JOB_ITEM
    importing
      !IO_ORDER type ref to /DBE/CL_ORDER
      !IS_JOB_COM type /DBE/JOB_COM
      !IS_JOB_DB type /DBE/JOB_COM optional
      !IS_VBAP_COM type /DBE/VBAP_COM
      !IS_VBAP_DB type /DBE/VBAP_COM optional .
  methods PREPARE_PARTNER
    importing
      !IV_PARTNER type /DBE/CU_PARTNER
      !IV_ZTERM type DZTERM optional
    raising
      /DBE/CX_OE_INTERNAL_ERROR .
  methods CHANGE_DELIVERY_VL02N
    importing
      !IV_DELIVERY type BAPIOBDLVHDRCHG-DELIV_NUMB
      !IV_QUANTITY type LGMNG
      !IV_QUANTITY_AME type LFIMG
      !IV_MATERIAL type MATNR optional
    raising
      /DBE/CX_OE_INTERNAL_ERROR .
  methods PREPARE_MATERIAL_MATKL_02
    importing
      !IV_MATERIAL type MATNR .
  methods PREPARE_MATERIAL_WO_MRP
    importing
      !IV_MATERIAL type MATNR .
  methods CREATE_ORDER_ITEM_VIA_EVENT
    importing
      !IO_ORDER type ref to /DBE/CL_ORDER
      !IS_ITEM_DETAIL type /DBE/S_POS
    raising
      /DBE/CX_OE_INTERNAL_ERROR .
  methods CREATE_NEW_SPLHDR_VIA_EVENT
    importing
      !IO_ORDER type ref to /DBE/CL_ORDER
      !IS_SPLHDR_DETAIL type /DBE/SPLHDR_JOB optional
      !IV_JOBNR type /DBE/JOBNR default '000001'
      !IV_CHANGE type BOOLE_D default ABAP_FALSE
    raising
      /DBE/CX_OE_INTERNAL_ERROR .
  methods UPDATE_MATERIAL
    importing
      !IV_MATERIAL type MATNR
      !IV_PART_TYPE type /DBE/PRT_TYPE optional
      !IV_USED_PART type /DBE/PRT_USED optional .
  methods COPY_DBM_ORDER
    importing
      !IS_ORDER_CREATION type /DBE/ORDER_CREATION
      !IO_ORDER type ref to /DBE/CL_ORDER
      !IS_ORD_COPY_FLAGS type /DBE/ORD_COPY_FLAGS_UI optional
    returning
      value(RO_ORDER) type ref to /DBE/CL_ORDER
    raising
      /DBE/CX_OE_INTERNAL_ERROR .
  methods CREATE_DBM_ORDER
    importing
      !IS_ORDER_CREATION type /DBE/ORDER_CREATION
    returning
      value(RO_ORDER) type ref to /DBE/CL_ORDER
    raising
      /DBE/CX_OE_INTERNAL_ERROR .
  class-methods CREATE_ITEM_CONDTION_RECORD
    importing
      !IV_VKORG type VKORG default '0001'
      !IV_VTWEG type VTWEG default '01'
      !IV_MATNR type MATNR
      !IV_KBETR type KBETR
      !IV_DATE type SYDATUM
    raising
      /DBE/CX_OE_INTERNAL_ERROR .
  methods GET_ORDER
    importing
      !IV_VBELN type /DBE/VBELN_VA
    returning
      value(RO_ORDER) type ref to /DBE/CL_ORDER
    raising
      /DBE/CX_OE_INTERNAL_ERROR .
  methods SAVE_ORDER
    importing
      !IO_ORDER type ref to /DBE/CL_ORDER
    raising
      /DBE/CX_OE_INTERNAL_ERROR .
  methods DELETE_ORDER
    importing
      !IO_ORDER type ref to /DBE/CL_ORDER
    raising
      /DBE/CX_OE_INTERNAL_ERROR .
  methods EXIT_ORDER
    importing
      !IO_ORDER type ref to /DBE/CL_ORDER
    raising
      /DBE/CX_OE_INTERNAL_ERROR .
  methods SELECT_ITEM
    importing
      !IO_ORDER type ref to /DBE/CL_ORDER
      !IV_POSNR type /DBE/POSNR
      !IV_RESET_SLCTD type /DBE/SLCTD default 'X'
    raising
      /DBE/CX_OE_INTERNAL_ERROR .
  methods SELECT_SPLIT_HEADER_JOB
    importing
      !IO_ORDER type ref to /DBE/CL_ORDER
      !IV_SPLNR type /DBE/SPLNR
      !IV_JOBNR type /DBE/JOBNR optional
      !IV_RESET_SLCTD type /DBE/SLCTD default 'X'
    raising
      /DBE/CX_OE_INTERNAL_ERROR .
  methods CREATE_BILLING
    importing
      !IO_ORDER type ref to /DBE/CL_ORDER
      !IV_JOBNR type /DBE/JOBNR .
  methods EXECUTE_BILLING_ALL_CANC
    importing
      !IO_ORDER type ref to /DBE/CL_ORDER
      !IS_VEHICLE1 type VLCDIAVEHI
      !IS_VEHICLE2 type VLCDIAVEHI .
  methods ADD_ERROR_SEAM
    importing
      !IV_ACTION type /DBE/OE_ACTION
      !IV_BEFORE_EXECUTION type BOOLE_D optional
    exceptions
      NO_ACTION_IMPLEMENTATION_FOUND .
  methods CREATE_DBM_ORDER_ERROR
    importing
      !IS_ORDER_CREATION type /DBE/ORDER_CREATION .
private section.
ENDCLASS.



CLASS ZCL_XJS_ABSTR_TEST_HELPER IMPLEMENTATION.


METHOD ADD_ERROR_SEAM.
  DATA lo_action_error_seam TYPE REF TO ltd_ocf_action_error_seam.
  DATA lo_action_exe     TYPE REF TO /DBE/badi_oe_action_execute.
  FIELD-SYMBOLS <lo_imps>           TYPE STANDARD TABLE.

  CREATE OBJECT lo_action_error_seam.

  GET BADI lo_action_exe
    FILTERS
      action = iv_action.
  IF lo_action_exe IS NOT BOUND.
    RAISE no_action_implementation_found.
  ENDIF.
  DELETE lo_action_exe->imps INDEX 1.
*  ASSIGN lo_action_exe->imps TO <lo_imps>.
*  <lo_imps> = lo_action_error_seam.
*  IF iv_before_execution = abap_true.
*    INSERT lo_action_error_seam INTO lo_action_exe->imps INDEX 1.
*  ELSE.
    APPEND lo_action_error_seam TO lo_action_exe->imps.
*  ENDIF.

ENDMETHOD.


METHOD CANCEL_GOODSMVT.

  DATA: ls_goodsmvt_headret LIKE LINE OF ct_goodsmvt_headret,
        lt_return           TYPE TABLE OF bapiret2.

  LOOP AT ct_goodsmvt_headret INTO ls_goodsmvt_headret.

    CALL FUNCTION 'BAPI_GOODSMVT_CANCEL'
      EXPORTING
        materialdocument = ls_goodsmvt_headret-mat_doc
        matdocumentyear  = ls_goodsmvt_headret-doc_year
      TABLES
        return           = lt_return.

    READ TABLE lt_return WITH KEY type = 'E' TRANSPORTING NO FIELDS.
    IF sy-subrc IS INITIAL.
      CONTINUE.
    ELSE.
      CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
        EXPORTING
          wait = '1'.
      DELETE ct_goodsmvt_headret WHERE mat_doc = ls_goodsmvt_headret-mat_doc AND
                                       doc_year = ls_goodsmvt_headret-doc_year.
    ENDIF.

  ENDLOOP.
  IF ct_goodsmvt_headret IS NOT INITIAL.
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDIF.
ENDMETHOD.


METHOD CHANGE_DELIVERY_VL02N.
  DATA:
    ls_header_data    TYPE  bapiobdlvhdrchg,
    ls_header_control TYPE  bapiobdlvhdrctrlchg,
    lt_item_data      TYPE TABLE OF  bapiobdlvitemchg,
    lt_item_control   TYPE TABLE OF  bapiobdlvitemctrlchg,
    lt_return         TYPE bapirettab.

  FIELD-SYMBOLS: <ls_item_data>    TYPE bapiobdlvitemchg,
                 <ls_item_control> TYPE bapiobdlvitemctrlchg.

  ls_header_data-deliv_numb = iv_delivery.
  ls_header_control-deliv_numb = iv_delivery.

  APPEND INITIAL LINE TO lt_item_data ASSIGNING <ls_item_data>.
  <ls_item_data>-deliv_numb = iv_delivery.
  <ls_item_data>-deliv_item = '0010'.
  <ls_item_data>-material_long      = iv_material.
  <ls_item_data>-dlv_qty = iv_quantity_ame.
  <ls_item_data>-dlv_qty_imunit = iv_quantity.
  <ls_item_data>-fact_unit_nom = c_umvkz.
  <ls_item_data>-fact_unit_denom  = '1'.
  <ls_item_data>-sales_unit = c_unit.
  <ls_item_data>-sales_unit_iso = c_unit_iso.
  <ls_item_data>-base_uom = 'M'.
  <ls_item_data>-base_uom_iso = 'MTR'.

  APPEND INITIAL LINE TO lt_item_control ASSIGNING <ls_item_control>.
  <ls_item_control>-deliv_numb = iv_delivery.
  <ls_item_control>-deliv_item = '0010'.
  <ls_item_control>-chg_delqty = abap_true.

  CALL FUNCTION 'BAPI_OUTB_DELIVERY_CHANGE' "#EC CI_USAGE_OK[2438110]
    EXPORTING
      header_data    = ls_header_data
      header_control = ls_header_control
      delivery       = iv_delivery
    TABLES
      item_data      = lt_item_data
      item_control   = lt_item_control
      return         = lt_return.
  READ TABLE lt_return WITH KEY type = 'E' TRANSPORTING NO FIELDS.
  IF sy-subrc IS INITIAL.
    RAISE EXCEPTION TYPE /dbe/cx_oe_internal_error.
  ELSE.
    CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
      EXPORTING
        wait = abap_true.
  ENDIF.

ENDMETHOD.


METHOD COPY_DBM_ORDER.
*-> local declaration
  DATA ls_order_creation TYPE /DBE/order_creation.
  DATA ls_dialog_control TYPE /DBE/oe_dialog_control.

  DATA lt_split_header   TYPE /DBE/splhdr_com_tt.
  DATA lt_return         TYPE bapiret2_t.

  FIELD-SYMBOLS: <split_header> TYPE /DBE/splhdr_com.

************************************************************************

  ls_order_creation = is_order_creation.

  IF ls_order_creation-aufart IS INITIAL.
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDIF.
  IF ls_order_creation-werks IS INITIAL.
    ls_order_creation-vkorg = c_sales_org.
  ENDIF.
  IF ls_order_creation-werks IS INITIAL.
    ls_order_creation-werks = c_plant.
  ENDIF.
  IF ls_order_creation-spart IS INITIAL.
    ls_order_creation-spart = c_spart.
  ENDIF.
  IF ls_order_creation-partner IS INITIAL.
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDIF.
* Split Header
  lt_split_header = io_order->mt_splhdr_com.

* ? Are splits (except 1) copied at all ?
  LOOP AT lt_split_header ASSIGNING <split_header>.
    <split_header>-aufart = ls_order_creation-aufart.
  ENDLOOP.

  ls_dialog_control-dialog = abap_false.
  ls_dialog_control-actvt = /DBE/cl_order_engine=>c_actvt_copy.
  CALL FUNCTION '/DBE/ORD_COPY_NEW'
    EXPORTING
      is_dialog_control = ls_dialog_control
      is_order_creation = ls_order_creation
      io_old_order      = io_order
      is_copy_flags_ui  = is_ord_copy_flags
      it_split_header   = lt_split_header
      iv_ord_exit       = abap_false
      iv_defer_jobs     = abap_false
    IMPORTING
      et_return         = lt_return
      eo_new_order      = ro_order
    EXCEPTIONS
      error_occured     = 1
      OTHERS            = 2.
  IF sy-subrc <> 0.
    "lt_return = ro_order->bal_export( ).
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDIF.
ENDMETHOD.


METHOD CREATE_BILLING.
*-> local declaration
  DATA lv_error_msg  TYPE string.

  DATA ls_splhdr_com TYPE /DBE/splhdr_com.
  DATA lt_return     TYPE bapiret2_t.

************************************************************************

  READ TABLE io_order->mt_splhdr_com INTO ls_splhdr_com INDEX 1.
  TRY.
*->   select split header job combination for billing
      select_split_header_job( EXPORTING io_order = io_order iv_splnr = ls_splhdr_com-splnr
                                         iv_jobnr = iv_jobnr iv_reset_slctd = abap_true ).

    CATCH /DBE/cx_oe_internal_error.
      CONCATENATE 'DBM order split/job cannot be selected'(036) ls_splhdr_com-splnr iv_jobnr INTO lv_error_msg SEPARATED BY space.
      cl_abap_unit_assert=>fail( msg = lv_error_msg ).
  ENDTRY.

  TRY.
*->   invoice the vehicle and the corresponding options
      /DBE/cl_order_engine=>run( EXPORTING iv_event = 'BILLING_CREATE' io_ord_object = io_order ).

    CATCH /DBE/cx_oe_nothing_selected /DBE/cx_oe_user_abort /DBE/cx_oe_event_denied /DBE/cx_oe_action_error /DBE/cx_oe_internal_error.
      lt_return = io_order->bal_export( ).
      CONCATENATE 'Event BILLING_CREATE failed in DBM order'(037) io_order->ms_vbak_com-vbeln INTO lv_error_msg SEPARATED BY space.
      cl_abap_unit_assert=>fail( msg = lv_error_msg ).
  ENDTRY.
ENDMETHOD.


METHOD CREATE_DBM_ORDER.
  DATA: ls_order_creation TYPE /DBE/order_creation,
       ls_dialog_control TYPE /DBE/oe_dialog_control.
  DATA lt_return TYPE bapiret2_t.

  ls_order_creation = is_order_creation.

  IF ls_order_creation-aufart IS INITIAL.
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDIF.
  IF ls_order_creation-vkorg IS INITIAL.
    ls_order_creation-vkorg = c_sales_org.
  ENDIF.
  IF ls_order_creation-werks IS INITIAL.
    ls_order_creation-werks = c_plant.
  ENDIF.
  IF ls_order_creation-spart IS INITIAL.
    ls_order_creation-spart = c_spart.
  ENDIF.
  IF ls_order_creation-partner IS INITIAL.
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDIF.

  ls_dialog_control-dialog = abap_false.
  ls_dialog_control-actvt = /DBE/cl_order_engine=>c_actvt_create.
  CALL FUNCTION '/DBE/OE_MAIN_CREATE'
    EXPORTING
      is_order_creation = ls_order_creation
      is_dialog_control = ls_dialog_control
    IMPORTING
      eo_order          = ro_order
    EXCEPTIONS
      internal_error    = 1
      nothing_selected  = 2
      action_error      = 3
      OTHERS            = 4.
  IF sy-subrc <> 0.
    lt_return = ro_order->bal_export( ).
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDIF.
ENDMETHOD.


method CREATE_DBM_ORDER_ERROR.
  DATA: ls_order_creation TYPE /DBE/order_creation,
       ls_dialog_control TYPE /DBE/oe_dialog_control.
  DATA lo_order type ref to /DBE/cl_order.
  DATA lt_return TYPE bapiret2_t.

  ls_order_creation = is_order_creation.

  IF ls_order_creation-aufart IS INITIAL.
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDIF.
  IF ls_order_creation-vkorg IS INITIAL.
    ls_order_creation-vkorg = c_sales_org.
  ENDIF.
  IF ls_order_creation-werks IS INITIAL.
    ls_order_creation-werks = c_plant.
  ENDIF.
  IF ls_order_creation-spart IS INITIAL.
    ls_order_creation-spart = c_spart.
  ENDIF.
  IF ls_order_creation-partner IS INITIAL.
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDIF.

  ls_dialog_control-dialog = abap_false.
  ls_dialog_control-actvt = /DBE/cl_order_engine=>c_actvt_create.
  CALL FUNCTION '/DBE/OE_MAIN_CREATE'
    EXPORTING
      is_order_creation = ls_order_creation
      is_dialog_control = ls_dialog_control
    IMPORTING
      eo_order          = lo_order
    EXCEPTIONS
      internal_error    = 1
      nothing_selected  = 2
      action_error      = 3
      OTHERS            = 4.
  IF sy-subrc <> 0.
    lt_return = lo_order->bal_export( ).
    read table lt_return transporting no fields with key type = 'E'.
    if sy-subrc <> 0.
      cl_abap_unit_assert=>fail( ).
    endif.
  ENDIF.

endmethod.


METHOD CREATE_GOODSMVT.

  DATA: ls_goodsmvt_header  TYPE bapi2017_gm_head_01,
        ls_goodsmvt_code    TYPE bapi2017_gm_code,
        lt_goodsmvt_item    TYPE TABLE OF bapi2017_gm_item_create,
        ls_goodsmvt_item    TYPE bapi2017_gm_item_create,
        ls_goodsmvt_headret TYPE bapi2017_gm_head_ret,
        lt_return           TYPE TABLE OF bapiret2.

  ls_goodsmvt_header-pstng_date = sy-datum.
  ls_goodsmvt_header-header_txt = 'Unit test please do not use'(001).

  ls_goodsmvt_code-gm_code = '05'.

  ls_goodsmvt_item-material_long = iv_material.
  ls_goodsmvt_item-plant = c_plant.
  ls_goodsmvt_item-stge_loc = c_stge_loc.
  ls_goodsmvt_item-move_type = c_mov_type.
  ls_goodsmvt_item-entry_qnt = iv_quantity.
  ls_goodsmvt_item-entry_uom = 'M'.
  APPEND ls_goodsmvt_item TO lt_goodsmvt_item.

  CALL FUNCTION 'BAPI_GOODSMVT_CREATE' "#EC CI_USAGE_OK[2438131]
    EXPORTING
      goodsmvt_header  = ls_goodsmvt_header
      goodsmvt_code    = ls_goodsmvt_code
    IMPORTING
      goodsmvt_headret = ls_goodsmvt_headret
    TABLES
      goodsmvt_item    = lt_goodsmvt_item
      return           = lt_return.

  READ TABLE lt_return WITH KEY type = 'E' TRANSPORTING NO FIELDS.
  IF sy-subrc IS NOT INITIAL.
    " notice numbers for cancel
    APPEND ls_goodsmvt_headret TO mt_goodsmvt_headret.
    CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
      EXPORTING
        wait = abap_true.
  ELSE.
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDIF.

ENDMETHOD.


METHOD CREATE_ITEM_CONDTION_RECORD.
*  DATA BEGIN OF lt_messtab." OCCURS 10.
*          INCLUDE STRUCTURE bdcmsgcoll.
*  DATA END OF lt_messtab.
  DATA lt_messtab TYPE STANDARD TABLE OF bdcmsgcoll.
  DATA: lt_bdc TYPE TABLE OF bdcdata,
         ls_bdc TYPE          bdcdata.

*use batch recording as rv_condtion_maintain is doing call transaction as well

** ---- First dynpro (SAPMV13A -0100)

  MOVE 'SAPMV13A'   TO ls_bdc-program.
  MOVE '0100'       TO ls_bdc-dynpro.
  MOVE 'X'          TO ls_bdc-dynbegin.
  APPEND ls_bdc TO lt_bdc.

  CLEAR ls_bdc.
  MOVE 'RV13A-KSCHL' TO ls_bdc-fnam.
  MOVE 'QPRT'  TO ls_bdc-fval.
  APPEND ls_bdc TO lt_bdc.

  CLEAR ls_bdc.
  MOVE 'RV13A-KOTABNR' TO ls_bdc-fnam.
  MOVE '004'  TO ls_bdc-fval.
  APPEND ls_bdc TO lt_bdc.

  CLEAR ls_bdc.
  MOVE 'BDC_OKCODE' TO ls_bdc-fnam.
  MOVE '/00'        TO ls_bdc-fval.
  APPEND ls_bdc TO lt_bdc.

* finally the detail dynpro
  CLEAR ls_bdc.
  MOVE 'SAPMV13A'   TO ls_bdc-program.
  MOVE '1004'       TO ls_bdc-dynpro.
  MOVE 'X'          TO ls_bdc-dynbegin.
  APPEND ls_bdc TO lt_bdc.

  CLEAR ls_bdc.
  MOVE 'KOMG-VKORG'   TO ls_bdc-fnam.
  MOVE iv_vkorg TO ls_bdc-fval.
  APPEND ls_bdc TO lt_bdc.

  CLEAR ls_bdc.
  MOVE 'KOMG-VTWEG'   TO ls_bdc-fnam.
  MOVE iv_vtweg TO ls_bdc-fval.
  APPEND ls_bdc TO lt_bdc.

  CLEAR ls_bdc.
  MOVE 'KOMG-MATNR(01)' TO ls_bdc-fnam.
  MOVE iv_matnr TO ls_bdc-fval.
  APPEND ls_bdc TO lt_bdc.

  CLEAR ls_bdc.
  MOVE 'KONP-KBETR(01)' TO ls_bdc-fnam.
  WRITE iv_kbetr TO ls_bdc-fval. "#EC UOM_IN_MES
  CONDENSE ls_bdc-fval.
  APPEND ls_bdc TO lt_bdc.

  CLEAR ls_bdc.
  MOVE 'RV13A-DATAB(01)' TO ls_bdc-fnam.
  WRITE iv_date TO ls_bdc-fval.
  CONDENSE ls_bdc-fval.
  APPEND ls_bdc TO lt_bdc.

  CLEAR ls_bdc.
  MOVE 'BDC_OKCODE' TO ls_bdc-fnam.
  MOVE '=SICH'        TO ls_bdc-fval.
  APPEND ls_bdc TO lt_bdc.

  REFRESH lt_messtab.



  AUTHORITY-CHECK OBJECT 'S_TCODE'
           ID 'TCD' FIELD 'VK15'.
  IF sy-subrc <> 0.
    MESSAGE s321(/DBE/service) WITH 'VK15'. "#NOTEXT.
* No Authority for Transaction &1
    EXIT.
  ENDIF.

  CALL TRANSACTION 'VK15' USING lt_bdc MODE 'N'
                   MESSAGES INTO lt_messtab.

  READ TABLE lt_messtab WITH KEY msgtyp = 'S' msgnr = '023' msgid = 'VK' TRANSPORTING NO FIELDS.
  IF sy-subrc <> 0.
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDIF.

ENDMETHOD.


METHOD CREATE_JOB_VIA_EVENT.

  REFRESH io_order->mt_job_detail.
  IF is_job_com IS SUPPLIED.
    APPEND is_job_com TO io_order->mt_job_detail.
  ELSE.
    APPEND INITIAL LINE TO io_order->mt_job_detail.
  ENDIF.

  TRY.
      CALL METHOD /DBE/cl_order_engine=>run
        EXPORTING
          iv_event      = /DBE/cl_order_engine=>c_ord_job_new
          io_ord_object = io_order.

    CATCH /DBE/cx_oe_nothing_selected /DBE/cx_oe_user_abort /DBE/cx_oe_event_denied /DBE/cx_oe_action_error /DBE/cx_oe_internal_error.
      RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDTRY.
ENDMETHOD.


METHOD CREATE_NEW_SPLHDR_VIA_EVENT.

* TOPIC VEHISALESASSI

  DATA ls_splhdr_detail TYPE /DBE/splhdr_job.
  DATA ls_jobs_link     TYPE /DBE/s_ord_splitheader_jobs.
  DATA lt_jobs_link     TYPE /DBE/t_ord_splitheader_jobs.
  DATA lv_event	        TYPE /DBE/oe_event.
  DATA ls_job_com       TYPE /DBE/job_com.
  DATA lt_return        TYPE bapiret2_t.

  MOVE-CORRESPONDING io_order->ms_vbak_com TO ls_splhdr_detail.
*-> KNUMV must be cleared, otherwise split header will be created
*-> with wrong split percentages
  CLEAR ls_splhdr_detail-knumv.
  IF is_splhdr_detail-aufart IS NOT INITIAL.
    ls_splhdr_detail-aufart = is_splhdr_detail-aufart.
  ENDIF.
  IF is_splhdr_detail-kunnr IS NOT INITIAL.
    ls_splhdr_detail-kunnr  = is_splhdr_detail-kunnr.
  ENDIF.
  IF is_splhdr_detail-zterm IS NOT INITIAL.
    ls_splhdr_detail-zterm  = is_splhdr_detail-zterm.
  ENDIF.
  IF ls_splhdr_detail-zterm IS INITIAL.
    ls_splhdr_detail-zterm = '0001'. " use 0001 as fallback -> otherwise split creation fails
  ENDIF.
  IF is_splhdr_detail-prsdt IS NOT INITIAL.
    ls_splhdr_detail-prsdt = is_splhdr_detail-prsdt.
  ENDIF.
  ls_splhdr_detail-amount_proz_p = is_splhdr_detail-amount_proz_p.
  ls_splhdr_detail-amount_proz_l = is_splhdr_detail-amount_proz_l.
  ls_splhdr_detail-amount_proz_f =  is_splhdr_detail-amount_proz_f.
  IF is_splhdr_detail-partner IS NOT INITIAL.
    ls_splhdr_detail-partner = is_splhdr_detail-partner.
  ENDIF.
  IF is_splhdr_detail-kunre IS NOT INITIAL.
    ls_splhdr_detail-kunre   = is_splhdr_detail-kunre.
  ENDIF.
  IF is_splhdr_detail-sproz_k1 IS NOT INITIAL.
    ls_splhdr_detail-sproz_k1 = is_splhdr_detail-sproz_k1.
  ELSE.
*    default % split
    ls_splhdr_detail-sproz_k1 = '3'.
  ENDIF.
  IF is_splhdr_detail-sproz_k2 IS NOT INITIAL.
    ls_splhdr_detail-sproz_k2 = is_splhdr_detail-sproz_k2.
  ELSE.
    ls_splhdr_detail-sproz_k2 = '%'.
  ENDIF.


  ls_jobs_link-jobnr = iv_jobnr.
  ls_jobs_link-amount_proz_p = ls_splhdr_detail-amount_proz_p.
  ls_jobs_link-amount_proz_l = ls_splhdr_detail-amount_proz_l .
  ls_jobs_link-amount_proz_f = ls_splhdr_detail-amount_proz_f.
  APPEND ls_jobs_link TO lt_jobs_link.
  IF iv_change = abap_false.
    lv_event = /DBE/cl_ord_split=>c_ord_splhdr_new.
  ELSEIF iv_change = abap_true.
    lv_event = /DBE/cl_order_engine=>c_ord_splhdr_change.
    IF is_splhdr_detail-splnr IS NOT INITIAL.
      ls_splhdr_detail-splnr =  is_splhdr_detail-splnr.
      io_order->ext_slctd_reset_all( EXPORTING iv_tabname = 'MT_SPLHDR_COM' ).
      READ TABLE io_order->mt_splhdr_com WITH KEY splnr = is_splhdr_detail-splnr TRANSPORTING NO FIELDS.
      IF sy-subrc = 0.
        io_order->ext_slctd_set( EXPORTING iv_index = sy-tabix iv_tabname = 'MT_SPLHDR_COM' ).
*        read additional splitted jobs - simplified->ask CC!!!
        LOOP AT io_order->mt_job_com INTO ls_job_com WHERE jobnr <> iv_jobnr
                                                       AND jobnr <> 000000.
          ls_jobs_link-jobnr = ls_job_com-jobnr.
          APPEND ls_jobs_link TO lt_jobs_link.
        ENDLOOP.
      ENDIF.
    ENDIF.
  ENDIF.
  io_order->set_splhdr_job_detail(
      is_splhdr_detail = ls_splhdr_detail
      it_jobs_link     = lt_jobs_link ).

  TRY.
      CALL METHOD /DBE/cl_order_engine=>run
        EXPORTING
          iv_event      = lv_event
          io_ord_object = io_order.

    CATCH /DBE/cx_oe_nothing_selected /DBE/cx_oe_user_abort /DBE/cx_oe_event_denied /DBE/cx_oe_action_error /DBE/cx_oe_internal_error.
      lt_return = io_order->bal_export( ).
      RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDTRY.

ENDMETHOD.


METHOD CREATE_ORDER_ITEM_VIA_EVENT.
  DATA lt_return TYPE bapiret2_t.
  FIELD-SYMBOLS <ls_item_detail>  LIKE LINE OF io_order->mt_item_detail.

  APPEND INITIAL LINE TO io_order->mt_item_detail ASSIGNING <ls_item_detail>.
  MOVE-CORRESPONDING is_item_detail TO <ls_item_detail>.
  IF <ls_item_detail>-itcat IS INITIAL.
    <ls_item_detail>-itcat = 'D020'.
  ENDIF.
  <ls_item_detail>-itobjid = is_item_detail-itobjid.
  <ls_item_detail>-zmeng = is_item_detail-zmeng.
*    <ls_item_detail>-alter_quantity = is_item_detail-alter_quantity.
  TRY.
      CALL METHOD /DBE/cl_order_engine=>run
        EXPORTING
          iv_event      = /DBE/cl_order_engine=>c_ord_item_new
          io_ord_object = io_order.
    CATCH /DBE/cx_oe_nothing_selected /DBE/cx_oe_user_abort /DBE/cx_oe_event_denied /DBE/cx_oe_action_error /DBE/cx_oe_internal_error.
      lt_return = io_order->bal_export( ).
      RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDTRY.
ENDMETHOD.


METHOD DELETE_ORDER.
*-> local declaration
  DATA lt_return TYPE bapiret2_t.

*************************************************************************

  io_order->int_slctd_reset_object( ).
  io_order->ext_slctd_reset_object( ).

  TRY.
      CALL METHOD /DBE/cl_order_engine=>run
        EXPORTING
          iv_event      = 'ORD_DELETE'
          io_ord_object = io_order.

    CATCH /DBE/cx_oe_nothing_selected /DBE/cx_oe_user_abort /DBE/cx_oe_event_denied /DBE/cx_oe_action_error /DBE/cx_oe_internal_error.
      lt_return = io_order->bal_export( ).
      RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDTRY.
ENDMETHOD.


METHOD EXECUTE_BILLING_ALL_CANC.
*-> local declaration
  DATA lo_billing        TYPE REF TO /DBE/cl_ord_billing_documents.
  DATA lo_bill_all_canc  TYPE REF TO /DBE/cl_ord_billing_cancel.
  DATA lo_veh_buf        TYPE REF TO /DBE/cl_veh_buf.
  DATA lo_veh_dbmvehicle TYPE REF TO /DBE/cl_veh_dbmvehicle.

  DATA lv_error_msg TYPE string.

  DATA ls_veh_bob   TYPE /DBE/s_veh_bob.
  DATA ls_vbap_com  TYPE /DBE/vbap_com.

  DATA lt_veh_bob   TYPE /DBE/t_veh_bob.
  DATA lt_return    TYPE bapiret2_t.

*************************************************************************

*-> get flowerpot instance for billing cancellation
  lo_billing ?= io_order->object_get( iv_classname = '/DBE/CL_ORD_BILLING_DOCUMENTS' iv_key = space ).
  cl_abap_unit_assert=>assert_bound( act = lo_billing ).

*-> refresh flowerpot instance
  lo_billing->refresh( ).                                                                             "N:2800364

  TRY.
      CREATE OBJECT lo_bill_all_canc.
*->   add all billing documents to the flowerpot
      lo_bill_all_canc->billing_object_add( EXPORTING io_order = io_order io_billing = lo_billing ).

    CATCH /DBE/cx_oe_internal_error.
      REFRESH lt_return.
      lt_return = io_order->bal_export( ).
      CONCATENATE 'The billing documents of the DBM order'(038) io_order->ms_vbak_com-vbeln 'cannot be found'(039) INTO lv_error_msg SEPARATED BY space.
      cl_abap_unit_assert=>fail( msg = lv_error_msg ).
  ENDTRY.

*-> select the first billing document
  lo_billing->ext_slctd_set( EXPORTING iv_index = '1' iv_tabname = 'MT_HEADER_COM'
                             EXCEPTIONS parameter_error = 1 OTHERS = 2  ).
  IF sy-subrc <> 0.
    REFRESH lt_return.
    lt_return = io_order->bal_export( ).
    CONCATENATE 'The first billing document cannot be selected in DBM order'(040) io_order->ms_vbak_com-vbeln INTO lv_error_msg SEPARATED BY space.
    cl_abap_unit_assert=>fail( msg = lv_error_msg ).
  ENDIF.

*-> select the second billing document
  lo_billing->ext_slctd_set( EXPORTING iv_index = '2' iv_tabname = 'MT_HEADER_COM'
                             EXCEPTIONS parameter_error = 1 OTHERS = 2  ).
  IF sy-subrc <> 0.
    REFRESH lt_return.
    lt_return = io_order->bal_export( ).
    CONCATENATE 'The second billing document cannot be selected in DBM order'(041) io_order->ms_vbak_com-vbeln INTO lv_error_msg SEPARATED BY space.
    cl_abap_unit_assert=>fail( msg = lv_error_msg ).
  ENDIF.

*-> get all vehicles in vehicle buffer
  lo_veh_buf = /DBE/cl_veh_buf=>get_instance( ).
  lt_veh_bob = lo_veh_buf->get_all( ).

  LOOP AT io_order->mt_vbap_com INTO ls_vbap_com WHERE vguid IS NOT INITIAL.
    READ TABLE lt_veh_bob INTO ls_veh_bob WITH KEY guid = ls_vbap_com-vguid.
*-> check, if vehicle instance is missing for the DBM order
    IF sy-subrc <> 0.
      cl_abap_unit_assert=>fail( ).
    ENDIF.
  ENDLOOP.

  TRY.
      io_order->ms_oe_control-actvt  = '02'.
      io_order->ms_oe_control-dialog = abap_false.
*->    cancellation of all billing documents
      /DBE/cl_order_engine=>run( EXPORTING iv_event = 'BILLING_ALL_CANC' io_ord_object = io_order ).

    CATCH /DBE/cx_oe_nothing_selected /DBE/cx_oe_user_abort /DBE/cx_oe_event_denied /DBE/cx_oe_action_error /DBE/cx_oe_internal_error.
      REFRESH lt_return.
      lt_return = io_order->bal_export( ).
      CONCATENATE 'Event BILLING_ALL_CANC failed for DBM order'(042) io_order->ms_vbak_com-vbeln INTO lv_error_msg SEPARATED BY space.
      cl_abap_unit_assert=>fail( msg = lv_error_msg ).
  ENDTRY.
ENDMETHOD.


METHOD EXIT_ORDER.
*-> local declaration
  DATA lt_return TYPE bapiret2_t.

*************************************************************************

  TRY.
      CALL METHOD /DBE/cl_order_engine=>run
        EXPORTING
          iv_event      = 'ORD_EXIT'
          io_ord_object = io_order.

    CATCH /DBE/cx_oe_nothing_selected /DBE/cx_oe_user_abort /DBE/cx_oe_event_denied /DBE/cx_oe_action_error.
      lt_return = io_order->bal_export( ).
      RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDTRY.
ENDMETHOD.


METHOD GET_MODEL.
*-> local declaration
  DATA lv_error_msg   TYPE string.
  DATA lv_model_guid  TYPE /DBE/MODEL_GUID.

  DATA ls_vmod        TYPE /DBE/v_model.
  DATA ls_vmod_mara   TYPE /DBE/v_mara.
  DATA ls_vmod_lt     TYPE /DBE/lt_ltext_com.

  DATA lt_vmod_opt_lt TYPE /DBE/lt_ltext_com_tt.
  DATA lt_vmodt       TYPE /DBE/v_modelt_t.
  DATA lt_vmod_opt    TYPE /DBE/v_moptions_t.
  DATA lt_vmod_optt   TYPE /DBE/v_moptionst_t.
  DATA lt_return      TYPE bapireturn_t.

*************************************************************************

  lv_model_guid = iv_model_guid.
  CALL FUNCTION '/DBE/VM23_INT_GETDETAIL'
    EXPORTING
      iv_model_guid  = lv_model_guid
      iv_get_text    = abap_true
      iv_spras       = sy-langu
    IMPORTING
      es_vmod        = ls_vmod
      es_vmod_mara   = ls_vmod_mara
      es_vmod_lt     = ls_vmod_lt
      et_vmod_opt_lt = lt_vmod_opt_lt
    TABLES
      et_vmodt       = lt_vmodt
      et_vmod_opt    = lt_vmod_opt
      et_vmod_optt   = lt_vmod_optt
      et_return      = lt_return
    EXCEPTIONS
      not_found      = 1
      OTHERS         = 2.

  IF lt_return[] IS NOT INITIAL.
    READ TABLE lt_return WITH KEY type = 'E' TRANSPORTING NO FIELDS.
    IF sy-subrc = 0.
      lv_error_msg = 'No vehicle model could be found'(030).
      cl_abap_unit_assert=>fail( msg = lv_error_msg ).
    ENDIF.
  ENDIF.

  es_vmod      = ls_vmod.
  es_vmod_mara = ls_vmod_mara.
  es_vmod_lt   = ls_vmod_lt.
  et_vmodt     = lt_vmodt.
  et_vmod_opt  = lt_vmod_opt.
  et_vmod_optt = lt_vmod_optt.
ENDMETHOD.


METHOD GET_NEXT_VIN.
  DATA lv_number           TYPE string.
  DATA lv_search_vin       TYPE vlc_vhvin.
  DATA lv_count            TYPE i VALUE 0.

  IF cv_vin IS INITIAL.
    cv_vin = 'ZZVIN'.
  ENDIF.

  CONCATENATE cv_vin '%' INTO lv_search_vin.
  SELECT COUNT( DISTINCT vhvin ) FROM vlcvehicle INTO lv_count WHERE vhvin LIKE lv_search_vin.  "#EC CI_NOFIELD
  ADD 1 TO lv_count.
  lv_number = lv_count.
  CONCATENATE cv_vin lv_number INTO cv_vin.
ENDMETHOD.


METHOD GET_ORDER.
*-> local declaration
  DATA ls_dialog_control TYPE  /DBE/oe_dialog_control.
  DATA lt_return         TYPE bapiret2_t.

************************************************************************

  ls_dialog_control-actvt  = /DBE/cl_order_engine=>c_actvt_change.
  ls_dialog_control-dialog = abap_false.
  CALL FUNCTION '/DBE/OE_MAIN_GET'
    EXPORTING
      iv_vbeln          = iv_vbeln
      is_dialog_control = ls_dialog_control
    IMPORTING
      eo_order          = ro_order
    TABLES
      et_return         = lt_return
    EXCEPTIONS
      internal_error    = 1
      nothing_selected  = 2
      action_error      = 3
      OTHERS            = 4.
  IF sy-subrc <> 0.
    lt_return = ro_order->bal_export( ).
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDIF.
ENDMETHOD.


METHOD GET_VEHICLE.

  DATA lv_category_id          TYPE /dbe/exts_category_id.
  DATA lv_error_msg            TYPE string.
  DATA ls_vlcdiavehi           TYPE vlcdiavehi.
  DATA ls_vlcactdata_head      TYPE vlcactdata_head_s.
  DATA ls_vlcactdata_item      TYPE vlcactdata_item_s.
  DATA ls_iobj_data_single_com TYPE /dbe/iobj_data_single_com_s.
  DATA ls_iobj_data_multi_com  TYPE /dbe/iobj_data_multi_com_s.
  DATA lt_vlcadddata           TYPE vlcadddata_item_t.
  DATA lt_return               TYPE bapireturn_t.


  CALL FUNCTION '/DBE/VM01_VEHICLE_GET'
    EXPORTING
      iv_vguid                = iv_vguid
    IMPORTING
      es_vlcdiavehi           = ls_vlcdiavehi
      es_vlcactdata_head      = ls_vlcactdata_head
      es_vlcactdata_item      = ls_vlcactdata_item
      et_vlcadddata           = lt_vlcadddata
      ev_category_id          = lv_category_id
      es_iobj_data_single_com = ls_iobj_data_single_com
      es_iobj_data_multi_com  = ls_iobj_data_multi_com
      et_bapireturn           = lt_return
    EXCEPTIONS
      error_vms_get           = 1
      error_iobj_get          = 2
      error_badi              = 3
      OTHERS                  = 4.
  IF lt_return[] IS NOT INITIAL.
    READ TABLE lt_return WITH KEY type = 'E' TRANSPORTING NO FIELDS.
    IF sy-subrc = 0.
      CONCATENATE 'Vehicle with VIN'(033) iv_vhvin 'could not be found in vehicle buffer'(032) INTO lv_error_msg SEPARATED BY space.
      cl_abap_unit_assert=>fail( msg = lv_error_msg ).
    ENDIF.
  ENDIF.

  es_vlcdiavehi           = ls_vlcdiavehi.
  es_vlcactdata_head      = ls_vlcactdata_head.
  es_vlcactdata_item      = ls_vlcactdata_item.
  et_vlcadddata           = lt_vlcadddata.
  ev_category_id          = lv_category_id.
  es_iobj_data_single_com = ls_iobj_data_single_com.
  es_iobj_data_multi_com  = ls_iobj_data_multi_com.

ENDMETHOD.


METHOD PREPARE_DELIVERY_TABLE.

  types:
    BEGIN OF ty_lips,
                              vbeln  TYPE vbeln_vl,
                              vbtyp  TYPE vbtyp, "#EC CI_USAGE_OK[2198647]
                              posnr  TYPE posnr_vl,
                              pstyv  TYPE pstyv_vl,
                              lgmng  TYPE lgmng,
                              meins  TYPE meins,
                              lfimg  TYPE lfimg,
                              vrkme  TYPE vrkme,
*                          umvkz  TYPE umvkz,
*                          umvkn  TYPE umvkn,
                              gi_quantity  TYPE rfmng,  "in Base Unit of Measure meins
                              /DBE/vbeln  TYPE /DBE/vbeln_va,
                              /DBE/posnr  TYPE  /DBE/posnr,
*                          /DBE/etenr  TYPE etenr,
                              chgnd       TYPE /DBE/c_chngd,
      END OF ty_lips .
  types:
    ty_lips_tt TYPE STANDARD TABLE OF ty_lips .

  DATA: ls_lips TYPE lips.
  FIELD-SYMBOLS: <ls_lips_com> TYPE ty_lips.
*  FIELD-SYMBOLS: <ls_lips_com> LIKE LINE OF /DBE/cl_ord_delivery=>mt_lips_com.

**  ls_lips = is_lips.
**  IF ls_lips-posnr IS INITIAL.
**    ls_lips-posnr      = c_posnr.
**  ENDIF.
***  IF ls_lips-/DBE/etenr IS INITIAL.
***    ls_lips-/DBE/etenr = c_etenr.
***  ENDIF.
**  IF ls_lips-lgmng IS INITIAL.
**    ls_lips-lgmng = ls_lips-lfimg.
**  ENDIF.
**  io_order->mo_delivery->delivery_created( is_lips = ls_lips ).
**
**  READ TABLE io_order->mo_delivery->mt_lips_com ASSIGNING <ls_lips_com> INDEX 1.
**  <ls_lips_com>-vbtyp = 'J'.

ENDMETHOD.


METHOD PREPARE_ITEM.

* TOPIC VEHISALESASSI
* TOPIC VEHICOSTING

* DB structure not filled -> only fill COM structure
  IF is_vbap_db IS INITIAL.
    REFRESH io_order->mt_item_detail.
    APPEND is_vbap_com TO io_order->mt_item_detail.
    io_order->item_change( ).
* DB is filled => fill also DB
  ELSE.
    REFRESH io_order->mt_item_detail.
    APPEND is_vbap_db TO io_order->mt_item_detail.
    io_order->item_change( ).
    io_order->save_sync( iv_status = 3 ).

    REFRESH io_order->mt_item_detail.
    APPEND is_vbap_com TO io_order->mt_item_detail.
    io_order->item_change( ).
  ENDIF.

ENDMETHOD.


METHOD PREPARE_JOB.

* DB structure not filled -> only fill COM structure
  IF is_job_db IS INITIAL.
    REFRESH io_order->mt_job_detail.
    APPEND is_job_com TO io_order->mt_job_detail.
    io_order->job_change( ).
* DB is filled => fill also DB
  ELSE.
    REFRESH io_order->mt_job_detail.
    APPEND is_job_db TO io_order->mt_job_detail.
    io_order->job_change( ).
    io_order->save_sync( iv_status = 3 ).

    REFRESH io_order->mt_job_detail.
    APPEND is_job_com TO io_order->mt_job_detail.
    io_order->job_change( ).
  ENDIF.
ENDMETHOD.


METHOD PREPARE_JOB_ITEM.

* TOPIC VEHISALESASSI
* DB structure not filled -> only fill COM structure
  IF is_job_db IS INITIAL.
    REFRESH io_order->mt_job_detail.
    APPEND is_job_com TO io_order->mt_job_detail.
    io_order->job_change( ).


* Items
    IF is_vbap_db IS INITIAL.
      REFRESH io_order->mt_item_detail.
      APPEND is_vbap_com TO io_order->mt_item_detail.
      io_order->item_change( ).
* DB is filled => fill also DB
    ELSE.
      REFRESH io_order->mt_item_detail.
      APPEND is_vbap_db TO io_order->mt_item_detail.
      io_order->item_change( ).
      io_order->save_sync( iv_status = 3 ).

      REFRESH io_order->mt_item_detail.
      APPEND is_vbap_com TO io_order->mt_item_detail.
      io_order->item_change( ).
    ENDIF.

  ELSE. "is_job_db


    REFRESH io_order->mt_job_detail.
    APPEND is_job_db TO io_order->mt_job_detail.
    io_order->job_change( ).

    io_order->/DBE/if_oe_object~bal_add_symessage( ). " add dummy message to create mo_bal instance
    IF is_vbap_db IS INITIAL.
      io_order->save_sync( iv_status = 3 ).
      REFRESH io_order->mt_item_detail.
      APPEND is_vbap_com TO io_order->mt_item_detail.
      io_order->item_change( ).
* DB is filled => fill also DB
    ELSE.
      REFRESH io_order->mt_item_detail.
      APPEND is_vbap_db TO io_order->mt_item_detail.
      io_order->item_change( ).
      io_order->save_sync( iv_status = 3 ).

      REFRESH io_order->mt_item_detail.
      APPEND is_vbap_com TO io_order->mt_item_detail.
      io_order->item_change( ).
    ENDIF.


*      io_order->save_sync( iv_status = 3 ).

    REFRESH io_order->mt_job_detail.
    APPEND is_job_com TO io_order->mt_job_detail.
    io_order->job_change( ).
  ENDIF.





ENDMETHOD.


  METHOD PREPARE_MATERIAL.

    DATA: LS_BAPIMATHEAD          TYPE BAPIMATHEAD,
          LS_BAPI_MARA            TYPE BAPI_MARA,
          LS_BAPI_MARAX           TYPE BAPI_MARAX,
          LS_PLANTDATA            TYPE BAPI_MARC,
          LS_PLANTDATAX           TYPE BAPI_MARCX,
          LT_MATERIALDESCRIPTION  TYPE TABLE OF BAPI_MAKT,
          LS_MATERIALDESCRIPTION  TYPE BAPI_MAKT,
          LS_VALUATIONDATA        TYPE BAPI_MBEW,
          LS_VALUATIONDATAX       TYPE BAPI_MBEWX,
          LS_SALESDATA            TYPE BAPI_MVKE,
          LS_SALESDATAX           TYPE BAPI_MVKEX,
          LS_STORAGELOCATIONDATA  TYPE  BAPI_MARD,
          LS_STORAGELOCATIONDATAX TYPE BAPI_MARDX,
          LT_TAXCLASSIFICATIONS   TYPE TABLE OF BAPI_MLAN,
          LS_TAXCLASSIFICATIONS   TYPE BAPI_MLAN,
          LS_RETURN2              TYPE BAPIRET2.

    LS_BAPIMATHEAD-MATERIAL_LONG = IV_MATERIAL.
    LS_BAPIMATHEAD-IND_SECTOR    = 'M'.
    LS_BAPIMATHEAD-MATL_TYPE     = 'ZPTS'.
*    LS_BAPIMATHEAD-MATL_TYPE     = 'HAWA'.
    LS_BAPIMATHEAD-BASIC_VIEW    = ABAP_TRUE.
    LS_BAPIMATHEAD-SALES_VIEW    = ABAP_TRUE.
    LS_BAPIMATHEAD-PURCHASE_VIEW = ABAP_TRUE.
    LS_BAPIMATHEAD-MRP_VIEW      = ABAP_TRUE.
    LS_BAPIMATHEAD-ACCOUNT_VIEW  = ABAP_TRUE.

    LS_BAPI_MARA-MATL_GROUP  = '2000'.
*    LS_BAPI_MARA-MATL_GROUP  = '01'.
    LS_BAPI_MARAX-MATL_GROUP = ABAP_TRUE.

    LS_BAPI_MARA-BASE_UOM    = 'EA'.
    LS_BAPI_MARAX-BASE_UOM   = ABAP_TRUE.

    LS_BAPI_MARA-UNIT_OF_WT  = 'KG'.
    LS_BAPI_MARAX-UNIT_OF_WT = ABAP_TRUE.

    LS_BAPI_MARA-STD_DESCR   = 'unit test please do not use'(002).
    LS_BAPI_MARAX-STD_DESCR  = ABAP_TRUE.

*    LS_BAPI_MARA-TRANS_GRP   = '0001'.
*    LS_BAPI_MARAX-TRANS_GRP  = ABAP_TRUE.

    LS_PLANTDATA-PLANT       = '2151'.
*    LS_PLANTDATA-PLANT       = C_PLANT.
    LS_PLANTDATAX-PLANT      = LS_PLANTDATA-PLANT.
*
*    LS_PLANTDATA-ISS_ST_LOC  = '2151'.
**    LS_PLANTDATA-ISS_ST_LOC  = C_STGE_LOC.
*    LS_PLANTDATAX-ISS_ST_LOC = ABAP_TRUE.

    LS_PLANTDATA-PUR_GROUP   = '006'.
*    LS_PLANTDATA-PUR_GROUP   = '001'.
    LS_PLANTDATAX-PUR_GROUP  = ABAP_TRUE.

*    LS_PLANTDATA-MRP_TYPE    = 'PD'.
*    LS_PLANTDATAX-MRP_TYPE   = ABAP_TRUE.

    LS_PLANTDATA-AVAILCHECK  = '01'.
*    LS_PLANTDATA-AVAILCHECK  = MV_MTVFP.
    LS_PLANTDATAX-AVAILCHECK = ABAP_TRUE.

*    LS_PLANTDATA-MRP_CTRLER  = '001'.
*    LS_PLANTDATAX-MRP_CTRLER = ABAP_TRUE.

*    LS_PLANTDATA-LOTSIZEKEY  = 'EX'.
*    LS_PLANTDATAX-LOTSIZEKEY = ABAP_TRUE.

*    LS_PLANTDATA-PROC_TYPE   = 'F'.
*    LS_PLANTDATAX-PROC_TYPE  = ABAP_TRUE.

    LS_PLANTDATA-PROFIT_CTR  = |{ '215106' ALPHA = IN WIDTH = 10 }|.
    LS_PLANTDATAX-PROFIT_CTR  = ABAP_TRUE.

    LS_PLANTDATA-PLND_DELRY  = '0'.
    LS_PLANTDATA-GR_PR_TIME  = '0'.
    LS_PLANTDATAX-PLND_DELRY = ABAP_TRUE.

*    LS_PLANTDATA-LOADINGGRP  = '0001'.
*    LS_PLANTDATAX-LOADINGGRP = ABAP_TRUE.
*
*    LS_PLANTDATA-SM_KEY      = '000'.
*    LS_PLANTDATAX-SM_KEY     = ABAP_TRUE.

    LS_STORAGELOCATIONDATA-PLANT    = LS_STORAGELOCATIONDATAX-PLANT    = LS_PLANTDATA-PLANT.
    LS_STORAGELOCATIONDATA-STGE_LOC = LS_STORAGELOCATIONDATAX-STGE_LOC = '2151'.

    LS_SALESDATA-SALES_ORG       = LS_SALESDATA-SALES_ORG.
*    LS_SALESDATA-SALES_ORG       = C_SALES_ORG.
    LS_SALESDATAX-SALES_ORG      = LS_SALESDATA-SALES_ORG.
    LS_SALESDATA-DISTR_CHAN      = LS_SALESDATA-DISTR_CHAN.
*    LS_SALESDATA-DISTR_CHAN      = '01'.
    LS_SALESDATAX-DISTR_CHAN     = LS_SALESDATA-DISTR_CHAN.
    LS_SALESDATA-SALES_UNIT      = C_UNIT.
    LS_SALESDATA-SALES_UNIT_ISO  = C_UNIT_ISO.
    LS_SALESDATAX-SALES_UNIT     = ABAP_TRUE.
    LS_SALESDATAX-SALES_UNIT_ISO = ABAP_TRUE.

    LS_MATERIALDESCRIPTION-LANGU     = 'EN'.
    LS_MATERIALDESCRIPTION-MATL_DESC = 'unit test: do not use'(003).
    APPEND LS_MATERIALDESCRIPTION TO LT_MATERIALDESCRIPTION.
    LS_MATERIALDESCRIPTION-LANGU = 'EN'.
    APPEND LS_MATERIALDESCRIPTION TO LT_MATERIALDESCRIPTION.

    LS_VALUATIONDATA-VAL_AREA    = LS_VALUATIONDATAX-VAL_AREA = '2151'.
*    LS_VALUATIONDATA-VAL_AREA    = LS_VALUATIONDATAX-VAL_AREA = '0001'.
    LS_VALUATIONDATA-VAL_CLASS   = '2000'.
*    LS_VALUATIONDATA-VAL_CLASS   = '1201'.
*    LS_VALUATIONDATA-VAL_CLASS   = '3100'.
    LS_VALUATIONDATAX-VAL_CLASS  = ABAP_TRUE.
    LS_VALUATIONDATA-PRICE_CTRL  = 'S'.
    LS_VALUATIONDATAX-PRICE_CTRL = ABAP_TRUE.
    LS_VALUATIONDATA-PRICE_UNIT  = '1'.
    LS_VALUATIONDATAX-PRICE_UNIT = ABAP_TRUE.
    LS_VALUATIONDATA-STD_PRICE   = '5'.
    LS_VALUATIONDATAX-STD_PRICE  = ABAP_TRUE.
    LS_VALUATIONDATA-MOVING_PR   = '10'.
    LS_VALUATIONDATAX-MOVING_PR  = ABAP_TRUE.

    LS_TAXCLASSIFICATIONS-DEPCOUNTRY = 'DE'.
    LS_TAXCLASSIFICATIONS-TAX_TYPE_1 = 'MWST'.
    LS_TAXCLASSIFICATIONS-TAXCLASS_1 = '0'.
    APPEND LS_TAXCLASSIFICATIONS TO LT_TAXCLASSIFICATIONS.

    CALL FUNCTION 'BAPI_MATERIAL_SAVEDATA' "#EC CI_USAGE_OK[2438131]
      EXPORTING
        HEADDATA             = LS_BAPIMATHEAD
        CLIENTDATA           = LS_BAPI_MARA
        CLIENTDATAX          = LS_BAPI_MARAX
        PLANTDATA            = LS_PLANTDATA
        PLANTDATAX           = LS_PLANTDATAX
        STORAGELOCATIONDATA  = LS_STORAGELOCATIONDATA
        STORAGELOCATIONDATAX = LS_STORAGELOCATIONDATAX
        VALUATIONDATA        = LS_VALUATIONDATA
        VALUATIONDATAX       = LS_VALUATIONDATAX
        SALESDATA            = LS_SALESDATA
        SALESDATAX           = LS_SALESDATAX
      IMPORTING
        RETURN               = LS_RETURN2
      TABLES
        MATERIALDESCRIPTION  = LT_MATERIALDESCRIPTION
        TAXCLASSIFICATIONS   = LT_TAXCLASSIFICATIONS.
    IF LS_RETURN2-TYPE = 'E'.
      IF SY-UNAME = 'AHMED.NASR'.
        BREAK-POINT.
      ENDIF.
      RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
    ELSE.
      CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
        EXPORTING
          WAIT = ABAP_TRUE.
    ENDIF.

  ENDMETHOD.


METHOD PREPARE_MATERIAL_MATKL_02.

  DATA: ls_bapimathead   TYPE bapimathead,
        ls_bapi_mara     TYPE bapi_mara,
        ls_bapi_marax    TYPE bapi_marax,
        ls_plantdata     TYPE bapi_marc,
        ls_plantdatax    TYPE bapi_marcx,
        lt_materialdescription TYPE TABLE OF bapi_makt,
        ls_materialdescription TYPE bapi_makt,
        ls_valuationdata  TYPE bapi_mbew,
        ls_valuationdatax TYPE bapi_mbewx,
        ls_salesdata      TYPE bapi_mvke,
        ls_salesdatax     TYPE bapi_mvkex,
        ls_storagelocationdata  TYPE  bapi_mard,
        ls_storagelocationdatax TYPE bapi_mardx,
        lt_taxclassifications   TYPE TABLE OF bapi_mlan,
        ls_taxclassifications   TYPE bapi_mlan,
        ls_return2              TYPE bapiret2.

  ls_bapimathead-material_long = iv_material.
  ls_bapimathead-ind_sector = 'M'.
  ls_bapimathead-matl_type = 'HAWA'.
  ls_bapimathead-basic_view = abap_true.
  ls_bapimathead-sales_view = abap_true.
  ls_bapimathead-purchase_view = abap_true.
  ls_bapimathead-mrp_view = abap_true.
  ls_bapimathead-account_view = abap_true.

  ls_bapi_mara-matl_group = '02'."material_group'.
  ls_bapi_marax-matl_group = abap_true.
  ls_bapi_mara-base_uom = 'M'.
  ls_bapi_marax-base_uom = abap_true.
  ls_bapi_mara-unit_of_wt = 'KG'.
  ls_bapi_marax-unit_of_wt = abap_true.
  ls_bapi_mara-std_descr = 'unit test plaese do not use'(015).
  ls_bapi_marax-std_descr = abap_true.
  ls_bapi_mara-trans_grp = '0001'.
  ls_bapi_marax-trans_grp = abap_true.
  ls_plantdata-plant = c_plant.
  ls_plantdatax-plant = ls_plantdata-plant.
  ls_plantdata-iss_st_loc = c_stge_loc.
  ls_plantdatax-iss_st_loc = abap_true.
  ls_plantdata-pur_group = '001'.
  ls_plantdatax-pur_group = abap_true.
  ls_plantdata-mrp_type = 'PD'.
  ls_plantdatax-mrp_type = abap_true.
  ls_plantdata-availcheck = 'KP'. "mv_mtvfp.
  ls_plantdatax-availcheck = abap_true.
  ls_plantdata-mrp_ctrler = '001'.
  ls_plantdatax-mrp_ctrler = abap_true.
  ls_plantdata-lotsizekey = 'EX'.
  ls_plantdatax-lotsizekey = abap_true.
  ls_plantdata-proc_type = 'F'.
  ls_plantdatax-proc_type = abap_true.
  ls_plantdata-plnd_delry = '2'.
  ls_plantdata-gr_pr_time = '2'.
  ls_plantdatax-plnd_delry = abap_true.
  ls_plantdata-loadinggrp = '0001'.
  ls_plantdatax-loadinggrp = abap_true.
  ls_plantdata-sm_key = '000'.
  ls_plantdatax-sm_key = abap_true.

  ls_storagelocationdata-plant = ls_storagelocationdatax-plant = ls_plantdata-plant.
  ls_storagelocationdata-stge_loc = ls_storagelocationdatax-stge_loc = c_stge_loc.

  ls_salesdata-sales_org = c_sales_org.
  ls_salesdatax-sales_org = ls_salesdata-sales_org.
  ls_salesdata-distr_chan = '01'.
  ls_salesdatax-distr_chan = ls_salesdata-distr_chan.
  ls_salesdata-sales_unit = c_unit.
  ls_salesdata-sales_unit_iso = c_unit_iso.
  ls_salesdatax-sales_unit = abap_true.
  ls_salesdatax-sales_unit_iso = abap_true.

  ls_materialdescription-langu = 'DE'.
  ls_materialdescription-matl_desc = 'unit test: do not use'(016).
  APPEND ls_materialdescription TO lt_materialdescription.
  ls_materialdescription-langu = 'EN'.
  APPEND ls_materialdescription TO lt_materialdescription.

  ls_valuationdata-val_area = ls_valuationdatax-val_area = '0001'.
  ls_valuationdata-val_class = '3100'.
  ls_valuationdatax-val_class = abap_true.
  ls_valuationdata-price_ctrl = 'S'.
  ls_valuationdatax-price_ctrl = abap_true.
  ls_valuationdata-price_unit = '1'.
  ls_valuationdatax-price_unit = abap_true.
  ls_valuationdata-std_price = '5'.
  ls_valuationdatax-std_price = abap_true.
  ls_valuationdata-moving_pr = '10'.
  ls_valuationdatax-moving_pr = abap_true.

  ls_taxclassifications-depcountry = 'DE'.
  ls_taxclassifications-tax_type_1 = 'MWST'.
  ls_taxclassifications-taxclass_1 = '0'.
  APPEND ls_taxclassifications TO lt_taxclassifications.

  CALL FUNCTION 'BAPI_MATERIAL_SAVEDATA' "#EC CI_USAGE_OK[2438131]
    EXPORTING
      headdata             = ls_bapimathead
      clientdata           = ls_bapi_mara
      clientdatax          = ls_bapi_marax
      plantdata            = ls_plantdata
      plantdatax           = ls_plantdatax
      storagelocationdata  = ls_storagelocationdata
      storagelocationdatax = ls_storagelocationdatax
      valuationdata        = ls_valuationdata
      valuationdatax       = ls_valuationdatax
      salesdata            = ls_salesdata
      salesdatax           = ls_salesdatax
    IMPORTING
      return               = ls_return2
    TABLES
      materialdescription  = lt_materialdescription
      taxclassifications   = lt_taxclassifications.
  IF ls_return2-type = 'E'.
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ELSE.
    CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
      EXPORTING
        wait = abap_true.
  ENDIF.
ENDMETHOD.


METHOD PREPARE_MATERIAL_WO_MRP.

  DATA: ls_bapimathead   TYPE bapimathead,
        ls_bapi_mara     TYPE bapi_mara,
        ls_bapi_marax    TYPE bapi_marax,
        ls_plantdata     TYPE bapi_marc,
        ls_plantdatax    TYPE bapi_marcx,
        lt_materialdescription TYPE TABLE OF bapi_makt,
        ls_materialdescription TYPE bapi_makt,
        ls_valuationdata  TYPE bapi_mbew,
        ls_valuationdatax TYPE bapi_mbewx,
        ls_salesdata      TYPE bapi_mvke,
        ls_salesdatax     TYPE bapi_mvkex,
        ls_storagelocationdata  TYPE  bapi_mard,
        ls_storagelocationdatax TYPE bapi_mardx,
        lt_taxclassifications   TYPE TABLE OF bapi_mlan,
        ls_taxclassifications   TYPE bapi_mlan,
        ls_return2              TYPE bapiret2.

  ls_bapimathead-material_long = iv_material.
  ls_bapimathead-ind_sector = 'M'.
  ls_bapimathead-matl_type = 'HAWA'.
  ls_bapimathead-basic_view = abap_true.
  ls_bapimathead-sales_view = abap_true.
  ls_bapimathead-purchase_view = abap_true.
  ls_bapimathead-mrp_view = abap_true.
  ls_bapimathead-account_view = abap_true.

  ls_bapi_mara-matl_group = material_group.
  ls_bapi_marax-matl_group = abap_true.
  ls_bapi_mara-base_uom = 'M'.
  ls_bapi_marax-base_uom = abap_true.
  ls_bapi_mara-unit_of_wt = 'KG'.
  ls_bapi_marax-unit_of_wt = abap_true.
  ls_bapi_mara-std_descr = 'unit test plaese do not use'(013).
  ls_bapi_marax-std_descr = abap_true.
  ls_bapi_mara-trans_grp = '0001'.
  ls_bapi_marax-trans_grp = abap_true.
  ls_plantdata-plant = c_plant.
  ls_plantdatax-plant = ls_plantdata-plant.
  ls_plantdata-iss_st_loc = c_stge_loc.
  ls_plantdatax-iss_st_loc = abap_true.
  ls_plantdata-pur_group = '001'.
  ls_plantdatax-pur_group = abap_true.
  ls_plantdata-mrp_type = 'PD'.
  ls_plantdatax-mrp_type = abap_true.
  ls_plantdata-availcheck = 'KP'. "mv_mtvfp.
  ls_plantdatax-availcheck = abap_true.
  ls_plantdata-mrp_ctrler = '001'.
  ls_plantdatax-mrp_ctrler = abap_true.
  ls_plantdata-lotsizekey = 'EX'.
  ls_plantdatax-lotsizekey = abap_true.
  ls_plantdata-proc_type = 'F'.
  ls_plantdatax-proc_type = abap_true.
  ls_plantdata-plnd_delry = '2'.
  ls_plantdata-gr_pr_time = '2'.
  ls_plantdatax-plnd_delry = abap_true.
  ls_plantdata-loadinggrp = '0001'.
  ls_plantdatax-loadinggrp = abap_true.
  ls_plantdata-sm_key = '000'.
  ls_plantdatax-sm_key = abap_true.

  ls_storagelocationdata-plant = ls_storagelocationdatax-plant = ls_plantdata-plant.
  ls_storagelocationdata-stge_loc = ls_storagelocationdatax-stge_loc = c_stge_loc.

  ls_salesdata-sales_org = c_sales_org.
  ls_salesdatax-sales_org = ls_salesdata-sales_org.
  ls_salesdata-distr_chan = '01'.
  ls_salesdatax-distr_chan = ls_salesdata-distr_chan.
  ls_salesdata-sales_unit = c_unit.
  ls_salesdata-sales_unit_iso = c_unit_iso.
  ls_salesdatax-sales_unit = abap_true.
  ls_salesdatax-sales_unit_iso = abap_true.

  ls_materialdescription-langu = 'DE'.
  ls_materialdescription-matl_desc = 'unit test: do not use'(014).
  APPEND ls_materialdescription TO lt_materialdescription.
  ls_materialdescription-langu = 'EN'.
  APPEND ls_materialdescription TO lt_materialdescription.

  ls_valuationdata-val_area = ls_valuationdatax-val_area = '0001'.
  ls_valuationdata-val_class = '3100'.
  ls_valuationdatax-val_class = abap_true.
  ls_valuationdata-price_ctrl = 'S'.
  ls_valuationdatax-price_ctrl = abap_true.
  ls_valuationdata-price_unit = '1'.
  ls_valuationdatax-price_unit = abap_true.
  ls_valuationdata-std_price = '5'.
  ls_valuationdatax-std_price = abap_true.
  ls_valuationdata-moving_pr = '10'.
  ls_valuationdatax-moving_pr = abap_true.

  ls_taxclassifications-depcountry = 'DE'.
  ls_taxclassifications-tax_type_1 = 'MWST'.
  ls_taxclassifications-taxclass_1 = '0'.
  APPEND ls_taxclassifications TO lt_taxclassifications.

  CALL FUNCTION 'BAPI_MATERIAL_SAVEDATA' "#EC CI_USAGE_OK[2438131]
    EXPORTING
      headdata             = ls_bapimathead
      clientdata           = ls_bapi_mara
      clientdatax          = ls_bapi_marax
      plantdata            = ls_plantdata
      plantdatax           = ls_plantdatax
      storagelocationdata  = ls_storagelocationdata
      storagelocationdatax = ls_storagelocationdatax
      valuationdata        = ls_valuationdata
      valuationdatax       = ls_valuationdatax
      salesdata            = ls_salesdata
      salesdatax           = ls_salesdatax
    IMPORTING
      return               = ls_return2
    TABLES
      materialdescription  = lt_materialdescription
      taxclassifications   = lt_taxclassifications.
  IF ls_return2-type = 'E'.
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ELSE.
    CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
      EXPORTING
        wait = abap_true.
  ENDIF.
ENDMETHOD.


METHOD PREPARE_MODEL.
*-> local declaration
  DATA lv_error_msg  TYPE string.
  DATA lv_guid       TYPE /dbe/guid.
  DATA lv_model_guid TYPE /dbe/model_guid.
  DATA lv_matnr      TYPE matnr.

  DATA ls_model      TYPE /dbe/v_model.
  DATA ls_model_mat  TYPE /dbe/v_mara.
  DATA ls_model_text TYPE  /dbe/v_modelt.
  DATA ls_model_opt  TYPE /dbe/v_moptions.
  DATA ls_model_optt TYPE /dbe/v_moptionst.

  DATA lt_return     TYPE bapireturn_t.
  DATA lt_return2    TYPE bapireturn_t.
  DATA lt_model_opt  TYPE /dbe/v_moptions_t.

*************************************************************************

  MOVE-CORRESPONDING is_model     TO ls_model.
  MOVE-CORRESPONDING is_model_mat TO ls_model_mat.

*-> minimum of parameters must be filled
  IF ls_model-mcatalog IS INITIAL
  OR ls_model-mcodesd  IS INITIAL
  OR ls_model-active   IS INITIAL
  OR ls_model-mcodecs  IS INITIAL
  OR ls_model-vmake    IS INITIAL
  OR ls_model-matnr    IS INITIAL
  OR ls_model-lifnr    IS INITIAL.
    RETURN.
  ENDIF.

*-> minimum of parameters must be filled
  IF ls_model_mat-matnr    IS INITIAL
  OR ls_model_mat-division IS INITIAL
  OR ls_model_mat-matkl    IS INITIAL
  OR ls_model_mat-mtart    IS INITIAL.
    RETURN.
  ENDIF.

  SELECT SINGLE * FROM /dbe/v_model INTO ls_model WHERE mcodesd = ls_model-mcodesd. "#EC CI_NOFIELD
  IF sy-subrc = 0.
    ev_model_guid = ls_model-model_guid.
    EXIT.
  ENDIF.

  IF iv_model_mat_mode = '3'.
    CHECK ls_model-matnr  IS NOT INITIAL
    OR    ls_model_mat-matnr IS NOT INITIAL.
  ENDIF.

*-> create model
  REFRESH lt_return.
  CALL FUNCTION '/DBE/VM23_INT_CREATE'
    EXPORTING
      is_vmod         = ls_model
      is_vmod_mara    = ls_model_mat
      iv_mat_mode     = iv_model_mat_mode
      iv_check_data   = abap_true
      is_vmod_lt      = is_model_ltext
      it_vmod_opt_lt  = it_model_opt_ltext
    IMPORTING
      ev_model_guid   = lv_guid
      ev_material     = lv_matnr
    TABLES
      it_vmodt        = it_model_text
      it_vmod_opt     = it_model_opt
      it_vmod_optt    = it_model_optt
      et_return       = lt_return
    EXCEPTIONS
      message_occured = 1
      OTHERS          = 2.

  IF sy-subrc = 0.
    COMMIT WORK AND WAIT.

    ls_model_text-model_guid = lv_guid.
    ls_model_text-spras      = sy-langu.
    ls_model_text-motext1    = 'Unit Test Model ==>DO NOT USE<=='(021).

*-> create model text
    REFRESH lt_return.
    CALL FUNCTION '/DBE/VM23_INT_UPDTEXT'
      EXPORTING
        is_vmodt          = ls_model_text
        iv_create_allowed = abap_true
        iv_check_data     = abap_true
      TABLES
        et_return         = lt_return
      EXCEPTIONS
        message_occured   = 1
        OTHERS            = 2.
    IF sy-subrc = 0.
      COMMIT WORK AND WAIT.

      lv_model_guid = lv_guid.
*->   get model options
      REFRESH lt_return.
      CALL FUNCTION '/DBE/VM23_INT_GETDETAIL'
        EXPORTING
          iv_model_guid = lv_model_guid
          iv_spras      = sy-langu
        TABLES
          et_vmod_opt   = lt_model_opt
          et_return     = lt_return
        EXCEPTIONS
          not_found     = 1
          OTHERS        = 2.
      IF sy-subrc <> 0.
        APPEND LINES OF lt_return TO lt_return2.
      ENDIF.

      LOOP AT lt_model_opt INTO ls_model_opt.
        LOOP AT it_model_optt INTO ls_model_optt
                              WHERE optext1 = ls_model_opt-opkey.
          ls_model_optt-option_guid = ls_model_opt-option_guid.
*->       create model option text
          REFRESH lt_return.
          CALL FUNCTION '/DBE/VM23_INT_UPDOPTTEXT'
            EXPORTING
              is_vmod_optt      = ls_model_optt
              iv_create_allowed = abap_true
              iv_check_data     = abap_true
            TABLES
              et_return         = lt_return
            EXCEPTIONS
              message_occured   = 1
              OTHERS            = 2.
          IF sy-subrc = 0.
            COMMIT WORK AND WAIT.
          ELSE.
            APPEND LINES OF lt_return TO lt_return2.
          ENDIF.
        ENDLOOP.
      ENDLOOP.
    ELSE.
      APPEND LINES OF lt_return TO lt_return2.
    ENDIF.
  ELSE.
    APPEND LINES OF lt_return TO lt_return2.
  ENDIF.

  IF lt_return2[] IS NOT INITIAL.
    READ TABLE lt_return WITH KEY type = 'E' TRANSPORTING NO FIELDS.
    IF sy-subrc = 0.
      RAISE EXCEPTION TYPE /dbe/cx_unit_test.
*      lv_error_msg = 'Vehicle model could not be created or is incomplete created'(023).
*      cl_abap_unit_assert=>fail( msg = lv_error_msg ).
    ENDIF.
  ENDIF.

  ev_model_guid = lv_guid.
ENDMETHOD.


METHOD PREPARE_ORDER.
  DATA lt_resb_com   LIKE /DBE/cl_order=>mt_resb_com.
  DATA ls_ordertp    TYPE /DBE/c_ordertp.
  DATA ls_itcat      TYPE /DBE/c_itcatv.
  FIELD-SYMBOLS <item_detail> LIKE LINE OF io_order->mt_item_detail.
  FIELD-SYMBOLS <sline_detail> LIKE LINE OF io_order->mt_sline_detail.
  FIELD-SYMBOLS <resb_com> LIKE LINE OF lt_resb_com.


  IF iv_aufart IS NOT INITIAL.
    CALL FUNCTION '/DBE/C_GET_ORDER_PARAMETER'
     EXPORTING
       i_aufart              = iv_aufart
*     I_KOKRS               = I_KOKRS
*     I_AC_AS_TYP           = I_AC_AS_TYP
*     I_VTWEG               = I_VTWEG
     IMPORTING
       e_ordertp             = ls_ordertp
*     E_ORDERTPT            = E_ORDERTPT
*     E_AUART_RE            = E_AUART_RE
*   TABLES
*     ET_ALL_ORDERTPT       = ET_ALL_ORDERTPT
     EXCEPTIONS
       not_found             = 1
       OTHERS                = 2
              .
    IF sy-subrc <> 0.
* Implement suitable error handling here
    ENDIF.
  ENDIF.

  io_order->ms_header_detail-aufart = iv_aufart.
  io_order->ms_header_detail-vbtyp = ls_ordertp-vbtyp.

  io_order->header_change( ).

  APPEND INITIAL LINE TO io_order->mt_item_detail ASSIGNING <item_detail>.
  <item_detail>-posnr = c_posnr.
  <item_detail>-zmeng = iv_zmeng.
  <item_detail>-meins = c_meins.

  IF iv_itcat IS NOT INITIAL.
    CALL FUNCTION '/DBE/ORD_DB_READ_ITCAT'
      EXPORTING
        iv_itcat                      = iv_itcat
     IMPORTING
       es_itcat                      = ls_itcat
*   EXCEPTIONS
*     ITEM_CATAGORY_NOT_FOUND       = 1
*     OTHERS                        = 2
              .
    IF sy-subrc <> 0.
* Implement suitable error handling here
    ENDIF.
  ENDIF.

  <item_detail>-itcat = iv_itcat.
  <item_detail>-pstyv = ls_itcat-pstyv.

  <item_detail>-alter_quantity = iv_alter_quantity.
  <item_detail>-vrkme = iv_sales_unit.
  io_order->item_change( ).

  APPEND INITIAL LINE TO io_order->mt_sline_detail ASSIGNING <sline_detail>.
  <sline_detail>-posnr = c_posnr.
  <sline_detail>-etenr = c_etenr.
  <sline_detail>-vrkme = iv_sales_unit.
  IF iv_confirmed_quantity IS SUPPLIED.
    <sline_detail>-bmeng = iv_confirmed_quantity.
  ELSE.
    <sline_detail>-bmeng = iv_zmeng.
  ENDIF.
  IF <sline_detail>-lmeng IS INITIAL.
    <sline_detail>-lmeng = <sline_detail>-bmeng.
  ENDIF.
  io_order->sline_change( ).


  APPEND INITIAL LINE TO lt_resb_com ASSIGNING <resb_com>.
  <resb_com>-/DBE/posnr = c_posnr.
  <resb_com>-/DBE/etenr = c_etenr.
  <resb_com>-erfmg = iv_zmeng.
  <resb_com>-erfme = iv_sales_unit.
  <resb_com>-vmeng = iv_zmeng.
  io_order->resb_sync( it_resb = lt_resb_com ).

ENDMETHOD.


METHOD PREPARE_PARTNER.

  DATA: LO_PARTNER        TYPE REF TO /DBE/CL_CU_BUPA,
        LV_BU_TYPE        TYPE BU_TYPE,                     "#EC NEEDED
        LV_BUT000         TYPE BUT000,
        LS_ADDR1          TYPE ADDR1_VAL,
        IS_BP001          TYPE BP001,
        LT_BUT020         TYPE /DBE/T_BUT020,
        LT_BUT021         TYPE /DBE/T_BUT021,
        LT_BUT021_FS      TYPE /DBE/T_BUT021_FS,
        LT_ADR2           TYPE /DBE/T_ADR2,
        LT_ADR3           TYPE /DBE/T_ADR3,
        LT_ADR4           TYPE /DBE/T_ADR4,
        LT_ADR5           TYPE /DBE/T_ADR5,
        LT_ADR6           TYPE /DBE/T_ADR6,
        LT_ADTEL          TYPE /DBE/T_ADTEL,
        LT_ADFAX          TYPE /DBE/T_ADFAX,
        LT_ADTTX          TYPE /DBE/T_ADTTX,
        LT_ADTLX          TYPE /DBE/T_ADTLX,
        LT_ADSMTP         TYPE /DBE/T_ADSMTP,
        LS_CU_BP_CREATION TYPE /DBE/S_CU_BP_CREATION,
        LT_RETURN         TYPE BAPIRET2_T,
        LS_RETURN         TYPE LINE OF BAPIRET2_T.

  DATA: LS_KNA1      TYPE KNA1,
        LS_KNB1      TYPE KNB1,
        LS_KNVV      TYPE KNVV,
        LS_BAPIADDR1 TYPE BAPIADDR1,
        LT_FKNVI     TYPE TABLE OF FKNVI.

  FIELD-SYMBOLS: <LS_FKNVI> LIKE LINE OF LT_FKNVI.

* check if the customer role exists
  CALL FUNCTION 'BAPI_BUPA_ROLE_EXISTENCE_CHECK'
    EXPORTING
      BUSINESSPARTNER     = IV_PARTNER
      BUSINESSPARTNERROLE = /DBE/CL_CU_BUSINESS_PARTNER=>CV_ROLE_CUSTOMER
    TABLES
      RETURN              = LT_RETURN.

  IF LT_RETURN IS INITIAL.
    RETURN.
  ENDIF.

  CREATE OBJECT LO_PARTNER.
  REFRESH LT_RETURN.
  LV_BU_TYPE           = '1'.
  LV_BUT000-PARTNER    = IV_PARTNER.
  LV_BUT000-TYPE       = '1'.
  LV_BUT000-TITLE      = '0001'.
  LV_BUT000-BU_GROUP   = C_BU_GROUP.
  LV_BUT000-BU_SORT1   = 'integration test'(004).
  LV_BUT000-NAME_LAST  = 'Integration tests'(005).
  LV_BUT000-LANGU_CORR = SY-LANGU.
  LV_BUT000-XSEXF      = ABAP_TRUE.
  LV_BUT000-VALID_FROM = SY-DATUM.
  LV_BUT000-VALID_TO   = 31122099.

  LS_CU_BP_CREATION-BP_ROLE    = /DBE/CL_CU_BUSINESS_PARTNER=>CV_ROLE_CUSTOMER.
  LS_CU_BP_CREATION-BP_REF     = LS_KNA1-KUNNR.
  LS_CU_BP_CREATION-BP_PARTNER = IV_PARTNER.
  LS_CU_BP_CREATION-VKORG      = '2151'.
  LS_CU_BP_CREATION-VTWEG      = 'Q3'. "c_vtweg.
  LS_CU_BP_CREATION-SPART      = 'PC'.
  LS_CU_BP_CREATION-WERKS      = '2151'.

  LS_ADDR1-CITY1      = 'do not use'(006).
  LS_ADDR1-POST_CODE1 = '11111'.
  LS_ADDR1-COUNTRY    = 'EN'.
  LS_ADDR1-SORT1      = 'don not use'(007).
  LS_ADDR1-LANGU      = 'EN'.

  CALL METHOD LO_PARTNER->BUPA_CREATE_FROM_DATA
    EXPORTING
      IV_BPCTGRY        = LV_BU_TYPE
      IV_BPROLE         = /DBE/CL_CU_BUSINESS_PARTNER=>CV_ROLE_CUSTOMER
      IV_BPREF          = IV_PARTNER
      IS_BUT000         = LV_BUT000
      IS_ADDRVAL        = LS_ADDR1
      IS_BP001          = IS_BP001
      IT_BUT020         = LT_BUT020
      IT_BUT021         = LT_BUT021
      IT_BUT021_FS      = LT_BUT021_FS
      IT_ADDR2          = LT_ADR2
      IT_ADDR3          = LT_ADR3
      IT_ADDR4          = LT_ADR4
      IT_ADDR5          = LT_ADR5
      IT_ADDR6          = LT_ADR6
      IT_ADTEL          = LT_ADTEL
      IT_ADFAX          = LT_ADFAX
      IT_ADTTX          = LT_ADTTX
      IT_ADTLX          = LT_ADTLX
      IT_ADSMTP         = LT_ADSMTP
      IS_CU_BP_CREATION = LS_CU_BP_CREATION
    IMPORTING
      ET_RETURN         = LT_RETURN.

  LS_KNA1-KUNNR = IV_PARTNER.
  LS_KNA1-KTOKD = 'KUNA'.
  LS_KNA1-LAND1 = 'DE'.
  LS_KNA1-NAME1 = 'do not use'(008).
  LS_KNA1-SPRAS = SY-LANGU.

  LS_KNB1-KUNNR = LS_KNA1-KUNNR.
  LS_KNB1-BUKRS = '0001'.
  LS_KNB1-AKONT = '140010'.

  LS_KNVV-KUNNR = LS_KNA1-KUNNR.
  LS_KNVV-VKORG = '2151'.
  LS_KNVV-VTWEG = 'Q3'.
  LS_KNVV-SPART = 'PC'.
  LS_KNVV-VSBED = '01'.
  LS_KNVV-BZIRK = '000001'.
  LS_KNVV-KONDA = '01'.
  LS_KNVV-KALKS = '1'.
  LS_KNVV-WAERS = 'EUR'.
  LS_KNVV-ZTERM = IV_ZTERM.

*  ls_bapiaddr1-addr_no = .
  LS_BAPIADDR1-NAME       = 'Z-Donotuse1'(009).
  LS_BAPIADDR1-CITY       = 'Z-Donotuse1'(010).
  LS_BAPIADDR1-POSTL_COD1 = '11111'.
  LS_BAPIADDR1-COUNTRY    = 'EN'.
  LS_BAPIADDR1-SORT1      = 'do not use'(012).
  LS_BAPIADDR1-LANGU      = 'EN'.

  APPEND INITIAL LINE TO LT_FKNVI ASSIGNING <LS_FKNVI>.
  <LS_FKNVI>-KUNNR = LS_KNA1-KUNNR.
  <LS_FKNVI>-ALAND = 'EN'.
  <LS_FKNVI>-TATYP = 'MWST'.
  <LS_FKNVI>-TAXKD = '0'.
  <LS_FKNVI>-KZ    = 'I'.

  " create reference customer
  CALL FUNCTION 'SD_CUSTOMER_MAINTAIN_ALL'
    EXPORTING
      I_KNA1                 = LS_KNA1
      I_KNB1                 = LS_KNB1
      I_KNVV                 = LS_KNVV
      I_BAPIADDR1            = LS_BAPIADDR1
      I_KNB1_REFERENCE       = ' '
      I_CUSTOMER_IS_CONSUMER = ' '
    TABLES
      T_XKNVI                = LT_FKNVI
    EXCEPTIONS
      OTHERS                 = 1.
  IF SY-SUBRC <> 0.
    RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
  ELSE.
    CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
      EXPORTING
        WAIT = ABAP_TRUE.
  ENDIF.

* check if the customer role exists
  CALL FUNCTION 'BAPI_BUPA_ROLE_EXISTENCE_CHECK'
    EXPORTING
      BUSINESSPARTNER     = IV_PARTNER
      BUSINESSPARTNERROLE = /DBE/CL_CU_BUSINESS_PARTNER=>CV_ROLE_FICUSTOMER
    TABLES
      RETURN              = LT_RETURN.

  CHECK LT_RETURN IS NOT INITIAL.

  LS_CU_BP_CREATION-BP_ROLE = /DBE/CL_CU_BUSINESS_PARTNER=>CV_ROLE_FICUSTOMER.

  CALL METHOD LO_PARTNER->BUPA_CREATE_FROM_DATA
    EXPORTING
      IV_BPCTGRY        = LV_BU_TYPE
      IV_BPROLE         = /DBE/CL_CU_BUSINESS_PARTNER=>CV_ROLE_FICUSTOMER
      IV_BPREF          = IV_PARTNER
      IS_BUT000         = LV_BUT000
      IS_ADDRVAL        = LS_ADDR1
      IS_BP001          = IS_BP001
      IT_BUT020         = LT_BUT020
      IT_BUT021         = LT_BUT021
      IT_BUT021_FS      = LT_BUT021_FS
      IT_ADDR2          = LT_ADR2
      IT_ADDR3          = LT_ADR3
      IT_ADDR4          = LT_ADR4
      IT_ADDR5          = LT_ADR5
      IT_ADDR6          = LT_ADR6
      IT_ADTEL          = LT_ADTEL
      IT_ADFAX          = LT_ADFAX
      IT_ADTTX          = LT_ADTTX
      IT_ADTLX          = LT_ADTLX
      IT_ADSMTP         = LT_ADSMTP
      IS_CU_BP_CREATION = LS_CU_BP_CREATION
    IMPORTING
      ET_RETURN         = LT_RETURN.

  READ TABLE LT_RETURN WITH KEY TYPE = 'E' INTO LS_RETURN.
  IF SY-SUBRC IS INITIAL.
    IF LS_RETURN-ID NE 'R1' AND ( LS_RETURN-NUMBER NE '286' OR LS_RETURN-NUMBER NE '201' ). "#EC BOOL_OK
      RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
    ENDIF.
  ENDIF.

ENDMETHOD.


METHOD PREPARE_VEHICLE.
*-> local declaration
  DATA lv_matnr         TYPE vlc_matnr.
  DATA lv_mcatalog      TYPE /dbe/mcatalog.
  DATA lv_spras         TYPE spras.
  DATA lv_uname         TYPE xubname.
  DATA lv_count         TYPE c.
  DATA lv_category_id   TYPE /dbe/exts_category_id.
  DATA lv_error_msg     TYPE string.
  DATA lv_bustype       TYPE /dbe/bustype.
  DATA lv_spart         TYPE spart.
  DATA lv_mcodesd       TYPE /dbe/modcode_sale.
  DATA lv_vclass        TYPE /dbe/vd_vclass.
  DATA lv_vhvin         TYPE vlc_vhvin.
  DATA lv_vguid         TYPE vlc_guid.
  DATA lv_model_guid    TYPE /dbe/model_guid.

  DATA ls_vlcactdata_h_rfc         TYPE /dbe/vlcactdata_head_rfc.
  DATA lt_vlcactdata_i_rfc         TYPE /dbe/t_rfc_veh_vlcactdata_item.
  DATA ls_vlcactdata_i_rfc         TYPE /dbe/vlcactdata_item_rfc.
  DATA lt_iobj_data_single_com_rfc TYPE /dbe/t_rfc_veh_iobj_single_com.
  DATA ls_iobj_data_single_com_rfc TYPE /dbe/s_rfc_veh_iobj_single_com.
  DATA lt_vlcadddata_rfc           TYPE /dbe/t_rfc_veh_vlcadddata_item.
  DATA ls_vlcadddata_rfc           TYPE /dbe/vlcadddata_item_rfc.
  DATA lt_vguid                    TYPE /dbe/t_rfc_veh_vguid_created.
  DATA lt_category_id              TYPE /dbe/t_rfc_veh_category_id.
  DATA ls_category_id              TYPE /dbe/s_rfc_veh_category_id.
  DATA lt_ltext                    TYPE /dbe/t_rfc_veh_ltext.
  DATA lt_ltext_opt                TYPE /dbe/t_rfc_veh_ltext.
  DATA lt_ioptiont                 TYPE /dbe/t_rfc_veh_ioptiont.
  DATA lt_ioption                  TYPE /dbe/t_rfc_veh_ioption.
  DATA lt_ipartner                 TYPE /dbe/t_rfc_veh_ipartner.
  DATA lt_ireghist                 TYPE /dbe/t_rfc_veh_ireghist.
  DATA lt_isint                    TYPE /dbe/t_rfc_veh_isint.
  DATA lt_iwty                     TYPE /dbe/t_rfc_veh_iwty.
  DATA lt_ikeys                    TYPE /dbe/t_rfc_veh_ikeys.
  DATA lt_ircl                     TYPE /dbe/t_rfc_veh_ircl.
  DATA lt_imodelt                  TYPE /dbe/t_rfc_veh_imodelt.
  DATA ls_imodelt                  TYPE /dbe/s_rfc_veh_imodelt.
  DATA lt_extension_in             TYPE /dbe/t_rfc_veh_extension_in.
  DATA ls_t001w                    TYPE t001w.
  DATA ls_category_id_det_com      TYPE /dbe/v_category_id_det_com.
  DATA ls_category_id_det_data     TYPE /dbe/v_category_id_det_data.
  DATA lt_bapiret2                 TYPE /dbe/t_rfc_veh_bapiret.

*************************************************************************


  ls_vlcactdata_h_rfc = is_vlcactdata_h_rfc.
  lt_vlcactdata_i_rfc = it_vlcactdata_i_rfc[].

  IF iv_spart IS NOT INITIAL.                        "Division
    lv_spart = iv_spart.
  ELSE.
    lv_spart = c_spart.
  ENDIF.

  IF is_model-mcatalog IS NOT INITIAL.               "Model Catalog
    lv_mcatalog = is_model-mcatalog.
  ENDIF.

  IF is_model-mcodesd IS NOT INITIAL.                "Model Sales Code
    lv_mcodesd = is_model-mcodesd.
  ENDIF.

  IF is_model-matnr IS NOT INITIAL.                  "Model Sales Code
    lv_matnr = is_model-matnr.
  ENDIF.

  IF is_model-vclass IS NOT INITIAL.                 "Model Sales Code
    lv_vclass = is_model-vclass.
  ENDIF.

  IF is_model-model_guid IS NOT INITIAL.             "Vehicle Model GUID
    lv_model_guid = is_model-model_guid.
  ENDIF.

  IF iv_vhvin IS NOT INITIAL.                        "Vehicle Identification Number
    lv_vhvin = iv_vhvin.
  ELSE.
    lv_vhvin = is_vlcactdata_h_rfc-vhvin.
  ENDIF.

  IF ls_vlcactdata_h_rfc-/dbe/bustype IS NOT INITIAL. "Business Transaction Type
    lv_bustype = is_vlcactdata_h_rfc-/dbe/bustype.
  ELSE.
    lv_bustype = c_bustype.
  ENDIF.

  IF lv_spras IS INITIAL.
*-> vehilce is not found without
*-> language in the buffer later on
    lv_spras = sy-langu.
  ENDIF.

*-> minimum of parameters must be filled
  IF lv_spart      IS INITIAL
  OR lv_mcatalog   IS INITIAL
  OR lv_mcodesd    IS INITIAL
  OR lv_matnr      IS INITIAL
  OR lv_vclass     IS INITIAL
  OR lv_model_guid IS INITIAL
  OR lv_vhvin      IS INITIAL
  OR lv_bustype    IS INITIAL
  OR lv_spras      IS INITIAL.
    RETURN.
  ENDIF.

*-> get plant data
  CALL FUNCTION 'T001W_SINGLE_READ'
    EXPORTING
      t001w_werks = c_plant
    IMPORTING
      wt001w      = ls_t001w
    EXCEPTIONS
      not_found   = 1
      OTHERS      = 2.
  IF sy-subrc = 0.
    ls_category_id_det_com-/dbe/spart = lv_spart.
    ls_category_id_det_com-vclass     = lv_vclass.
    ls_category_id_det_com-country    = ls_t001w-land1.
  ENDIF.

*-> execute lean condition technique
  CALL METHOD /dbe/cl_lc_access=>read
    EXPORTING
      i_usage = '/DBE/VEH_CATID'
      i_com   = ls_category_id_det_com
    IMPORTING
      e_data  = ls_category_id_det_data.
  lv_category_id = ls_category_id_det_data-category_id.

*-> fill header data for new vehicle
  ls_vlcactdata_h_rfc-matnr        = lv_matnr.
  ls_vlcactdata_h_rfc-/dbe/bustype = lv_bustype.
  ls_vlcactdata_h_rfc-werks        = c_plant.
  ls_vlcactdata_h_rfc-spart        = lv_spart.

*-> fill item data for new vehicle
  LOOP AT lt_vlcactdata_i_rfc INTO ls_vlcactdata_i_rfc.
    ADD 1 TO lv_count.
    IF ls_vlcactdata_i_rfc-vguid IS NOT INITIAL.
      lv_vguid = ls_vlcactdata_i_rfc-vguid.
    ELSE.
      CONCATENATE 'DUMMY' lv_count INTO lv_vguid.
      ls_vlcactdata_i_rfc-vguid = lv_vguid.
    ENDIF.

    IF ls_vlcactdata_i_rfc-matnr IS INITIAL.
      ls_vlcactdata_h_rfc-matnr = lv_matnr.
    ENDIF.

    IF ls_vlcactdata_i_rfc-/dbe/bustype IS INITIAL.
      ls_vlcactdata_i_rfc-/dbe/bustype = lv_bustype.
    ENDIF.

    IF ls_vlcactdata_i_rfc-ernam IS INITIAL.
      ls_vlcactdata_i_rfc-ernam = sy-uname.
    ENDIF.

    IF ls_vlcactdata_i_rfc-vhvin IS INITIAL.
      ls_vlcactdata_i_rfc-vhvin = lv_vhvin.
    ENDIF.
    MODIFY lt_vlcactdata_i_rfc FROM ls_vlcactdata_i_rfc INDEX lv_count.

    CLEAR ls_iobj_data_single_com_rfc.
    ls_iobj_data_single_com_rfc-mcodesd = lv_mcodesd.
    ls_iobj_data_single_com_rfc-mcodecs = lv_mcodesd.
    ls_iobj_data_single_com_rfc-modguid = lv_model_guid.
    ls_iobj_data_single_com_rfc-vguid   = lv_vguid.
    ls_iobj_data_single_com_rfc-vclass  = lv_vclass.
    INSERT ls_iobj_data_single_com_rfc INTO TABLE lt_iobj_data_single_com_rfc.

    CLEAR ls_vlcadddata_rfc.
    ls_vlcadddata_rfc-vguid = lv_vguid.
    INSERT ls_vlcadddata_rfc INTO TABLE lt_vlcadddata_rfc.

    CLEAR ls_imodelt.
    ls_imodelt-guid   = lv_vguid.
    ls_imodelt-client = sy-mandt.
    ls_imodelt-langu  = lv_spras.
    INSERT ls_imodelt INTO TABLE lt_imodelt.

    CLEAR ls_category_id.
    ls_category_id-guid        = lv_vguid.
    ls_category_id-category_id = lv_category_id.
    INSERT ls_category_id INTO TABLE lt_category_id.
  ENDLOOP.

*-> create vehicle
  CALL FUNCTION '/DBE/VM20_RFC_MULTI_CREATE'
    EXPORTING
      is_vlcactdata_h_rfc         = ls_vlcactdata_h_rfc
      it_vlcactdata_i_rfc         = lt_vlcactdata_i_rfc
      it_category_id              = lt_category_id
      it_iobj_data_single_com_rfc = lt_iobj_data_single_com_rfc
      it_ltext                    = lt_ltext
      it_ltext_opt                = lt_ltext_opt
      it_vlcadddata_rfc           = lt_vlcadddata_rfc
      it_ioptiont                 = it_ioptiont
      it_ioption                  = it_ioption
      it_ipartner                 = lt_ipartner
      it_ireghist                 = lt_ireghist
      it_isint                    = lt_isint
      it_iwty                     = lt_iwty
      it_ikeys                    = lt_ikeys
      it_ircl                     = lt_ircl
      it_imodelt                  = lt_imodelt
      it_extension_in             = lt_extension_in
      iv_testrun                  = abap_false
    IMPORTING
      et_vguid                    = lt_vguid
      et_return                   = lt_bapiret2.

  IF lt_bapiret2[] IS INITIAL.
*-> save vehicle on database
    CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'.
  ELSE.
*-> error occurred
    READ TABLE lt_bapiret2 WITH KEY type = 'E' TRANSPORTING NO FIELDS.
    IF sy-subrc = 0.
      CONCATENATE 'Vehicle with VIN'(017) lv_vhvin 'could not be created'(018) INTO lv_error_msg SEPARATED BY space.
      cl_abap_unit_assert=>fail( msg = lv_error_msg ).
    ENDIF.
  ENDIF.

*-> check, if vehicle guid is available
  IF lt_vguid[] IS INITIAL.
    CONCATENATE 'Vehicle with VIN'(019) lv_vhvin 'could not be created'(020) INTO lv_error_msg SEPARATED BY space.
    cl_abap_unit_assert=>fail( msg = lv_error_msg ).
  ENDIF.

  et_vguid[] = lt_vguid[].
ENDMETHOD.


METHOD PREPARE_VEHICLE_QACU.
*-> local declaration
  DATA lv_error_msg TYPE string.

  DATA ls_vlcactdata_head TYPE vlcactdata_head_s.
  DATA ls_vlcactdata_item TYPE vlcactdata_item_s.
  DATA lt_return          TYPE bapireturn_t.

************************************************************************

  ls_vlcactdata_head = is_vlcactdata_head.
  ls_vlcactdata_item = is_vlcactdata_item.

  IF ls_vlcactdata_head-kunnr IS INITIAL.
    RETURN.
  ENDIF.

  IF ls_vlcactdata_head-/dbe/vkorg IS INITIAL.
    ls_vlcactdata_head-/dbe/vkorg = c_vkorg.
  ENDIF.
  IF ls_vlcactdata_item-/dbe/vkorg IS INITIAL.
    ls_vlcactdata_item-/dbe/vkorg = c_vkorg.
  ENDIF.
  IF  ls_vlcactdata_head-/dbe/vtweg IS INITIAL.
    ls_vlcactdata_head-/dbe/vtweg = c_vtweg.
  ENDIF.
  IF ls_vlcactdata_item-/dbe/vtweg IS INITIAL.
    ls_vlcactdata_item-/dbe/vtweg = c_vtweg.
  ENDIF.

*-> set vehicle with customer assignment data
  CALL FUNCTION '/DBE/VM01_VEHICLE_SET'
    EXPORTING
      iv_action          = 'QACU'
      is_vlcactdata_head = ls_vlcactdata_head
      is_vlcactdata_item = ls_vlcactdata_item
    IMPORTING
      et_bapireturn      = lt_return
    EXCEPTIONS
      error_iobject      = 1
      error_badi         = 2
      error_vms          = 3
      OTHERS             = 4.
  IF sy-subrc = 0.
*-> save vehicle with customer assignment data
    CALL FUNCTION '/DBE/VM01_VEHICLE_SAVE'
      EXPORTING
        iv_action           = 'QACU'
        iv_dialogue_allowed = abap_false
      IMPORTING
*       EV_VGUID            =
        et_bapireturn       = lt_return
      EXCEPTIONS
        error_iobj_save     = 1
        error_vms_save      = 2
        error_vehicle_get   = 3
        error_vehicle_set   = 4
        error_badi          = 5
        OTHERS              = 6.
    IF sy-subrc = 0.
      COMMIT WORK AND WAIT.
    ENDIF.
  ENDIF.

  IF lt_return[] IS NOT INITIAL.
    READ TABLE lt_return WITH KEY type = 'E' TRANSPORTING NO FIELDS.
    IF sy-subrc = 0.
      CONCATENATE 'Customer'(024) ls_vlcactdata_head-kunnr 'could not be assigned to vehicle with VIN'(025) ls_vlcactdata_head-vhvin INTO lv_error_msg SEPARATED BY space.
      cl_abap_unit_assert=>fail( msg = lv_error_msg ).
    ENDIF.
  ENDIF.
ENDMETHOD.


METHOD PREPARE_VEHICLE_QGOR.
*-> local declaration
  DATA lv_error_msg TYPE string.

  DATA ls_vlcactdata_head TYPE vlcactdata_head_s.
  DATA ls_vlcactdata_item TYPE vlcactdata_item_s.
  DATA lt_return          TYPE bapireturn_t.

************************************************************************

  ls_vlcactdata_head = is_vlcactdata_head.
  ls_vlcactdata_item = is_vlcactdata_item.

  IF ls_vlcactdata_head-lgort IS INITIAL.
    ls_vlcactdata_head-lgort = c_lgort.
  ENDIF.
  IF ls_vlcactdata_head-bldat IS INITIAL.
    ls_vlcactdata_head-bldat = sy-datum.
  ENDIF.
  IF ls_vlcactdata_head-budat IS INITIAL.
    ls_vlcactdata_head-budat = sy-datum.
  ENDIF.

*-> set vehicle with goods receipt data
  CALL FUNCTION '/DBE/VM01_VEHICLE_SET'
    EXPORTING
      iv_action          = 'QGOR'
      is_vlcactdata_head = ls_vlcactdata_head
      is_vlcactdata_item = ls_vlcactdata_item
    IMPORTING
      et_bapireturn      = lt_return
    EXCEPTIONS
      error_iobject      = 1
      error_badi         = 2
      error_vms          = 3
      OTHERS             = 4.
  IF sy-subrc = 0.
*-> save vehicle with goods receipt data
    CALL FUNCTION '/DBE/VM01_VEHICLE_SAVE'
      EXPORTING
        iv_action           = 'QGOR'
        iv_dialogue_allowed = abap_false
      IMPORTING
        et_bapireturn       = lt_return
      EXCEPTIONS
        error_iobj_save     = 1
        error_vms_save      = 2
        error_vehicle_get   = 3
        error_vehicle_set   = 4
        error_badi          = 5
        OTHERS              = 6.
    IF sy-subrc = 0.
      COMMIT WORK AND WAIT.
    ENDIF.
  ENDIF.

  IF lt_return[] IS NOT INITIAL.
    READ TABLE lt_return WITH KEY type = 'E' TRANSPORTING NO FIELDS.
    IF sy-subrc = 0.
      CONCATENATE 'Goods receipt could not be created for vehicle with VIN'(028) ls_vlcactdata_head-vhvin INTO lv_error_msg SEPARATED BY space.
      cl_abap_unit_assert=>fail( msg = lv_error_msg ).
    ENDIF.
  ENDIF.
ENDMETHOD.


METHOD PREPARE_VEHICLE_QMOD.
*-> local declaration
  DATA lv_error_msg TYPE string.

  DATA ls_vlcactdata_head TYPE vlcactdata_head_s.
  DATA ls_vlcactdata_item TYPE vlcactdata_item_s.
  DATA lt_return          TYPE bapireturn_t.

************************************************************************

  ls_vlcactdata_head = is_vlcactdata_head.
  ls_vlcactdata_item = is_vlcactdata_item.

  IF ls_vlcactdata_head-kunnr IS INITIAL.
    RETURN.
  ENDIF.

  IF ls_vlcactdata_head-/dbe/vkorg IS INITIAL.
    ls_vlcactdata_head-/dbe/vkorg = c_vkorg.
  ENDIF.
  IF ls_vlcactdata_item-/dbe/vkorg IS INITIAL.
    ls_vlcactdata_item-/dbe/vkorg = c_vkorg.
  ENDIF.
  IF  ls_vlcactdata_head-/dbe/vtweg IS INITIAL.
    ls_vlcactdata_head-/dbe/vtweg = c_vtweg.
  ENDIF.
  IF ls_vlcactdata_item-/dbe/vtweg IS INITIAL.
    ls_vlcactdata_item-/dbe/vtweg = c_vtweg.
  ENDIF.


*-> set vehicle with customer assignment data
  CALL FUNCTION '/DBE/VM01_VEHICLE_SET'
    EXPORTING
      iv_action               = 'QMOD'
      is_vlcactdata_head      = ls_vlcactdata_head
      is_vlcactdata_item      = ls_vlcactdata_item
      is_iobj_data_single_com = is_iobj_data_single_com
    IMPORTING
      et_bapireturn           = lt_return
    EXCEPTIONS
      error_iobject           = 1
      error_badi              = 2
      error_vms               = 3
      OTHERS                  = 4.
  IF sy-subrc = 0.
*-> save vehicle with customer assignment data
    CALL FUNCTION '/DBE/VM01_VEHICLE_SAVE'
      EXPORTING
        iv_action           = 'QMOD'
        iv_dialogue_allowed = abap_false
      IMPORTING
*       EV_VGUID            =
        et_bapireturn       = lt_return
      EXCEPTIONS
        error_iobj_save     = 1
        error_vms_save      = 2
        error_vehicle_get   = 3
        error_vehicle_set   = 4
        error_badi          = 5
        OTHERS              = 6.
    IF sy-subrc = 0.
      COMMIT WORK AND WAIT.
    ENDIF.
  ENDIF.

  IF lt_return[] IS NOT INITIAL.
    READ TABLE lt_return WITH KEY type = 'E' TRANSPORTING NO FIELDS.
    IF sy-subrc = 0.
      CONCATENATE 'Customer'(034) ls_vlcactdata_head-kunnr 'could not be assigned to vehicle with VIN'(035) ls_vlcactdata_head-vhvin INTO lv_error_msg SEPARATED BY space.
      cl_abap_unit_assert=>fail( msg = lv_error_msg ).
    ENDIF.
  ENDIF.
ENDMETHOD.


METHOD PREPARE_VEHICLE_QORD.
*-> local declaration
  DATA lv_error_msg TYPE string.

  DATA ls_vlcactdata_head TYPE vlcactdata_head_s.
  DATA ls_vlcactdata_item TYPE vlcactdata_item_s.
  DATA lt_return          TYPE bapireturn_t.

************************************************************************

  ls_vlcactdata_head = is_vlcactdata_head.
  ls_vlcactdata_item = is_vlcactdata_item.

  IF ls_vlcactdata_head-bsart IS INITIAL.
    ls_vlcactdata_head-bsart = c_bsart.
  ENDIF.

  IF ls_vlcactdata_head-bstyp IS INITIAL.
    ls_vlcactdata_head-bstyp = c_bstyp.
  ENDIF.

  IF ls_vlcactdata_head-ekorg IS INITIAL.
    ls_vlcactdata_head-ekorg = c_ekorg.
  ENDIF.

  IF ls_vlcactdata_head-ekgrp IS INITIAL.
    ls_vlcactdata_head-ekgrp = c_ekgrp.
  ENDIF.

  IF ls_vlcactdata_head-comp_code IS INITIAL.
    ls_vlcactdata_head-comp_code = c_bukrs.
  ENDIF.

  IF  ls_vlcactdata_head-eindt IS INITIAL.
    ls_vlcactdata_head-eindt = sy-datum.
  ENDIF.


*-> set vehicle with purchase order data
  CALL FUNCTION '/DBE/VM01_VEHICLE_SET'
    EXPORTING
      iv_action          = 'QORD'
      is_vlcactdata_head = ls_vlcactdata_head
      is_vlcactdata_item = ls_vlcactdata_item
    IMPORTING
      et_bapireturn      = lt_return
    EXCEPTIONS
      error_iobject      = 1
      error_badi         = 2
      error_vms          = 3
      OTHERS             = 4.
  IF sy-subrc = 0.
*-> save vehicle with purchase order data
    CALL FUNCTION '/DBE/VM01_VEHICLE_SAVE'
      EXPORTING
        iv_action           = 'QORD'
        iv_dialogue_allowed = abap_false
      IMPORTING
        et_bapireturn       = lt_return
      EXCEPTIONS
        error_iobj_save     = 1
        error_vms_save      = 2
        error_vehicle_get   = 3
        error_vehicle_set   = 4
        error_badi          = 5
        OTHERS              = 6.
    IF sy-subrc = 0.
      COMMIT WORK AND WAIT.
    ENDIF.
  ENDIF.

  IF lt_return[] IS NOT INITIAL.
    READ TABLE lt_return WITH KEY type = 'E' TRANSPORTING NO FIELDS.
    IF sy-subrc = 0.
      CONCATENATE 'Purchase order could not be created for vehicle with VIN'(026) ls_vlcactdata_head-vhvin INTO lv_error_msg SEPARATED BY space.
      cl_abap_unit_assert=>fail( msg = lv_error_msg ).
    ENDIF.
  ENDIF.
ENDMETHOD.


METHOD SAVE_ORDER.
*-> local declaration
  DATA lt_return TYPE bapiret2_t.

*************************************************************************

  TRY.
      CALL METHOD /DBE/cl_order_engine=>run
        EXPORTING
          iv_event      = /DBE/cl_order_engine=>c_ord_save
          io_ord_object = io_order.

    CATCH /DBE/cx_oe_nothing_selected /DBE/cx_oe_user_abort /DBE/cx_oe_event_denied /DBE/cx_oe_action_error /DBE/cx_oe_internal_error.
      lt_return = io_order->bal_export( ).
      RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDTRY.
ENDMETHOD.


METHOD SELECT_ITEM.
*-> local declaration
  DATA lv_msg_text.                                         "#EC NEEDED
  DATA lv_tabix TYPE sy-tabix.

*************************************************************************

  IF iv_reset_slctd = abap_true.
    io_order->int_slctd_reset_object( ).
    io_order->ext_slctd_reset_object( ).
  ENDIF.

  REFRESH io_order->mt_item_detail.
  READ TABLE io_order->mt_vbap_com TRANSPORTING NO FIELDS
                       WITH KEY posnr = iv_posnr BINARY SEARCH.
  IF sy-subrc <> 0.
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDIF.

  lv_tabix = sy-tabix.
  io_order->int_slctd_set( EXPORTING iv_index = lv_tabix iv_tabname = 'MT_VBAP_COM'
                           EXCEPTIONS parameter_error = 1 OTHERS = 2 ).
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4 INTO lv_msg_text.
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDIF.

  io_order->ext_slctd_set( EXPORTING iv_index = lv_tabix iv_tabname = 'MT_VBAP_COM'
                           EXCEPTIONS parameter_error = 1 OTHERS = 2 ).
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4 INTO lv_msg_text.
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDIF.
ENDMETHOD.


METHOD SELECT_SPLIT_HEADER_JOB.
*-> local declaration
  DATA lv_msg_text.                                         "#EC NEEDED
  DATA lv_splhdr_tabix TYPE sy-tabix.
  DATA lv_split_tabix TYPE sy-tabix.
  DATA lv_job_tabix TYPE sy-tabix.
  DATA lv_jobnr TYPE /DBE/jobnr.

  DATA ls_splhdr_com TYPE /DBE/splhdr_com.
  DATA ls_split_com  TYPE /DBE/split_com.
  DATA ls_vbap_com   TYPE /DBE/vbap_com.
  DATA ls_job_com    TYPE /DBE/job_com.

*************************************************************************

  IF iv_reset_slctd = abap_true.
    io_order->int_slctd_reset_object( ).
    io_order->ext_slctd_reset_object( ).
  ENDIF.

  REFRESH io_order->mt_splhdr_detail.
  REFRESH io_order->mt_split_detail.
  REFRESH io_order->mt_job_detail.

  READ TABLE io_order->mt_splhdr_com INTO ls_splhdr_com
                       WITH KEY splnr = iv_splnr BINARY SEARCH.
  IF sy-subrc <> 0.
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error .
  ENDIF.

  lv_splhdr_tabix = sy-tabix.
  io_order->int_slctd_set( EXPORTING iv_index = lv_splhdr_tabix iv_tabname = 'MT_SPLHDR_COM'
                           EXCEPTIONS parameter_error = 1 OTHERS = 2 ).
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4 INTO lv_msg_text.
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error .
  ENDIF.

  io_order->ext_slctd_set( EXPORTING iv_index = lv_splhdr_tabix iv_tabname = 'MT_SPLHDR_COM'
                           EXCEPTIONS parameter_error = 1 OTHERS = 2 ).
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4 INTO lv_msg_text.
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ENDIF.

  LOOP AT io_order->mt_split_com INTO ls_split_com
                    WHERE splnr = ls_splhdr_com-splnr.
    CLEAR lv_split_tabix.
    lv_split_tabix = sy-tabix.
    READ TABLE io_order->mt_vbap_com INTO ls_vbap_com
                         WITH KEY posnr = ls_split_com-posnr BINARY SEARCH.
    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error .
    ENDIF.

    IF iv_jobnr IS NOT INITIAL.
*->   partially billing should be executed
      lv_jobnr = iv_jobnr.
    ELSE.
*->   totally billing should be executed
      lv_jobnr = ls_vbap_com-jobs.
    ENDIF.
    IF lv_jobnr <> ls_vbap_com-jobs.
      CONTINUE.
    ENDIF.
    me->select_item( io_order = io_order iv_posnr = ls_vbap_com-posnr iv_reset_slctd = ' ' ).

    READ TABLE io_order->mt_job_com INTO ls_job_com
                         WITH KEY jobnr = lv_jobnr BINARY SEARCH.
    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error .
    ENDIF.

    CLEAR lv_job_tabix.
    lv_job_tabix = sy-tabix.
    io_order->int_slctd_set( EXPORTING iv_index = lv_job_tabix iv_tabname = 'MT_JOB_COM'
                             EXCEPTIONS parameter_error = 1 OTHERS = 2 ).
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4 INTO lv_msg_text.
      RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error .
    ELSE.
      io_order->int_slctd_set( EXPORTING iv_index = lv_split_tabix iv_tabname = 'MT_SPLIT_COM'
                               EXCEPTIONS parameter_error = 1 OTHERS = 2 ).
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4 INTO lv_msg_text.
        RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error .
      ENDIF.
    ENDIF.

    io_order->ext_slctd_set( EXPORTING iv_index = lv_job_tabix iv_tabname = 'MT_JOB_COM'
                             EXCEPTIONS parameter_error = 1 OTHERS = 2 ).
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4 INTO lv_msg_text.
      RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
    ELSE.
      io_order->ext_slctd_set( EXPORTING iv_index = lv_split_tabix iv_tabname = 'MT_SPLIT_COM'
                           EXCEPTIONS parameter_error = 1 OTHERS = 2 ).
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4 INTO lv_msg_text.
        RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
      ENDIF.
    ENDIF.
  ENDLOOP.
ENDMETHOD.


METHOD UPDATE_MATERIAL.
* updates material to maintain core/ used or exchange part data.

  DATA:  lt_mara_ueb TYPE TABLE OF mara_ueb,
         ls_mara_ueb TYPE mara_ueb,
         lt_merrdat  TYPE TABLE OF merrdat.


  CLEAR ls_mara_ueb.

  MOVE iv_material TO ls_mara_ueb-matnr.
  ls_mara_ueb-mandt = sy-mandt.
  MOVE iv_part_type TO ls_mara_ueb-/DBE/part_type.
*  IF iv_used_part IS NOT INITIAL.
  MOVE iv_used_part TO ls_mara_ueb-/DBE/used_part.
*  ENDIF.
  ls_mara_ueb-tranc = '0000000001'.
  ls_mara_ueb-tcode = 'MM02'.
  APPEND ls_mara_ueb TO lt_mara_ueb.

  CALL FUNCTION 'MATERIAL_MAINTAIN_DARK' "#EC CI_USAGE_OK[2438006]
    EXPORTING
*     FLAG_MUSS_PRUEFEN               = 'X'
*     SPERRMODUS                      = 'E'
*     MAX_ERRORS                      = 0
      p_kz_no_warn                    = 'N'
      kz_prf                          = ' '
*     KZ_VERW                         = 'X'
*      KZ_AEND                         = 'X'
*     KZ_DISPO                        = 'X'
*     KZ_TEST                         = ' '
     no_database_update              = ' '
*     CALL_MODE                       = ' '
*     CALL_MODE2                      = ' '
*     USER                            = SY-UNAME
*     SUPPRESS_ARRAY_READ             = ' '
*     FLG_MASS                        = ' '
*     IV_CHANGE_DOC_TCODE             = ' '
*     DONT_PROCESS_HEADERS            =
*   IMPORTING
*     MATNR_LAST                      =
*     NUMBER_ERRORS_TRANSACTION       =
    TABLES
      amara_ueb                       = lt_mara_ueb
      amerrdat                        = lt_merrdat
   EXCEPTIONS
     kstatus_empty                   = 1
     tkstatus_empty                  = 2
     t130m_error                     = 3
     internal_error                  = 4
     too_many_errors                 = 5
     update_error                    = 6
     error_propagate_header          = 7
     OTHERS                          = 8
            .

  IF sy-subrc <> 0.
    RAISE EXCEPTION TYPE /DBE/cx_oe_internal_error.
  ELSE.
    CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
      EXPORTING
        wait = abap_true.
  ENDIF.

ENDMETHOD.
ENDCLASS.
