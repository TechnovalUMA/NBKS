*&---------------------------------------------------------------------*
*& Report ZXJS_TREE
*&---------------------------------------------------------------------*
*&  Technical Consultant: Ahmed Hassanein
*&  Date: 13.02.2025
*&  Custom SIMG Tree for Xentry Job Portal Integration with VSS
*&---------------------------------------------------------------------*
REPORT ZXJS_TREE.
*&---------------------------------------------------------------------*
CONSTANTS LC_STRUCTURE_ID LIKE TTREE-ID VALUE 'ZXJS'.
*&---------------------------------------------------------------------*
CALL FUNCTION 'STREE_EXTERNAL_DISPLAY'
  EXPORTING
    STRUCTURE_ID      = LC_STRUCTURE_ID
    LANGUAGE          = SY-LANGU
    DISPLAY_STRUCTURE = 'X'.
*&---------------------------------------------------------------------*
