*&---------------------------------------------------------------------*
*& Include          ZI_WTY_PROCESS_I02_F01
*&---------------------------------------------------------------------*
CLASS lcl_app IMPLEMENTATION.

  METHOD m_f4_file.

    DATA:
      lv_rc    TYPE i,
      lt_files TYPE filetable.

    CALL METHOD cl_gui_frontend_services=>file_open_dialog(
      CHANGING
        file_table              = lt_files
        rc                      = lv_rc
      EXCEPTIONS
        file_open_dialog_failed = 1
        cntl_error              = 2
        error_no_gui            = 3
        not_supported_by_gui    = 4
        OTHERS                  = 5
    ).
    IF lv_rc GT 0.
      READ TABLE lt_files INDEX 1 INTO p_file.
    ENDIF.

  ENDMETHOD.

  METHOD m_upload_file.

    CALL METHOD cl_gui_frontend_services=>gui_upload(
      EXPORTING
        filename            = p_file
        filetype            = 'ASC'
        has_field_separator = 'X'
*       header_length       = 0
*       read_by_line        = 'X'
*       dat_mode            = space
        codepage            = '4110'
*       ignore_cerr         = abap_true
*       replacement         = '#'
*       virus_scan_profile  =
*  IMPORTING
*       filelength          =
*       header              =
      CHANGING
        data_tab            = gt_tab
    ).

  ENDMETHOD.

  METHOD m_scr_validations.

    CASE abap_true.
      WHEN rb_upl.
        IF p_file IS INITIAL.
          MESSAGE e000 WITH 'Input file to upload'.
        ENDIF.
      WHEN rb_prc.
        IF s_file IS INITIAL AND
           s_order IS INITIAL AND
           s_crtdt IS INITIAL.
          MESSAGE e000 WITH 'Provide inputs to select claims'.
        ELSE.
          SELECT f~file_uuid, o~dealno
            INTO TABLE @DATA(lt_data)
           FROM zwty_i02_files AS f
            INNER JOIN zwty_i02_rtyp_10 AS o
            ON f~file_uuid = o~file_uuid
          WHERE f~file_name IN @s_file
            AND o~dealno IN @s_order
            AND f~created_date IN @s_crtdt
            AND f~created_time IN @s_crttm
            AND f~status IN @s_status.
          IF sy-subrc <> 0.
            MESSAGE e000 WITH 'No claim(s) fetched for given criteria'.
          ENDIF.
        ENDIF.
      WHEN OTHERS.
    ENDCASE.
  ENDMETHOD.
  METHOD m_get_data.

    DATA :
      lv_vbeln TYPE /dbe/vbeln_va.

    SELECT f~file_uuid, f~file_name , o~dealno, o~whc
      INTO TABLE @DATA(lt_data)
      FROM zwty_i02_files AS f
      INNER JOIN zwty_i02_rtyp_10 AS o
      ON f~file_uuid = o~file_uuid
    WHERE f~file_name IN @s_file
      AND o~dealno IN @s_order
      AND f~created_date IN @s_crtdt
      AND f~created_time IN @s_crttm
      AND f~status IN @s_status.
    IF sy-subrc EQ 0.

      LOOP AT lt_data INTO DATA(ls_data).
        lv_vbeln = |{ ls_data-dealno ALPHA = IN }|.          "'2000000139'.
        lo_obj->m_read_claims_of_order(
          EXPORTING
            iv_vbeln      = lv_vbeln                 " VSS Order Number
          IMPORTING
            et_wtyd_order = DATA(lt_wtyd_order)
            et_pnwtyh     = DATA(lt_pnwtyh)                 " Dialog Table Header
            et_pnwtyv     = DATA(lt_pnwtyv)                 " Dialog Table Version
            et_pvwty      = DATA(lt_pvwty)                  " Dialog Table Item
        ).

        SORT lt_pnwtyh BY clmno DESCENDING.

        LOOP AT lt_pnwtyh INTO DATA(ls_pnwty).
          gt_sub = VALUE #( BASE gt_sub
                            (
                              file_uuid = ls_data-file_uuid
                              file_name = ls_data-file_name
                              dealno = |{ lv_vbeln ALPHA = OUT }|
                              whc = ls_data-whc
                              claimno = |{ ls_pnwty-clmno ALPHA = OUT }|
                              file_stat = ''
                              ord_stat = ''
                              astate = ls_pnwty-astate
                            )
                          ).
        ENDLOOP.

        CLEAR :
          lt_wtyd_order[],
          lt_pnwtyh[],
          lt_pnwtyv[],
          lt_pvwty[].
      ENDLOOP.

    ENDIF.
  ENDMETHOD.
  METHOD m_init_objects.

* Prepare title container
    m_prep_title_container( ).

* Prepare tree container
    m_prep_tree_container( ).

* Prepare grid objects
    m_prep_grid_objects( ).

  ENDMETHOD.
  METHOD m_prep_title_container.

    IF gr_titl_cont IS INITIAL.
* Create title container
      CREATE OBJECT gr_titl_cont
        EXPORTING
          container_name              = 'CC_TITLE'
        EXCEPTIONS
          cntl_error                  = 1
          cntl_system_error           = 2
          create_error                = 3
          lifetime_error              = 4
          lifetime_dynpro_dynpro_link = 5
          OTHERS                      = 6.
