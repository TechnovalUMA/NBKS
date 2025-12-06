class ZCL_WTY_PROCESS_I02 definition
  public
  final
  create public .

public section.

  types:
    BEGIN OF ty_tab,
        line TYPE string,
      END OF ty_tab .
  types:
    ty_t_tab  TYPE TABLE OF ty_tab .
  types TY_FORMAT type ZWTY_I02_FORMAT .
  types:
    ty_t_format TYPE TABLE OF ty_format .
  types:
    ty_t_i02_rtyp_01 TYPE TABLE OF zwty_i02_rtyp_01 .
  types:
    ty_t_i02_rtyp_10 TYPE TABLE OF zwty_i02_rtyp_10 .
  types:
    ty_t_i02_rtyp_20 TYPE TABLE OF zwty_i02_rtyp_20 .
  types:
    ty_t_i02_rtyp_22 TYPE TABLE OF zwty_i02_rtyp_22 .
  types:
    ty_t_i02_rtyp_28 TYPE TABLE OF zwty_i02_rtyp_28 .
  types:
    ty_t_i02_rtyp_50 TYPE TABLE OF zwty_i02_rtyp_50 .
  types:
    ty_t_i02_rtyp_60 TYPE TABLE OF zwty_i02_rtyp_60 .
  types:
    ty_t_i02_prc_log TYPE TABLE OF zwty_i02_prc_log .

  data MT_FORMAT type TY_T_FORMAT .
  constants:
    BEGIN OF gc_icon,
        green  TYPE char10 VALUE '@08@',
        yellow TYPE char10 VALUE '@09@',
        red    TYPE char10 VALUE '@0A@',
      END OF gc_icon .
  data MV_COUNTRY type CHAR5 .
  data MV_DEALER type CHAR5 .
  data GT_PRC_LOG type TY_T_I02_PRC_LOG .
  data MV_DATE type DATUM .
  data MV_TIME type UZEIT .
  data GT_I02_PRC_LOG type TY_T_I02_PRC_LOG .
  constants:
    BEGIN OF gc_status ,
        error   TYPE char1 VALUE 'E',
        success TYPE char1 VALUE 'S',
        warning TYPE char1 VALUE 'W',
      END OF gc_status .
  data GV_COUNTER type NUMC5 .

  methods CONSTRUCTOR .
  methods M_PROCESS_FILE
    importing
      !IV_FILE type STRING
      !IT_TAB type TY_T_TAB .
  methods M_PREPARE_FILE_PARAMS
    importing
      !IV_FILE type STRING
    exporting
      !ES_FILE type ZWTY_I02_FILES .
  methods M_READ_ORDER
    importing
      !IV_VBELN type /DBE/VBELN_VA
    exporting
      !EO_ORDER type ref to /DBE/CL_ORDER .
  methods M_READ_CLAIM
    importing
      !IV_BUFFER_READ type C default PWTY_FALSE
      !IV_LOCK_FLG type C default PWTY_FALSE
      !IV_WITH_PARTNER type C default PWTY_FALSE
      !IV_WITH_LONG_TEXTS type C default PWTY_FALSE
      !IV_WITH_CUSTOMIZING type C default PWTY_FALSE
      !IV_WITH_NODE_TEXT type C default PWTY_TRUE
      !IV_WITH_MESS_LOG type C default PWTY_FALSE
      !IV_WITH_PRICING type C default PWTY_TRUE
      !IV_WITH_BADI type C default PWTY_TRUE
      !IV_CLMNO type WTY_CLMNO optional
      !IV_PNGUID type WTY_PNGUID optional
    exporting
      !ET_PNWTYH type WTY_PNWTYH_DIA_TAB
      !ET_PNWTYV type WTY_PNWTYV_DIA_TAB
      !ET_PVWTY type WTY_PVWTY_DIA_TAB
      !ET_PRWTY type PRWTY_TAB
      !ET_PARTNER type WTY_PARTNER_BUFFER_TAB
      !ET_TEXT_LINES type TLINETAB
      !ET_TEXTS type WTY_TEXTS_TAB
      !ET_CWTY001T type CWTY001T_TAB
      !ET_CWTY003T type CWTY003T_TAB
      !ET_CWTY001 type CWTY001_TAB
      !ET_CWTYA05 type CWTYA05_TAB
      !ET_CWTYA05T type CWTYA05T_TAB
      !EV_ERROR type XFELD .
  methods M_READ_CLAIM_BUFFER
    importing
      !IV_WITH_PARTNER type C default PWTY_FALSE
      !IV_WITH_LONG_TEXTS type C default PWTY_FALSE
      !IV_HEADER_GUID type WTY_PNGUID optional
      !IV_CLMNO type WTY_CLMNO optional
    exporting
      !ES_PNWTYH_DIA type WTY_PNWTYH_DIA
      !ET_PNWTYV_DIA type WTY_PNWTYV_DIA_TAB
      !ET_PVWTY_DIA type WTY_PVWTY_DIA_TAB
      !ET_PRWTY type PRWTY_TAB
      !ET_PARTNER type WTY_PARTNER_BUFFER_TAB
      !ET_TEXTS type WTY_TEXTS_TAB
      !ET_COUNTER type WTY_RIFLTCOUN_TAB
      !ET_WTYV_IMRG_DIA type WTYV_IMRG_DIA_TAB
      !ET_COUNTER_VERS type PWTY_VERS_RIFLTCOUN_TAB
      !ET_WTY_PARTNER type WTY_PARTNER_T
      !EV_ERROR type XFELD .
  methods M_PREPARE_TEXTS
    importing
      !IT_I02_RTYP_22 type TY_T_I02_RTYP_22
      !IT_I02_RTYP_28 type TY_T_I02_RTYP_28
      !IS_PNWTYH_DIA type WTY_PNWTYH_DIA
      !IT_PNWTYV_DIA type WTY_PNWTYV_DIA_TAB
      !IT_PVWTY_DIA type WTY_PVWTY_DIA_TAB
    exporting
      !ET_TEXTS type WTY_TEXTS_TAB .
  methods M_SAVE_CLAIM
    importing
      !IV_HEADER_GUID type WTY_PNGUID optional
    exporting
      !EV_ERROR type XFELD .
  methods M_CLAIM_MAINTAIN
    importing
      !IV_HEADER_GUID type WTY_GUID
      !IV_VERSION_GUID type WTY_GUID
      !IV_ITEM_GUID type WTY_GUID optional
      !IT_ITEM_GUID type WTY_GUIDLIST_TAB
      !IV_FCODE type SYUCOMM
      !IT_PNWTYH_DIA type WTY_PNWTYH_DIA_TAB
      !IT_PNWTYV_DIA type WTY_PNWTYV_DIA_TAB optional
      !IT_PVWTY_DIA type WTY_PVWTY_DIA_TAB optional
      !IT_PVWTY_VERSION_DIA type WTY_PVWTY_DIA_TAB optional
      !IV_STATUS_MODE type PWTY_GUI_STATUS-MODE optional
      !IT_TEXTS type WTY_TEXTS_TAB optional
      !IV_SPRAS type SYLANGU optional
      !IT_COUNTER type WTY_RIFLTCOUN_TAB optional
      !IT_WTYV_IMRG_DIA type WTYV_IMRG_DIA_TAB
      !IT_PRWTY type PRWTY_TAB optional
      !IT_WTY_PARTNER type WTY_PARTNER_T optional
    exporting
      !EV_CHANGE type FLAG
      !EV_CHANGE_CLAIM_DATA type FLAG
      value(ET_WTYV_IMRG_DIA_NEW) type WTYV_IMRG_DIA_TAB
      !EV_ERROR type XFELD .
  methods M_READ_CLAIMS_OF_ORDER
    importing
      !IV_VBELN type /DBE/VBELN_VA
    exporting
      !ET_WTYD_ORDER type /DBE/WTYD_ORDER_COM_TT
      !ET_PNWTYH type WTY_PNWTYH_DIA_TAB
      !ET_PNWTYV type WTY_PNWTYV_DIA_TAB
      !ET_PVWTY type WTY_PVWTY_DIA_TAB .
  methods M_GET_DATA_RTYP_RECS
    importing
      !IS_SUB type ZWTY_I02_TREE_CLAIM_S
    exporting
      !ET_I02_RTYP_01 type TY_T_I02_RTYP_01
      !ET_I02_RTYP_10 type TY_T_I02_RTYP_10
      !ET_I02_RTYP_20 type TY_T_I02_RTYP_20
      !ET_I02_RTYP_22 type TY_T_I02_RTYP_22
      !ET_I02_RTYP_28 type TY_T_I02_RTYP_28
      !ET_I02_RTYP_50 type TY_T_I02_RTYP_50
      !ET_I02_RTYP_60 type TY_T_I02_RTYP_60
      !ET_I02_PRC_LOG type TY_T_I02_PRC_LOG .
  methods M_PROCESS_ORDER
    changing
      !CS_SUB type ZWTY_I02_TREE_CLAIM_S .
  methods M_VALIDATE_DATA_RTYP_RECS
    importing
      !IS_SUB type ZWTY_I02_TREE_CLAIM_S
      !IT_I02_RTYP_01 type TY_T_I02_RTYP_01
      !IT_I02_RTYP_10 type TY_T_I02_RTYP_10
      !IT_I02_RTYP_20 type TY_T_I02_RTYP_20
      !IT_I02_RTYP_22 type TY_T_I02_RTYP_22
      !IT_I02_RTYP_28 type TY_T_I02_RTYP_28
      !IT_I02_RTYP_50 type TY_T_I02_RTYP_50
      !IT_I02_RTYP_60 type TY_T_I02_RTYP_60
    exporting
      !ET_I02_PRC_LOG type TY_T_I02_PRC_LOG .
  methods M_VALIDATE_DATA_RTYP_01
    importing
      !IS_SUB type ZWTY_I02_TREE_CLAIM_S
      !IT_I02_RTYP_01 type TY_T_I02_RTYP_01 .
  methods M_ADD_MESSAGE_TO_PRC_LOG
    importing
      !IS_I02_PRC_LOG type ZWTY_I02_PRC_LOG
      !IV_STATUS type CHAR1 default 'E' .
  methods M_VALIDATE_DATA_RTYP_10
    importing
      !IS_SUB type ZWTY_I02_TREE_CLAIM_S
      !IT_I02_RTYP_10 type TY_T_I02_RTYP_10 .
  methods M_VALIDATE_DATA_RTYP_20
    importing
      !IS_SUB type ZWTY_I02_TREE_CLAIM_S
      !IT_I02_RTYP_20 type TY_T_I02_RTYP_20 .
  methods M_VALIDATE_DATA_RTYP_22
    importing
      !IS_SUB type ZWTY_I02_TREE_CLAIM_S
      !IT_I02_RTYP_22 type TY_T_I02_RTYP_22 .
  methods M_VALIDATE_DATA_RTYP_50
    importing
      !IS_SUB type ZWTY_I02_TREE_CLAIM_S
      !IT_I02_RTYP_50 type TY_T_I02_RTYP_50 .
  methods M_VALIDATE_DATA_RTYP_60
    importing
      !IS_SUB type ZWTY_I02_TREE_CLAIM_S
      !IT_I02_RTYP_60 type TY_T_I02_RTYP_60 .
