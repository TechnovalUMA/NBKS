TABLES: VBRP.
TYPE-POOLS: ABAP,
            SLIS,
            RSANM,
            ICON,
            SYM,
            COL,
            ZXJST.
INCLUDE: <COLOR>,
         <ICON>,
         <SYMBOL>.

TYPES: BEGIN OF TY_ALV_2000,
         SEL_FIELD,
         CELL_COLOR      TYPE LVC_T_SCOL,
         CELLSTYLES      TYPE LVC_T_STYL,
         MODIFIED        TYPE CHAR01,
         EXCEPTION       TYPE C,

         SEARCH          TYPE ICON_D,                             " ICON_START_VIEWER
         READ            TYPE ICON_D,                             " ICON_START_VIEWER
         DELETE          TYPE ICON_D,                             " ICON_DELETE
         UPDATE          TYPE ICON_D,                             " ICON_CHANGE
         SYNC            TYPE ICON_D,                             " ICON_CHANGE
         CREATE_BY_REF   TYPE ICON_D,                             " ICON_ROUTING_REF_OPERATION

         UPDATE_ORDER    TYPE ICON_D,                             " ICON_ROUTING_REF_OPERATION
         UPDATE_CUSTOMER TYPE ICON_D,                             " ICON_ROUTING_REF_OPERATION
         UPDATE_BAM      TYPE ICON_D,                             " ICON_ROUTING_REF_OPERATION

         CANCEL          TYPE ICON_D,                             " ICON_ROUTING_REF_OPERATION
         MIGRATE         TYPE ICON_D,                             " ICON_ROUTING_REF_OPERATION
         ARCHIVE         TYPE ICON_D,                             " ICON_ROUTING_REF_OPERATION
         LINK            TYPE ICON_D,                             " ICON_ROUTING_REF_OPERATION
         UNLINK          TYPE ICON_D,                             " ICON_ROUTING_REF_OPERATION

         VBELN           TYPE /DBE/VBELN_VA,
         VHVIN           TYPE VLC_VHVIN,
         LICPL           TYPE /DBE/V_LICEXT,
         LICPL_COUNTRY   TYPE /DBE/V_COUNTRY,
         VMODEL          TYPE /DBE/VLC_MATNR,
         VMODEL_TXT      TYPE VLC_MAKTX,
         ENGINE          TYPE /DBE/C_ORDER_ENGINE,
         ENGINE_TXT      TYPE /DBE/C_ORDER_ENGINE_TXT,
         W_LEITZAHL      TYPE /DBE/LEITZAHL,
         AUFART          TYPE /DBE/AUFART,
         AUFART_TXT      TYPE /DBE/AUFART_TXT,
         AUDAT           TYPE AUDAT,
         AUGRU           TYPE AUGRU,
         AUGRU_TXT       TYPE AUGRU_BEZ,
         PARTNER         TYPE /DBE/CU_PARTNER,
         DEBITOR_NAME    TYPE /DBE/DEBITOR_NAME,
         KUNWE           TYPE KUNWE,
         KUNNR           TYPE KUNAG,
         ANGE_USER       TYPE /DBE/ANGE_USER,
         PERNR           TYPE /DBE/SERVCONS,
         PNAME           TYPE /DBE/SERVCONS_NAME,
         PERNR_REC       TYPE /DBE/CO_SERVCONSREC,
         PNAME_REC       TYPE /DBE/CO_SERVCONSREC_NAME,
         PERNR_RET       TYPE /DBE/CO_SERVCONSRET,
         PNAME_RET       TYPE /DBE/CO_SERVCONSRET_NAME,
         TEST_DRIVE      TYPE /DBE/TEST_DRIVE,

         FERTIG_DAT      TYPE  /DBE/FERTIG_DAT,
         FERTIG_TIME     TYPE  /DBE/FERTIG_TIME,
         READY_DATE      TYPE  /DBE/READY_DATE,
         READY_TIME      TYPE  /DBE/READY_TIME,
         BUKRS_VF        TYPE  BUKRS_VF,
         BUKRS_TXT       TYPE  BUTXT,
         WERKS           TYPE  WERKS_D,
         WERKS_TXT       TYPE  WERKSN2,
         VKORG           TYPE  VKORG,
         VKORG_TXT       TYPE  /DBE/VKORG_BEZ,
         VTWEG           TYPE  VTWEG,
         VTWEG_TXT       TYPE  /DBE/VTWEG_BEZ,
         SPART           TYPE  SPART,
         SPART_TXT       TYPE  SPART_BEZ,
         KOKRS           TYPE  KOKRS,
         LOEVM           TYPE  LOEVM,