* Prepare title content
      lo_app->m_prepare_header( ).
    ENDIF.

  ENDMETHOD.
  METHOD m_prepare_header.

    DATA: lr_document TYPE REF TO cl_dd_document,
          lr_doctable TYPE REF TO cl_dd_table_element,
          lr_column1  TYPE REF TO cl_dd_area,
          lr_column2  TYPE REF TO cl_dd_area.
    DATA : lv_text TYPE sdydo_text_element.


    DATA : lv_count TYPE i.
    DATA : lv_cnt(6) TYPE n.

    CREATE OBJECT lr_document.

    CONCATENATE 'Claims ' 'Details'
               INTO lv_text
               SEPARATED BY space.

    CALL METHOD lr_document->add_text
      EXPORTING
        text         = lv_text
        sap_fontsize = cl_dd_area=>large.

    CALL METHOD lr_document->display_document
      EXPORTING
        parent = gr_titl_cont.

  ENDMETHOD.
  METHOD m_prep_tree_container.

* Create container for tree ALV
    CREATE OBJECT gr_tree_cont
      EXPORTING
        container_name = 'TREE_CONT'.

    IF gr_alv_tree IS INITIAL.
* Create Tree
      CREATE OBJECT gr_alv_tree
        EXPORTING
          parent                      = gr_tree_cont
          node_selection_mode         = cl_gui_column_tree=>node_sel_mode_multiple
          item_selection              = 'X'
          no_html_header              = 'X'
          no_toolbar                  = ''
        EXCEPTIONS
          cntl_error                  = 1
          cntl_system_error           = 2
          create_error                = 3
          lifetime_error              = 4
          illegal_node_selection_mode = 5
          failed                      = 6
          illegal_column_name         = 7.
      IF sy-subrc <> 0.
        MESSAGE x208(00) WITH 'ERROR'.                      "#EC NOTEXT
      ENDIF.

* Prepare TREE ALV
      m_prep_tree_alv( ).
    ENDIF.

  ENDMETHOD.
  METHOD m_prep_tree_alv.

* Prepare tree field catalog
    m_prep_tree_fcat( ).

* Prepare tree toolbar
    m_prep_tree_toolbar( ).

* Register events
    m_prep_tree_event_register( ).

* Prepare Hierarchy
    m_prep_hierarchy( ).

  ENDMETHOD.
  METHOD m_prep_tree_fcat.

    DATA :
      ls_hierarchy_header TYPE treev_hhdr,
      lt_fcat_tree        TYPE lvc_t_fcat.

* Prepare Hierarchy header

    ls_hierarchy_header-heading = 'File/Orders/Claims'.
    ls_hierarchy_header-tooltip = 'Process File/Orders'.
    ls_hierarchy_header-width = 35.
    ls_hierarchy_header-width_pix = ''.

* Prepare field catalog
    CALL FUNCTION 'LVC_FIELDCATALOG_MERGE'
      EXPORTING
        i_structure_name = 'ZWTY_I02_TREE_CLAIM_S'
      CHANGING
        ct_fieldcat      = lt_fcat_tree.

* Now change the fieldcatalog to hide fields and to determine
* some initial calculations for chosen fields.
    LOOP AT lt_fcat_tree ASSIGNING FIELD-SYMBOL(<lfs_fcat_tree>).
      CASE <lfs_fcat_tree>-fieldname.
        WHEN 'ASTATE'.
          <lfs_fcat_tree>-outputlen = 10.
        WHEN 'ORD_STAT' OR 'FILE_STAT'.
*§C1.Mark the column for icon output using parameter ICON in the
*    fieldcatalog.
* Interpret content of this column as icon of the form
* @xx@ or @xx\Q <Quickinfo> @.
* If you provide an icon via item layout for any item of this column
* it is ignored, i.e. the setting of the fieldcatalog wins.
          <lfs_fcat_tree>-icon = 'X'.
* hide columns which are already displayed in our tree
        WHEN OTHERS.
          <lfs_fcat_tree>-no_out = 'X'.
      ENDCASE.
    ENDLOOP.

    CALL METHOD gr_alv_tree->set_table_for_first_display
      EXPORTING
        is_hierarchy_header = ls_hierarchy_header
      CHANGING
        it_fieldcatalog     = lt_fcat_tree
        it_outtab           = gt_empty. "table must be empty !


  ENDMETHOD.
  METHOD m_prep_tree_toolbar.

    CALL METHOD gr_alv_tree->get_toolbar_object
      IMPORTING
        er_toolbar = gr_tree_toolbar.

    CHECK NOT gr_tree_toolbar IS INITIAL. "could happen if you do not use the
    "standard toolbar

* Add buttons
* §2.Modify toolbar with methods of CL_GUI_TOOLBAR:
    CALL METHOD gr_tree_toolbar->add_button
      EXPORTING
        fcode     = 'SALL'
        icon      = '@4B@'
        butn_type = cntb_btype_button
        text      = ''
        quickinfo = TEXT-902.   "Display order(s)

    CALL METHOD gr_tree_toolbar->add_button
      EXPORTING
        fcode     = 'DSEL'
        icon      = '@4D@'
        butn_type = cntb_btype_button
        text      = ''
        quickinfo = TEXT-902.   "Display order(s)

    CALL METHOD gr_tree_toolbar->add_button
      EXPORTING
        fcode     = 'DISP'
        icon      = '@10@'
        butn_type = cntb_btype_button
        text      = ''
        quickinfo = TEXT-902.   "Display order(s)

