FUNCTION-POOL ZXJS_ORDER_UI MESSAGE-ID /DBE/COMMON.                "MESSAGE-ID ..

* INCLUDE LZXJS_ORDER_UID...                 " Local class definition

CLASS LCL_EVENT_HANDLER DEFINITION DEFERRED.

TYPES: BEGIN OF TY_ALV_2100,
         SEL_FIELD,
         CELL_COLOR         TYPE LVC_T_SCOL,
         CELLSTYLES         TYPE LVC_T_STYL,
         MODIFIED           TYPE CHAR01,
         EXCEPTION          TYPE C,

         READ               TYPE ICON_D,                             " ICON_START_VIEWER
         XJS_ID             TYPE CHAR10,
         VSS_ORDER_ID       TYPE CHAR10,
         JOB_STATE          TYPE CHAR30,
         JOB_TYPE           TYPE CHAR30,
         ACCEPTANCE_DATE    TYPE CHAR30,
         DELIVERY_DATE      TYPE CHAR30,
         HAS_ASRA_ZM        TYPE XFELD,
         FIN                TYPE CHAR20,
         VIN                TYPE CHAR20,
         LICENSE_PLATE_NO   TYPE CHAR20,
         MODEL              TYPE CHAR50,
         MODEL_TYPE         TYPE CHAR20,
         VEHICLE_TYPE       TYPE CHAR20,
         SERVICE_ADVISOR_FN TYPE CHAR30,
         SERVICE_ADVISOR_LN TYPE CHAR30,

       END   OF TY_ALV_2100,
       TT_ALV_2100 TYPE TABLE OF TY_ALV_2100 WITH DEFAULT KEY.

DATA: O_DOCKING_2100            TYPE REF TO CL_GUI_DOCKING_CONTAINER,                  " Docking Container
      O_POPUP_2100              TYPE REF TO CL_GUI_CUSTOM_CONTAINER,                   " Custom Container
      O_GRID_2100               TYPE REF TO CL_GUI_ALV_GRID,                           " Grid
      O_LOG_2100                TYPE REF TO CL_ALV_CHANGED_DATA_PROTOCOL,              " Message Log for Data Entry
      S_VARIANT_2100            TYPE DISVARIANT,                                       " Variant
      S_LAYOUT_2100             TYPE LVC_S_LAYO,                                       " Layout
      T_FIELDCAT_2100           TYPE LVC_T_FCAT,                                       " Field Catalog Table
      S_FIELDCAT_2100           TYPE LVC_S_FCAT,                                       " Field Catalog ALV_STRUCTure
      T_SORT_2100               TYPE LVC_T_SORT,                                       " SORT TABLE
      S_SORT_2100               TYPE LVC_S_SORT,                                       " SORT ALV_STRUCTURE
      T_FILT_2100               TYPE LVC_T_FILT,                                       " FILTER TABLE
      S_FILT_2100               TYPE LVC_S_FILT,                                       " FILTER ALV_STRUCTURE
      T_TOOLBAR_2100            TYPE UI_FUNCTIONS,                                     " excluding toolbar table
      S_TOOLBAR_2100            TYPE UI_FUNC,                                          " toolbar ALV_STRUCTure
      S_STABLE_2100             TYPE LVC_S_STBL,                                       " Refresh stability
      T_F4_2100                 TYPE LVC_T_F4 WITH HEADER LINE,                        " ALV Control: Table of Fields Registered for F4 Handling

      R_EVENT_HANDLER           TYPE REF TO LCL_EVENT_HANDLER,

      IDENTIFIER                TYPE STRING,
      T_IDENTIFIER              TYPE TABLE_OF_STRINGS,
      ORDER_NUMBER              TYPE /DBE/VBELN_VA,
      IV_TITLE1                 TYPE STRING,
      IV_TITLE2                 TYPE STRING,
      IV_TITLE3                 TYPE STRING,
      IV_TITLE4                 TYPE STRING,

      T_SYSTEM_MAP              TYPE TABLE OF ZXP_SYSTEM_MAP,
      S_SYSTEM_MAP              TYPE ZXP_SYSTEM_MAP,
      OWN_LOGICAL_SYSTEM        TYPE TBDLS-LOGSYS,

      MT_JOB_TYPE               TYPE TABLE OF ZXJS_JOB_TYPE,
      MS_JOB_TYPE               TYPE ZXJS_JOB_TYPE,
      MR_CC_JOB_TYPE            TYPE RANGE OF /DBE/ORD_JOB_TYPE,
      MR_SM_JOB_TYPE            TYPE RANGE OF /DBE/ORD_JOB_TYPE,

      SEARCH_JOB_RESPONSE_SUCCESS TYPE ZXJST_T_JOB_GETALL_RES,
      SEARCH_JOB_RESPONSE_ERROR TYPE ZXJST_TY_STD_RES_ERROR,

      CREATE_RESPONSE_SUCCESS   TYPE ZXJST_T_JOB_POST_ENR_RES,
*      CREATE_RESPONSE_SUCCESS     TYPE ZXJST_T_JOB_POST_RES,
      CREATE_RESPONSE_ERROR     TYPE ZXJST_TY_STD_RES_ERROR,

      LINK_RESPONSE_SUCCESS     TYPE ZXJST_T_ORDER_UPDT_RES,
      LINK_RESPONSE_ERROR       TYPE ZXJST_TY_STD_RES_ERROR,

      UNLINK_RESPONSE_SUCCESS   TYPE ZXJST_T_JOB_UNLINK_RES,
      UNLINK_RESPONSE_ERROR     TYPE ZXJST_TY_STD_RES_ERROR,

      CANCEL_RESPONSE_SUCCESS   TYPE STRING,
      CANCEL_RESPONSE_ERROR     TYPE ZXJST_TY_STD_RES_ERROR,

      ARCHIVE_RESPONSE_SUCCESS  TYPE STRING,
      ARCHIVE_RESPONSE_ERROR    TYPE ZXJST_TY_STD_RES_ERROR,

      DELETE_RESPONSE_SUCCESS   TYPE STRING,
      DELETE_RESPONSE_ERROR     TYPE ZXJST_TY_STD_RES_ERROR,

      GETBYID_RESPONSE_SUCCESS  TYPE ZXJST_T_JOB_GET_RES,
      GETBYID_RESPONSE_ERROR    TYPE ZXJST_TY_STD_RES_ERROR,

      LT_ALV_2100               TYPE TT_ALV_2100,
      LS_ALV_2100               TYPE TY_ALV_2100,
      INDEX                     TYPE I,
      LT_ROWS                   TYPE LVC_T_ROW,
      LS_ROWS                   TYPE LVC_S_ROW.