*         VMODEL          TYPE  /DBE/VLC_MATNR,
*         VMODEL_TXT      TYPE  VLC_MAKTX,
         MILEAGE         TYPE  VLC_PCOUNT,
         MILEAGE_UOM     TYPE  FLEET_COUNT_UNIT,

       END   OF TY_ALV_2000,
       TT_ALV_2000 TYPE TABLE OF TY_ALV_2000 WITH DEFAULT KEY,

       BEGIN OF TY_ALV_2100,
         SEL_FIELD,
         CELL_COLOR         TYPE LVC_T_SCOL,
         CELLSTYLES         TYPE LVC_T_STYL,
         MODIFIED           TYPE CHAR01,
         EXCEPTION          TYPE C,

         READ               TYPE ICON_D,                             " ICON_START_VIEWER
         XJS_ID             TYPE CHAR10,
         VSS_ORDER_ID       TYPE CHAR10,
         JOB_STATE          TYPE CHAR30,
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
       TT_ALV_2100 TYPE TABLE OF TY_ALV_2100 WITH DEFAULT KEY,

       BEGIN OF TY_ALV_3000,
         SEL_FIELD,
         CELL_COLOR TYPE LVC_T_SCOL,
         MODIFIED   TYPE CHAR01,
         EXCEPTION  TYPE C,
         REFRESH    TYPE ICON_D,

       END   OF TY_ALV_3000,
       TT_ALV_3000 TYPE TABLE OF TY_ALV_3000 WITH DEFAULT KEY.

*-- Global data definitions for ALV
*--- ALV Grid instance reference
DATA:
  O_DOCKING_2000              TYPE REF TO CL_GUI_DOCKING_CONTAINER,                  " Docking Container
  O_GRID_2000                 TYPE REF TO CL_GUI_ALV_GRID,                           " Grid
  O_LOG_2000                  TYPE REF TO CL_ALV_CHANGED_DATA_PROTOCOL,              " Message Log for Data Entry
  GS_VARIANT_2000             TYPE DISVARIANT,                                       " Variant
  GS_LAYOUT_2000              TYPE LVC_S_LAYO,                                       " Layout
  GT_FIELDCAT_2000            TYPE LVC_T_FCAT,                                       " Field Catalog Table
  GS_FIELDCAT_2000            TYPE LVC_S_FCAT,                                       " Field Catalog ALV_STRUCTure
  GT_SORT_2000                TYPE LVC_T_SORT,                                       " SORT TABLE
  GS_SORT_2000                TYPE LVC_S_SORT,                                       " SORT ALV_STRUCTURE
  GT_FILT_2000                TYPE LVC_T_FILT,                                       " FILTER TABLE
  GS_FILT_2000                TYPE LVC_S_FILT,                                       " FILTER ALV_STRUCTURE
  GT_TOOLBAR_2000             TYPE UI_FUNCTIONS,                                     " excluding toolbar table
  GS_TOOLBAR_2000             TYPE UI_FUNC,                                          " toolbar ALV_STRUCTure
  IS_STABLE_2000              TYPE LVC_S_STBL,                                       " Refresh stability
  LT_F4_2000                  TYPE LVC_T_F4 WITH HEADER LINE,                        " ALV Control: Table of Fields Registered for F4 Handling

  O_DOCKING_2100              TYPE REF TO CL_GUI_DOCKING_CONTAINER,                  " Docking Container
  O_POPUP_2100                TYPE REF TO CL_GUI_CUSTOM_CONTAINER,                   " Custom Container
  O_GRID_2100                 TYPE REF TO CL_GUI_ALV_GRID,                           " Grid
  O_LOG_2100                  TYPE REF TO CL_ALV_CHANGED_DATA_PROTOCOL,              " Message Log for Data Entry
  GS_VARIANT_2100             TYPE DISVARIANT,                                       " Variant
  GS_LAYOUT_2100              TYPE LVC_S_LAYO,                                       " Layout
  GT_FIELDCAT_2100            TYPE LVC_T_FCAT,                                       " Field Catalog Table
  GS_FIELDCAT_2100            TYPE LVC_S_FCAT,                                       " Field Catalog ALV_STRUCTure
  GT_SORT_2100                TYPE LVC_T_SORT,                                       " SORT TABLE
  GS_SORT_2100                TYPE LVC_S_SORT,                                       " SORT ALV_STRUCTURE
  GT_FILT_2100                TYPE LVC_T_FILT,                                       " FILTER TABLE
  GS_FILT_2100                TYPE LVC_S_FILT,                                       " FILTER ALV_STRUCTURE
  GT_TOOLBAR_2100             TYPE UI_FUNCTIONS,                                     " excluding toolbar table
  GS_TOOLBAR_2100             TYPE UI_FUNC,                                          " toolbar ALV_STRUCTure
  IS_STABLE_2100              TYPE LVC_S_STBL,                                       " Refresh stability
  LT_F4_2100                  TYPE LVC_T_F4 WITH HEADER LINE,                        " ALV Control: Table of Fields Registered for F4 Handling