* add seperator to toolbar
    CALL METHOD gr_tree_toolbar->add_button
      EXPORTING
        fcode     = ''
        icon      = ''
        butn_type = cntb_btype_sep.

* add Standard Button to toolbar (for Processing)
    CALL METHOD gr_tree_toolbar->add_button
      EXPORTING
        fcode     = 'PRCS'
        icon      = '@15@'
        butn_type = cntb_btype_button
        text      = ''
        quickinfo = TEXT-901.   "Process order(s)



* Delete buttons

    CALL METHOD gr_tree_toolbar->delete_button
      EXPORTING
        fcode            = cl_alv_tree_base=>mc_fc_calculate
      EXCEPTIONS
        cntl_error       = 1
        cntb_error_fcode = 2
        OTHERS           = 3.

    CALL METHOD gr_tree_toolbar->delete_button
      EXPORTING
        fcode            = cl_alv_tree_base=>mc_fc_print_back
      EXCEPTIONS
        cntl_error       = 1
        cntb_error_fcode = 2
        OTHERS           = 3.

    CALL METHOD gr_tree_toolbar->delete_button
      EXPORTING
        fcode            = cl_alv_tree_base=>mc_fc_load_variant
      EXCEPTIONS
        cntl_error       = 1
        cntb_error_fcode = 2
        OTHERS           = 3.

  ENDMETHOD.
  METHOD m_prep_tree_event_register.

    DATA:
      lt_events TYPE cntl_simple_events,
      ls_event  TYPE cntl_simple_event.

    CALL METHOD gr_alv_tree->get_registered_events
      IMPORTING
        events = lt_events.

* define the events which will be passed to the backend
    ls_event-eventid = cl_gui_column_tree=>eventid_expand_no_children.
    APPEND ls_event TO lt_events.
    ls_event-eventid = cl_gui_column_tree=>eventid_checkbox_change.
    APPEND ls_event TO lt_events.
    ls_event-eventid = cl_gui_column_tree=>eventid_header_context_men_req.
    APPEND ls_event TO lt_events.
    ls_event-eventid = cl_gui_column_tree=>eventid_node_context_menu_req.
    APPEND ls_event TO lt_events.
    ls_event-eventid = cl_gui_column_tree=>eventid_item_context_menu_req.
    APPEND ls_event TO lt_events.
    ls_event-eventid = cl_gui_column_tree=>eventid_header_click.
    APPEND ls_event TO lt_events.
    ls_event-eventid = cl_gui_column_tree=>eventid_item_keypress.
    APPEND ls_event TO lt_events.
    ls_event-eventid = cl_gui_column_tree=>eventid_item_double_click.
    APPEND ls_event TO lt_events.

    CALL METHOD gr_alv_tree->set_registered_events
      EXPORTING
        events = lt_events.

    SET HANDLER lo_app->on_function_selected FOR gr_tree_toolbar.
    SET HANDLER lo_app->on_checkbox_change FOR gr_alv_tree.

  ENDMETHOD.
  METHOD m_prep_hierarchy.

    DATA:
      ls_layout_node  TYPE lvc_s_layn,
      lt_item_layout  TYPE lvc_t_layi,
      ls_item_layout  TYPE lvc_s_layi,
      lv_top_key      TYPE lvc_nkey,

* key variables (to refer to the last inserted folder in hierarchy)
      l_file_key      TYPE lvc_nkey,
      l_order_key     TYPE lvc_nkey,
      l_last_key      TYPE lvc_nkey,

* node-layout
      l_node_text     TYPE lvc_value,
      l_file_text(15) TYPE c,
      l_image         TYPE tv_image.

* As a default, ALV Tree adds nodes as leaf nodes.
* You may add a _folder_ explicitly
* by using structure lvc_s_layn (node layout)

    ls_layout_node-isfolder = 'X'.   "=>add a folder, NOT a leaf
    ls_layout_node-n_image = ''. "=>Display an icon

    CALL METHOD gr_alv_tree->add_node
      EXPORTING
        i_relat_node_key = ''
        i_relationship   = cl_gui_column_tree=>relat_last_child
        i_node_text      = 'Orders'
        is_node_layout   = ls_layout_node
      IMPORTING
        e_new_node_key   = lv_top_key.