DATA: CC_TYPE_DESC               TYPE STRING,
      SM_TYPE_DESC               TYPE STRING,

      GV_2318H(20)               TYPE C,
      GS_JOB_COM                 TYPE /DBE/JOB_COM,
      GV_AUTOUPDATE(1)           TYPE C,
      GO_CUSTOM_CONTAINER_TSK    TYPE REF TO CL_GUI_CUSTOM_CONTAINER,
      GT_JOB_COM                 TYPE TABLE OF /DBE/JOB_COM,
      GO_MTOOLBAR                TYPE REF TO CL_GUI_TOOLBAR,
      CNT_FRAME_2318(30)         TYPE C,
      CNT_FRAME_2333(30)         TYPE C,
      GS_TASK_COM                TYPE /DBE/TASK_COM,
      GT_TASK_COM                TYPE TABLE OF /DBE/TASK_COM,
      GV_SPECIALCASE(1)          TYPE C,
      GV_JOBNEW(1)               TYPE C,
      GV_ITEMNEW(1)              TYPE C,

      LV_JOB(6)                  TYPE N,
      LV_JOB2(6)                 TYPE C,
      LV_CHALLOWED(1)            TYPE C,
      LV_CURSOR                  TYPE /DBE/OE_DIALOG_CONTROL-CURSORFIELD,
      MV_SAVE_SYNC               TYPE XFELD,

      /DBE/JOB_COM_TMP           TYPE /DBE/JOB_COM,
      PREVIOUSLY_SELECTED_JOBNR  TYPE /DBE/JOB_COM-JOBNR,
      VALUE_KEY                  TYPE DD07T-VALPOS,

      /DBE/VBAP_COM_TMP          TYPE /DBE/VBAP_COM,
      PREVIOUSLY_SELECTED_TASKNR TYPE /DBE/VBAP_COM-TASKNR,

      MT_JOB_COM                 TYPE /DBE/JOB_COM_TT,
      MT_JOB_DB                  TYPE /DBE/JOB_COM_TT,
      MT_VBAP_COM                TYPE /DBE/VBAP_COM_TT,
      MT_VBAP_DB                 TYPE /DBE/VBAP_COM_TT,
      MT_LTEXT_COM               TYPE /DBE/LT_LTEXT_TT,
      MT_LTEXT_DB                TYPE /DBE/LT_LTEXT_TT,
      MO_CL_ORD_TEXT             TYPE REF TO /DBE/CL_ORD_TEXT,
      MO_CL_LTEXT                TYPE REF TO /DBE/CL_LTEXT,
      MO_LOG                     TYPE REF TO /DBME/CMA_CL_X_LOG,

      MO_SRS                     TYPE REF TO /DBE/CL_ORD_SRS_ORDER,
      LO_XJS_ATTACHMENT          TYPE REF TO ZCL_XJS_ATTACHMENT,
      LO_XJS_EXTERNAL_REFERENCES TYPE REF TO ZCL_XJS_EXTERNAL_REFERENCES,
      LO_XJS_OPERATIONS          TYPE REF TO ZCL_XJS_OPERATIONS,
      LO_XJS_PARTS               TYPE REF TO ZCL_XJS_PARTS,
      LO_XJS_SERVICE_PACKAGES    TYPE REF TO ZCL_XJS_SERVICE_PACKAGES,
      LO_XJS_SERVICE_MEASURES    TYPE REF TO ZCL_XJS_SERVICE_MEASURES,
      LO_XJS_CUSTOMER_CONCERNS   TYPE REF TO ZCL_XJS_CUSTOMER_CONCERNS,
      LO_XJS_P_CUSTOMER_CONCERNS TYPE REF TO ZCL_XJS_P_CUSTOMER_CONCERNS,
      LO_XJS_R_CUSTOMER_CONCERNS TYPE REF TO ZCL_XJS_R_CUSTOMER_CONCERNS,
      LO_XJS_JOB                 TYPE REF TO ZCL_XJS_JOB.

FIELD-SYMBOLS: <LS_ALV_2100> TYPE TY_ALV_2100.




DATA GT_DYNP_READ                   TYPE TABLE OF DYNPREAD.
* --- Includes

INCLUDE /DBE/CONSTANTS.
INCLUDE RBONRART.
* --- Including of Type Pools
TYPE-POOLS:
VRM, /DBE/, SEEX, COL, ICON.
************************************************************************
* Types definitions
************************************************************************
TYPES:
  BEGIN OF T_S_ACC_F4,
    KOSTL        TYPE KOSTL,
    KOSTL_TEXT   TYPE KTEXT,
    KSTAR        TYPE KSTAR,
    KSTAR_TEXT   TYPE KTEXT,
    INT_ORD      TYPE AUFNR,
    INT_ORD_TEXT TYPE AUFTEXT,
    KUNRE        TYPE KUNRE,
  END OF T_S_ACC_F4.
TYPES:
  T_T_ACC_F4 TYPE STANDARD TABLE OF T_S_ACC_F4.

TYPES:
  BEGIN OF T_S_ACCTYPE_F4,
    ACCTYPE TYPE /DBE/AC_AS_TYP,
    TEXT    TYPE BEZEI20,
  END OF T_S_ACCTYPE_F4.
TYPES:
  T_T_ACCTYPE_F4  TYPE STANDARD TABLE OF T_S_ACCTYPE_F4.

TYPES:
  BEGIN OF T_S_KATYP_F4,
    WERT TYPE CSKB-KATYP,
  END OF T_S_KATYP_F4.
TYPES:
  T_T_KATYP_F4 TYPE STANDARD TABLE OF T_S_KATYP_F4.


*Range Tables

TYPES: BEGIN OF T_RANGES,
         SIGN   TYPE TKEPPLLEVS-SIGN,
         OPTION TYPE TKEPPLLEVS-OPT,
         LOW    TYPE RSDSLOW,
         HIGH   TYPE RSDSLOW,
       END OF T_RANGES.

DATA: BEGIN OF GS_RANGES,
        FIELDNAME TYPE STRING,
        RANGES    TYPE TABLE OF T_RANGES,
      END OF GS_RANGES.

DATA: GT_RANGES LIKE TABLE OF GS_RANGES.


TYPES:
  BEGIN OF USTYP_PARAMETERS.
    INCLUDE    STRUCTURE USPARAM.
TYPES:     END OF USTYP_PARAMETERS.
TYPES: USTYP_T_PARAMETERS TYPE USTYP_PARAMETERS     OCCURS 30.

* Main item type fe help for screens 3317, 3313, 3312
TYPES: BEGIN OF T_ITEM,
         POSNR  TYPE /DBE/POSNR,
         DESCR1 TYPE /DBE/S_DESCR_1,
       END OF T_ITEM.
TYPES: T_T_ITEM TYPE STANDARD TABLE OF T_ITEM.


TYPES: BEGIN OF TY_ENH_SCR_INFO,
         SUBSCR_AREA   TYPE SUBSCREEN,
         SCR_PROG_OLD  TYPE PROGRAM,
         SCR_DYNNR_OLD TYPE DYNNR,
         SCR_PROG_NEW  TYPE PROGRAM,
         SCR_DYNNR_NEW TYPE DYNNR,
       END OF TY_ENH_SCR_INFO,
       TT_ENH_SCR_INFO TYPE STANDARD TABLE OF TY_ENH_SCR_INFO,
       TT_SCR_INFO     TYPE STANDARD TABLE OF SCR_INFO.

DATA : GT_ENH_SCR_INFO TYPE TT_ENH_SCR_INFO.

TYPES: BEGIN OF TY_EXCLUDE_FCODE,                           "N:2600751
         FCODE TYPE SY-UCOMM,
       END OF TY_EXCLUDE_FCODE.


************************************************************************
* Constants
************************************************************************
CONSTANTS:
  GC_ACC_TYPE_COST   TYPE  /DBE/WORK_TYPE VALUE '1',
  GC_ACC_TYPE_COSTCE TYPE  /DBE/WORK_TYPE VALUE '2',
  GC_ACC_TYPE_INTORD TYPE  /DBE/WORK_TYPE VALUE '3'.
*=======================================================================


*** Dummy fields used on screens to avoid checkman prio1:
*** Scrollable field even though space available after it (23)
DATA  DUMMY1.
DATA  DUMMY2.
DATA  DUMMY3.
DATA  DUMMY4.
DATA  DUMMY5.

DATA : GV_SRCLVL TYPE /DBE/OE_SEL_LEVEL .
* Flags To fill the screen fields
DATA: GV_SUBSCREEN_PROGRAM        TYPE PROGRAM,
      GV_DEFAULT_HEADER_SUBSCREEN TYPE DYNNR.
DATA : GC_HEADERVM_FC(8)         TYPE C VALUE 'HEADER'.

DATA : GV_HEADER_FILLED TYPE XFELD VALUE ABAP_TRUE,
       GV_SPLIT_FILLED  TYPE XFELD VALUE ABAP_FALSE.

DATA : GV_ITEM_FILLED TYPE XFELD VALUE ABAP_FALSE,
       GV_JOB_FILLED  TYPE XFELD VALUE ABAP_FALSE.

DATA : GV_TASK_FILLED    TYPE XFELD VALUE ABAP_FALSE.


*** Search Screen 1000

*--> screen control structure
DATA: GS_DIALOG_CONTROL TYPE /DBE/OE_DIALOG_CONTROL.
DATA: GO_ORDER_UI TYPE REF TO /DBE/CL_ORDER_UI.
*--> variables to set the selected search subscreen
DATA: GV_SEARCH_SUBSCR_PROG   LIKE SY-REPID,
      GV_SEARCH_SUBSCR_DYNNR  LIKE SY-DYNNR,
      GV_DISPLAY_SUBSCR_DYNNR LIKE SY-DYNNR.

DATA: GV_VBELN  TYPE /DBE/VBELN_VA.
DATA GV_FIRST_TIME_1002 TYPE BOOLEAN.

*--> display tech names in status handling
DATA:  GV_STATUS_TECHNAMES,
       GV_TASKVIEW,
       GV_SCRLVL TYPE /DBE/OE_SEL_LEVEL.