protected section.
private section.
ENDCLASS.



CLASS ZCL_WTY_PROCESS_I02 IMPLEMENTATION.


  METHOD constructor.

    SELECT * FROM zwty_i02_format INTO TABLE @mt_format.

    SELECT SINGLE low FROM tvarvc INTO :
        mv_country WHERE name = 'ZWTY_COUNTRY',
        mv_dealer WHERE name = 'ZWTY_DEALER'.

  ENDMETHOD.


  METHOD m_add_message_to_prc_log.

    gv_counter = gv_counter + 1.

    DATA(ls_i02_prc_log) = is_i02_prc_log.
    ls_i02_prc_log = VALUE #( base ls_i02_prc_log
                              run_date = mv_date
                              run_time = mv_time
                              counter  = gv_counter
                              status = iv_status
                             ).

    APPEND ls_i02_prc_log TO gt_i02_prc_log.

  ENDMETHOD.


  METHOD M_CLAIM_MAINTAIN.

    cl_ppeliwty_cntl=>claim_maintain(
      EXPORTING
        iv_header_guid         = iv_header_guid                 " Internal Identification for Warranty Header
        iv_version_guid        = iv_version_guid                 " Internal Identification for Warranty Version
        iv_item_guid           = iv_item_guid                 " GUID Warranty Item
        it_item_guid           = it_item_guid                 " Internal Identification for Warranty Item
        iv_fcode               = iv_fcode                 " Screens, Function Code That Triggered PAI
        it_pnwtyh_dia          = it_pnwtyh_dia                 " Dialog Table Header
        it_pnwtyv_dia          = it_pnwtyv_dia                 " Dialog Table Version
        it_pvwty_dia           = it_pvwty_dia                 " Dialog Table Item
        it_pvwty_version_dia   = it_pvwty_version_dia                 " Dialog Table Item
        iv_status_mode         = iv_status_mode                 " GUID Processing Mode
        it_texts               = it_texts                 " Table with Long Texts for Warranty Claim
        iv_spras               = iv_spras                 " SAP System, Current Language
        it_counter             = it_counter                 " TABLE TYPE FOR WTY_RIFLTCOUN
        it_wtyv_imrg_dia       = it_wtyv_imrg_dia                 " Table Type for PNWTYV_MRG_DYN
        it_prwty               = it_prwty                 " Table Type Warranty Claim (Relationship)
        it_wty_partner         = it_wty_partner                 " Table Type for WTY_PARTNER_TAB
      IMPORTING
        ev_change              = ev_change                 " Change After Action
        ev_change_claim_data   = ev_change_claim_data                 " Claim Fields Changed
        et_wtyv_imrg_dia_new   = et_wtyv_imrg_dia_new                 " Table Type for PNWTYV_MRG_DYN
      EXCEPTIONS
        authority_failed       = 1                " Authority Check Failed
        authority_force_failed = 2                " Authority Check Failed
        OTHERS                 = 3
    ).
    IF sy-subrc <> 0.
      ev_error = abap_true.
    ENDIF.

  ENDMETHOD.


  METHOD m_get_data_rtyp_recs.

    DATA(ls_sub) = is_sub.

    SELECT * FROM zwty_i02_rtyp_01
      INTO TABLE et_i02_rtyp_01
      WHERE file_uuid = ls_sub-file_uuid.

    SELECT * FROM zwty_i02_rtyp_10
      INTO TABLE et_i02_rtyp_10
      WHERE file_uuid = ls_sub-file_uuid
      AND dealno = ls_sub-dealno.

    SELECT * FROM zwty_i02_rtyp_20
      INTO TABLE et_i02_rtyp_20
      WHERE file_uuid = ls_sub-file_uuid
      AND dealno = ls_sub-dealno.

    SELECT * FROM zwty_i02_rtyp_22
      INTO TABLE et_i02_rtyp_22
      WHERE file_uuid = ls_sub-file_uuid
      AND dealno = ls_sub-dealno.

    SELECT * FROM zwty_i02_rtyp_28
      INTO TABLE et_i02_rtyp_28
      WHERE file_uuid = ls_sub-file_uuid
      AND dealno = ls_sub-dealno.

    SELECT * FROM zwty_i02_rtyp_50
      INTO TABLE et_i02_rtyp_50
      WHERE file_uuid = ls_sub-file_uuid
      AND dealno = ls_sub-dealno.

    SELECT * FROM zwty_i02_rtyp_60
      INTO TABLE et_i02_rtyp_60
      WHERE file_uuid = ls_sub-file_uuid
      AND dealno = ls_sub-dealno.

    SELECT * FROM zwty_i02_prc_log
      INTO TABLE et_i02_prc_log
      WHERE file_uuid = ls_sub-file_uuid
      AND dealno = ls_sub-dealno.

  ENDMETHOD.


  METHOD m_prepare_file_params.

    DATA :
      lv_file_name TYPE string,
      lv_file_path TYPE string,

      ls_file      TYPE zwty_i02_files.

    CALL FUNCTION 'SO_SPLIT_FILE_AND_PATH'
      EXPORTING
        full_name     = iv_file
      IMPORTING
        stripped_name = lv_file_name
        file_path     = lv_file_path
      EXCEPTIONS
        x_error       = 1
        OTHERS        = 2.
    IF sy-subrc <> 0.
* Implement suitable error handling here
    ENDIF.

    SPLIT lv_file_name AT '.' INTO DATA(lv_file_wo_extn) DATA(lv_extn).
    es_file = VALUE #(  file_uuid         = cl_system_uuid=>create_uuid_c22_static( )
                        file_name         = lv_file_name
                        file_format       = lv_extn
                        created_date      = sy-datum
                        created_time      = sy-uzeit
                        status            = 'S'
                      ).

  ENDMETHOD.


  METHOD m_prepare_texts.

    DATA :
      lt_text_lines TYPE wty_tline_tab,
      lt_tline      TYPE idmx_di_t_tline.

    LOOP AT it_i02_rtyp_22 INTO DATA(ls_rtyp_22).

      LOOP AT it_pvwty_dia INTO DATA(ls_pvwty_dia) WHERE z_seq_no = ls_rtyp_22-dseqno.
        CLEAR :
          lt_text_lines[].

        lt_text_lines = VALUE #( ( tdformat = '*'
                                   tdline = |{ ls_rtyp_22-rectyp }  { ls_rtyp_22-dseqno }  { ls_rtyp_22-lfdnum } { ls_rtyp_22-errcod }|
                                  )
                                ).

        CALL FUNCTION 'IDMX_DI_SPLIT_TEXT'
          EXPORTING
            iv_character_chain = CONV string( ls_rtyp_22-errtxt )