* Place a checkbox using item layout
    ls_item_layout-fieldname = gr_alv_tree->c_hierarchy_column_name.
    ls_item_layout-class   = cl_gui_column_tree=>item_class_checkbox.
    ls_item_layout-editable = 'X'.
    APPEND ls_item_layout TO lt_item_layout.


    LOOP AT gt_sub INTO DATA(ls_sub_wa).
      DATA(lv_tabix) = sy-tabix.

      AT NEW file_uuid.
        READ TABLE gt_sub INTO DATA(ls_sub) INDEX lv_tabix.
        IF sy-subrc EQ 0.

          LOOP AT gt_sub INTO ls_sub WHERE file_uuid = ls_sub-file_uuid
                                       AND astate <> 'B020'.
            ls_sub-file_stat = zcl_wty_process_i02=>gc_icon-yellow.
            EXIT.
          ENDLOOP.
          IF sy-subrc <> 0.
            ls_sub-file_stat = zcl_wty_process_i02=>gc_icon-green.
          ENDIF.

          CLEAR :
            ls_sub-astate.
          CALL METHOD gr_alv_tree->add_node
            EXPORTING
              i_relat_node_key = lv_top_key
              i_relationship   = cl_gui_column_tree=>relat_last_child
              i_node_text      = |File : { ls_sub-file_name }|
              is_outtab_line   = ls_sub
*             is_node_layout   = l_layout_node
*             it_item_layout   = lt_layout_item
            IMPORTING
              e_new_node_key   = l_file_key.
        ENDIF.
      ENDAT.

      AT NEW dealno.
        READ TABLE gt_sub INTO ls_sub INDEX lv_tabix.
        IF sy-subrc EQ 0.

          LOOP AT gt_sub INTO ls_sub WHERE file_uuid = ls_sub-file_uuid
                                       AND dealno = ls_sub-dealno
                                       AND astate <> 'B020'.
            ls_sub-ord_stat = zcl_wty_process_i02=>gc_icon-yellow.
            EXIT.
          ENDLOOP.
          IF sy-subrc <> 0.
            ls_sub-ord_stat = zcl_wty_process_i02=>gc_icon-green.
          ENDIF.

          CLEAR :
            ls_sub-file_stat,
            ls_sub-astate.

          CALL METHOD gr_alv_tree->add_node
            EXPORTING
              i_relat_node_key = l_file_key
              i_relationship   = cl_gui_column_tree=>relat_last_child
              i_node_text      = |Order : { ls_sub-dealno ALPHA = OUT }|
              is_outtab_line   = ls_sub
*             is_node_layout   = l_layout_node
              it_item_layout   = lt_item_layout
            IMPORTING
              e_new_node_key   = l_order_key.
        ENDIF.
      ENDAT.

      AT NEW claimno.
        READ TABLE gt_sub INTO ls_sub INDEX lv_tabix.
        IF sy-subrc EQ 0.
          CLEAR : ls_sub-file_stat, ls_sub-ord_stat.
          CALL METHOD gr_alv_tree->add_node
            EXPORTING
              i_relat_node_key = l_order_key
              i_relationship   = cl_gui_column_tree=>relat_last_child
              i_node_text      = |Claim : { ls_sub-claimno ALPHA = OUT }|
              is_outtab_line   = ls_sub
*             is_node_layout   = l_layout_node
*             it_item_layout   = lt_layout_item
            IMPORTING
              e_new_node_key   = l_last_key.
        ENDIF.
      ENDAT.
    ENDLOOP.

* Expand top node
    CALL METHOD gr_alv_tree->expand_node
      EXPORTING
        i_node_key = lv_top_key.

* Send update to frontend about tree alv changes
    CALL METHOD gr_alv_tree->frontend_update.

    CALL METHOD cl_gui_cfw=>flush.

  ENDMETHOD.
  METHOD m_prep_grid_objects.

    IF gr_cont_9001 IS INITIAL.
* Create Container
      CREATE OBJECT gr_cont_9001
        EXPORTING
          container_name = 'CC_9001'.
      IF sy-subrc EQ 0.
* Creating Grid
        CREATE OBJECT gr_grid_9001
          EXPORTING
            i_parent = gr_cont_9001.
      ENDIF.
    ENDIF.

    IF gr_cont_9002 IS INITIAL.
* Create Container
      CREATE OBJECT gr_cont_9002
        EXPORTING
          container_name = 'CC_9002'.
      IF sy-subrc EQ 0.
* Creating Grid
        CREATE OBJECT gr_grid_9002
          EXPORTING
            i_parent = gr_cont_9002.
      ENDIF.
    ENDIF.

    IF gr_cont_9003 IS INITIAL.
* Create Container
      CREATE OBJECT gr_cont_9003
        EXPORTING
          container_name = 'CC_9003'.
      IF sy-subrc EQ 0.
* Creating Grid
        CREATE OBJECT gr_grid_9003
          EXPORTING
            i_parent = gr_cont_9003.
      ENDIF.
    ENDIF.

    IF gr_cont_9004 IS INITIAL.
* Create Container
      CREATE OBJECT gr_cont_9004
        EXPORTING
          container_name = 'CC_9004'.
      IF sy-subrc EQ 0.
* Creating Grid
        CREATE OBJECT gr_grid_9004
          EXPORTING
            i_parent = gr_cont_9004.
      ENDIF.
    ENDIF.

    IF gr_cont_9005 IS INITIAL.
* Create Container
      CREATE OBJECT gr_cont_9005
        EXPORTING
          container_name = 'CC_9005'.
      IF sy-subrc EQ 0.
* Creating Grid
        CREATE OBJECT gr_grid_9005
          EXPORTING
            i_parent = gr_cont_9005.
      ENDIF.
    ENDIF.

    IF gr_cont_9006 IS INITIAL.