*--> data-table and fieldcatalogue of the order-alv
DATA: GT_ORDER_LIST TYPE TABLE OF /DBE/ORDERLIST_ICON,
      GS_ORDER_LIST TYPE          /DBE/ORDERLIST_ICON.

*--> event handler for the order-alv
CLASS LCL_ORDER_ALV_EVENT_RECEIVER DEFINITION DEFERRED.

*--> define the order-alv-objects
DATA: GO_ORDER_DOCKING_CONT_RIGHT TYPE REF TO CL_GUI_DOCKING_CONTAINER,
      GO_ORDER_CUSTOM_CONTAINER   TYPE REF TO CL_GUI_CUSTOM_CONTAINER,
      GO_ORDER_ALV                TYPE REF TO CL_GUI_ALV_GRID.

*--> define the picture-control-objects
DATA: GO_ORDER_PICTURE_CONTAINER TYPE REF TO CL_GUI_CUSTOM_CONTAINER,
      GO_ORDER_PICTURE_CONTROL   TYPE REF TO CL_GUI_PICTURE.

*--> used for radiobutton for 'no vehicle' option
DATA: GV_NO_VEHI      TYPE C LENGTH 1,
      GV_NO_VEHI_STAT TYPE C LENGTH 1.

*--> Change the layout for the customer adviser if he has /DBE/ORD_PLAN_VIEW param
DATA: GV_IS_FIRST_RUN  TYPE BOOLEAN VALUE C_TRUE.

*--> First run/search for order cockpit
DATA: GV_COCKPIT_FIRSTRUN TYPE BOOLEAN VALUE C_TRUE.        "N:1725298

*--> Customer converted from Partner
DATA: GV_KUNNR_CONVERTED TYPE BOOLEAN VALUE C_FALSE.        "N:1725298

* Result list enhance order search
DATA GT_ORDER_HEADER TYPE /DBE/T_ORD_HEADER.
DATA GT_ORDER_SPTHDR TYPE /DBE/T_ORD_SPTHDR.
DATA GT_ORDER_JOB    TYPE /DBE/T_ORD_JOB.
DATA GT_ORDER_ITEM   TYPE /DBE/T_ORD_ITEM.
DATA GT_ORDER_TASK   TYPE /DBE/T_ORD_TASK.
DATA GT_ORDER_ALV_FIELDCAT TYPE LVC_T_FCAT.
DATA GV_EOS          TYPE BOOLEAN.
DATA GV_RESULT_VIEW  TYPE /DBE/ORD_SVIEW-VNAME.
DATA GV_RESULT_LEVEL TYPE /DBE/OE_SEL_LEVEL.

* Store extended order search screen information.
DATA: GT_SCR_INFO TYPE TABLE OF SCR_INFO,
      GV_KDAUF    TYPE /DBE/SPLHDR_COM-KDAUF_AUFK,
      GV_KDPOS    TYPE /DBE/SPLHDR_COM-KDPOS_AUFK.

DATA GO_MASS_BAL    TYPE REF TO /DBE/CL_BAL.
DATA GV_ORDER_LIST_ROW TYPE I.

*** Search Subscreen 1100
DATA GS_ORDER_SEARCH_OLD TYPE /DBE/ORDER_SEARCH.            "N:2527503
*--> search parameter
TABLES: /DBE/ORDER_SEARCH, /DBE/OE_EVAC_DEF, /DBE/PACK_H.
TABLES /DBE/ORD_SVIEW.
TABLES VBRK.
*** Search Subscreen 1001

*--> subscreen header status range
TABLES: /DBE/OE_HSTAT_T.

*=======================================================================

*** Order creation screen 1101

*--> parameters for order creation
TABLES /DBE/ORDER_CREATION.
TABLES TVKOT.
TABLES TVTWT.
TABLES TSPAT.
TABLES T001W.

*=======================================================================

*** Order Screen 2000

*--> order data
DATA: GO_ORDER        TYPE REF TO /DBE/CL_ORDER.
DATA: GS_ORDTP_SCHEMA_COM TYPE /DBE/S_ORDTP_SCH_COM.

*--> variables to set the subscreens in the group-boxes of the tabstrip
DATA: GT_ORDER_SCREENS TYPE TABLE OF /DBE/ORDER_SCREENS,
      GS_ORDER_SCREENS LIKE LINE OF GT_ORDER_SCREENS.
DATA GT_ORDER_SCREENS_BUFFER TYPE TABLE OF /DBE/ORDER_SCREENS. "buffered screen in case of fullscreen mode
DATA GV_MAIN_GROUPE_BOX TYPE SYDYNNR VALUE '2049'.

DATA: GV_RSLVL TYPE /DBE/RES_SEL_LEVEL VALUE 0.
DATA: GV_RESVAL TYPE /DBE/RES_SEL_LEVEL.

DATA: GV_ORD_SEARCH_ENH_LOADED TYPE ABAP_BOOL.              "N:2888616


*--> constant dummy extnumber

*=======================================================================

*** Fast Entry Screen 2400

DATA: GV_ALV_F4 TYPE C LENGTH 1.

DATA: GV_LAST_SCREEN TYPE SY-DYNNR,
      GV_FAST_ITEM   TYPE C LENGTH 1.

INCLUDE /DBE/ORDC_UI_2400_CONST.
INCLUDE /DBE/ORDC_UI_2400_DATA.
INCLUDE /DBE/ORDC_UI_2400_MACROS.

*=======================================================================

*** Common data of screen 1000 and 2000

*--> function-code (needed in pai-module user_command_1000 and 2000)
DATA: GV_OK_CODE LIKE SY-UCOMM,
      OK_CODE    LIKE SY-UCOMM.

TYPE-POOLS: ICON.

DATA: GT_PACK         TYPE STANDARD TABLE OF /DBE/PACKAGE_H, " WITH HEADER LINE,
      GV_PACKTYP      TYPE /DBE/PACK_TYPE,
      GV_PACKID       TYPE /DBE/PACKAGE_ID,
      GV_PARTS_PACKID TYPE BOOLEAN,
      GV_ITEMCHG      TYPE BOOLEAN.

*--> organisation data
DATA: GS_ORG_DATA TYPE  /DBE/C_COMPANY.
DATA GT_VALID_ORGDATA TYPE STANDARD TABLE OF /DBE/S_ORD_ORG_SLCTD.
DATA: GT_PACKAGE        TYPE STANDARD TABLE OF /DBE/PACK_H,
      GS_PACKAGE        LIKE LINE OF GT_PACKAGE,
      GT_PACK_H_TXT     TYPE /DBE/PACK_H_TXT_TAB,
      GS_PACK_H_TXT     TYPE /DBE/PACK_H_TXT,
      GT_PACK_V_TXT     TYPE /DBE/PACK_V_TXT_TAB,
      GS_PACK_V_TXT     TYPE /DBE/PACK_V_TXT,
      GT_VARIANT        TYPE STANDARD TABLE OF /DBE/PACKAGE_V,
      GS_VARIANT        LIKE LINE OF GT_VARIANT,
      GT_VARIANT_FINAL  TYPE STANDARD TABLE OF /DBE/PACKAGE_V,
      GT_VARIANT_FINAL1 TYPE STANDARD TABLE OF /DBE/PACKAGE_V,
      GS_VARIANT_FINAL  LIKE LINE OF GT_VARIANT_FINAL,
      GS_PACK           LIKE LINE OF GT_PACK,
      GV_FLAG           TYPE BOOLEAN,
      GV_ENTER          TYPE BOOLEAN,
      GV_CANCEL         TYPE BOOLEAN.


DATA  GT_PACK_H_VAR     TYPE  /DBE/PACK_H_TAB.
DATA  GT_PACK_H_TXT_VAR TYPE  /DBE/PACK_H_TXT_TAB.
DATA  GT_PACK_V_VAR     TYPE  /DBE/PACK_V_TAB.
DATA  GT_PACK_V_TXT_VAR TYPE  /DBE/PACK_V_TXT_TAB.
DATA  GT_PACK_H_ALL     TYPE  /DBE/PACK_H_TAB.
DATA  GT_PACK_H_TXT_ALL TYPE  /DBE/PACK_H_TXT_TAB.
DATA  GT_PACK_V_ALL     TYPE  /DBE/PACK_V_TAB.
DATA  GT_PACK_V_TXT_ALL TYPE  /DBE/PACK_V_TXT_TAB.
DATA  GT_PARTS_PACK     TYPE  /DBE/PACK_H_TAB.