*           IV_LENGTH          = 132
          IMPORTING
            et_string_table    = lt_tline
          EXCEPTIONS
            error              = 1
            OTHERS             = 2.

        APPEND LINES OF lt_tline TO lt_text_lines.

        READ TABLE et_texts ASSIGNING FIELD-SYMBOL(<lfs_texts>)
                            WITH KEY pguid = ls_pvwty_dia-pvguid
                            spras = sy-langu.
        IF sy-subrc <> 0.
          et_texts = VALUE #( BASE et_texts
                            (
                              pguid = ls_pvwty_dia-pvguid
                              spras = sy-langu
                              text_lines = lt_text_lines
                            )
                           ).
        ELSE.
          APPEND LINES OF lt_text_lines TO <lfs_texts>-text_lines.
        ENDIF.

        CLEAR :
          lt_tline[],
          lt_text_lines[].

      ENDLOOP.

    ENDLOOP.

    LOOP AT it_i02_rtyp_28 INTO DATA(ls_rtyp_28).

      LOOP AT it_pvwty_dia INTO ls_pvwty_dia WHERE z_seq_no = ls_rtyp_28-dseqno.
        CLEAR :
          lt_text_lines[].

        lt_text_lines = VALUE #( ( tdformat = '*'
                                   tdline = |{ ls_rtyp_28-rectyp }  { ls_rtyp_28-dseqno }  { ls_rtyp_28-lfdnum }|
                                  )
                                ).

        CALL FUNCTION 'IDMX_DI_SPLIT_TEXT'
          EXPORTING
            iv_character_chain = CONV string( ls_rtyp_28-dectxt )
*           IV_LENGTH          = 132
          IMPORTING
            et_string_table    = lt_tline
          EXCEPTIONS
            error              = 1
            OTHERS             = 2.

        APPEND LINES OF lt_tline TO lt_text_lines.

        READ TABLE et_texts ASSIGNING <lfs_texts>
                            WITH KEY pguid = ls_pvwty_dia-pvguid
                            spras = sy-langu.
        IF sy-subrc <> 0.
          et_texts = VALUE #( BASE et_texts
                            (
                              pguid = ls_pvwty_dia-pvguid
                              spras = sy-langu
                              text_lines = lt_text_lines
                            )
                           ).
        ELSE.
          APPEND LINES OF lt_text_lines TO <lfs_texts>-text_lines.
        ENDIF.

        CLEAR :
          lt_tline[],
          lt_text_lines[].

      ENDLOOP.

    ENDLOOP.






***************************************************************************
**    LOOP AT it_i02_rtyp_28 INTO DATA(ls_rtyp_28).
**
**      LOOP AT it_pnwtyv_dia INTO DATA(ls_pnwtyv_dia).
**        CLEAR :
**          lt_text_lines[].
**
**        lt_text_lines = VALUE #( ( tdformat = '*'
**                                   tdline = |{ ls_rtyp_22-rectyp }  { ls_rtyp_22-dseqno }  { ls_rtyp_22-lfdnum }|
**                                  )
**                                ).
**
**        CALL FUNCTION 'IDMX_DI_SPLIT_TEXT'
**          EXPORTING
**            iv_character_chain = CONV string( ls_rtyp_28-dectxt )
***           IV_LENGTH          = 132
**          IMPORTING
**            et_string_table    = lt_tline
**          EXCEPTIONS
**            error              = 1
**            OTHERS             = 2.
**
**        APPEND LINES OF lt_tline TO lt_text_lines.
**
**        READ TABLE et_texts ASSIGNING <lfs_texts>
**                                    WITH KEY pguid = ls_pnwtyv_dia-pnguid
**                                    spras = sy-langu.
**        IF sy-subrc <> 0.
**          et_texts = VALUE #( BASE et_texts
**                            (
**                              pguid = ls_pnwtyv_dia-pnguid
**                              spras = sy-langu
**                              text_lines = lt_text_lines
**                            )
**                           ).
**        ELSE.
**          APPEND LINES OF lt_text_lines TO <lfs_texts>-text_lines.
**        ENDIF.
**        CLEAR :
**          lt_tline[],
**          lt_text_lines[].
**
**      ENDLOOP.
**
**    ENDLOOP.

  ENDMETHOD.


  METHOD m_process_file.

    DATA:
      lr_struct_desc TYPE REF TO cl_abap_structdescr,
      lr_struc_ref   TYPE REF TO data,
      lv_name        TYPE string,

      lv_rectyp      TYPE char2,
      lv_off         TYPE i,
      lv_len         TYPE i,
      lv_others      TYPE i,

      lt_rectyp_01   TYPE TABLE OF zwty_i02_rtyp_01,
      ls_rectyp_01   TYPE zwty_i02_rtyp_01,
      lt_rectyp_10   TYPE TABLE OF zwty_i02_rtyp_10,
      ls_rectyp_10   TYPE zwty_i02_rtyp_10,
      lt_rectyp_20   TYPE TABLE OF zwty_i02_rtyp_20,
      ls_rectyp_20   TYPE zwty_i02_rtyp_20,
      lt_rectyp_22   TYPE TABLE OF zwty_i02_rtyp_22,
      ls_rectyp_22   TYPE zwty_i02_rtyp_22,
      lt_rectyp_28   TYPE TABLE OF zwty_i02_rtyp_28,
      ls_rectyp_28   TYPE zwty_i02_rtyp_28,
      lt_rectyp_50   TYPE TABLE OF zwty_i02_rtyp_50,
      ls_rectyp_50   TYPE zwty_i02_rtyp_50,
      lt_rectyp_60   TYPE TABLE OF zwty_i02_rtyp_60,
      ls_rectyp_60   TYPE zwty_i02_rtyp_60.

    FIELD-SYMBOLS:
      <lfs_table>  TYPE ANY TABLE,
      <lfs_struct> TYPE any,
      <lfs_comp>   TYPE any.

* Prepare file params
    m_prepare_file_params(
      EXPORTING
        iv_file = iv_file
      IMPORTING
        es_file = DATA(ls_file)                 " File details
    ).

    LOOP AT it_tab INTO DATA(ls_tab).
      lv_rectyp = ls_tab-line+22(2).

      CLEAR :
        lv_name.

      CASE lv_rectyp.
        WHEN '01'.
          lv_name = 'ZWTY_I02_RECTYP_01_S'.
        WHEN '10'.
          lv_name = 'ZWTY_I02_RECTYP_10_S'.
        WHEN '20'.
          lv_name = 'ZWTY_I02_RECTYP_20_S'.
        WHEN '22'.
          lv_name = 'ZWTY_I02_RECTYP_22_S'.
        WHEN '28'.
          lv_name = 'ZWTY_I02_RECTYP_28_S'.
        WHEN '50'.
          lv_name = 'ZWTY_I02_RECTYP_50_S'.
        WHEN '60'.
          lv_name = 'ZWTY_I02_RECTYP_60_S'.
        WHEN OTHERS.
      ENDCASE.

      IF lv_name IS NOT INITIAL.

        cl_abap_tabledescr=>describe_by_name(
              EXPORTING p_name = lv_name
              RECEIVING p_descr_ref = DATA(lr_type_desc)
              EXCEPTIONS type_not_found = 4 ).

        lr_struct_desc ?= lr_type_desc.
        CREATE DATA lr_struc_ref TYPE HANDLE lr_struct_desc.

        ASSIGN lr_struc_ref->* TO <lfs_struct>.
        DESCRIBE FIELD <lfs_struct> TYPE DATA(lv_type) COMPONENTS DATA(lv_comp).
