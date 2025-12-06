*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZWTY_I02_FORMAT.................................*
DATA:  BEGIN OF STATUS_ZWTY_I02_FORMAT               .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZWTY_I02_FORMAT               .
CONTROLS: TCTRL_ZWTY_I02_FORMAT
            TYPE TABLEVIEW USING SCREEN '9001'.
*.........table declarations:.................................*
TABLES: *ZWTY_I02_FORMAT               .
TABLES: ZWTY_I02_FORMAT                .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