DATA  GS_VBAK_COM     TYPE  /DBE/VBAK_COM.
DATA  GV_ITOBJID      TYPE  /DBE/ITOBJID.

DATA GT_SEL_OPT    TYPE          RSDS_TRANGE.
DATA GT_SEL_OPT2   TYPE          RSDS_TRANGE.

*--> BadI declarations
*DATA go_badi_order_ui      TYPE REF TO /DBE/if_ex_order_ui.
DATA GO_BADI_ORDER_UI      TYPE REF TO /DBE/BADI_ORDER_UI.
DATA GO_BADI_ORDER_UI_GBOX TYPE REF TO /DBE/BADI_ORDER_UI_GBOX.
DATA GO_BADI_ORDER_UI_MAIN TYPE REF TO /DBE/BADI_ORDER_UI_MAIN.
DATA GO_BADI_ORDER_SEARCH_UI    TYPE REF TO /DBE/BADI_ORDER_SEARCH_UI.
DATA GO_BADI_ORDER_SEARCH_RESULT    TYPE REF TO /DBE/BADI_ORDER_SEARCH_RESULT.
DATA GO_BADI_ORDER_SEARCH_CRITERIA    TYPE REF TO /DBE/BADI_ORD_SEARCH_CRITERIA.
DATA: GV_ORDER_BADI_PROGRAM TYPE PROGRAM,
      GV_ORDER_BADI_DYNPRO  TYPE DYNNR,
      GV_SUBSCREEN          TYPE SUBSCREEN.
*=======================================================================

*** Order header data Screen 220N
CONSTANTS: BEGIN OF GC_FIND,
             GC_TAB1 LIKE SY-UCOMM VALUE 'HEADER',
             GC_TAB2 LIKE SY-UCOMM VALUE 'JOB',
             GC_TAB3 LIKE SY-UCOMM VALUE 'ITEM',
             GC_TAB4 LIKE SY-UCOMM VALUE 'SPLIT',
             GC_TAB5 LIKE SY-UCOMM VALUE 'TASK',
           END OF GC_FIND.
DATA: BEGIN OF G_FIND,
        SUBSCREEN   LIKE SY-DYNNR,
        PROG        LIKE SY-REPID VALUE'/DBE/SAPLORDER_UI ',
        PRESSED_TAB LIKE SY-UCOMM VALUE GC_FIND-GC_TAB1,
      END OF G_FIND.
DATA: GC_ORDER_MAIN_PROGRAM           TYPE PROGRAM VALUE '/DBE/SAPLORDER_UI '.
DATA: GV_EXT_OKCODE                   TYPE SY-UCOMM.
DATA : ORDER_TAB1(128) TYPE C,
       ORDER_TAB2(128) TYPE C,
       ORDER_TAB3(128) TYPE C,
       ORDER_TAB4(128) TYPE C,
       ORDER_TAB5(128) TYPE C.
DATA:
  GV_SUBSCREEN_DYNPRO TYPE DYNNR,
  GC_HEADER_SUBSCREEN TYPE DYNNR VALUE '4001',
  GC_SPLIT_SUBSCREEN  TYPE DYNNR VALUE '4002',
  GC_JOB_SUBSCREEN    TYPE DYNNR VALUE '4003',
  GC_ITEM_SUBSCREEN   TYPE DYNNR VALUE '4004',
  GC_TASK_SUBSCREEN   TYPE DYNNR VALUE '4005'.

DATA:
  GC_HEADER_SUBSCR_NAME(30) TYPE C VALUE 'SUBSCR_HEADER_FIELDS_RANGE',
  GC_SPLIT_SUBSCR_NAME(20)  TYPE C VALUE 'SUB_SPLHDR_RANGE',
  GC_JOB_SUBSCR_NAME(15)    TYPE C VALUE 'JOB_SUBSCREEN',
  GC_ITEM_SUBSCR_NAME(8)    TYPE C VALUE 'SUB_ITEM',
  GC_TASK_SUBSCR_NAME(20)   TYPE C VALUE 'SUBSCR_TASK_RANGE'.

*--> order header screen structure

DATA:
  GT_ITEM_RANGE         TYPE TABLE OF /DBE/ORD_SVAVAL,
  GT_SPLIT_HEADER_RANGE TYPE TABLE OF /DBE/ORD_SVAVAL,
  GT_TASK_RANGE         TYPE TABLE OF /DBE/ORD_SVAVAL,
  GT_JOB_RANGE          TYPE TABLE OF /DBE/ORD_SVAVAL.

* VSS4.0: Measurement Point/Doc {
TABLES:
  /DBE/ITOB_STR_MEAS_DOC_HDR_UI.
* VSS4.0: Measurement Point/Doc }

TYPES: BEGIN OF TY_PROGRAM,
         PROG_NAME TYPE SY-REPID,
       END OF TY_PROGRAM.
DATA:  GT_ALL_PROG TYPE TABLE OF TY_PROGRAM.

DATA GS_LAYOUT TYPE LVC_S_LAYO.

TABLES: /DBE/VBAK_COM,
        /DBE/JOB_COM,
        /DBE/VBAP_COM,
        /DBE/MCSPLHDRST,
        /DBE/VBPA_COM,
        /DBE/TASK_COM.

*--> define the custom-container
DATA: GT_DEB_ADDRESS                TYPE STANDARD TABLE OF TEXT80,
      GO_DEB_TEDIT_CUSTOM_CONTAINER TYPE REF TO CL_GUI_CUSTOM_CONTAINER.

*--> define the texedit control
DATA: GO_DEB_TEDIT TYPE REF TO CL_GUI_TEXTEDIT.

*=======================================================================

*** Order header data Screen 2230 vehicle warranty

*--> frame text
DATA: GV_FRAME_2230_1(30) TYPE C.

DATA: GV_FRAME_2230_2(30) TYPE C.

DATA: GV_TEXT_2230_1(1000) TYPE C.

DATA: GV_SUBSCREEN_PROG TYPE SY-CPROG.

DATA: GV_SUBSCREEN_2230 TYPE SY-DYNNR.

DATA:  GV_ERR_FNAM TYPE DYNFNAM.
*=======================================================================

*** Order header data Screen 2231 parts warranty

DATA: GO_ALV_GRID_2231  TYPE REF TO CL_GUI_ALV_GRID.
*** custom-container
DATA: GO_ALV_CONT_2231  TYPE REF TO CL_GUI_CUSTOM_CONTAINER.

DATA: GT_WTY_PARTS     TYPE     /DBE/WTY_PARTS_TT.

*=======================================================================

*** Order warranty data Screen 2232

DATA:  GV_SUBSCREEN_2232 TYPE SY-DYNNR VALUE '2000'.

DATA:  GV_SUBSCREEN_2232_PROG TYPE SCRAPROG
       VALUE  '/DBE/SAPLSERVICE_WTY_DBM_NEW'.


*=======================================================================

*** Item list Screen 2300

*--> define the custom-container
DATA: GO_ITEM_ALV_CUSTOM_CONTAINER TYPE REF TO CL_GUI_CUSTOM_CONTAINER.

*--> define the item-alv-object
DATA: GO_ITEM_ALV TYPE REF TO CL_GUI_ALV_GRID.

*--> data-table and fieldcatalogue of the item alv
DATA: GT_ITEM_LIST TYPE TABLE OF /DBE/S_POS_TC.


*--> event handler for the column-tree
CLASS LCL_ITEM_ALV_EVENT_RECEIVER DEFINITION DEFERRED.

*=======================================================================

*** Part item list Screen 2301

*--> define the custom-container for column-tree
DATA: GO_PART_COLTREE_CUST_CONTAINER
                              TYPE REF TO CL_GUI_CUSTOM_CONTAINER.

*--> define the custom-container for toolbar-control
DATA: GO_PART_TOOLBAR_CUST_CONTAINER
                              TYPE REF TO CL_GUI_CUSTOM_CONTAINER.

*--> define the column-tree-object
DATA: GO_PART_COLTREE TYPE REF TO CL_GUI_COLUMN_TREE.

*--> define the toolbar-control-object
DATA: GO_PART_TOOLBAR TYPE REF TO CL_GUI_TOOLBAR.

*--> button table
DATA: GT_TOOLBAR_BUTTON_TABLE TYPE TTB_BUTTON.

*--> event handler for the column-tree
CLASS LCL_COLTREE_EVENT_HANDLER DEFINITION DEFERRED.