* Get the included view, expanding all levels
**        DATA(lt_inc_views) = lr_struct_desc->get_included_view( p_level = 999 ).
        DATA(lt_components) =  lr_struct_desc->get_ddic_field_list( p_including_substructres = abap_true ).

        DO lv_comp TIMES.
          DATA(lv_index) = sy-index.

          READ TABLE mt_format INTO DATA(ls_format)
                                    WITH KEY field = VALUE #( lt_components[ lv_index ]-fieldname OPTIONAL )
                                    record_type = lv_rectyp.
          IF sy-subrc EQ 0.
            ASSIGN COMPONENT lv_index OF STRUCTURE <lfs_struct> TO <lfs_comp>.

            lv_off = ls_format-from_pos - 1.
            lv_len = ls_format-length.

            <lfs_comp> = ls_tab-line+lv_off(lv_len).

          ENDIF.
        ENDDO.

        CASE lv_rectyp.
          WHEN '01'.
            MOVE-CORRESPONDING <lfs_struct> TO ls_rectyp_01.
            ls_rectyp_01-file_uuid = ls_file-file_uuid.
            APPEND ls_rectyp_01 TO lt_rectyp_01.
          WHEN '10'.
            MOVE-CORRESPONDING <lfs_struct> TO ls_rectyp_10.
            ls_rectyp_10-file_uuid = ls_file-file_uuid.
            APPEND ls_rectyp_10 TO lt_rectyp_10.
          WHEN '20'.
            MOVE-CORRESPONDING <lfs_struct> TO ls_rectyp_20.
            ls_rectyp_20-file_uuid = ls_file-file_uuid.
            APPEND ls_rectyp_20 TO lt_rectyp_20.
          WHEN '22'.
            MOVE-CORRESPONDING <lfs_struct> TO ls_rectyp_22.
            ls_rectyp_22-file_uuid = ls_file-file_uuid.
            APPEND ls_rectyp_22 TO lt_rectyp_22.
          WHEN '28'.
            MOVE-CORRESPONDING <lfs_struct> TO ls_rectyp_28.
            ls_rectyp_28-file_uuid = ls_file-file_uuid.
            APPEND ls_rectyp_28 TO lt_rectyp_28.
          WHEN '50'.
            MOVE-CORRESPONDING <lfs_struct> TO ls_rectyp_50.
            ls_rectyp_50-file_uuid = ls_file-file_uuid.
            APPEND ls_rectyp_50 TO lt_rectyp_50.
          WHEN '60'.
            MOVE-CORRESPONDING <lfs_struct> TO ls_rectyp_60.
            ls_rectyp_60-file_uuid = ls_file-file_uuid.
            APPEND ls_rectyp_60 TO lt_rectyp_60.
          WHEN OTHERS.
        ENDCASE.
      ELSE.
        lv_others = lv_others + 1.
      ENDIF.
    ENDLOOP.

    MODIFY :
      zwty_i02_files FROM ls_file,
      zwty_i02_rtyp_01 FROM TABLE lt_rectyp_01,
      zwty_i02_rtyp_10 FROM TABLE lt_rectyp_10,
      zwty_i02_rtyp_20 FROM TABLE lt_rectyp_20,
      zwty_i02_rtyp_22 FROM TABLE lt_rectyp_22,
      zwty_i02_rtyp_28 FROM TABLE lt_rectyp_28,
      zwty_i02_rtyp_50 FROM TABLE lt_rectyp_50,
      zwty_i02_rtyp_60 FROM TABLE lt_rectyp_60.

    WRITE:/ 'File upload is completed'.

  ENDMETHOD.


  METHOD m_process_order.

    DATA:
      lv_all_count   TYPE i,
      lv_labor_count TYPE i,
      lv_part_count  TYPE i,
      lv_vbeln       TYPE /dbe/vbeln_va.

    DATA(ls_sub) = cs_sub.
*    ls_sub-dealno = ls_sub-dealno+1.
* Get data of the order from record type tables
    m_get_data_rtyp_recs(
      EXPORTING
        is_sub         = ls_sub                 " Order List
      IMPORTING
        et_i02_rtyp_01 = DATA(lt_i02_rtyp_01)
        et_i02_rtyp_10 = DATA(lt_i02_rtyp_10)
        et_i02_rtyp_20 = DATA(lt_i02_rtyp_20)
        et_i02_rtyp_22 = DATA(lt_i02_rtyp_22)
        et_i02_rtyp_28 = DATA(lt_i02_rtyp_28)
        et_i02_rtyp_50 = DATA(lt_i02_rtyp_50)
        et_i02_rtyp_60 = DATA(lt_i02_rtyp_60)
        et_i02_prc_log = DATA(lt_i02_prc_log)
    ).

* Validate data of the order from record type tables
    m_validate_data_rtyp_recs(
      EXPORTING
        is_sub         = ls_sub                 " Order List
        it_i02_rtyp_01 = lt_i02_rtyp_01
        it_i02_rtyp_10 = lt_i02_rtyp_10
        it_i02_rtyp_20 = lt_i02_rtyp_20
        it_i02_rtyp_22 = lt_i02_rtyp_22
        it_i02_rtyp_28 = lt_i02_rtyp_28
        it_i02_rtyp_50 = lt_i02_rtyp_50
        it_i02_rtyp_60 = lt_i02_rtyp_60
      IMPORTING
        et_i02_prc_log = DATA(lt_i02_prc_log_new)
    ).

    IF VALUE #( lt_i02_prc_log_new[ status = gc_status-error ]-status OPTIONAL ) = gc_status-error.
      cs_sub-astate = gc_icon-red.
      MODIFY zwty_i02_prc_log FROM TABLE lt_i02_prc_log_new.
**      RETURN.   TODO
    ELSE.