* Create Container
      CREATE OBJECT gr_cont_9006
        EXPORTING
          container_name = 'CC_9006'.
      IF sy-subrc EQ 0.
* Creating Grid
        CREATE OBJECT gr_grid_9006
          EXPORTING
            i_parent = gr_cont_9006.
      ENDIF.
    ENDIF.

    IF gr_cont_9007 IS INITIAL.
* Create Container
      CREATE OBJECT gr_cont_9007
        EXPORTING
          container_name = 'CC_9007'.
      IF sy-subrc EQ 0.
* Creating Grid
        CREATE OBJECT gr_grid_9007
          EXPORTING
            i_parent = gr_cont_9007.
      ENDIF.
    ENDIF.

    IF gr_cont_9008 IS INITIAL.
* Create Container
      CREATE OBJECT gr_cont_9008
        EXPORTING
          container_name = 'CC_9008'.
      IF sy-subrc EQ 0.
* Creating Grid
        CREATE OBJECT gr_grid_9008
          EXPORTING
            i_parent = gr_cont_9008.
      ENDIF.
    ENDIF.

* Prepare ALVs
    m_prep_grid_alvs( ).

  ENDMETHOD.
  METHOD m_prep_grid_alvs.

    DATA :
      lt_fcat    TYPE lvc_t_fcat,
      ls_layout  TYPE lvc_s_layo,
      ls_variant TYPE disvariant.

* Record type 01
    m_prepare_alv(
      EXPORTING
        iv_rectyp = '01'
      CHANGING
        cr_grid   = gr_grid_9001
        ct_data   = gt_i02_rtyp_01
    ).

* Record type 10
    m_prepare_alv(
      EXPORTING
        iv_rectyp = '10'
      CHANGING
        cr_grid   = gr_grid_9002
        ct_data   = gt_i02_rtyp_10
    ).

* Record type 20
    m_prepare_alv(
      EXPORTING
        iv_rectyp = '20'
      CHANGING
        cr_grid   = gr_grid_9003
        ct_data   = gt_i02_rtyp_20
    ).

* Record type 22
    m_prepare_alv(
      EXPORTING
        iv_rectyp = '22'
      CHANGING
        cr_grid   = gr_grid_9004
        ct_data   = gt_i02_rtyp_22
    ).

* Record type 28
    m_prepare_alv(
      EXPORTING
        iv_rectyp = '28'
      CHANGING
        cr_grid   = gr_grid_9005
        ct_data   = gt_i02_rtyp_28
    ).

* Record type 50
    m_prepare_alv(
      EXPORTING
        iv_rectyp = '50'
      CHANGING
        cr_grid   = gr_grid_9006
        ct_data   = gt_i02_rtyp_50
    ).

* Record type 60
    m_prepare_alv(
      EXPORTING
        iv_rectyp = '60'
      CHANGING
        cr_grid   = gr_grid_9007
        ct_data   = gt_i02_rtyp_60
    ).

* Processing Log
    m_prepare_alv(
      EXPORTING
        iv_rectyp = 'PL'
      CHANGING
        cr_grid   = gr_grid_9008
        ct_data   = gt_i02_prc_log
    ).

  ENDMETHOD.
  METHOD m_prepare_alv.

    DATA :
      lv_struct_name TYPE dd02l-tabname,
      lt_fcat        TYPE lvc_t_fcat,
      ls_layout      TYPE lvc_s_layo,
      ls_variant     TYPE disvariant.

    CASE iv_rectyp.
      WHEN '01'.
        ls_layout-grid_title = 'Records of Recordtype 01'.
        lv_struct_name = 'ZWTY_I02_RTYP_01'.
      WHEN '10'.
        ls_layout-grid_title = 'Records of Recordtype 10'.
        lv_struct_name = 'ZWTY_I02_RTYP_10'.
      WHEN '20'.
        ls_layout-grid_title = 'Records of Recordtype 20'.
        lv_struct_name = 'ZWTY_I02_RTYP_20'.
      WHEN '22'.
        ls_layout-grid_title = 'Records of Recordtype 22'.
        lv_struct_name = 'ZWTY_I02_RTYP_22'.
      WHEN '28'.
        ls_layout-grid_title = 'Records of Recordtype 28'.
        lv_struct_name = 'ZWTY_I02_RTYP_28'.
      WHEN '50'.
        ls_layout-grid_title = 'Records of Recordtype 50'.
        lv_struct_name = 'ZWTY_I02_RTYP_50'.
      WHEN '60'.
        ls_layout-grid_title = 'Records of Recordtype 60'.
        lv_struct_name = 'ZWTY_I02_RTYP_60'.
      WHEN 'PL'.
        ls_layout-grid_title = 'Records of Processing Log'.
        lv_struct_name = 'ZWTY_I02_PRC_LOG'.

    ENDCASE.

    ls_variant-report = sy-repid.

    ls_layout-zebra = abap_true.
    ls_layout-smalltitle = abap_true.
    ls_layout-cwidth_opt = abap_true.

    CALL FUNCTION 'LVC_FIELDCATALOG_MERGE'
      EXPORTING
        i_structure_name       = lv_struct_name
      CHANGING
        ct_fieldcat            = lt_fcat
      EXCEPTIONS
        inconsistent_interface = 1
        program_error          = 2
        OTHERS                 = 3.

    DATA :
      lr_struct_desc TYPE REF TO cl_abap_structdescr,
      lr_struc_ref   TYPE REF TO data.

    FIELD-SYMBOLS :
      <lfs_struct> TYPE any.

    cl_abap_tabledescr=>describe_by_name(
            EXPORTING p_name = lv_struct_name
            RECEIVING p_descr_ref = DATA(lr_type_desc)
            EXCEPTIONS type_not_found = 4 ).

    lr_struct_desc ?= lr_type_desc.
    DATA(lt_components) =  lr_struct_desc->get_ddic_field_list( p_including_substructres = abap_true ).

    LOOP AT lt_fcat ASSIGNING FIELD-SYMBOL(<lfs_fcat>).

      <lfs_fcat>-col_opt = abap_false.
      CASE <lfs_fcat>-fieldname.
        WHEN 'CNTRY' OR 'DEALER' OR 'DEALNO' OR 'DSEQNO' OR 'LFDNUM'
              OR 'COUNTER'.
          <lfs_fcat>-outputlen = 2.