*--> event handler for the toolbar-control
CLASS LCL_TOOLBAR_EVENT_HANDLER DEFINITION DEFERRED.

*--> node and item table of column-tree
DATA: GT_PART_COLTREE_NODE TYPE TREEV_NTAB,
      GT_PART_COLTREE_ITEM TYPE GUI_ITEM.

*--> selected nodes
DATA: GT_PART_COLTREE_SEL_NODES TYPE TREEV_NKS.


*=======================================================================

*** Item detail Screens 230N

*--> screen fields
TABLES: /DBE/S_POS,
        /DBE/S_POS_UI_DUMMY.
*--> structure with item detail data
*DATA: gt_item_detail TYPE /DBE/s_pos_tt.


*--> Save item category of item, which was processed
DATA: GV_ITCAT TYPE /DBE/ITEM_CATEGORY.

*=======================================================================

*** Item detail Screens 2310

DATA: GV_JOBNR            TYPE I.


*=======================================================================
DATA: GT_VRM_VALUES       TYPE STANDARD TABLE OF VRM_VALUE,
      GT_VRM_LGORT_VALUES TYPE STANDARD TABLE OF VRM_VALUE. "N:1946335
DATA: GT_VRM_VALUES_MI   TYPE STANDARD TABLE OF VRM_VALUE.

*=======================================================================
*** Recall list Screen 2237

*--> recall function codes
CONSTANTS:
  GC_RCCO_FC         TYPE SY-UCOMM       VALUE 'RECALL_COPY',
  GC_RCCE_FC         TYPE SY-UCOMM       VALUE 'RECALL_CLOSE_EXT',
  GC_RCSH_FC         TYPE SY-UCOMM       VALUE 'RECALL_SHOW',
  GC_RCDO_FC         TYPE SY-UCOMM       VALUE 'RECALL_DOCU',
  GC_RCRF_FC         TYPE SY-UCOMM       VALUE 'RECALL_REFRESH',
  GC_SUB_RANGE_PROG  TYPE SYREPID        VALUE '/DBE/SAPLORDER_UI',
  GC_SUB_RANGE_DYNNR TYPE SYDYNNR        VALUE '1011'.

*--> define the custom-container
DATA: GO_RCL_ALV_CUSTOM_CONTAINER TYPE REF TO CL_GUI_CUSTOM_CONTAINER.

*--> define the recall-alv-object
DATA: GO_RCL_ALV TYPE REF TO CL_GUI_ALV_GRID.

*--> data-table and fieldcatalogue of the recall alv
DATA: GT_RCL_LIST         TYPE /DBE/V_IRCL_DYNP_EXT_T,
      GT_RCL_ALV_FIELDCAT TYPE LVC_T_FCAT.

DATA: GT_RECALL_COPY     TYPE /DBE/V_IRCL_DYNP_EXT_T,
      GT_RECALL_DONE_EXT TYPE /DBE/V_IRCL_DYNP_EXT_T,
      GV_COPIED_ICON     TYPE /DBE/ORD_WIZ_ALV_ICON,
      GV_DONE_EXT_ICON   TYPE /DBE/ORD_WIZ_ALV_ICON.

*--> alv log for displaying error messages on popups
DATA: GO_RCL_ALV_LOG      TYPE REF TO CL_ALV_CHANGED_DATA_PROTOCOL.

*--> event handler for the recall alv
*&---------------------------------------------------------------------*
*&       Class (Definition)  lcl_rcl_alv_event_receiver
*&---------------------------------------------------------------------*
CLASS LCL_RCL_ALV_EVENT_RECEIVER DEFINITION.

  PUBLIC SECTION.
    METHODS:
      RCL_SEL_ON_DOUBLE_CLICK FOR EVENT DOUBLE_CLICK OF CL_GUI_ALV_GRID
        IMPORTING
          E_ROW,
      RCL_SEL_ON_HOTSPOT_CLICK FOR EVENT HOTSPOT_CLICK OF CL_GUI_ALV_GRID
        IMPORTING
          E_ROW_ID,
      ADD_BUTTONS_TO_TOOLBAR FOR EVENT TOOLBAR OF CL_GUI_ALV_GRID
        IMPORTING
          E_OBJECT
          E_INTERACTIVE,
      HANDLE_USER_COMMAND FOR EVENT USER_COMMAND OF CL_GUI_ALV_GRID
        IMPORTING
          E_UCOMM.

ENDCLASS.               "lcl_rcl_alv_event_receiver

*=======================================================================

* Item Detail Subscreen 2320

*--> DATA for Tree Stock
DATA: GO_TREE_STOCK           TYPE REF TO CL_GUI_LIST_TREE.
DATA: GO_CUSTOMER_CONTAINER   TYPE REF TO CL_GUI_CUSTOM_CONTAINER.
DATA: GO_CUSTOM_CONTAINER     TYPE REF TO CL_GUI_CUSTOM_CONTAINER.
DATA: GO_SIMPLE_EVENT         TYPE CNTL_SIMPLE_EVENT.
DATA: GO_EVENT(30).
DATA: GO_NODE_KEY             TYPE TV_NODEKEY.
DATA: GO_ITEM_NAME            TYPE TV_ITMNAME.
DATA: LV_WERKS_KEY            TYPE LVC_NKEY.
DATA: LV_SEARCH_KEY           TYPE LVC_NKEY.
DATA: LV_NWERKS_KEY           TYPE LVC_NKEY.
DATA: LV_LGORT_KEY            TYPE LVC_NKEY.
DATA: GT_EVENTS               TYPE CNTL_SIMPLE_EVENTS.
DATA: GT_NO_TAB               TYPE TREEV_NTAB.
TYPES: GT_ITEM_TABLE_TYPE     LIKE STANDARD TABLE OF MTREEITM WITH DEFAULT KEY.
DATA: GT_IT_TAB               TYPE GT_ITEM_TABLE_TYPE.

DATA: GV_SQ_SKIP_QTY(1)       TYPE C. " flag for skipping lines with 0 qty in stock query

DATA: GC_SQ_SKIP_QTY          TYPE USR05-PARID VALUE '/DBE/SQ_SKIP_QTY'.
DATA: GV_PAR_VALUE            TYPE USR05-PARVA.  " flag for skipping lines with 0 qty in stock query


*--> Data for the ALV Stock
*** ALV class object
DATA: GO_ALV_GRID_2320      TYPE REF TO    CL_GUI_ALV_GRID.
*** ALV customer-container
DATA: GO_ALV_CONT_2320      TYPE REF TO    CL_GUI_CUSTOM_CONTAINER.
CONSTANTS GC_X            TYPE C VALUE 'X'.

***filtered item data
DATA: GT_STOCK_LIST      TYPE TABLE OF /DBE/P_STOCK_LIST_COM.
DATA: GS_STOCK_LIST      TYPE          /DBE/P_STOCK_LIST_COM.

*DATA: gt_stock_list      TYPE TABLE OF /DBE/s_pos_tc.
*DATA: gs_stock_list      TYPE          /DBE/s_pos_tc.


*--> * Definitions of local classes
CLASS LCL_APPLICATION DEFINITION DEFERRED.
CLASS LCL_STOCK_EVENT_HANDLER DEFINITION DEFERRED.
CLASS LCL_EVENT_RECEIVER_ALV_2320 DEFINITION DEFERRED.
CLASS CL_EVENT_RECEIVER_ALV_8100 DEFINITION DEFERRED.
CLASS CL_EVENT_RECEIVER_ALV_8500 DEFINITION DEFERRED.




*=======================================================================

* Item Detail Subscreen 2316 - packages
* screen field itobjid with conversion exit
DATA  /DBE/PACK_ITOBJID TYPE  /DBE/PACK_ITOBJID.

* item detail subscreen vehicle options, accessories 3312, 3317
DATA GV_NO_CLEAR_OPTION_KEY TYPE ABAP_BOOL.
DATA GV_MAIN_ITEM_NOT_RELEVANT TYPE ABAP_BOOL.
DATA: GV_FEAT_KEY_DISABLED(1)   TYPE C,                     "N:2619299
      GV_FEAT_CLASS_DISABLED(1) TYPE C,
      GV_FEAT_CAT_DISABLED(1)   TYPE C,
      GV_MAIN_ITEM_DISABLED(1)  TYPE C.


*=======================================================================
*  Change document screen 6000