*  O_DOCKING_3000              TYPE REF TO CL_GUI_DOCKING_CONTAINER,                  " Docking Container
*  O_GRID_3000                 TYPE REF TO CL_GUI_ALV_GRID,                           " Grid
*  O_LOG_3000                  TYPE REF TO CL_ALV_CHANGED_DATA_PROTOCOL,              " Message Log for Data Entry
*  GS_VARIANT_3000             TYPE DISVARIANT,                                       " Variant
*  GS_LAYOUT_3000              TYPE LVC_S_LAYO,                                       " Layout
*  GT_FIELDCAT_3000            TYPE LVC_T_FCAT,                                       " Field Catalog Table
*  GS_FIELDCAT_3000            TYPE LVC_S_FCAT,                                       " Field Catalog ALV_STRUCTure
*  GT_SORT_3000                TYPE LVC_T_SORT,                                       " SORT TABLE
*  GS_SORT_3000                TYPE LVC_S_SORT,                                       " SORT ALV_STRUCTURE
*  GT_FILT_3000                TYPE LVC_T_FILT,                                       " FILTER TABLE
*  GS_FILT_3000                TYPE LVC_S_FILT,                                       " FILTER ALV_STRUCTURE
*  GT_TOOLBAR_3000             TYPE UI_FUNCTIONS,                                     " excluding toolbar table
*  GS_TOOLBAR_3000             TYPE UI_FUNC,                                          " toolbar ALV_STRUCTure
*  IS_STABLE_3000              TYPE LVC_S_STBL,                                       " Refresh stability
*  LT_F4_3000                  TYPE LVC_T_F4 WITH HEADER LINE,                        " ALV Control: Table of Fields Registered for F4 Handling

  OK_CODE                     LIKE SY-UCOMM,
  MSG                         TYPE STRING,
  INDEX                       TYPE I,
  LT_ROWS                     TYPE LVC_T_ROW,
  LS_ROWS                     TYPE LVC_S_ROW,

  LO_ATTACHMENT               TYPE REF TO ZCL_XJS_ATTACHMENT,
  LO_EXTERNAL_REFERENCES      TYPE REF TO ZCL_XJS_EXTERNAL_REFERENCES,
  LO_OPERATIONS               TYPE REF TO ZCL_XJS_OPERATIONS,
  LO_PARTS                    TYPE REF TO ZCL_XJS_PARTS,
  LO_SERVICE_PACKAGES         TYPE REF TO ZCL_XJS_SERVICE_PACKAGES,
  LO_SERVICE_MEASURES         TYPE REF TO ZCL_XJS_SERVICE_MEASURES,
  LO_CUSTOMER_CONCERNS        TYPE REF TO ZCL_XJS_CUSTOMER_CONCERNS,
  LO_P_CUSTOMER_CONCERNS      TYPE REF TO ZCL_XJS_P_CUSTOMER_CONCERNS,
  LO_R_CUSTOMER_CONCERNS      TYPE REF TO ZCL_XJS_R_CUSTOMER_CONCERNS,
  LO_JOBS                     TYPE REF TO ZCL_XJS_JOB,

  LO_HAL_ALV_PROCESSOR        TYPE REF TO ZCL_XP_HAL_ALV_PROCESSOR,

  SEARCH_JOB_RESPONSE_SUCCESS TYPE ZXJST_T_JOB_GETALL_RES,
  SEARCH_JOB_RESPONSE_ERROR   TYPE ZXJST_TY_STD_RES_ERROR,


  LT_ALV_2000                 TYPE TT_ALV_2000,
  LT_ALV_2000_TMP             TYPE TT_ALV_2000,
  LS_ALV_2000                 TYPE TY_ALV_2000,
  LS_ALV_2000_TMP             TYPE TY_ALV_2000,

  LS_ORD_SRCH_DATA            TYPE /DBE/S_CO_ORD_SEARCH_S,
  LT_ORD_GETLIST              TYPE TABLE OF /DBE/ORDERLIST_S_RFC,
  LS_ORD_GETLIST              TYPE /DBE/ORDERLIST_S_RFC,

  ES_VBAK_RFC                 TYPE /DBE/VBAK_COM_RFC,
  ET_JOB_RFC                  TYPE TABLE OF /DBE/JOB_COM_RFC,
  ET_TASK_RFC                 TYPE TABLE OF /DBE/TASK_COM_RFC,
  ET_TASKSCH_RFC              TYPE TABLE OF /DBE/TASKSCH_COM_RFC,
  ET_VBAP_RFC                 TYPE TABLE OF /DBE/VBAP_COM_RFC,
  ET_VBEP_RFC                 TYPE TABLE OF /DBE/VBEP_COM_RFC,
  ET_SPLHDR_RFC               TYPE TABLE OF /DBE/SPLHDR_COM_RFC,
  ET_SPLIT_RFC                TYPE TABLE OF /DBE/SPLIT_COM_RFC,
  ET_VBPA_RFC                 TYPE TABLE OF /DBE/VBPA_COM_RFC,
  ET_LTEXT_RFC                TYPE TABLE OF /DBE/LT_LTEXT_RFC,
  ET_EXTENSION_OUT            TYPE TABLE OF BAPIPAREX,
  ET_RETURN                   TYPE TABLE OF BAPIRET2,

  IDENTIFIER                  TYPE STRING,
  ORDER_NUMBER                TYPE /DBE/VBAK_DB-VBELN,

  LT_ALV_2100                 TYPE TT_ALV_2100,
  LS_ALV_2100                 TYPE TY_ALV_2100,

  LT_ALV_3000                 TYPE TT_ALV_3000,
  LS_ALV_3000                 TYPE TY_ALV_3000,

  GR_EVENT_HANDLER            TYPE REF TO LCL_EVENT_HANDLER.