*      MODIFY zwty_i02_prc_log FROM TABLE lt_i02_prc_log_new.

      cs_sub-astate = gc_icon-green.
    ENDIF.
    lv_vbeln = |{ cs_sub-dealno ALPHA = IN }|.
    m_read_claims_of_order(
      EXPORTING
        iv_vbeln      = lv_vbeln               " VSS Order Number
      IMPORTING
        et_wtyd_order = DATA(lt_wtyd_order)                " /DBE/WTYD_ORDER_COM
        et_pnwtyh     = DATA(lt_pnwtyh)                 " Dialog Table Header
        et_pnwtyv     = DATA(lt_pnwtyv)                 " Dialog Table Version
        et_pvwty      = DATA(lt_pvwty)                 " Dialog Table Item
    ).

    LOOP AT lt_pnwtyh INTO DATA(ls_pnwtyh) WHERE astate = 'B010'.

      m_read_claim(
        EXPORTING
          iv_with_partner     =   pwty_true
          iv_with_long_texts  =   pwty_true
          iv_with_pricing     =   pwty_true
          iv_with_badi        =   pwty_true
          iv_clmno            =   ls_pnwtyh-clmno                " Number of Warranty Claim
          iv_pnguid           =   ls_pnwtyh-pnguid                " Internal Number of iPPE Node
        IMPORTING
          et_pnwtyh           =  DATA(lt_pnwtyh_clm)                " Dialog Table Header
          et_pnwtyv           =  DATA(lt_pnwtyv_clm)                " Dialog Table Version
          et_pvwty            =  DATA(lt_pvwty_clm)                " Dialog Table Item
          et_partner          =  DATA(lt_partner_clm)                " Table Type WTY_PARTNER_BUFFER
*          et_text_lines       =                  " Lines of ITF
          et_texts            =  DATA(lt_texts_clm)                " Table with Long Texts for Warranty Claim
          ev_error            =  DATA(lv_error_read)                " Checkbox
      ).

      IF lv_error_read IS INITIAL.
        DATA(lv_hguid) = VALUE #( lt_pnwtyh_clm[ 1 ]-pnguid OPTIONAL ).
        DATA(lv_vguid) = VALUE #( lt_pnwtyv_clm[ 1 ]-pnguid OPTIONAL ).
        DATA(lv_iguid) = VALUE #( lt_pvwty_clm[ 1 ]-pvguid OPTIONAL ).

        m_read_claim_buffer(
          EXPORTING
            iv_with_partner    = pwty_true
            iv_with_long_texts = pwty_true
            iv_header_guid     = lv_hguid                 " Internal Number of iPPE Node
            iv_clmno           = ls_pnwtyh-clmno                 " Number of Warranty Claim
          IMPORTING
            es_pnwtyh_dia      = DATA(ls_pnwtyh_old)                 " Dialog Table Header
            et_pnwtyv_dia      = DATA(lt_pnwtyv_old)                 " Dialog Table Version
            et_pvwty_dia       = DATA(lt_pvwty_old)                 " Dialog Table Item
            et_prwty           = DATA(lt_prwty_old)                " List of Prelids
            et_partner         = DATA(lt_partner_old)                 " Table Type WTY_PARTNER_BUFFER
            et_texts           = DATA(lt_texts_old)                 " Table with Long Texts for Warranty Claim
            et_counter         = DATA(lt_counter_old)                 " TABLE TYPE FOR WTY_RIFLTCOUN
            et_wtyv_imrg_dia   = DATA(lt_wtyv_imrg_old)                 " Table Type for PNWTYV_MRG_DYN
            et_counter_vers    = DATA(lt_counter_vers_old)                 " TABLE TYPE FOR WTY_RIFLTCOUN
            et_wty_partner     = DATA(lt_wty_partner_old)                 " WTY_PARTNER_DYNPRO
            ev_error = DATA(lv_error_read_buffer)
            ).
        IF lv_error_read_buffer IS INITIAL.
          IF lv_hguid IS NOT INITIAL AND lv_vguid IS NOT INITIAL.

            DATA :
              lt_item_guid     TYPE wty_guidlist_tab,
              lt_wtyv_imrg_dia TYPE wtyv_imrg_dia_tab.

            CLEAR :
              lt_item_guid[],
              lt_wtyv_imrg_dia[].

            LOOP AT lt_pvwty_old INTO DATA(ls_pvwty_old).
              lt_item_guid = VALUE #( BASE lt_item_guid
                                      ( pguid = ls_pvwty_old-pvguid
                                      )
                                     ).
            ENDLOOP.
            m_claim_maintain(
              EXPORTING
                iv_header_guid       = lv_hguid                    " GUID Warranty Claim
                iv_version_guid      = lv_vguid                    " GUID Warranty Claim
                iv_item_guid         = lv_iguid                    " GUID Warranty Claim
                it_item_guid         = lt_item_guid                 " Table Type for WTY_GUIDLIST
                iv_fcode             = 'A019'                 " Function Code
                it_pnwtyh_dia        = lt_pnwtyh_clm                 " Dialog Table Header
                it_pnwtyv_dia        = lt_pnwtyv_clm                 " Dialog Table Version
                it_pvwty_dia         = lt_pvwty_clm                 " Dialog Table Item
                it_pvwty_version_dia = lt_pvwty_clm                 " Dialog Table Item
                iv_status_mode       = 'U'
*            it_texts             =                  " Table with Long Texts for Warranty Claim
*            iv_spras             =                  " Language Key
                it_wtyv_imrg_dia     = lt_wtyv_imrg_dia                 " Table Type WTYV_IMRG_DIA
                it_wty_partner       =  lt_wty_partner_old                " Table Type for WTY_PARTNER_TAB
              IMPORTING
                ev_change            = DATA(lv_change)                 " General Flag
                ev_change_claim_data = DATA(lv_change_claim_data)                 " General Flag
                et_wtyv_imrg_dia_new = DATA(lt_wtyv_imrg_dia_new)                 " Table Type WTYV_IMRG_DIA
                ev_error             =  DATA(lv_error_copy)                " Checkbox
                    ).

            IF lv_error_copy IS INITIAL.
              CLEAR :
                lv_error_copy.

              m_read_claim_buffer(
                EXPORTING
                  iv_with_partner    = pwty_true       " Read Partner for Claim 'X' Yes
                    iv_with_long_texts = pwty_true       " Read Texts for Claim
                    iv_header_guid     = lv_hguid                 " Internal Identification for Warranty Header
                    iv_clmno           = ls_pnwtyh-clmno                 " Claim number
                  IMPORTING
                    es_pnwtyh_dia      = DATA(ls_pnwtyh_new)                 " Dialog Table Header
                    et_pnwtyv_dia      = DATA(lt_pnwtyv_new)                 " Dialog Table Version
                    et_pvwty_dia       = DATA(lt_pvwty_new)                 " Dialog Table Item
                    et_prwty           = DATA(lt_prwty_new)                " List of Prelids
                    et_partner         = DATA(lt_partner_new)                 " Table Type WTY_PARTNER_BUFFER
                    et_texts           = DATA(lt_texts_new)                 " Table with Long Texts for Warranty Claim
                    et_counter         = DATA(lt_counter_new)                 " TABLE TYPE FOR WTY_RIFLTCOUN
                    et_wtyv_imrg_dia   = DATA(lt_wtyv_imrg_new)                 " Table Type for PNWTYV_MRG_DYN
                    et_counter_vers    = DATA(lt_counter_vers_new)                 " TABLE TYPE FOR WTY_RIFLTCOUN
                    et_wty_partner     = DATA(lt_wty_partner_new)                 " WTY_PARTNER_DYNPRO
                    ev_error = lv_error_read_buffer
                  ).

              IF lv_error_read_buffer IS INITIAL.
                CLEAR :
                lt_pnwtyh_clm[].

                APPEND ls_pnwtyh_new TO lt_pnwtyh_clm.

                DATA(lt_pnwtyv_tmp) = lt_pnwtyv_new.
                DELETE lt_pnwtyv_tmp WHERE pnguid EQ lv_vguid.

                LOOP AT lt_i02_rtyp_20 ASSIGNING FIELD-SYMBOL(<lfs_rtyp_20>).
                  CLEAR :
                    lv_labor_count,
                    lv_part_count,
                    lv_all_count.

                  LOOP AT lt_pvwty_new ASSIGNING FIELD-SYMBOL(<lfs_pvwty_new>)
                          WHERE version_guid <> lv_vguid
                            AND z_seq_no = <lfs_rtyp_20>-dseqno.
                    CASE <lfs_pvwty_new>-poskt.
                      WHEN 'FR' OR 'FRC'.
                        lv_labor_count = lv_labor_count + 1.
                      WHEN 'MAT' OR 'MATC'.
                        lv_part_count = lv_part_count + 1.
                    ENDCASE.
                  ENDLOOP.

                  lv_all_count = lv_labor_count + lv_part_count.

                  IF lv_all_count > 0.
                    DATA(lv_dh_amt) = <lfs_rtyp_20>-amhand / lv_all_count.
                  ENDIF.

                  IF lv_labor_count > 0.
                    DATA(lv_labor_amt) = <lfs_rtyp_20>-amlabc / lv_labor_count.
                  ENDIF.

                  IF lv_part_count > 0.
                    DATA(lv_part_amt) = <lfs_rtyp_20>-ampart / lv_part_count.
                  ENDIF.

                  LOOP AT lt_pvwty_new ASSIGNING <lfs_pvwty_new>
                          WHERE version_guid <> lv_vguid
                            AND z_seq_no = <lfs_rtyp_20>-dseqno.
                    CASE <lfs_pvwty_new>-poskt.
                      WHEN 'FR' OR 'FRC'.
                        <lfs_pvwty_new>-betrg = lv_labor_amt + lv_dh_amt.
                        <lfs_pvwty_new>-cntty = 'CURR'.
                        CASE <lfs_rtyp_20>-plab.
                          WHEN 100.
                            <lfs_pvwty_new>-rejcd = 'AF'.
                          WHEN 0.
                            <lfs_pvwty_new>-rejcd = 'RJ'.
                          WHEN OTHERS.
                            <lfs_pvwty_new>-rejcd = 'AP'.
                        ENDCASE.
                      WHEN 'MAT' OR 'MATC'.
                        <lfs_pvwty_new>-betrg = lv_part_amt + lv_dh_amt.
                        <lfs_pvwty_new>-cntty = 'CURR'.
                        CASE <lfs_rtyp_20>-ppar.
                          WHEN 100.
                            <lfs_pvwty_new>-rejcd = 'AF'.
                          WHEN 0.
                            <lfs_pvwty_new>-rejcd = 'RJ'.
                          WHEN OTHERS.
                            <lfs_pvwty_new>-rejcd = 'AP'.
                        ENDCASE.
                    ENDCASE.
                  ENDLOOP.

                  CLEAR :
                    lv_dh_amt,
                    lv_labor_amt,
                    lv_part_amt.
                ENDLOOP.

                LOOP AT lt_pnwtyv_new ASSIGNING FIELD-SYMBOL(<lfs_pnwtyv_new>)
                                        WHERE pnguid <> lv_vguid.
                  READ TABLE lt_i02_rtyp_10 INTO DATA(ls_rtyp_10) INDEX 1.
                  IF sy-subrc EQ 0.

                    CASE ls_rtyp_10-flds-rejind.
                      WHEN '0'.
                        <lfs_pnwtyv_new>-v_rejcd = 'AF'.
                        LOOP AT lt_pvwty_new ASSIGNING <lfs_pvwty_new>
                          WHERE version_guid <> lv_vguid.
                          IF <lfs_pvwty_new>-rejcd = 'AP'.
                            <lfs_pnwtyv_new>-v_rejcd = 'AP'.
                            EXIT.
                          ENDIF.
                        ENDLOOP.
                      WHEN '1'.
                        <lfs_pnwtyv_new>-v_rejcd = 'RJ'.
                    ENDCASE.
                  ENDIF.
                ENDLOOP.

                DATA(lt_pvwty_tmp) = lt_pvwty_new.
                LOOP AT lt_pvwty_old INTO ls_pvwty_old.
                  READ TABLE lt_pvwty_tmp INTO DATA(ls_pvwty_tmp) WITH KEY pvguid = ls_pvwty_old-pvguid.
                  IF sy-subrc EQ 0.
                    DATA(lv_tabix) = sy-tabix.
                    DELETE lt_pvwty_tmp INDEX lv_tabix.
                  ENDIF.
                ENDLOOP.

                m_prepare_texts(
                  EXPORTING
                    it_i02_rtyp_22 = lt_i02_rtyp_22
                    it_i02_rtyp_28 = lt_i02_rtyp_28
                    is_pnwtyh_dia  = ls_pnwtyh_new                 " Dialog Structure Warranty Claim Header
                    it_pnwtyv_dia  = lt_pnwtyv_tmp                 " Dialog Table Version
                    it_pvwty_dia   = lt_pvwty_tmp                 " Dialog Table Item
                  IMPORTING
                    et_texts       = lt_texts_new                 " Table with Long Texts for Warranty Claim
                ).