* change_docu ALV Grid table
DATA: GT_CHANGE_DOCU_OUTPUT      TYPE TABLE OF /DBE/ORDER_CDRED.
* ALV class object
DATA: GO_CHANGE_DOCU_ALV_GRID    TYPE REF TO    CL_GUI_ALV_GRID.
* ALV customer-container for change document
DATA: GO_CHANGE_DOCU_ALV_CONT    TYPE REF TO    CL_GUI_CUSTOM_CONTAINER.

*=======================================================================
*  Job search screen 8100
DATA: GV_JOBS_FIRST_CALL.
DATA:
  GS_JOB_EXPORT       LIKE /DBE/JOB,
  GT_JOBS_LIST_FCAT   TYPE LVC_T_FCAT,
  GT_JOBS_LIST_LAYOUT TYPE LVC_S_LAYO,
  GT_JOB_SEARCH       TYPE STANDARD TABLE OF /DBE/JOB_COM,
  GS_JOB_SEARCH       LIKE LINE OF GT_JOB_SEARCH,
  GT_JOB_DEL_SEARCH   TYPE STANDARD TABLE OF /DBE/JOB_COM,
  GS_JOB_DEL_SEARCH   LIKE LINE OF GT_JOB_SEARCH,
  GT_VBAP_SEARCH      TYPE STANDARD TABLE OF /DBE/VBAP_COM.
DATA:
  BEGIN OF GT_FCODE_SEARCH OCCURS 5,
    FCODE LIKE SY-UCOMM,
  END OF GT_FCODE_SEARCH.



DATA:
  WCL_EVENT_RECEIVER_ALV_8100 TYPE REF TO CL_EVENT_RECEIVER_ALV_8100.
DATA:
  WCL_JOBS_LIST_CON TYPE REF TO CL_GUI_CUSTOM_CONTAINER,
  WCL_JOBS_LIST     TYPE REF TO CL_GUI_ALV_GRID.
DATA  GO_ALV TYPE REF TO CL_GUI_ALV_GRID.

*=======================================================================
* Feature Search Screen 8200 - Vehicle Accessories

DATA: BEGIN OF  GS_VOPTYPE OCCURS 0,
        OPTYP   TYPE /DBE/OPTYP,
        DESCR   TYPE /DBE/DESCR,
        ITOBJID TYPE /DBE/ITOBJID,
      END OF GS_VOPTYPE.

DATA:
  WCL_EVENT_RECEIVER_ALV_8200 TYPE REF TO CL_EVENT_RECEIVER_ALV_8100.
DATA:
  WCL_FEATURE_LIST_CON TYPE REF TO CL_GUI_CUSTOM_CONTAINER,
  WCL_FEATURE_LIST     TYPE REF TO CL_GUI_ALV_GRID.

DATA: GS_FEATURE_EXPORT      LIKE /DBE/V_OPTYPET,
      GT_FEATURE_LIST_FCAT   TYPE LVC_T_FCAT,
      GT_FEATURE_LIST_LAYOUT TYPE LVC_S_LAYO,
      GT_FEATURE_SEARCH      LIKE TABLE OF GS_VOPTYPE,
      GS_FEATURE_SEARCH      LIKE LINE OF GT_FEATURE_SEARCH.


*=======================================================================
* Option Key Search Screen 8300 - Vehicle Accesssories

DATA: BEGIN OF GS_VOPTIONS OCCURS 0,
        OPKEY      TYPE /DBE/OPKEY,
        MATNR      TYPE /DBE/MATNR_M, "KAM 2020.03.03 before /DBE/MATNR18
        OPTEXT1    TYPE /DBE/VD_OPTEXT1,
        OPCLASS    TYPE /DBE/OPCLASS,
        MODEL_GUID TYPE /DBE/MODEL_GUID,
      END OF GS_VOPTIONS.

DATA:
  WCL_EVENT_RECEIVER_ALV_8300 TYPE REF TO CL_EVENT_RECEIVER_ALV_8100.
DATA:
  WCL_OPTION_LIST_CON TYPE REF TO CL_GUI_CUSTOM_CONTAINER,
  WCL_OPTION_LIST     TYPE REF TO CL_GUI_ALV_GRID.

DATA: GS_OPTION_EXPORT      TYPE /DBE/V_ALVOPTIONS,
      GT_OPTION_LIST_FCAT   TYPE LVC_T_FCAT,
      GT_OPTION_LIST_LAYOUT TYPE LVC_S_LAYO,
      GT_OPTION_SEARCH      LIKE TABLE OF GS_VOPTIONS,
      GS_OPTION_SEARCH      LIKE LINE OF GT_OPTION_SEARCH.

DATA: GT_PACK_LIST_FCAT   TYPE  LVC_T_FCAT, "slis_t_fieldcat_alv,
      GT_PACK_LIST_LAYOUT TYPE LVC_S_LAYO,
      GT_VARI_LIST_FCAT   TYPE LVC_T_FCAT, "slis_t_fieldcat_alv, "
      GT_VARI_LIST_LAYOUT TYPE LVC_S_LAYO.
*=======================================================================
* Option Key Search Screen 8400 - Option Class

DATA: BEGIN OF GS_CLASSES OCCURS 0,
        DOMVALUE_L TYPE DOMVALUE_L,
        DDTEXT     TYPE VAL_TEXT,
      END OF GS_CLASSES.

DATA:
  WCL_EVENT_RECEIVER_ALV_8400 TYPE REF TO CL_EVENT_RECEIVER_ALV_8100.
DATA:
  WCL_EVENT_RECEIVER_ALV_8500 TYPE REF TO CL_EVENT_RECEIVER_ALV_8500,
  GV_PACK_INDEX               TYPE LVC_S_ROW.

DATA:
  WCL_CLASS_LIST_CON TYPE REF TO CL_GUI_CUSTOM_CONTAINER,
  WCL_CLASS_LIST     TYPE REF TO CL_GUI_ALV_GRID.

DATA:
  WCL_PACK_LIST_CON TYPE REF TO CL_GUI_CUSTOM_CONTAINER,
  WCL_PACK_LIST     TYPE REF TO CL_GUI_ALV_GRID,
  WCL_VARI_LIST_CON TYPE REF TO CL_GUI_CUSTOM_CONTAINER,
  WCL_VARI_LIST     TYPE REF TO CL_GUI_ALV_GRID.

DATA: GS_CLASS_EXPORT      LIKE DD07T,
      GT_CLASS_LIST_FCAT   TYPE LVC_T_FCAT,
      GT_CLASS_LIST_LAYOUT TYPE LVC_S_LAYO,
      GT_CLASS_SEARCH      LIKE TABLE OF GS_CLASSES,
      GS_CLASS_SEARCH      LIKE LINE OF GT_CLASS_SEARCH.

*=======================================================================
* Enhanced Order Search

* Header subscreen info
DATA : GV_HEADER1_DYNNR TYPE SYDYNNR,
       GV_HEADER2_DYNNR TYPE SYDYNNR,
       GV_HEADER_REPID  TYPE SYREPID,
       GV_HEADER2_REPID TYPE SYREPID.
* Job subscreen info
DATA : GV_JOB1_DYNNR TYPE SYDYNNR,
       GV_JOB2_DYNNR TYPE SYDYNNR,
       GV_JOB1_REPID TYPE SYREPID,
       GV_JOB2_REPID TYPE SYREPID.
* Split Header
DATA GV_SPLIT_DYNNR     TYPE SYDYNNR.
DATA GV_SPLIT_REPID     TYPE SYREPID.

*  Task definition.
DATA GV_TASK_DYNNR     TYPE SYDYNNR.
DATA GV_TASK_REPID     TYPE SYREPID.
*  Item definition.
DATA GV_ITEM_DYNNR     TYPE SYDYNNR.
DATA GV_ITEM_REPID     TYPE SYREPID.
TABLES:
  /DBE/SPLHDR_COM, /DBE/WTYD_ORDER, /DBE/SPLIT_COM.

DATA:                                               " Screen 1000
  GV_TABSTRIP(6)        TYPE C.

DATA: BEGIN OF GS_VARIANT_EXECUTED.
        INCLUDE STRUCTURE /DBE/ORD_SVAR_T.
DATA:   EXECUTED TYPE BOOLE.
DATA: END OF GS_VARIANT_EXECUTED.

CONSTANTS:
GC_EXTEND_SRC_VIEW_NAME(30) TYPE C VALUE 'ORDER_SEARCH_ENH'.

