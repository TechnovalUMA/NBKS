*&---------------------------------------------------------------------*
*& Report ZXP_TREE
*&---------------------------------------------------------------------*
*&  Technical Consultant: Ahmed Hassanein
*&  Date: 13.02.2025
*&  Custom SIMG Tree for Xentry Portal Integration with VSS
*&---------------------------------------------------------------------*
REPORT ZXP_TREE.
*&---------------------------------------------------------------------*
CONSTANTS LC_STRUCTURE_ID LIKE TTREE-ID VALUE 'ZXP'.
*&---------------------------------------------------------------------*
CALL FUNCTION 'STREE_EXTERNAL_DISPLAY'
  EXPORTING
    STRUCTURE_ID      = LC_STRUCTURE_ID
    LANGUAGE          = SY-LANGU
    DISPLAY_STRUCTURE = 'X'.
*&---------------------------------------------------------------------*
