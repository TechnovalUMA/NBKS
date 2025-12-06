*&---------------------------------------------------------------------*
*& Include          ZI_WTY_PROCESS_I02_TOP
*&---------------------------------------------------------------------*

CLASS lcl_app DEFINITION DEFERRED.

TYPES :
  ty_t_hdr TYPE TABLE OF zwty_i02_tree_claim_s,   "zwty_i02_tree_file_s,
  ty_t_itm TYPE TABLE OF zwty_i02_tree_claim_s,   "zwty_i02_tree_order_s,
  ty_t_sub TYPE TABLE OF zwty_i02_tree_claim_s.

DATA :
  lo_obj          TYPE REF TO zcl_wty_process_i02,
  lo_app          TYPE REF TO lcl_app,

  gt_tab          TYPE zcl_wty_process_i02=>ty_t_tab,

  gv_filename     TYPE fileextern,
  gv_order        TYPE /dbe/vbeln_va,
  gv_status       TYPE zwty_de_status,

  gr_tree_cont    TYPE REF TO cl_gui_custom_container,
  gr_titl_cont    TYPE REF TO cl_gui_custom_container,
  gr_rtyp_cont    TYPE REF TO cl_gui_container,

  gr_grid         TYPE REF TO cl_gui_alv_grid,

  gr_alv_tree     TYPE REF TO cl_gui_alv_tree,
  gr_tree_toolbar TYPE REF TO cl_gui_toolbar,

  gr_cont_9001    TYPE REF TO cl_gui_custom_container,
  gr_cont_9002    TYPE REF TO cl_gui_custom_container,
  gr_cont_9003    TYPE REF TO cl_gui_custom_container,
  gr_cont_9004    TYPE REF TO cl_gui_custom_container,
  gr_cont_9005    TYPE REF TO cl_gui_custom_container,
  gr_cont_9006    TYPE REF TO cl_gui_custom_container,
  gr_cont_9007    TYPE REF TO cl_gui_custom_container,
  gr_cont_9008    TYPE REF TO cl_gui_custom_container,

  gr_grid_9001    TYPE REF TO cl_gui_alv_grid,
  gr_grid_9002    TYPE REF TO cl_gui_alv_grid,
  gr_grid_9003    TYPE REF TO cl_gui_alv_grid,
  gr_grid_9004    TYPE REF TO cl_gui_alv_grid,
  gr_grid_9005    TYPE REF TO cl_gui_alv_grid,
  gr_grid_9006    TYPE REF TO cl_gui_alv_grid,
  gr_grid_9007    TYPE REF TO cl_gui_alv_grid,
  gr_grid_9008    TYPE REF TO cl_gui_alv_grid,

  gt_i02_rtyp_01  TYPE zcl_wty_process_i02=>ty_t_i02_rtyp_01,
  gt_i02_rtyp_10  TYPE zcl_wty_process_i02=>ty_t_i02_rtyp_10,
  gt_i02_rtyp_20  TYPE zcl_wty_process_i02=>ty_t_i02_rtyp_20,
  gt_i02_rtyp_22  TYPE zcl_wty_process_i02=>ty_t_i02_rtyp_22,
  gt_i02_rtyp_28  TYPE zcl_wty_process_i02=>ty_t_i02_rtyp_28,
  gt_i02_rtyp_50  TYPE zcl_wty_process_i02=>ty_t_i02_rtyp_50,
  gt_i02_rtyp_60  TYPE zcl_wty_process_i02=>ty_t_i02_rtyp_60,
  gt_i02_prc_log  TYPE zcl_wty_process_i02=>ty_t_i02_prc_log,

  gv_init         TYPE xfeld,

  gt_hdr          TYPE ty_t_hdr,
  gt_itm          TYPE ty_t_itm,
  gt_sub          TYPE ty_t_sub,
  gt_empty        TYPE ty_t_sub.


CONSTANTS: BEGIN OF c_claims,
             tab1 LIKE sy-ucomm VALUE 'CLAIMS_F01',
             tab2 LIKE sy-ucomm VALUE 'CLAIMS_F10',
             tab3 LIKE sy-ucomm VALUE 'CLAIMS_F20',
             tab4 LIKE sy-ucomm VALUE 'CLAIMS_F22',
             tab5 LIKE sy-ucomm VALUE 'CLAIMS_F28',
             tab6 LIKE sy-ucomm VALUE 'CLAIMS_F50',
             tab7 LIKE sy-ucomm VALUE 'CLAIMS_F60',
             tab8 LIKE sy-ucomm VALUE 'CLAIMS_FPL',
           END OF c_claims.

CONTROLS:  claims TYPE TABSTRIP.

DATA: BEGIN OF g_claims,
        subscreen   LIKE sy-dynnr,
        prog        LIKE sy-repid VALUE 'ZR_WTY_PROCESS_I02',
        pressed_tab LIKE sy-ucomm VALUE c_claims-tab1,
      END OF g_claims.
DATA:      ok_code LIKE sy-ucomm.

CLASS lcl_app DEFINITION.

  PUBLIC SECTION.
    METHODS :
      m_f4_file,
      m_upload_file,
      m_scr_validations,

      m_get_data,

      m_init_objects,
      m_prep_title_container,
      m_prepare_header,

      m_prep_tree_container,
      m_prep_tree_alv,
      m_prep_tree_fcat,
      m_prep_tree_toolbar,
      m_prep_tree_event_register,
      m_prep_hierarchy,

      m_prep_grid_objects,
      m_prep_grid_alvs,

      m_prepare_alv IMPORTING iv_rectyp TYPE c
                    CHANGING  cr_grid   TYPE REF TO cl_gui_alv_grid
                              ct_data   TYPE ANY TABLE,

      m_fetch_alv_data,

      m_disp_alv IMPORTING iv_rectyp  TYPE c
                           is_layout  TYPE lvc_s_layo
                           is_variant TYPE disvariant
                 CHANGING  cr_grid    TYPE REF TO cl_gui_alv_grid
                           ct_fcat    TYPE lvc_t_fcat
                           ct_data    TYPE ANY TABLE,

      m_reload_alv_data,

      on_function_selected
        FOR EVENT function_selected OF cl_gui_toolbar
        IMPORTING fcode,

      on_checkbox_change
        FOR EVENT checkbox_change OF cl_gui_alv_tree
        IMPORTING checked fieldname node_key.

ENDCLASS.