RANGES R_FIELDNAMES FOR GS_FIELDCAT_2000-FIELDNAME.
FIELD-SYMBOLS: <LS_ALV_2000> TYPE TY_ALV_2000,
               <LS_ALV_2100> TYPE TY_ALV_2100,
               <LS_ALV_3000> TYPE TY_ALV_3000.
*&-----------------------------------------------------------------------*
*&              S E L E C T I O N   S C R E E N
*&-----------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK BLOCK1 WITH FRAME TITLE TEXT-001.

  PARAMETERS:

    VHVIN    TYPE /DBE/S_CO_ORD_SEARCH_S-VHVIN     MEMORY ID VHVIN,
    LICPL    TYPE /DBE/S_CO_ORD_SEARCH_S-LICPL     MEMORY ID LICPL,

    ADATE_F  TYPE /DBE/S_CO_ORD_SEARCH_S-DATE_FROM MEMORY ID ADATE_F,
    ADATE_T  TYPE /DBE/S_CO_ORD_SEARCH_S-DATE_TO   MEMORY ID ADATE_T,

    CDATE_F  TYPE /DBE/S_CO_ORD_SEARCH_S-DATE_FROM MEMORY ID CDATE_F,
    CDATE_T  TYPE /DBE/S_CO_ORD_SEARCH_S-DATE_TO   MEMORY ID CDATE_T,

    DDATE_F  TYPE /DBE/S_CO_ORD_SEARCH_S-DATE_FROM MEMORY ID DDATE_F,
    DDATE_T  TYPE /DBE/S_CO_ORD_SEARCH_S-DATE_TO   MEMORY ID DDATE_T,

    C_BLK_CC TYPE XFELD AS CHECKBOX.

SELECTION-SCREEN END   OF BLOCK BLOCK1.
SELECTION-SCREEN BEGIN OF BLOCK BLOCK2 WITH FRAME TITLE TEXT-002.
  PARAMETERS:
    BUKRS  TYPE ZXP_LOGIN-BUKRS  OBLIGATORY MEMORY ID BUKRS  DEFAULT '2150'    MATCHCODE OBJECT ZH_XP_SYSTEM_MAP,
    SERVER TYPE ZXP_LOGIN-SERVER OBLIGATORY MEMORY ID SERVER DEFAULT 'PREPROD' MATCHCODE OBJECT ZH_XP_SYSTEM_MAP,

    APILOG TYPE C AS CHECKBOX.
SELECTION-SCREEN END OF BLOCK BLOCK2.
*&-----------------------------------------------------------------------*