* Change the version guid to IV version
                lv_vguid = VALUE #( lt_pnwtyv_tmp[ 1 ]-pnguid OPTIONAL ).

                m_claim_maintain(
                  EXPORTING
                    iv_header_guid       = lv_hguid                  " GUID Warranty Claim
                    iv_version_guid      = lv_vguid                 " GUID Warranty Claim
                    iv_item_guid         = lv_iguid                " GUID Warranty Claim
                    it_item_guid         = lt_item_guid                 " Table Type for WTY_GUIDLIST
                    iv_fcode             = 'SAVE'                 " Function Code
                    it_pnwtyh_dia        = lt_pnwtyh_clm                 " Dialog Table Header
                    it_pnwtyv_dia        = lt_pnwtyv_new                 " Dialog Table Version
                    it_pvwty_dia         = lt_pvwty_new                 " Dialog Table Item
                    it_pvwty_version_dia = lt_pvwty_tmp                 " Dialog Table Item
                    iv_status_mode       = 'U'
                    it_texts             = lt_texts_new                 " Table with Long Texts for Warranty Claim
*            iv_spras             = 'E'                 " Language Key
*            it_counter           =                  " TABLE TYPE FOR WTY_RIFLTCOUN
                    it_wtyv_imrg_dia     = lt_wtyv_imrg_dia_new                 " Table Type WTYV_IMRG_DIA
*            it_prwty             =                  " Table Type Warranty Claim (Relationship)
                    it_wty_partner       =  lt_wty_partner_new                " Table Type for WTY_PARTNER_TAB
                  IMPORTING
                    ev_change            = DATA(lv_change_save)                 " General Flag
                    ev_change_claim_data = DATA(lv_change_claim_data_save)                 " General Flag
                    et_wtyv_imrg_dia_new = DATA(lt_wtyv_imrg_dia_new_save)                 " Table Type WTYV_IMRG_DIA
                    ev_error             =  DATA(lv_error_copy_save)                " Checkbox
                        ).

                IF lv_error_copy_save IS INITIAL.
                  m_save_claim(
                    EXPORTING
                      iv_header_guid = lv_hguid                " Internal Number of iPPE Node
                    IMPORTING
                      ev_error       = DATA(lv_save_complete)                 " Checkbox
                  ).
                ENDIF.
              ENDIF.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.

      IF lv_error_read = abap_true OR
         lv_error_read_buffer = abap_true OR
         lv_error_copy = abap_true OR
         lv_error_copy_save = abap_true.
        cs_sub-astate = gc_icon-red.
      ELSE.
        IF cs_sub-astate = gc_icon-green.
          cs_sub-astate = gc_icon-green.
        ELSE.
          cs_sub-astate = gc_icon-red.
        ENDIF.
      ENDIF.

      CLEAR :
        lv_error_read,
        lv_error_read_buffer,
        lv_error_copy,
        lv_error_copy_save,

        lt_pnwtyh_clm[],
        lt_pnwtyv_clm[],
        lt_pvwty_clm,
        lt_partner_clm[],
        lt_texts_clm[],

        ls_pnwtyh_old,
        lt_pnwtyv_old[],
        lt_pvwty_old[],
        lt_prwty_old[],
        lt_partner_old[],
        lt_texts_old[],
        lt_counter_old[],
        lt_wtyv_imrg_old[],
        lt_counter_vers_old[],
        lt_wty_partner_old[],

        lv_change,
        lv_change_claim_data,
        lt_wtyv_imrg_dia_new[],

        ls_pnwtyh_new,
        lt_pnwtyv_new[],
        lt_pvwty_new[],
        lt_prwty_new[],
        lt_partner_new[],
        lt_texts_new[],
        lt_counter_new[],
        lt_wtyv_imrg_new[],
        lt_counter_vers_new[],
        lt_wty_partner_new[],

        lv_change_save,
        lv_change_claim_data_save,
        lt_wtyv_imrg_dia_new_save[],

        lv_save_complete.

    ENDLOOP.

  ENDMETHOD.


  METHOD m_read_claim.

    cl_ppeliwty_cntl=>claim_read(
      EXPORTING
        iv_buffer_read      = iv_buffer_read          " Only Read from Buffer
        iv_lock_flg         = iv_lock_flg             " LOCK NODE WHEN READING
        iv_with_partner     = iv_with_partner         " Read Partner for Claim 'X' Yes
        iv_with_long_texts  = iv_with_long_texts      " Read Texts for Claim
        iv_with_customizing = iv_with_customizing     " Customizing for Claim
        iv_with_node_text   = iv_with_node_text       " READ NODE TEXT
        iv_with_mess_log    = iv_with_mess_log        " Load Message Log
        iv_with_pricing     = iv_with_pricing         " Load Pricing Data
        iv_with_badi        = iv_with_badi            " Call BAdI Method READ_SUPPL_MASTER_DATA
        iv_clmno            = iv_clmno                " Claim Number Warranty
        iv_pnguid           = iv_pnguid               " Internal Number of iPPE Node
      IMPORTING
        et_pnwtyh           = et_pnwtyh                  " LIST OF PNWTYH RECORDS
        et_pnwtyv           = et_pnwtyv                  " LIST OF PNWTYV RECORDS
        et_pvwty            = et_pvwty                   " LIST OF PVWTY RECORDS
        et_prwty            = et_prwty                   " List of Prelids
        et_partner          = et_partner                 " Table Type WTY_PARTNER_BUFFER
        et_text_lines       = et_text_lines              " Table with Long Texts for Warranty Claim
        et_texts            = et_texts                   " Table with Long Texts for Warranty Claim
        et_cwty001t         = et_cwty001t                " Table Type for CWTY001
        et_cwty003t         = et_cwty003t                " Table Type for CWTY003T
        et_cwty001          = et_cwty001                 " Table Type for CWTY001
        et_cwtya05          = et_cwtya05                 " Table Type for CWTYA05
        et_cwtya05t         = et_cwtya05t                " Table Type for CWTYA05T
      EXCEPTIONS
        authority_failed    = 1                " No Authorization
        OTHERS              = 2
    ).
    IF sy-subrc <> 0.
      ev_error = abap_true.
    ENDIF.

  ENDMETHOD.


  METHOD m_read_claims_of_order.

    CALL METHOD cl_ppeliwty_cntl=>claim_refresh_buffer.

    CALL FUNCTION '/DBE/WTYD_ORDER_COM_READ_DB'
      EXPORTING
        iv_vbeln      = iv_vbeln
      IMPORTING
        et_wtyd_order = et_wtyd_order
        et_pnwtyh     = et_pnwtyh
        et_pnwtyv     = et_pnwtyv
        et_pvwty      = et_pvwty.

  ENDMETHOD.


  METHOD M_READ_CLAIM_BUFFER.

    cl_ppeliwty_cntl=>claim_read_buffer(
      EXPORTING
        iv_with_partner    = pwty_false             " Read Partner for Claim 'X' Yes
        iv_with_long_texts = pwty_false             " Read Texts for Claim
        iv_header_guid     = iv_header_guid         " Internal Identification for Warranty Header
        iv_clmno           = iv_clmno               " Claim number
      IMPORTING
        es_pnwtyh_dia      = es_pnwtyh_dia          " Dialog Table Header
        et_pnwtyv_dia      = et_pnwtyv_dia          " Dialog Table Version
        et_pvwty_dia       = et_pvwty_dia           " Dialog Table Item
        et_prwty           = et_prwty               " List of Prelids
        et_partner         = et_partner             " Table Type WTY_PARTNER_BUFFER
        et_texts           = et_texts               " Table with Long Texts for Warranty Claim
        et_counter         = et_counter             " TABLE TYPE FOR WTY_RIFLTCOUN
        et_wtyv_imrg_dia   = et_wtyv_imrg_dia       " Table Type for PNWTYV_MRG_DYN
        et_counter_vers    = et_counter_vers        " TABLE TYPE FOR WTY_RIFLTCOUN
        et_wty_partner     = et_wty_partner         " WTY_PARTNER_DYNPRO
      EXCEPTIONS
        header_not_found   = 1                " Claim Header Not in Temporary Data Buffer
        version_not_found  = 2                " No Version Found for Claim Header
        others             = 3
    ).
    IF sy-subrc <> 0.
      ev_error = abap_true.
    ENDIF.

  ENDMETHOD.


  METHOD m_read_order.

    DATA :
      ls_dialog_control TYPE /dbe/oe_dialog_control,
      lv_error_msg      TYPE string,
      lt_return         TYPE bapiret2_t,
      lo_order          TYPE REF TO /dbe/cl_order.

    CREATE OBJECT eo_order
      EXPORTING
        iv_vbeln             = iv_vbeln
      EXCEPTIONS
        initial_vbeln_exists = 1
        OTHERS               = 2.
    IF sy-subrc <> 0.