*      	  <lfs_fcat>-fix_column = abap_false.
        WHEN 'RECTYP'.
          CASE iv_rectyp.
            WHEN '01' OR '10' OR '20' OR '22' OR '28' OR '50' OR '60'.
              <lfs_fcat>-no_out = abap_true.
            WHEN OTHERS.
          ENDCASE.
        WHEN 'FIKEY' OR 'FILE_UUID'.
          <lfs_fcat>-no_out = abap_true.
        WHEN OTHERS.
          <lfs_fcat>-key = abap_false.
      ENDCASE.

      READ TABLE lt_components INTO DATA(ls_comp)
                    WITH KEY fieldname = <lfs_fcat>-fieldname.
      IF sy-subrc EQ 0.
        <lfs_fcat>-scrtext_s = ls_comp-fieldtext+0(10).
        <lfs_fcat>-scrtext_m = ls_comp-fieldtext+0(20).
        <lfs_fcat>-scrtext_l = ls_comp-fieldtext+0(40).
        <lfs_fcat>-reptext = ls_comp-fieldtext.
        <lfs_fcat>-outputlen = ls_comp-leng.
        <lfs_fcat>-dd_outlen = ls_comp-leng.
        <lfs_fcat>-intlen = ls_comp-leng.
      ENDIF.
    ENDLOOP.

    m_disp_alv(
      EXPORTING
        iv_rectyp  = iv_rectyp
        is_layout  = ls_layout
        is_variant = ls_variant
      CHANGING
        cr_grid    = cr_grid
        ct_fcat    = lt_fcat
        ct_data    = ct_data
    ).

  ENDMETHOD.
  METHOD m_fetch_alv_data.

  ENDMETHOD.
  METHOD m_disp_alv.

    cr_grid->set_table_for_first_display(
      EXPORTING
        is_variant                    = is_variant
        i_save                        = 'A'
        is_layout                     = is_layout
      CHANGING
        it_outtab                     = ct_data
        it_fieldcatalog               = ct_fcat
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        OTHERS                        = 4
        ).
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                  WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.

    ENDIF.

    cr_grid->refresh_table_display( ).

  ENDMETHOD.
  METHOD on_checkbox_change.

*    gr_alv_tree->get_checked_items(
*      IMPORTING
*        et_checked_items = DATA(lt_chk_items)                 " Item table
*    ).

  ENDMETHOD.
  METHOD on_function_selected.

    DATA: lt_selected_nodes TYPE lvc_t_nkey,
          l_selected_node   TYPE lvc_nkey,
          l_rc              TYPE c,
          ls_item_laci      TYPE lvc_s_laci,
          lt_item_laci      TYPE lvc_t_laci,
          ls_sub            TYPE zwty_i02_tree_claim_s,
          ls_sub_claim      TYPE zwty_i02_tree_claim_s,
          lv_stat           TYPE char10.

* §5. Query the function codes of the toolbar in your implementation.
    CASE fcode.
      WHEN 'DSEL' OR 'SALL'.
        gr_alv_tree->get_top_node(
                  IMPORTING
                    e_node_key        = DATA(lv_top_key)                  " node_key
                  EXCEPTIONS
                    cntl_system_error = 1                " "
                    failed            = 2                " General Error
                    OTHERS            = 3
                ).

        gr_alv_tree->get_children(
          EXPORTING
            i_node_key         =  lv_top_key                " Parent Node Key
          IMPORTING
            et_children        =  DATA(lt_files_key)                " Node Key Table of Children
          EXCEPTIONS
            historic_error     = 1                " Root Node is '&VIRTUALROOT'
            node_key_not_found = 2                " Node not Found in Model
            OTHERS             = 3
        ).


        LOOP AT lt_files_key INTO DATA(lv_file_key).

          CASE fcode.
            WHEN 'SALL'.
