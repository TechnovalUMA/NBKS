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

*-- Global data definitions for ALV
*--- ALV Grid instance reference
DATA:
  O_DOCKING          TYPE REF TO CL_GUI_DOCKING_CONTAINER,                  " Docking Container
  O_GRID             TYPE REF TO CL_GUI_ALV_GRID,                           " Grid
  O_LOG              TYPE REF TO CL_ALV_CHANGED_DATA_PROTOCOL,              " Message Log for Data Entry
  GS_VARIANT         TYPE DISVARIANT,                                       " Variant
  GS_LAYOUT          TYPE LVC_S_LAYO,                                       " Layout
  GT_FIELDCAT        TYPE LVC_T_FCAT,                                       " Field Catalog Table
  GS_FIELDCAT        TYPE LVC_S_FCAT,                                       " Field Catalog ALV_STRUCTure
  GT_SORT            TYPE LVC_T_SORT,                                       " SORT TABLE
  GS_SORT            TYPE LVC_S_SORT,                                       " SORT ALV_STRUCTURE
  GT_FILT            TYPE LVC_T_FILT,                                       " FILTER TABLE
  GS_FILT            TYPE LVC_S_FILT,                                       " FILTER ALV_STRUCTURE
  GT_TOOLBAR         TYPE UI_FUNCTIONS,                                     " excluding toolbar table
  GS_TOOLBAR         TYPE UI_FUNC,                                          " toolbar ALV_STRUCTure
  IS_STABLE          TYPE LVC_S_STBL,                                       " Refresh stability
  LT_F4              TYPE LVC_T_F4 WITH HEADER LINE,                        " ALV Control: Table of Fields Registered for F4 Handling

  OWN_LOGICAL_SYSTEM TYPE TBDLS-LOGSYS,
  T_SYSTEM_MAP       TYPE TABLE OF ZXP_SYSTEM_MAP,
  S_SYSTEM_MAP       TYPE ZXP_SYSTEM_MAP.

TYPES: BEGIN OF TY_ALV,
         SEL_FIELD,
         CELL_COLOR  TYPE LVC_T_SCOL,
         CELL_STYLES TYPE LVC_T_STYL,
         EXCEPTION   TYPE I.
         INCLUDE TYPE ZXP_API_LOG.
TYPES:

*         MODIFIED   TYPE CHAR01,
       END   OF TY_ALV.

DATA: LT_ALV             TYPE TABLE OF TY_ALV WITH DEFAULT KEY,
      LS_ALV             TYPE          TY_ALV,
      LS_XP_API_MONITOR  TYPE ZXP_API_LOG.

DATA:
  LT_FCAT  TYPE LVC_T_FCAT,
  LS_LAYO  TYPE LVC_S_LAYO,
  LT_ROWS  TYPE LVC_T_ROW,
  INDEX    TYPE I,
  OK_CODE  LIKE SY-UCOMM,
*  LOG                         TYPE REF TO ZIF_LOGGER,
  L_REC(5) TYPE N.

FIELD-SYMBOLS:  <LS_ALV> TYPE TY_ALV.
*&-----------------------------------------------------------------------*
*&              S E L E C T I O N   S C R E E N
*&-----------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK BLOCK1 WITH FRAME TITLE TEXT-001.
  PARAMETERS:
    BUKRS  TYPE BUKRS         OBLIGATORY MEMORY ID BUKRS  MATCHCODE OBJECT ZH_XP_SYSTEM_MAP,                   ##EXISTS
    SERVER TYPE ZXP_DE_SERVER OBLIGATORY MEMORY ID SERVER MATCHCODE OBJECT ZH_XP_SYSTEM_MAP.                   ##EXISTS
  SELECT-OPTIONS:
    LOGID    FOR LS_XP_API_MONITOR-LOG_ID      MEMORY ID ZXP_LOGID,                                            ##EXISTS
    STATUS   FOR LS_XP_API_MONITOR-STATUS_CODE MEMORY ID STATUS,                                                ##EXISTS
    LOG_DATE FOR LS_XP_API_MONITOR-LOG_DATE    MEMORY ID DATE,                                                  ##EXISTS
    LOG_TIME FOR LS_XP_API_MONITOR-LOG_TIME    MEMORY ID TIME.                                                  ##EXISTS
SELECTION-SCREEN END OF BLOCK BLOCK1.
*&-----------------------------------------------------------------------*
