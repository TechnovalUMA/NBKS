FUNCTION-POOL ZWTY_DBE_ORDER_UI1 MESSAGE-ID /dbe/common.

* INCLUDE LZWTY_DBE_ORDER_UI1D...            " Local class definition

* Account Assignment Screen Substitution between 2204 and 3204
DATA gv_accounting_dynnr TYPE sydynnr.
DATA gv_accounting_repid TYPE syrepid.

* ==== Common declarations ========================================BEGIN

* ==== Common declarations in /DBE/LORDER_UI1TOP and /DBE/LORDER_UITOP
* We'll use the same name for global variables to have future
* compatibility with Order Main when we'll copy this FUGR in the
* original /DBE/ORDER_UI


* --- Includes
INCLUDE /dbe/constants.



* --- Including of Type Pools
TYPE-POOLS:
vrm, /dbe/, slis, icon.
************************************************************************
* Types definitions
************************************************************************
TYPES:
  BEGIN OF t_s_acc_f4,
    kostl        TYPE kostl,
    kostl_text   TYPE ktext,
    kstar        TYPE kstar,
    kstar_text   TYPE ktext,
    int_ord      TYPE aufnr,
    int_ord_text TYPE auftext,
    kunre        TYPE kunre,
  END OF t_s_acc_f4.

TYPES:
  t_t_acc_f4 TYPE STANDARD TABLE OF t_s_acc_f4.

TYPES:
  BEGIN OF t_s_katyp_f4,
    wert TYPE cskb-katyp,
  END OF t_s_katyp_f4.

TYPES:
  t_t_katyp_f4 TYPE STANDARD TABLE OF t_s_katyp_f4.

TYPES:
  BEGIN OF t_s_acctype_f4,
    acctype TYPE /dbe/ac_as_typ,
    text    TYPE bezei20,
  END OF t_s_acctype_f4.

TYPES:
  t_t_acctype_f4  TYPE STANDARD TABLE OF t_s_acctype_f4.


TYPES:
  BEGIN OF ustyp_parameters.
    INCLUDE    STRUCTURE usparam.
TYPES:     END OF ustyp_parameters.
TYPES: ustyp_t_parameters TYPE ustyp_parameters     OCCURS 30.

************************************************************************
* Constants
************************************************************************
CONSTANTS:
  gc_acc_type_cost   TYPE  /dbe/work_type VALUE '1',
  gc_acc_type_costce TYPE  /dbe/work_type VALUE '2',
  gc_acc_type_intord TYPE  /dbe/work_type VALUE '3'.
************************************************************************

DATA: ok_code   LIKE sy-ucomm.
DATA: go_order  TYPE REF TO /dbe/cl_order.
DATA: go_order_ui TYPE REF TO /dbe/cl_order_ui.



* ==== Common declarations ======================================== END


*--> define the custom-container
DATA: go_deb_tedit_custom_container TYPE REF TO cl_gui_custom_container.

*--> define the texedit control
DATA: gt_deb_address TYPE STANDARD TABLE OF text80,
      go_deb_tedit   TYPE REF TO cl_gui_textedit.


* Order header data Screen 2231 parts warranty
* (This was added here because screen 2231 isnot handled in an
* include of its own. See /DBE/lorder_uio28)
DATA: go_alv_grid_2231  TYPE REF TO cl_gui_alv_grid.
DATA: go_alv_cont_2231  TYPE REF TO cl_gui_custom_container.
DATA: gt_wty_parts      TYPE     /dbe/wty_parts_tt.


* item data...
*--> data-table and fieldcatalogue of the item alv
DATA: gt_item_list         TYPE TABLE OF /dbe/s_pos_tc,
      gt_item_alv_fieldcat TYPE lvc_t_fcat.

DATA go_badi_order_ui_main TYPE REF TO /dbe/badi_order_ui_main.

* The next declaration area is specific for the new development and
* should be copied (CUT & PASTE) into /DBE/ORDER_UI
*=======================================================================