* Expand top node
              CALL METHOD gr_alv_tree->expand_node
                EXPORTING
                  i_node_key = lv_file_key.
            WHEN OTHERS.
          ENDCASE.
          gr_alv_tree->get_children(
            EXPORTING
              i_node_key         =  lv_file_key                " Parent Node Key
            IMPORTING
              et_children        =  DATA(lt_orders_key)                " Node Key Table of Children
            EXCEPTIONS
              historic_error     = 1                " Root Node is '&VIRTUALROOT'
              node_key_not_found = 2                " Node not Found in Model
              OTHERS             = 3
          ).

          LOOP AT lt_orders_key INTO DATA(lv_order_key).
* Uncheck the order
            CLEAR : lt_item_laci[].
            ls_item_laci-fieldname = gr_alv_tree->c_hierarchy_column_name.
            ls_item_laci-class   = cl_gui_column_tree=>item_class_checkbox.

            CASE fcode.
              WHEN 'SALL'.
                ls_item_laci-chosen = abap_true.
                ls_item_laci-u_chosen = abap_true.
              WHEN 'DSEL'.
                ls_item_laci-chosen = abap_false.
                ls_item_laci-u_chosen = abap_true.
            ENDCASE.

            APPEND ls_item_laci TO lt_item_laci.

            CLEAR :
              ls_sub.
* Read the line
            gr_alv_tree->get_outtab_line(
              EXPORTING
                i_node_key    = lv_order_key
              IMPORTING
                e_outtab_line = ls_sub
               ).

* Change the node
            gr_alv_tree->change_node(
              EXPORTING
                i_node_key     = lv_order_key
                i_outtab_line  = ls_sub
                it_item_layout = lt_item_laci
              EXCEPTIONS
               node_not_found = 1
               OTHERS         = 2
              ).

          ENDLOOP.
          CLEAR :
            lt_orders_key[].
        ENDLOOP.
        CLEAR :
          lt_files_key[].

        CALL METHOD gr_alv_tree->frontend_update.

        CALL METHOD cl_gui_cfw=>flush.
      WHEN 'PRCS'.
* Determine which line is selected

        gr_alv_tree->get_checked_items(
          IMPORTING
            et_checked_items = DATA(lt_chk_items)                 " Item table
        ).

        LOOP AT lt_chk_items INTO DATA(ls_chk_item).

* Read the line
          gr_alv_tree->get_outtab_line(
            EXPORTING
              i_node_key    = ls_chk_item-nodekey
            IMPORTING
              e_outtab_line = ls_sub
             ).

* Process the claim
          lo_obj->m_process_order(
            CHANGING
              cs_sub = ls_sub                 " Order List
          ).

* Update the status
          gr_alv_tree->change_item(
          EXPORTING
            i_node_key  = ls_chk_item-nodekey
            i_fieldname = 'ORD_STAT'
            i_data      = ls_sub-astate
            ).

        ENDLOOP.
        IF sy-subrc <> 0.
          MESSAGE i000(0k) WITH 'Please select an order node.'(900).
        ENDIF.

* Reload Grid ALV data
        m_reload_alv_data( ).

        LOOP AT lt_chk_items INTO ls_chk_item.

* Read the line
          gr_alv_tree->get_outtab_line(
            EXPORTING
              i_node_key    = ls_chk_item-nodekey
            IMPORTING
              e_outtab_line = ls_sub
             ).

          IF ls_chk_item-nodekey IS NOT INITIAL.
            gr_alv_tree->get_children(
              EXPORTING
                i_node_key         = ls_chk_item-nodekey                  " Parent Node Key
              IMPORTING
                et_children        = DATA(lt_child_claims)                 " Node Key Table of Children
              EXCEPTIONS
                historic_error     = 1                " Root Node is '&VIRTUALROOT'
                node_key_not_found = 2                " Node not Found in Model
                OTHERS             = 3
            ).

            lo_obj->m_read_claims_of_order(
              EXPORTING
                iv_vbeln      = ls_sub-dealno                 " VSS Order Number
              IMPORTING
                et_pnwtyh     = DATA(lt_pnwtyh_clm)                 " Dialog Table Header
            ).
            LOOP AT lt_child_claims INTO DATA(lv_claim_node_key).
* Read the line
              CLEAR :
                ls_sub_claim.
              gr_alv_tree->get_outtab_line(
                EXPORTING
                  i_node_key    = lv_claim_node_key
                IMPORTING
                  e_outtab_line = ls_sub_claim
                 ).

              READ TABLE lt_pnwtyh_clm INTO DATA(ls_clm) WITH KEY clmno = |{ ls_sub_claim-claimno ALPHA = IN }|.
              IF sy-subrc EQ 0.
                IF ls_clm-astate <> ls_sub_claim-astate.
                  gr_alv_tree->change_item(
                    EXPORTING
                      i_node_key  = lv_claim_node_key
                      i_fieldname = 'ASTATE'
                      i_data      = ls_clm-astate
                    ).
                ENDIF.
              ENDIF.
            ENDLOOP.
            CLEAR :
              lt_child_claims[],
              lt_pnwtyh_clm[].
          ENDIF.