*   MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*              WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.

    CHECK eo_order IS BOUND.

    eo_order->ms_dialog_control-actvt = '03'.
    eo_order->ms_dialog_control-event = /dbe/cl_order_engine=>c_ord_get.
    eo_order->ms_header_detail-vbeln = iv_vbeln.

    TRY.
        /dbe/cl_order_engine=>run( EXPORTING iv_event = /dbe/cl_order_engine=>c_ord_get
                                             io_ord_object = eo_order ).

      CATCH /dbe/cx_oe_nothing_selected /dbe/cx_oe_user_abort /dbe/cx_oe_event_denied /dbe/cx_oe_action_error /dbe/cx_oe_internal_error.
        lt_return = eo_order->bal_export( ).
        CONCATENATE 'Event ORD_GET failed in DBM order'(037) eo_order->ms_vbak_com-vbeln INTO lv_error_msg SEPARATED BY space.
    ENDTRY.

  ENDMETHOD.


  METHOD m_save_claim.

*--- SAVE
    CALL METHOD cl_ppeliwty_cntl=>claim_save_buffer
      EXPORTING
        iv_header_guid   = iv_header_guid
        iv_gui_call      = pwty_true
      EXCEPTIONS
        authority_failed = 2
        OTHERS           = 1.
    IF sy-subrc <> 0.
      ev_error = abap_true.
    ENDIF.
*--- INITIALIZE
    CALL METHOD cl_ppeliwty_cntl=>claim_refresh_buffer.
    CALL FUNCTION 'PVSUIWTY_REFRESH_BUFFER'.

  ENDMETHOD.


  METHOD m_validate_data_rtyp_01.

    DATA :
      ls_prc_log TYPE zwty_i02_prc_log.

    DATA(ls_sub) = is_sub.

    LOOP AT it_i02_rtyp_01 INTO DATA(ls_rtyp_01).
* Validate country
      IF ls_rtyp_01-cntry <> mv_country.
        ls_prc_log = VALUE #( key_flds = ls_rtyp_01-key_flds
                              file_uuid = ls_rtyp_01-file_uuid
                              message = 'Invalid Country'
                            ).
        ls_prc_log-dealno = ls_sub-dealno.
        m_add_message_to_prc_log( ls_prc_log ).
      ENDIF.

* Validate Dealer
      IF ls_rtyp_01-dealer <> mv_dealer.
        ls_prc_log = VALUE #( key_flds = ls_rtyp_01-key_flds
                              file_uuid = ls_rtyp_01-file_uuid
                              message = 'Invalid Dealer'
                            ).
        ls_prc_log-dealno = ls_sub-dealno.
        m_add_message_to_prc_log( ls_prc_log ).
      ENDIF.

    ENDLOOP.

  ENDMETHOD.


  METHOD m_validate_data_rtyp_10.

    DATA :
      ls_prc_log TYPE zwty_i02_prc_log,
      lv_vbeln   TYPE /dbe/vbeln_va.

    DATA(ls_sub) = is_sub.

    LOOP AT it_i02_rtyp_10 INTO DATA(ls_rtyp_10).
* Validate country
      IF ls_rtyp_10-cntry <> mv_country.
        ls_prc_log = VALUE #( key_flds = ls_rtyp_10-key_flds
                              file_uuid = ls_rtyp_10-file_uuid
                              message = 'Invalid Country'
                            ).
        m_add_message_to_prc_log( ls_prc_log ).
      ENDIF.

* Validate Dealer
      IF ls_rtyp_10-dealer <> mv_dealer.
        ls_prc_log = VALUE #( key_flds = ls_rtyp_10-key_flds
                              file_uuid = ls_rtyp_10-file_uuid
                              message = 'Invalid Dealer'
                            ).
        m_add_message_to_prc_log( ls_prc_log ).
      ENDIF.

* Validate Order
      lv_vbeln = |{ ls_rtyp_10-dealno ALPHA = IN }|.
      SELECT SINGLE vbeln, vguid, audat
        FROM /dbe/vbak_db
        INTO @DATA(ls_vbak)
        WHERE vbeln EQ @lv_vbeln.
      IF sy-subrc <> 0.
        ls_prc_log = VALUE #( key_flds = ls_rtyp_10-key_flds
                              file_uuid = ls_rtyp_10-file_uuid
                              message = 'Invalid VSS Order'
                            ).
        m_add_message_to_prc_log( ls_prc_log ).

      ELSE.

        IF |{ ls_vbak-audat+6(2) }{ ls_vbak-audat+4(2) }{ ls_vbak-audat+0(4) }| <> ls_rtyp_10-repdat.
* Validate Repair Date
          ls_prc_log = VALUE #( key_flds = ls_rtyp_10-key_flds
                                file_uuid = ls_rtyp_10-file_uuid
                                message = 'Repair date is not matching'
                              ).
          m_add_message_to_prc_log( ls_prc_log ).

        ENDIF.

        IF ls_vbak-vbeln <> ls_rtyp_10-reponr.

* Validate Repair Order Number
          ls_prc_log = VALUE #( key_flds = ls_rtyp_10-key_flds
                                file_uuid = ls_rtyp_10-file_uuid
                                message = 'Repair date is not matching'
                              ).
          m_add_message_to_prc_log( ls_prc_log ).

        ENDIF.

      ENDIF.

      SELECT SINGLE vguid, vhvin, immatdate, pcount, pcount_u
        FROM vlcvehicle
        INTO @DATA(ls_vehi)
        WHERE vguid = @ls_vbak-vguid.
      IF sy-subrc <> 0.

        ls_prc_log = VALUE #( key_flds = ls_rtyp_10-key_flds
                              file_uuid = ls_rtyp_10-file_uuid
                              message = 'Invalid Vehicle'
                            ).
        m_add_message_to_prc_log( ls_prc_log ).

      ELSE.
* Validate VIN
        IF ls_vehi-vhvin <> ls_rtyp_10-vin.

          ls_prc_log = VALUE #( key_flds = ls_rtyp_10-key_flds
                                file_uuid = ls_rtyp_10-file_uuid
                                message = 'Invalid VIN'
                              ).
          m_add_message_to_prc_log( ls_prc_log ).

        ENDIF.

* Validate First registration Date
        IF |{ ls_vehi-immatdate+6(2) }{ ls_vehi-immatdate+4(2) }{ ls_vehi-immatdate+0(4) }|
            <> ls_rtyp_10-vegada.

          ls_prc_log = VALUE #( key_flds = ls_rtyp_10-key_flds
                                file_uuid = ls_rtyp_10-file_uuid
                                message = 'First registration date is not matching'
                              ).
          m_add_message_to_prc_log( ls_prc_log ).

        ENDIF.

* Validate Mileage
        IF ls_vehi-pcount <> ls_rtyp_10-milage.

          ls_prc_log = VALUE #( key_flds = ls_rtyp_10-key_flds
                                file_uuid = ls_rtyp_10-file_uuid
                                message = 'Mileage is not matching'
                              ).
          m_add_message_to_prc_log( ls_prc_log ).

        ENDIF.

**(0=km, 1=mlg, 2=hrs)
        IF ls_rtyp_10-milind <> COND #( WHEN ls_vehi-pcount_u = 'KM' THEN 0
                                        WHEN ls_vehi-pcount_u = 'MLG' THEN 1
                                        WHEN ls_vehi-pcount_u = 'HRS' THEN 2 ) .

          ls_prc_log = VALUE #( key_flds = ls_rtyp_10-key_flds
                                file_uuid = ls_rtyp_10-file_uuid
                                message = 'Mileage indicator not matching'
                              ).
          m_add_message_to_prc_log( ls_prc_log ).

        ENDIF.

* Read claims of order
        m_read_claims_of_order(
          EXPORTING
            iv_vbeln      =  lv_vbeln                " VSS Order Number
          IMPORTING
*            et_wtyd_order =                  " /DBE/WTYD_ORDER_COM
*            et_pnwtyh     =                  " Dialog Table Header
            et_pnwtyv     = DATA(lt_pnwtyv)                 " Dialog Table Version
*            et_pvwty      =                  " Dialog Table Item
        ).

        READ TABLE lt_pnwtyv INTO DATA(ls_pnwtyv)
                              WITH KEY zvega_claimno = ls_rtyp_10-clamno2.
        IF sy-subrc <> 0.
* Check if mismatch in VEGA Claim Number
          ls_prc_log = VALUE #( key_flds = ls_rtyp_10-key_flds
                                file_uuid = ls_rtyp_10-file_uuid
                                message = 'Invalid Vega Claim Number'
                              ).
          m_add_message_to_prc_log( ls_prc_log ).
        ENDIF.


      ENDIF.

    ENDLOOP.

  ENDMETHOD.


  METHOD m_validate_data_rtyp_20.

    DATA :
      ls_prc_log TYPE zwty_i02_prc_log,
      lv_vbeln   TYPE /dbe/vbeln_va.

    DATA(ls_sub) = is_sub.

    LOOP AT it_i02_rtyp_20 INTO DATA(ls_rtyp_20).
      lv_vbeln = |{ ls_rtyp_20-dealno ALPHA = IN }|.