*new constants
* --- Declaration of Constants
CONSTANTS:
*--> function codes
  gc_clcr_fc TYPE sy-ucomm         VALUE 'CLAIM_CREATE',
  gc_clsi_fc TYPE sy-ucomm         VALUE 'CLAIM_SIMULATE',
  gc_nclv_fc TYPE sy-ucomm         VALUE 'CLAIM_VER_CREATE',
  gc_clca_fc TYPE sy-ucomm         VALUE 'CLAIM_CANCEL',
  gc_cldi_fc TYPE sy-ucomm         VALUE 'CLAIM_DISPLAY',
  gc_aucr_fc TYPE sy-ucomm         VALUE 'AUTHORI_CREATE',
  gc_wyde_fc TYPE sy-ucomm         VALUE 'WTYD_DETAIL',
  gc_wyin_fc TYPE sy-ucomm         VALUE 'WTYD_INSERT',
  gc_wydl_fc TYPE sy-ucomm         VALUE 'WTYD_DELETE',
  gc_wtyc_fc TYPE sy-ucomm         VALUE 'WTYD_ORDER_CHNG',
  gc_wtyd_fc TYPE sy-ucomm         VALUE 'WTYD_ORDER_DELE',
  gc_witd_fc TYPE sy-ucomm         VALUE 'WTY_ITEM_DETAIL'.


* subscreens 2320-2322 - Split Manager

* --- Declaration of Constants
CONSTANTS:
*--> function codes
  gc_parvw_fc    TYPE sy-ucomm         VALUE 'SPLIT_PARVW',
  gc_splprice_fc TYPE sy-ucomm         VALUE 'SPLIT_PRICING_ANALYZE',
  gc_color       TYPE lvc_emphsz       VALUE 'C300'.


TABLES:
  /dbe/job_com,
  /dbe/splhdr_job,
  /dbe/vbak_com,
  /dbe/vbap_com,
  /dbe/s_pos,
  /dbe/task_com,
  /dbe/order_creation,
  /dbe/order_creation_txt,
  /dbe/s_ord_job_ui.

FIELD-SYMBOLS:
<tab_data>       TYPE ANY TABLE.


DATA:
  cnt_frame_2320(30)       TYPE c,
  cnt_frame_2320_1(30)     TYPE c,
  cnt_frame_2326(30)       TYPE c,
  cnt_frame_2327(30)       TYPE c,
  cnt_frame_2328(30)       TYPE c,
  cnt_frame_next_splnr(30) TYPE c,
  cnt_radio1               TYPE /dbe/splperc,
  cnt_radio2               TYPE /dbe/splfixamt,
  go_container_2321        TYPE REF TO cl_gui_custom_container,
  go_grid_2321             TYPE REF TO cl_gui_alv_grid,
  go_container_2322        TYPE REF TO cl_gui_custom_container,
  go_grid_2322             TYPE REF TO cl_gui_alv_grid,
  go_data                  TYPE REF TO data,   "global data buffer
  gt_fieldcat              TYPE lvc_t_fcat.


DATA:
  go_container_split_overview TYPE REF TO cl_gui_custom_container,
  go_grid_split_overview      TYPE REF TO cl_gui_alv_grid,
  gt_splits_overview_fieldcat TYPE lvc_t_fcat,
  gt_splits_overview_list     TYPE TABLE OF /dbe/split_overview.

CLASS lcl_spljob_helper DEFINITION DEFERRED.
CLASS lcl_ev_rec_spl_job DEFINITION DEFERRED.
DATA:
  go_container_splhdr_job TYPE REF TO cl_gui_custom_container,
  go_grid_splhdr_job      TYPE REF TO cl_gui_alv_grid,
  go_spljob_helper        TYPE REF TO lcl_spljob_helper,
  go_ev_rec_spl_job       TYPE REF TO lcl_ev_rec_spl_job,
  gt_splhdr_job_link_alv  TYPE STANDARD TABLE OF /dbe/s_ord_split_job_link_alv.
DATA go_ord_split_ui     TYPE REF TO /dbe/cl_ord_split_ui.


*--> event handler for the splhdr-alv
CLASS lcl_splhdr_alv_event_receiver DEFINITION DEFERRED.

CLASS lcl_split_alv_event_receiver DEFINITION DEFERRED.

*--> define the CLASS LCL_SPLHDR_ALV_EVENT_RECEIVER
INCLUDE /dbe/lorder_ui1cl1.

CLASS lcl_spl_view_event_receiver DEFINITION DEFERRED.

INCLUDE /dbe/lorder_ui1cl8.


DATA:
* gs_splhdr_job is used to transfer data <-> UI (Split Header Details
* 2320)
  gt_splhdr_job TYPE TABLE OF /dbe/splhdr_job,
  gs_splhdr_job LIKE LINE OF gt_splhdr_job,
  gv_jobnr      LIKE /dbe/job_com-jobnr,
  gt_kospi      TYPE TABLE OF /dbe/kospi.


*-> Strart of Modification JST 20110411
*--> variables to set split header subscreens
DATA: gv_splhdr_subscr_prog  LIKE sy-repid,
      gv_splhdr_subscr_dynnr TYPE syrepid.
