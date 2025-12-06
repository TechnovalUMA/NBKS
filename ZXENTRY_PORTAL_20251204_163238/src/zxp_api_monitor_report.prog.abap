*&---------------------------------------------------------------------*
*& Report ZXP_API_MONITOR_REPORT
*&---------------------------------------------------------------------*
*&  Technical Consultant: Ahmed Hassanein
*&  Date:  02.03.2025
*&---------------------------------------------------------------------*
*&
*&
*&
*&---------------------------------------------------------------------*
REPORT ZXP_API_MONITOR_REPORT.
*&---------------------------------------------------------------------*
INCLUDE: ZXP_API_MONITOR_REPORT_ALV,           " ALV Class Local Implementation
         Z_XP_API_MONITOR_REPORT_TOP.           " Global Data
*&---------------------------------------------------------------------*

INITIALIZATION.

  LOG_DATE[] = VALUE #(
                    ( SIGN = 'I' OPTION = 'BT' LOW = SY-DATUM - 7 HIGH = SY-DATUM )
  ).

  LOG_TIME[] = VALUE #(
                    ( SIGN = 'I' OPTION = 'BT' LOW = '000000' HIGH = '235959' )
  ).


  CALL FUNCTION 'OWN_LOGICAL_SYSTEM_GET'
    IMPORTING
      OWN_LOGICAL_SYSTEM = OWN_LOGICAL_SYSTEM.

  SELECT
    FROM ZXP_SYSTEM_MAP
  FIELDS *
   WHERE SYSID = @OWN_LOGICAL_SYSTEM
     AND BUKRS = '2150'
    INTO CORRESPONDING FIELDS OF TABLE @T_SYSTEM_MAP.
  IF T_SYSTEM_MAP IS INITIAL.
*     System Mapping is missing, Please Perform this Configuration First!
    MESSAGE I003(ZXJS) DISPLAY LIKE 'W'.
*      Try to raise in the bal log
  ELSE.
    IF LINE_EXISTS( T_SYSTEM_MAP[ IS_DEFAULT = 'X' ] ).
      S_SYSTEM_MAP = T_SYSTEM_MAP[ IS_DEFAULT = 'X' ].
    ELSEIF LINE_EXISTS( T_SYSTEM_MAP[ IS_DEFAULT = ' ' ] ).
      S_SYSTEM_MAP = T_SYSTEM_MAP[ IS_DEFAULT = ' ' ].
    ENDIF.
    BUKRS  = S_SYSTEM_MAP-BUKRS.
    SERVER = S_SYSTEM_MAP-SERVER.
  ENDIF.

*&---------------------------------------------------------------------*
AT SELECTION-SCREEN OUTPUT.

*&---------------------------------------------------------------------*
START-OF-SELECTION.

*&---------------------------------------------------------------------*
END-OF-SELECTION.

  CALL SCREEN '2000'.
*&--------------------------------------------------------------------- *
  INCLUDE ZXP_API_MONITOR_REPORT_PBO.
  INCLUDE ZXP_API_MONITOR_REPORT_PAI.
  INCLUDE ZXP_API_MONITOR_REPORT_F01.
*&--------------------------------------------------------------------- *