* Read claims of order
      m_read_claims_of_order(
        EXPORTING
          iv_vbeln      =  lv_vbeln                " VSS Order Number
        IMPORTING
*          et_wtyd_order =                  " /DBE/WTYD_ORDER_COM
          et_pnwtyh     = DATA(lt_pnwtyh)                 " Dialog Table Header
          et_pnwtyv     = DATA(lt_pnwtyv)                 " Dialog Table Version
          et_pvwty      = DATA(lt_pvwty)                  " Dialog Table Item
      ).

      READ TABLE lt_pvwty INTO DATA(ls_pvwty) WITH KEY z_seq_no = ls_rtyp_20-dseqno.
      IF sy-subrc <> 0.
* Validate damage sequence number
        ls_prc_log = VALUE #( key_flds = ls_rtyp_20-key_flds
                              file_uuid = ls_rtyp_20-file_uuid
                              message = 'Invalid Damage Sequence Number'
                            ).
        m_add_message_to_prc_log( ls_prc_log ).

      ENDIF.

      READ TABLE lt_pvwty INTO ls_pvwty WITH KEY z_dmg_code = ls_rtyp_20-dampos.
      IF sy-subrc <> 0.
* Validate damage sequence number
        ls_prc_log = VALUE #( key_flds = ls_rtyp_20-key_flds
                              file_uuid = ls_rtyp_20-file_uuid
                              message = 'Invalid Damage Position'
                            ).
        m_add_message_to_prc_log( ls_prc_log ).

      ENDIF.

      READ TABLE lt_pnwtyh INTO DATA(ls_pnwtyh) WITH KEY autno = ls_rtyp_20-author.
      IF sy-subrc <> 0.
* Validate Authorization Number
        ls_prc_log = VALUE #( key_flds = ls_rtyp_20-key_flds
                              file_uuid = ls_rtyp_20-file_uuid
                              message = 'Invalid Authorization Number'
                            ).
        m_add_message_to_prc_log( ls_prc_log ).

      ENDIF.

    ENDLOOP.

  ENDMETHOD.


  METHOD m_validate_data_rtyp_22.

    DATA :
      ls_prc_log TYPE zwty_i02_prc_log,
      lv_vbeln   TYPE /dbe/vbeln_va.

    DATA(ls_sub) = is_sub.

    LOOP AT it_i02_rtyp_22 INTO DATA(ls_rtyp_22).
      lv_vbeln = |{ ls_rtyp_22-dealno ALPHA = IN }|.

* Read claims of order
      m_read_claims_of_order(
        EXPORTING
          iv_vbeln      =  lv_vbeln                " VSS Order Number
        IMPORTING
*          et_wtyd_order =                  " /DBE/WTYD_ORDER_COM
          et_pnwtyh     = DATA(lt_pnwtyh)                 " Dialog Table Header
          et_pnwtyv     = DATA(lt_pnwtyv)                 " Dialog Table Version
          et_pvwty      = DATA(lt_pvwty)                  " Dialog Table Item
      ).

      READ TABLE lt_pvwty INTO DATA(ls_pvwty) WITH KEY z_seq_no = ls_rtyp_22-dseqno.
      IF sy-subrc <> 0.
* Validate damage sequence number
        ls_prc_log = VALUE #( key_flds = ls_rtyp_22-key_flds
                              file_uuid = ls_rtyp_22-file_uuid
                              message = 'Invalid Damage Sequence Number'
                            ).
        m_add_message_to_prc_log( ls_prc_log ).

      ENDIF.

    ENDLOOP.

  ENDMETHOD.


  METHOD m_validate_data_rtyp_50.

    DATA :
      ls_prc_log TYPE zwty_i02_prc_log,
      lv_vbeln   TYPE /dbe/vbeln_va.

    DATA(ls_sub) = is_sub.

    LOOP AT it_i02_rtyp_50 INTO DATA(ls_rtyp_50).
      lv_vbeln = ls_rtyp_50-dealno.

* Read claims of order
      m_read_claims_of_order(
        EXPORTING
          iv_vbeln      =  lv_vbeln                " VSS Order Number
        IMPORTING
*          et_wtyd_order =                  " /DBE/WTYD_ORDER_COM
          et_pnwtyh     = DATA(lt_pnwtyh)                 " Dialog Table Header
          et_pnwtyv     = DATA(lt_pnwtyv)                 " Dialog Table Version
          et_pvwty      = DATA(lt_pvwty)                  " Dialog Table Item
      ).

      READ TABLE lt_pvwty INTO DATA(ls_pvwty) WITH KEY z_seq_no = ls_rtyp_50-dseqno.
      IF sy-subrc <> 0.
* Validate damage sequence number
        ls_prc_log = VALUE #( key_flds = ls_rtyp_50-key_flds
                              file_uuid = ls_rtyp_50-file_uuid
                              message = 'Invalid Damage Sequence Number'
                            ).
        m_add_message_to_prc_log( ls_prc_log ).

      ENDIF.


      READ TABLE lt_pnwtyv INTO DATA(ls_pnwtyv) WITH KEY kateg = 'OV'.
      IF sy-subrc EQ 0.
        READ TABLE lt_pvwty INTO ls_pvwty WITH KEY version_guid = ls_pnwtyv-pnguid
                                                   poskt = ls_rtyp_50-opcode.
        IF sy-subrc <> 0.
* Validate opcode
          ls_prc_log = VALUE #( key_flds = ls_rtyp_50-key_flds
                      file_uuid = ls_rtyp_50-file_uuid
                      message = 'Invalid Item type'
                    ).
          m_add_message_to_prc_log( ls_prc_log ).
        ENDIF.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.


  METHOD m_validate_data_rtyp_60.

    DATA :
      ls_prc_log TYPE zwty_i02_prc_log,
      lv_vbeln   TYPE /dbe/vbeln_va.

    DATA(ls_sub) = is_sub.

    LOOP AT it_i02_rtyp_60 INTO DATA(ls_rtyp_60).
      lv_vbeln = ls_rtyp_60-dealno.

* Read claims of order
      m_read_claims_of_order(
        EXPORTING
          iv_vbeln      =  lv_vbeln                " VSS Order Number
        IMPORTING
*          et_wtyd_order =                  " /DBE/WTYD_ORDER_COM
          et_pnwtyh     = DATA(lt_pnwtyh)                 " Dialog Table Header
          et_pnwtyv     = DATA(lt_pnwtyv)                 " Dialog Table Version
          et_pvwty      = DATA(lt_pvwty)                  " Dialog Table Item
      ).

      READ TABLE lt_pvwty INTO DATA(ls_pvwty) WITH KEY z_seq_no = ls_rtyp_60-dseqno.
      IF sy-subrc <> 0.
* Validate damage sequence number
        ls_prc_log = VALUE #( key_flds = ls_rtyp_60-key_flds
                              file_uuid = ls_rtyp_60-file_uuid
                              message = 'Invalid Damage Sequence Number'
                            ).
        m_add_message_to_prc_log( ls_prc_log ).

      ENDIF.


      READ TABLE lt_pnwtyv INTO DATA(ls_pnwtyv) WITH KEY kateg = 'OV'.
      IF sy-subrc EQ 0.
        READ TABLE lt_pvwty INTO ls_pvwty WITH KEY version_guid = ls_pnwtyv-pnguid
                                                   itmno = ls_rtyp_60-partno.
        IF sy-subrc <> 0.
* Validate opcode
          ls_prc_log = VALUE #( key_flds = ls_rtyp_60-key_flds
                      file_uuid = ls_rtyp_60-file_uuid
                      message = 'Invalid Item type'
                      status = gc_status-warning
                    ).
          m_add_message_to_prc_log( ls_prc_log ).
        ENDIF.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.


  METHOD m_validate_data_rtyp_recs.

    DATA(ls_sub) = is_sub.

    CLEAR :
      gt_i02_prc_log[],
      gv_counter.

    mv_date = sy-datum.
    mv_time = sy-uzeit.

* Validate record type 01
    m_validate_data_rtyp_01(
      EXPORTING
        is_sub         = is_sub
        it_i02_rtyp_01 = it_i02_rtyp_01
      ).

* Validate record type 10
    m_validate_data_rtyp_10(
      EXPORTING
        is_sub         = is_sub
        it_i02_rtyp_10 = it_i02_rtyp_10
      ).

* Validate record type 20
    m_validate_data_rtyp_20(
      EXPORTING
        is_sub         = is_sub
        it_i02_rtyp_20 = it_i02_rtyp_20
      ).

* Validate record type 22
    m_validate_data_rtyp_22(
      EXPORTING
        is_sub         = is_sub
        it_i02_rtyp_22 = it_i02_rtyp_22
      ).

*** Validate record type 50
**    m_validate_data_rtyp_50(
**      EXPORTING
**        is_sub         = is_sub
**        it_i02_rtyp_50 = it_i02_rtyp_50
**      ).
**
*** Validate record type 60
**    m_validate_data_rtyp_60(
**      EXPORTING
**        is_sub         = is_sub
**        it_i02_rtyp_60 = it_i02_rtyp_60
**      ).

    et_i02_prc_log[] = gt_i02_prc_log[].

  ENDMETHOD.
ENDCLASS.