*--> variables to set split header accounting subscreen
* introduced with SP02 and paralel development
DATA: gv_splhdr_subscr_account_prog  LIKE sy-repid,
      gv_splhdr_subscr_account_dynnr LIKE sy-dynnr.

*-> End of Modification JST 20110411

TYPES: BEGIN OF default_percentages,
         percent_p       TYPE /dbe/sproz,
         percent_l       TYPE /dbe/sproz,
         percent_f       TYPE /dbe/sproz,
         allow_zero_p(1) TYPE c,
         allow_zero_l(1) TYPE c,
         allow_zero_f(1) TYPE c,
       END OF default_percentages.

*=======================================================================





*subscreens 2318, 2323, 2324, 2325, 2333 & 2334

DATA:
  gv_2318h(20)            TYPE c,
  gs_job_com              TYPE /dbe/job_com,
  gv_autoupdate(1)        TYPE c,
  go_custom_container     TYPE REF TO cl_gui_custom_container,
  go_custom_container_tsk TYPE REF TO cl_gui_custom_container,
  gt_job_com              TYPE TABLE OF /dbe/job_com,
  go_mtoolbar             TYPE REF TO cl_gui_toolbar,
  cnt_frame_2318(30)      TYPE c,
  cnt_frame_2333(30)      TYPE c,
  gs_task_com             TYPE /dbe/task_com,
  gt_task_com             TYPE TABLE OF /dbe/task_com,
  gv_specialcase(1)       TYPE c,
  gv_jobnew(1)            TYPE c.
*    DUMMY_FIELD         type c.




DATA:
*    go_custom_container TYPE REF TO cl_gui_custom_container,
  go_splitter        TYPE REF TO cl_gui_splitter_container,
  go_container_1     TYPE REF TO cl_gui_container,
  go_container_2     TYPE REF TO cl_gui_container,
  go_tree_jobs       TYPE REF TO cl_gui_list_tree,
  go_tree_freepos    TYPE REF TO cl_gui_list_tree,
  go_tree_tasks      TYPE REF TO cl_gui_list_tree,
  go_tree_tasks_fpos TYPE REF TO cl_gui_list_tree,
  go_event(30),
  go_node_key        TYPE tv_nodekey,
  go_item_name       TYPE tv_itmname,
  go_node_key_tsk    TYPE tv_nodekey,
  go_item_name_tsk   TYPE tv_itmname.



DATA:
  gt_node_upper          LIKE node_str OCCURS 0,
  gt_node_lower          LIKE node_str OCCURS 0,
  go_behaviour_upper     TYPE REF TO cl_dragdrop,
  go_behaviour_lower     TYPE REF TO cl_dragdrop,
  gs_node                LIKE node_str,
  gs_item                TYPE mtreeitm,
  gt_node_upper_tsk      LIKE node_str OCCURS 0,
  gt_node_lower_tsk      LIKE node_str OCCURS 0,
  go_behaviour_upper_tsk TYPE REF TO cl_dragdrop,
  go_behaviour_lower_tsk TYPE REF TO cl_dragdrop,
  gs_node_tsk            LIKE node_str,
  gs_item_tsk            TYPE mtreeitm.


TYPES:
  gt_item_table_type     LIKE STANDARD TABLE OF mtreeitm
     WITH DEFAULT KEY,
  gt_item_table_type_tsk LIKE STANDARD TABLE OF mtreeitm
     WITH DEFAULT KEY.


DATA:
  gt_no_tab           TYPE treev_ntab,
  gt_it_tab           TYPE gt_item_table_type,
  gt_no_tab_freepos   TYPE treev_ntab,
  gt_it_tab_freepos   TYPE gt_item_table_type,
  gt_events           TYPE cntl_simple_events,
  go_event2           TYPE cntl_simple_event,
  gs_new_node         TYPE node_str,
  gt_new_nodes        LIKE gt_node_upper,
  gv_jobnum           TYPE i,
  gv_jobstat(1)       TYPE c,
  gv_clear(1)         TYPE c,
  gt_no_tab_tsk       TYPE treev_ntab,
  gt_it_tab_tsk       TYPE gt_item_table_type,
  gt_no_tab_tsk_fpos  TYPE treev_ntab,
  gt_it_tab_tsk_fpos  TYPE gt_item_table_type,
  gt_events_tsk       TYPE cntl_simple_events,
  go_event2_tsk       TYPE cntl_simple_event,
  gs_new_node_tsk     TYPE node_str,
  gt_new_nodes_tsk    LIKE gt_node_upper_tsk,
  gv_tasknum          TYPE i,
  gv_taskstat(1)      TYPE c,
  gv_canceled_by_user TYPE abap_bool,
  gv_mbs_ok_code(1)   TYPE c.