DATA:                                               " Screen 1005
  GV_VIEWS              TYPE /DBE/ORD_VIEWS,
  GV_VNAMETMP(132)      TYPE C,
  GV_VIEW_PRGTMP(40)    TYPE C,
  GV_VIEWTMP(4)         TYPE C,
  GV_VARIANTN           TYPE /DBE/ORD_VARIANTN,
  GV_VARIANTN_M         TYPE /DBE/ORD_VARIANTN,             "N:2888616

  GV_VARIANT(40)        TYPE C,
  GV_VARTMP(40)         TYPE C,
  GV_OLDVAR(40)         TYPE C,
  GV_VARNAME            TYPE /DBE/OSVARIANT_TXT,
  GV_VARNAME_M          TYPE /DBE/OSVARIANT_TXT,            "N:2888616
  GT_SVIEW              LIKE STANDARD TABLE OF /DBE/ORD_SVIEW,
  GS_SVIEW              TYPE /DBE/ORD_SVIEW,
  GV_SLOADED(1)         TYPE C,
  GV_VLOADED(1)         TYPE C,
  GT_SVAVAL             LIKE STANDARD TABLE OF /DBE/ORD_SVAVAL,
  GT_SRCFLDS            TYPE /DBE/ORD_SRCFLDS_TT,
  GV_FIRSTRUN           TYPE BOOLE_D VALUE ABAP_TRUE,
  GV_ENABLE_VEHI_FIELDS TYPE BOOLE_D,
  GV_MODIFIED(1)        TYPE C,
  GV_STAT(132)          TYPE C,
  GV_FREETEXT           TYPE /DBE/OS_SEARCHTEXT,
  GV_SCR1000INIT(1)     TYPE C,
  GV_OS                 TYPE C,
  GT_SCREEN             TYPE SCREEN OCCURS 100,
  GS_SCREEN             TYPE SCREEN,
  GV_SEARCHTYPE         TYPE /DBE/OS_SEARCHTYPE, " c,
  GT_DFIES              TYPE STANDARD TABLE OF DFIES,
  GV_DISPLAY_DET_SCR(1) TYPE C          VALUE 'X',
  GV_MAXSEL(10)         TYPE C.
*
*RANGES:
*gt_itcat_range              FOR /DBE/vbap-itcat,
*gt_itstat_range             FOR /DBE/vbap-itstat,
*gt_itobjid_range            FOR /DBE/vbap-itobjid.
*
*
**data: gt_ranges_all type TABLE OF
**
**DATA: it_itcat TYPE TABLE OF itcat.
**DATA:
**   gt_itcat_range            LIKE RANGE OF it_itcat.
*
*TYPES: BEGIN OF st_itcat,
*        field   TYPE /DBE/ord_svaval-field,
*        operator  LIKE /DBE/ord_svaval-operator,
*        low    LIKE /DBE/ord_svaval-low,
*        high   LIKE /DBE/ord_svaval-high,
*        sign   LIKE /DBE/ord_svaval-sign,
*      END OF st_itcat.
*
*DATA: gt_item_range TYPE STANDARD TABLE OF st_itcat.
*
*TYPES: BEGIN OF st_item,
*        attr TYPE string,
*        range_t TYPE gt_itcat_range,
*      END OF st_item.


*DATA: gt_item_range TYPE REF TO data.
* End of data declaration for order Search
*=======================================================================

DATA:                                                " Screen 1009
  GV_SGPINITIAL               TYPE /DBE/ORD_SVAL_INIT_CALL.
DATA:
  GV_MRS_VIEW    TYPE ABAP_BOOL,
  GV_MRS_VARIANT TYPE SLIS_VARI.

CONTROLS:                                            " Screen 1000
  CNT_TAB                     TYPE TABSTRIP.


">>>N:1307064,1313093
"data for hadling changes of price currency on item detail subscreens
DATA GV_OLD_ITEM_KBETR_K2 TYPE KOEIN.
DATA GV_OLD_ITEM_KBETM_K2 TYPE KOEIN.
DATA GV_OLD_ITEM_VERPR_K2 TYPE KOEIN.
DATA GV_OLD_ITEM_REBATE_K2 TYPE KOEIN.
DATA GV_OLD_ITEM_SURCHARGE_K2 TYPE KOEIN.

"data for hadling changes of price currency on header subscreens
DATA GV_OLD_HEADER_REBATE_LBR_K2 TYPE KOEIN.
DATA GV_OLD_HEADER_SURCHARGE_LBR_K2 TYPE KOEIN.
DATA GV_OLD_HEADER_REBATE_PART_K2 TYPE KOEIN.
DATA GV_OLD_HEADER_SURCH_PART_K2 TYPE KOEIN.
DATA GV_OLD_HEADER_KFPREIS_K2 TYPE KOEIN.

"data for hadling changes of price currency on job subscreens
DATA GV_OLD_JOB_PRICE_JOB_K2 TYPE KOEIN.
DATA GV_OLD_JOB_PRICE_JOB_LBR_K2 TYPE KOEIN.
DATA GV_OLD_JOB_PRICE_JOB_PART_K2 TYPE KOEIN.

"data for hadling changes of price currency on warranty invoice data subscreen
DATA GV_OLD_WTY_INVOICE_VA_K2 TYPE KOEIN.

"data for hadling changes of purchase price currency on procurement item detail subscreens
DATA GV_OLD_PROC_ITEM_VERPR TYPE /DBE/VERPR.
DATA GV_OLD_PROC_ITEM_VERPR_K2 TYPE KOEIN.

DATA GV_PAISTART_PROC_ITEM_VERPR TYPE /DBE/VERPR.
DATA GV_PAISTART_PROC_ITEM_VERPR_K2 TYPE KOEIN.
"<<<N:1307064,1313093

DATA GS_S_POS_ITEM_PR_DATA TYPE /DBE/S_POS.                 "N:1950210

DATA GO_GOS_MANAGER TYPE REF TO CL_GOS_MANAGER.             "N:1453554
DATA GO_MANAGER TYPE REF TO CL_GOS_VIEW_MANAGER.

* Data declaration for Business Partner
DATA: GO_BP TYPE REF TO /DBE/CL_CU_BUSINESS_PARTNER.


*=======================================================================
* Order Item text icon - Dynamic field for Item text icon
DATA: GV_ITEM_TEXT             TYPE CHAR80   VALUE '@0O@', " Create text icon
      GV_ITEM_ICON_TT          TYPE DYNFTEXT,              " Icon Text Create
      GV_HEADER_LONG_TEXT_ICON TYPE CHAR80 VALUE '@0O@'. " Header Long Text Icon - Ticket #14718

DATA: GT_OE_OBJECTS TYPE /DBE/CL_OE_WRAPPER=>TY_OE_OBJECTS.
*INCLUDE /DBE/lorder_uisel.

LOAD-OF-PROGRAM.
  MOVE TEXT-ITC TO GV_ITEM_ICON_TT.
* selection screen
  DATA: GO_CONTAINER_8000  TYPE REF TO CL_GUI_CUSTOM_CONTAINER,
        GC_CONTAINER_8000  TYPE SCRFNAME VALUE 'SELECTION_SCREEN1',
        GO_ALV_8000        TYPE REF TO CL_GUI_ALV_GRID,
        GO_IU_HANDLER      TYPE REF TO OBJECT,
        EXIT_OK            LIKE OK_CODE,
        G_NOTHING_SELECTED,
        GV_ANSWER_8000     TYPE STRING,
        GV_METHODE         TYPE SEOCPDNAME VALUE 'SET_TABLE_FOR_FIRST_DISPLAY',
        RETURN_CODE        LIKE SY-SUBRC.
*end of selection screen


*======================================================================
* Job Status Processing Screen 5000

* OK Code to call the Approval screen
  DATA: GC_JOB_STATUS TYPE SY-UCOMM       VALUE 'JOB_STATUS'.

* custom container
  DATA: GO_JOB_ALV_CUSTOM_CONTAINER TYPE REF TO CL_GUI_CUSTOM_CONTAINER.

* alv object
  DATA: GO_JOB_ALV     TYPE REF TO CL_GUI_ALV_GRID.

  DATA  GV_TEXT_NO_DELETE.

  DATA: BEGIN OF GT_OUTTAB OCCURS 0.  "with header line
          INCLUDE STRUCTURE /DBE/S_JOB_STATUS_ALV.
  DATA:   CELLTAB TYPE LVC_T_STYL.
  DATA: DROP_DOWN_HANDLE TYPE INT4.
  DATA: END OF GT_OUTTAB.

