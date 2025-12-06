*&---------------------------------------------------------------------*
*& Report ZXP_UPLD_MAPPING_TABLES
*&---------------------------------------------------------------------*
*& Technical Consultant: Ahmed Hassanein
*& Date: 13.02.2025
*&---------------------------------------------------------------------*
*& The purpose of this program to call apis to retrieve the data for
*& the mapping tables required for the Xentry Portal
*&---------------------------------------------------------------------*
REPORT ZXP_UPLD_MAPPING_TABLES.
TABLES: ZXP_SYSTEM_MAP.
*TYPE-POOLS: ZXJST.
*&---------------------------------------------------------------------*
*&                D A T A     D E C L A R A T I O N
*&---------------------------------------------------------------------*
DATA: LV_SERVICE_URL   TYPE STRING,
      LV_ERROR_MESSAGE TYPE STRING,
      LT_ERRORS        TYPE TABLE OF STRING,
      LV_CODE          TYPE I,

      LO_HTTP_CLIENT   TYPE REF TO IF_HTTP_CLIENT,
      LO_HTTP_REQUEST  TYPE REF TO IF_HTTP_ENTITY,
      SYSTEM_MAP       TYPE ZXP_SYSTEM_MAP.
*&---------------------------------------------------------------------*
INITIALIZATION.

  CALL FUNCTION 'OWN_LOGICAL_SYSTEM_GET'
    IMPORTING
      OWN_LOGICAL_SYSTEM = ZXP_SYSTEM_MAP-SYSID.

  SET PARAMETER ID 'ZXJS_SYSID' FIELD ZXP_SYSTEM_MAP-SYSID.
*&---------------------------------------------------------------------*
*&                S E L E C T I O N    S C R E E N
*&---------------------------------------------------------------------*
SELECTION-SCREEN: BEGIN OF BLOCK B1 WITH FRAME TITLE TEXT-001.
  SELECT-OPTIONS:
    BUKRS   FOR ZXP_SYSTEM_MAP-BUKRS            MEMORY ID BUKRS MATCHCODE OBJECT ZH_XP_SYSTEM_MAP OBLIGATORY,
    APPTYP  FOR ZXP_SYSTEM_MAP-APPLICATION_TYPE MEMORY ID APPTYP.
SELECTION-SCREEN: END   OF BLOCK B1.

SELECTION-SCREEN: BEGIN OF BLOCK B2 WITH FRAME TITLE TEXT-001.
  PARAMETERS:
    R_TEST TYPE C RADIOBUTTON GROUP RAD1,
    R_API  TYPE C RADIOBUTTON GROUP RAD1 DEFAULT 'X'.
SELECTION-SCREEN: END   OF BLOCK B2.
*&---------------------------------------------------------------------*

START-OF-SELECTION.

SELECT
  FROM ZXP_SYSTEM_MAP
FIELDS *
 WHERE SYSID            EQ @ZXP_SYSTEM_MAP-SYSID
   AND BUKRS            IN @BUKRS
   AND APPLICATION_TYPE IN @APPTYP
  INTO TABLE @DATA(LT_SYSTEM_MAP).
IF LT_SYSTEM_MAP IS INITIAL.
*   System Mapping is missing, Please Perform this Configuration First!
  MESSAGE E003(ZXJS).
ELSE.
  IF LINE_EXISTS( LT_SYSTEM_MAP[ IS_DEFAULT = 'X' ] ).
    SYSTEM_MAP = LT_SYSTEM_MAP[ IS_DEFAULT = 'X' ].
  ELSEIF LINE_EXISTS( LT_SYSTEM_MAP[ IS_DEFAULT = ' ' ] ).
    SYSTEM_MAP = LT_SYSTEM_MAP[ IS_DEFAULT = ' ' ].
  ENDIF.
ENDIF.

BREAK-POINT ID ZXP.
*  &---------------------------------------------------------------------*

*START-OF-SELECTION.

  IF R_API = 'X'.
    PERFORM MANUAL_INSERT_API_URLS.
  ENDIF.
*&---------------------------------------------------------------------*
  BREAK-POINT ID ZXP.
*&---------------------------------------------------------------------*

INCLUDE ZXP_INC_API_URLS.