*--> define the CLASS lcl_drag_object for Job Manager
CLASS lcl_drag_object       DEFINITION DEFERRED.
CLASS lcl_application       DEFINITION DEFERRED.
CLASS lcl_job_event_handler DEFINITION DEFERRED.


* Definitions of local classes
INCLUDE /dbe/lorder_ui1cl2.
INCLUDE /dbe/lorder_ui1cl3.



DATA:
  go_application      TYPE REF TO lcl_application,
  go_evt_receiver     TYPE REF TO lcl_job_event_handler,
  go_application_tsk  TYPE REF TO lcl_application,
  go_evt_receiver_tsk TYPE REF TO lcl_job_event_handler..

*=======================================================================

*** Order warranty data Screen 2233
*** ALV class object
DATA: go_alv_grid_2233      TYPE REF TO    cl_gui_alv_grid.
*** ALV customer-container
DATA: go_alv_cont_2233      TYPE REF TO    cl_gui_custom_container.

DATA: gt_wtyd_order_com     TYPE TABLE OF  /dbe/wtyd_order_com .

DATA: gt_wtyd_order_com_tmp TYPE TABLE OF  /dbe/wtyd_order_com .

DATA: gs_wtyd_order_com     TYPE           /dbe/wtyd_order_com .
*** frames 2233
DATA: gv_frame1_2233(40) TYPE c.
DATA: gv_frame2_2233(40) TYPE c.
DATA: gv_frame3_2233(40) TYPE c.
*** screen workarea
TABLES:  /dbe/wtyd_order_com.
*** local class event receiver AVL Grid
INCLUDE /dbe/lorder_ui1cl4.

*** badi catalogs
DATA: go_badi_s_wty_listbox TYPE REF TO /dbe/badi_wty_listbox.
*=======================================================================

*** Orderitem warranty data Screen 2234
*** ALV class object
DATA: go_alv_grid_2234      TYPE REF TO    cl_gui_alv_grid.
*** ALV customer-container
DATA: go_alv_cont_2234      TYPE REF TO    cl_gui_custom_container.

DATA: gt_vbap_com           TYPE TABLE OF  /dbe/vbap_com .

DATA: gs_vbap_com           TYPE           /dbe/vbap_com .

*** frames 2234
DATA: gv_frame1_2234(60)    TYPE c.
***filtered item data
TYPES: BEGIN OF gtype_wty_item_list.
         INCLUDE STRUCTURE /dbe/s_pos_tc.
TYPES:   celltab TYPE lvc_t_styl.
TYPES: END OF gtype_wty_item_list.
DATA: gt_wty_item_list TYPE TABLE OF gtype_wty_item_list,
      gs_wty_item_list TYPE gtype_wty_item_list.
DATA: gv_wty_item_det_scr_expanded.

*DATA: gt_wty_item_list      TYPE TABLE OF /DBE/s_pos_tc.
*DATA: gs_wty_item_list      TYPE          /DBE/s_pos_tc.

*=======================================================================

**** Warrantyclaim data Screen 2235
**** ALV class object Header & Version
*DATA: go_alv_grid_2235_1      TYPE REF TO    cl_gui_alv_grid.
**** ALV customer-container Header & Version
*DATA: go_alv_cont_2235_1      TYPE REF TO    cl_gui_custom_container.
**** ALV class object Item
*DATA: go_alv_grid_2235_2      TYPE REF TO    cl_gui_alv_grid.
**** ALV customer-container Item
*DATA: go_alv_cont_2235_2      TYPE REF TO    cl_gui_custom_container.
*
**** frames 2235
*DATA: gv_frame1_2235(40) TYPE c.
*DATA: gv_frame2_2235(40) TYPE c.
*DATA: gt_rclguid TYPE TABLE OF /DBE/wtyd_order_com-/DBE/rclguid.
*
*
**DATA: ok_code    LIKE sy-ucomm,
**      gv_ok_code LIKE sy-ucomm.
*
**DATA  gt_pnwtyhv_com TYPE /DBE/pnwtyhv_com_tt .
*
*DATA  gt_pvwty_com TYPE wty_pvwty_dia_tab.
*
**DATA: gs_wtyd_order_com   TYPE /DBE/wtyd_order_com.
**DATA: gt_wtyd_order_com   TYPE /DBE/wtyd_order_com_tt.
*DATA: gv_read_done         TYPE c.
*
**** badi definition
*DATA: go_badi_wty_order TYPE REF TO /DBE/badi_wty_order.
*
*
**======================================================================

