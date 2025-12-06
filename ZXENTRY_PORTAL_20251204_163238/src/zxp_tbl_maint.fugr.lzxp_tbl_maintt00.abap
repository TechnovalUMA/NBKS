*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZXP_API_URL.....................................*
DATA:  BEGIN OF STATUS_ZXP_API_URL                   .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZXP_API_URL                   .
CONTROLS: TCTRL_ZXP_API_URL
            TYPE TABLEVIEW USING SCREEN '0004'.
*...processing: ZXP_INT_SCENARIO................................*
DATA:  BEGIN OF STATUS_ZXP_INT_SCENARIO              .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZXP_INT_SCENARIO              .
CONTROLS: TCTRL_ZXP_INT_SCENARIO
            TYPE TABLEVIEW USING SCREEN '0006'.
*...processing: ZXP_LOGIN.......................................*
DATA:  BEGIN OF STATUS_ZXP_LOGIN                     .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZXP_LOGIN                     .
CONTROLS: TCTRL_ZXP_LOGIN
            TYPE TABLEVIEW USING SCREEN '0005'.
*...processing: ZXP_PARAMETERS..................................*
DATA:  BEGIN OF STATUS_ZXP_PARAMETERS                .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZXP_PARAMETERS                .
CONTROLS: TCTRL_ZXP_PARAMETERS
            TYPE TABLEVIEW USING SCREEN '0002'.
*...processing: ZXP_SUBOUTLET...................................*
DATA:  BEGIN OF STATUS_ZXP_SUBOUTLET                 .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZXP_SUBOUTLET                 .
CONTROLS: TCTRL_ZXP_SUBOUTLET
            TYPE TABLEVIEW USING SCREEN '0003'.
*...processing: ZXP_SYSTEM_MAP..................................*
DATA:  BEGIN OF STATUS_ZXP_SYSTEM_MAP                .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZXP_SYSTEM_MAP                .
CONTROLS: TCTRL_ZXP_SYSTEM_MAP
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZXP_API_URL                   .
TABLES: *ZXP_INT_SCENARIO              .
TABLES: *ZXP_LOGIN                     .
TABLES: *ZXP_PARAMETERS                .
TABLES: *ZXP_SUBOUTLET                 .
TABLES: *ZXP_SYSTEM_MAP                .
TABLES: ZXP_API_URL                    .
TABLES: ZXP_INT_SCENARIO               .
TABLES: ZXP_LOGIN                      .
TABLES: ZXP_PARAMETERS                 .
TABLES: ZXP_SUBOUTLET                  .
TABLES: ZXP_SYSTEM_MAP                 .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