* Uncheck the order
          CLEAR : lt_item_laci[].
          ls_item_laci-fieldname = gr_alv_tree->c_hierarchy_column_name.
          ls_item_laci-class   = cl_gui_column_tree=>item_class_checkbox.
          ls_item_laci-u_chosen = abap_true.

          APPEND ls_item_laci TO lt_item_laci.

          gr_alv_tree->change_node(
            EXPORTING
              i_node_key     = ls_chk_item-nodekey
              i_outtab_line  = ls_sub
              it_item_layout = lt_item_laci
            EXCEPTIONS
             node_not_found = 1
             OTHERS         = 2
            ).

          gr_alv_tree->get_parent(
            EXPORTING
              i_node_key        =  ls_chk_item-nodekey                " Node
            IMPORTING
              e_parent_node_key =  DATA(lv_parent_node_key)                " Parent
          ).

          IF lv_parent_node_key IS NOT INITIAL.

            gr_alv_tree->get_children(
              EXPORTING
                i_node_key         = lv_parent_node_key                  " Parent Node Key
              IMPORTING
                et_children        = DATA(lt_children)                 " Node Key Table of Children
              EXCEPTIONS
                historic_error     = 1                " Root Node is '&VIRTUALROOT'
                node_key_not_found = 2                " Node not Found in Model
                OTHERS             = 3
            ).

            CLEAR :
              lv_stat.
            LOOP AT lt_children INTO DATA(lv_children).

* Read the line
              gr_alv_tree->get_outtab_line(
                EXPORTING
                  i_node_key    = lv_children
                IMPORTING
                  e_outtab_line = ls_sub
                 ).

* At least one order is in red/yellow, set the file as the same state
              IF lv_stat IS INITIAL.
                lv_stat = ls_sub-ord_stat.
              ELSE.
                CASE ls_sub-ord_stat.
                  WHEN zcl_wty_process_i02=>gc_icon-green.

                  WHEN zcl_wty_process_i02=>gc_icon-yellow.
                    IF lv_stat <> zcl_wty_process_i02=>gc_icon-red.
                      lv_stat = ls_sub-ord_stat.
                    ENDIF.
                  WHEN zcl_wty_process_i02=>gc_icon-red.
                    lv_stat = ls_sub-ord_stat.
                ENDCASE.
              ENDIF.

            ENDLOOP.

            gr_alv_tree->change_item(
              EXPORTING
                i_node_key  = lv_parent_node_key
                i_fieldname = 'FILE_STAT'
                i_data      = lv_stat   "c_icon-yellow
              ).
          ENDIF.
        ENDLOOP.
*        CALL METHOD cl_gui_cfw=>flush.

        CALL METHOD gr_alv_tree->frontend_update.

      WHEN 'DISP'.
        m_reload_alv_data( ).

    ENDCASE.
  ENDMETHOD.
  METHOD m_reload_alv_data.

    DATA:
      ls_item_laci TYPE lvc_s_laci,
      lt_item_laci TYPE lvc_t_laci,
      ls_sub       TYPE zwty_i02_tree_claim_s,
      lv_stat      TYPE char10.

    CLEAR :
      gt_i02_rtyp_01[],
      gt_i02_rtyp_10[],
      gt_i02_rtyp_20[],
      gt_i02_rtyp_22[],
      gt_i02_rtyp_28[],
      gt_i02_rtyp_50[],
      gt_i02_rtyp_60[],
      gt_i02_prc_log[].

    gr_alv_tree->get_checked_items(
          IMPORTING
            et_checked_items = DATA(lt_chk_items)                 " Item table
        ).

    LOOP AT lt_chk_items INTO DATA(ls_chk_item).

      gr_alv_tree->get_outtab_line(
        EXPORTING
          i_node_key     = ls_chk_item-nodekey
        IMPORTING
          e_outtab_line  = ls_sub
          et_item_layout = DATA(lt_item_layout)
          ).

*      ls_sub-dealno = ls_sub-dealno+1.

      lo_obj->m_get_data_rtyp_recs(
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

      APPEND LINES OF :
        lt_i02_rtyp_01 TO gt_i02_rtyp_01,
        lt_i02_rtyp_10 TO gt_i02_rtyp_10,
        lt_i02_rtyp_20 TO gt_i02_rtyp_20,
        lt_i02_rtyp_22 TO gt_i02_rtyp_22,
        lt_i02_rtyp_28 TO gt_i02_rtyp_28,
        lt_i02_rtyp_50 TO gt_i02_rtyp_50,
        lt_i02_rtyp_60 TO gt_i02_rtyp_60,
        lt_i02_prc_log TO gt_i02_prc_log.

      CLEAR :
        lt_i02_rtyp_01[],
        lt_i02_rtyp_10[],
        lt_i02_rtyp_20[],
        lt_i02_rtyp_22[],
        lt_i02_rtyp_28[],
        lt_i02_rtyp_50[],
        lt_i02_rtyp_60[],
        lt_i02_prc_log[].

    ENDLOOP.

    gr_grid_9001->refresh_table_display( ).
    gr_grid_9002->refresh_table_display( ).
    gr_grid_9003->refresh_table_display( ).
    gr_grid_9004->refresh_table_display( ).
    gr_grid_9005->refresh_table_display( ).
    gr_grid_9006->refresh_table_display( ).
    gr_grid_9007->refresh_table_display( ).
    gr_grid_9008->refresh_table_display( ).

  ENDMETHOD.

ENDCLASS.