* new ALV screen 2245, 2246  (claim headers, claim items) N:2529157
DATA: go_claim_header_alv TYPE REF TO cl_gui_alv_grid,
      go_claim_item_alv   TYPE REF TO cl_gui_alv_grid.

*
*
DATA: gt_pnwtyhv_com          TYPE TABLE OF  /dbe/pnwtyhv_com .
*
*DATA: gs_pnwtyhv_com          TYPE           /DBE/pnwtyhv_com .
*
*
DATA: gv_read_done            TYPE           c.
*
*INCLUDE /DBE/LORDER_UI1CL5.



*=======================================================================
*** Recall data Screen 2235
DATA:
  go_recall_container TYPE REF TO cl_gui_custom_container,
  go_recall_grid      TYPE REF TO cl_gui_alv_grid,
  gt_wtyrcl_std       TYPE STANDARD TABLE OF /dbe/s_wtyrcl_std.

DATA  gv_frame1_2235(40) TYPE c.
DATA  gv_frame2_2235(40) TYPE c.


">>>N:1307064,1313093
"data for hadling changes of price currency on item detail subscreens
DATA gv_old_item_kbetr_k2 TYPE koein.
DATA gv_old_item_kbetm_k2 TYPE koein.
DATA gv_old_item_verpr_k2 TYPE koein.
DATA gv_old_item_rebate_k2 TYPE koein.
DATA gv_old_item_surcharge_k2 TYPE koein.

"data for hadling changes of price currency on header subscreens
DATA gv_old_header_rebate_lbr_k2 TYPE koein.
DATA gv_old_header_surcharge_lbr_k2 TYPE koein.
DATA gv_old_header_rebate_part_k2 TYPE koein.
DATA gv_old_header_surch_part_k2 TYPE koein.
DATA gv_old_header_kfpreis_k2 TYPE koein.

"data for hadling changes of price currency on job subscreens
DATA gv_old_job_price_job_k2 TYPE koein.
DATA gv_old_job_price_job_lbr_k2 TYPE koein.
DATA gv_old_job_price_job_part_k2 TYPE koein.

"data for hadling changes of price currency on warranty invoice data subscreen
DATA gv_old_wty_invoice_va_k2 TYPE koein.

"data for hadling changes of purchase price currency on procurement item detail subscreens
DATA gv_old_proc_item_verpr TYPE /dbe/verpr.
DATA gv_old_proc_item_verpr_k2 TYPE koein.

DATA gv_paistart_proc_item_verpr TYPE /dbe/verpr.
DATA gv_paistart_proc_item_verpr_k2 TYPE koein.
"<<<N:1307064,1313093

DATA gs_s_pos_item_pr_data TYPE /dbe/s_pos.                 "N:1950210

* Data declaration for Business Partner
DATA: go_bp TYPE REF TO /dbe/cl_cu_business_partner.


*=======================================================================
* Dynamic fields long text icons
DATA: gv_splhdr_text   TYPE char80 VALUE '@0O@', " Split header
      gv_job_long_text TYPE char80 VALUE '@0O@'. " Job item
DATA: gv_splhdr_icon_tt TYPE dynftext,            " Icon Text Create
      gv_job_icon_tt    TYPE dynftext.            " Icon Text Create

LOAD-OF-PROGRAM.
  MOVE: TEXT-itc TO gv_splhdr_icon_tt,
        TEXT-itc TO gv_job_icon_tt.


* SCREEN 2339, SUBORDER creation popup
  DATA: gs_vbak_com TYPE /dbe/vbak_com.
  DATA: gt_task_subo TYPE /dbe/task_subo_tt.
* ALV class object
  DATA: go_alv_grid_2339      TYPE REF TO cl_gui_alv_grid.
* ALV customer container
  DATA: go_alv_cont_2339      TYPE REF TO cl_gui_custom_container.

* DFA Order create from Fleet Order/Sales Order
*  DATA: gt_job_dfa TYPE /DBE/job_com_t.
  DATA: gt_job_dfa TYPE /dbe/job_alv_tt.
  DATA: gt_item_detail TYPE /dbe/s_pos_tt.
* ALV class object
  DATA: go_alv_grid_2350      TYPE REF TO cl_gui_alv_grid.
* ALV customer container
  DATA: go_alv_cont_2350      TYPE REF TO cl_gui_custom_container.

* VSS4.0: Measurement Point/Doc {
  TABLES:
    /dbe/itob_str_meas_doc_hdr_ui.
* VSS4.0: Measurement Point/Doc }