* Table to change
  DATA: BEGIN OF GT_OUTTAB_CHANGED OCCURS 0.  "with header line
          INCLUDE STRUCTURE /DBE/S_JOB_STATUS_ALV.
  DATA:   CELLTAB TYPE LVC_T_STYL.
  DATA: DROP_DOWN_HANDLE TYPE INT4.
  DATA: END OF GT_OUTTAB_CHANGED.

* Table to change
  DATA: BEGIN OF GT_OUTTAB_TEMP OCCURS 0.  "with header line
          INCLUDE STRUCTURE /DBE/S_JOB_STATUS_ALV.
  DATA:   CELLTAB TYPE LVC_T_STYL.
  DATA: DROP_DOWN_HANDLE TYPE INT4.
  DATA: END OF GT_OUTTAB_TEMP.


* Long Text
* Note
  DATA: GO_LTEXT_NOTE_CONTAINER    TYPE REF TO CL_GUI_CUSTOM_CONTAINER.
  DATA: GO_LTEXT_NOTE_TEDIT                 TYPE REF TO CL_GUI_TEXTEDIT.

* Log
*---> long text in notiz
  DATA: GO_LTEXT_LOG_CONTAINER    TYPE REF TO CL_GUI_CUSTOM_CONTAINER.
  DATA: GO_LTEXT_LOG_TEDIT                 TYPE REF TO CL_GUI_TEXTEDIT.


* Output Table
  DATA: GT_JOB_LIST         TYPE  /DBE/S_JOB_STATUS_ALV OCCURS 0, " with header line,
        GT_JOB_ALV_FIELDCAT TYPE LVC_T_FCAT.

* Text IDs
  DATA: GC_JOB_NOTE(4) TYPE C VALUE '0004', "Job Approval Note
        GC_JOB_LOG(4)  TYPE C VALUE '0005'.  "Job Approval Log

  DATA: GV_DATA_CHANGE     TYPE BOOLEAN,
        GV_ERROR           TYPE BOOLEAN,
        GV_APPROVED_MARKED TYPE BOOLEAN.

*======================================================================
* Account Assignment Screen Substitution between 2204 and 3204
  DATA GV_ACCOUNTING_DYNNR     TYPE SYDYNNR.
  DATA GV_ACCOUNTING_REPID     TYPE SYREPID.
** Header subscreen info
*  DATA : gv_header1_dynnr     TYPE sydynnr,
*         gv_header2_dynnr     TYPE sydynnr,
*         gv_header_repid     TYPE syrepid.

*======================================================================
*Vehicle Health Check Screen 8700
  CLASS LCL_VHC_MODEL DEFINITION DEFERRED.
  CLASS LCL_VHC_APP DEFINITION DEFERRED.
  CLASS LCL_VHC_RECEIVER DEFINITION DEFERRED.

  DATA:
    GO_VHC_MODEL     TYPE REF TO LCL_VHC_MODEL,
    GO_VHC_APP       TYPE REF TO LCL_VHC_APP,
    GO_VHC_CONTAINER TYPE REF TO CL_GUI_CUSTOM_CONTAINER,
    GO_VHC_POPUP     TYPE REF TO CL_GUI_CUSTOM_CONTAINER,
    GO_VHC_TREE      TYPE REF TO CL_SALV_TREE,
    GO_VHC_RECEIVER  TYPE REF TO LCL_VHC_RECEIVER,
    GT_VHC_DATA      TYPE /DBE/ORD_TAB_CHECK_LIST_ALV.
*    gt_vhc_events    TYPE cntl_simple_events,



*&---------------------------------------------------------------------*
*&      Form  f_badi_get_order_screen
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM F_BADI_GET_ORDER_SCREEN CHANGING P_SCR_PROG   TYPE SY-REPID
                                      P_SCR_DYNPRO TYPE SY-DYNNR
                                      P_CHANGED_FLAG    TYPE ABAP_BOOL.

  DATA: LV_DYNPRO         TYPE SCRADNUM,
        LV_SUBSCR_AREA    TYPE SUBSCREEN,
        LV_SCR_PROG       TYPE SY-REPID,

        LV_SCR_DYNPRO_NEW TYPE SCRADNUM.

  CLEAR P_CHANGED_FLAG.
  IF GO_BADI_ORDER_SEARCH_UI IS BOUND.
    "subscreen number
    LV_DYNPRO = P_SCR_DYNPRO.

    "Get the subscreen area
    CASE P_SCR_DYNPRO.
      WHEN GC_HEADER_SUBSCREEN.
        LV_SUBSCR_AREA = GC_HEADER_SUBSCR_NAME.
      WHEN GC_SPLIT_SUBSCREEN.
        LV_SUBSCR_AREA = GC_SPLIT_SUBSCR_NAME .
      WHEN GC_JOB_SUBSCREEN.
        LV_SUBSCR_AREA = GC_JOB_SUBSCR_NAME.
      WHEN GC_ITEM_SUBSCREEN.
        LV_SUBSCR_AREA = GC_ITEM_SUBSCR_NAME .
      WHEN GC_TASK_SUBSCREEN.
        LV_SUBSCR_AREA = GC_TASK_SUBSCR_NAME.
    ENDCASE.
    "Get the program id
    LV_SCR_PROG = P_SCR_PROG.

    TRY.
        CALL METHOD CL_ENH_BADI_RUNTIME_FUNCTIONS=>GET_PROG_AND_DYNP_FOR_SUBSCR
          EXPORTING
            BADI_NAME       = '/DBE/BADI_ORDER_SEARCH_UI'
            CALLING_DYNPRO  = LV_DYNPRO
            CALLING_PROGRAM = LV_SCR_PROG
            SUBSCREEN_AREA  = LV_SUBSCR_AREA
          IMPORTING
            CALLED_DYNPRO   = LV_SCR_DYNPRO_NEW
            CALLED_PROGRAM  = P_SCR_PROG.
        IF P_SCR_PROG  = 'SAPLENH_BADI_SORTER_SUBSCREENS' OR LV_SCR_PROG IS INITIAL OR LV_SCR_DYNPRO_NEW IS INITIAL.
          P_SCR_DYNPRO = LV_DYNPRO.
          P_SCR_PROG   = LV_SCR_PROG.
        ELSE.
          READ TABLE GT_ALL_PROG WITH KEY PROG_NAME = P_SCR_PROG TRANSPORTING NO FIELDS.
          IF SY-SUBRC NE 0.
            APPEND P_SCR_PROG TO GT_ALL_PROG.
          ENDIF.
          "Implementation found
          P_SCR_DYNPRO     = LV_SCR_DYNPRO_NEW.
          P_CHANGED_FLAG    = ABAP_TRUE.
        ENDIF.

        IF P_CHANGED_FLAG EQ ABAP_TRUE.
*          DELETE gt_enh_scr_info WHERE scr_prog_new =
          DATA : LS_ENH_SCR_INFO     TYPE TY_ENH_SCR_INFO.
          CLEAR LS_ENH_SCR_INFO.
          LS_ENH_SCR_INFO-SUBSCR_AREA   = LV_SUBSCR_AREA.
          LS_ENH_SCR_INFO-SCR_PROG_OLD  = LV_SCR_PROG.
          LS_ENH_SCR_INFO-SCR_DYNNR_OLD = LV_DYNPRO.
          LS_ENH_SCR_INFO-SCR_PROG_NEW  = P_SCR_PROG.
          LS_ENH_SCR_INFO-SCR_DYNNR_NEW = LV_SCR_DYNPRO_NEW.
          APPEND LS_ENH_SCR_INFO TO GT_ENH_SCR_INFO.
        ENDIF.
      CATCH CX_ENH_BADI_INCONSISTENT
            CX_ENH_BADI_NO_SUCH_EXTENSION
            CX_ENH_BADI_NOT_FOUND
            CX_ENH_BADI_MULITPLE_IMPLS
            CX_ENH_BADI_FILTER_MISSING.
    ENDTRY.
  ENDIF.

ENDFORM.                    " f_badi_get_order_screen


*&---------------------------------------------------------------------*
*&      Form  f_badi_get_selectionscreen
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM F_BADI_GET_SELECTIONSCREEN.


ENDFORM.                    "f_badi_get_selectionscreen
