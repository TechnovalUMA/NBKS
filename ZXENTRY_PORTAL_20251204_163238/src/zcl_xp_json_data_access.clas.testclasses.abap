*"* use this source file for your ABAP unit test classes
CLASS LC_UT DEFINITION FOR TESTING FINAL "#AU Duration Medium
  "#AU Risk_Level Harmless
.

  PUBLIC SECTION.
    TYPES:
      BEGIN OF T_PROPERTIES,
        ENABLED     TYPE ABAP_BOOL,
        LENGTH      TYPE I,
        DESCRIPTION TYPE C LENGTH 20,
      END OF T_PROPERTIES,
      BEGIN OF T_DATA,
        ID         TYPE I,
        PROPERTIES TYPE T_PROPERTIES,
        CONTENT    TYPE STRING,
      END OF T_DATA,
      BEGIN OF T_NAME_VALUE,
        NAME  TYPE STRING,
        VALUE TYPE STRING,
      END OF T_NAME_VALUE,
      BEGIN OF T_EXAMPLE,
        FLAG    TYPE ABAP_BOOL,
        PROPS   TYPE T_DATA,
        PARAMS  TYPE SORTED TABLE OF T_NAME_VALUE WITH UNIQUE KEY NAME,
        PARAMS2 TYPE SORTED TABLE OF T_NAME_VALUE WITH UNIQUE KEY NAME VALUE,
      END OF T_EXAMPLE.

    METHODS: TEST_BASIC_ACTIONS FOR TESTING.
    METHODS: TEST_TABLE_ACCESS FOR TESTING.

ENDCLASS.       "lc_ut


CLASS LC_UT IMPLEMENTATION.

  METHOD TEST_BASIC_ACTIONS.

    DATA: LS_DATA TYPE T_EXAMPLE,
          LR_DATA TYPE REF TO DATA,
          LR_REF  TYPE REF TO DATA,
          LV_INT  TYPE I,
          LO_DATA TYPE REF TO ZCL_XP_JSON_DATA_ACCESS,
          LO_TMP  LIKE LO_DATA.

    FIELD-SYMBOLS: <DATA> TYPE DATA.

    LS_DATA-PROPS-ID      = 12345.
    LS_DATA-PROPS-CONTENT = `Some Content`.
    LS_DATA-PROPS-PROPERTIES-ENABLED     = ABAP_FALSE.
    LS_DATA-PROPS-PROPERTIES-LENGTH      = 10.
    LS_DATA-PROPS-PROPERTIES-DESCRIPTION = `My description`.

    GET REFERENCE OF LS_DATA INTO LR_DATA.

    CREATE OBJECT LO_DATA EXPORTING IR_DATA = LR_DATA.

    " standard way (does not work on SAP_BASIS 700)
    LO_TMP = LO_DATA->AT( `PROPS` ).
    LO_TMP = LO_TMP->AT( `id` ).
    LR_REF = LO_TMP->REF( ).
    " lr_ref = lo_data->at(`PROPS`)->at(`id`)->ref( ).    => 700
    CL_AUNIT_ASSERT=>ASSERT_BOUND( ACT = LR_REF MSG = `Dynamic access to existing property fails!` ).

    ASSIGN LR_REF->* TO <DATA>.
    CL_AUNIT_ASSERT=>ASSERT_EQUALS( ACT = <DATA> EXP = LS_DATA-PROPS-ID MSG = `Dynamic access to existing property fails!` ).

    LO_TMP = LO_DATA->AT( `PROPS` ).
    LO_TMP = LO_TMP->AT( `key` ).
    LR_REF = LO_TMP->REF( ).
    " lr_ref = lo_data->at(`PROPS`)->at(`key`)->ref( ). => 700
    CL_AUNIT_ASSERT=>ASSERT_NOT_BOUND( ACT = LR_REF MSG = `Dynamic access to NOT existing property fails!` ).

    " XPath like
    LO_TMP = LO_DATA->AT( `PROPS-ID` ).
    LR_REF = LO_TMP->REF( ).
    " lr_ref = lo_data->at(`PROPS-ID`)->ref( ). => 700
    CL_AUNIT_ASSERT=>ASSERT_BOUND( ACT = LR_REF MSG = `Dynamic access to existing property fails!` ).

    ASSIGN LR_REF->* TO <DATA>.
    CL_AUNIT_ASSERT=>ASSERT_EQUALS( ACT = <DATA> EXP = LS_DATA-PROPS-ID MSG = `Dynamic access to existing property fails!` ).

    " Alternative component separator
    LO_TMP = LO_DATA->AT( `PROPS->ID` ).
    LR_REF = LO_TMP->REF( ).
    " lr_ref = lo_data->at(`PROPS->ID`)->ref( ). => 700
    CL_AUNIT_ASSERT=>ASSERT_BOUND( ACT = LR_REF MSG = `Dynamic access to existing property fails!` ).

    ASSIGN LR_REF->* TO <DATA>.
    CL_AUNIT_ASSERT=>ASSERT_EQUALS( ACT = <DATA> EXP = LS_DATA-PROPS-ID MSG = `Dynamic access to existing property fails!` ).

    " using helper method for creation
    LO_TMP = ZCL_XP_JSON_DATA_ACCESS=>CREATE( IR_DATA = LR_DATA IV_COMPONENT = `PROPS-ID` ).
    LR_REF = LO_TMP->REF( ).
    " lr_ref = ZCL_XP_JSON_DATA_ACCESS=>create( ir_data = lr_data iv_component = `PROPS-ID`)->ref( ). => 700
    CL_AUNIT_ASSERT=>ASSERT_BOUND( ACT = LR_REF MSG = `Dynamic access to existing property fails!` ).

    ASSIGN LR_REF->* TO <DATA>.
    CL_AUNIT_ASSERT=>ASSERT_EQUALS( ACT = <DATA> EXP = LS_DATA-PROPS-ID MSG = `Dynamic access to existing property fails!` ).

    " reading value
    LO_TMP = LO_DATA->AT( `props-properties-length` ).
    LO_TMP->VALUE( IMPORTING EV_DATA = LV_INT ).
    " lo_data->at(`props-properties-length`)->value( IMPORTING ev_data = lv_int ). => 700
    CL_AUNIT_ASSERT=>ASSERT_EQUALS( ACT = LV_INT EXP = LS_DATA-PROPS-PROPERTIES-LENGTH MSG = `Dynamic read of existing the property fails!` ).

    LV_INT = 25.
    LO_TMP = LO_DATA->AT( `props-properties-len` ).
    LO_TMP->VALUE( IMPORTING EV_DATA = LV_INT ).
    " lo_data->at(`props-properties-len`)->value( IMPORTING ev_data = lv_int ). => 700
    CL_AUNIT_ASSERT=>ASSERT_INITIAL( ACT = LV_INT MSG = `Dynamic read of the NOT existing property fails!` ).

    " modifing value
    LV_INT = 25.
    LO_TMP = LO_DATA->AT( `props-properties-length` ).
    LR_REF = LO_TMP->REF( ).
    " lr_ref = lo_data->at(`props-properties-length`)->ref( ). => 700
    ASSIGN LR_REF->* TO <DATA>.
    <DATA> = LV_INT.
    CL_AUNIT_ASSERT=>ASSERT_EQUALS( ACT = LV_INT EXP = LS_DATA-PROPS-PROPERTIES-LENGTH MSG = `Dynamic modification of the existing property fails!` ).

    LV_INT = 15.
    LO_TMP = LO_DATA->AT( `props-properties-length` ).
    LO_TMP->SET( LV_INT ).
    " lo_data->at(`props-properties-length`)->set( lv_int ). => 700
    CL_AUNIT_ASSERT=>ASSERT_EQUALS( ACT = LV_INT EXP = LS_DATA-PROPS-PROPERTIES-LENGTH MSG = `Dynamic modification of the existing property fails!` ).

    " degenerated example
    LV_INT = 15.
    LO_TMP = ZCL_XP_JSON_DATA_ACCESS=>CREATE( IV_DATA = LV_INT ).
    LR_REF = LO_TMP->REF( ).
    " lr_ref = ZCL_XP_JSON_DATA_ACCESS=>create( iv_data = lv_int )->ref( ). => 700
    ASSIGN LR_REF->* TO <DATA>.
    CL_AUNIT_ASSERT=>ASSERT_EQUALS( ACT = <DATA> EXP = LV_INT MSG = `Dynamic access of existing the property fails!` ).

  ENDMETHOD.

  METHOD TEST_TABLE_ACCESS.

    DATA:
      LS_DATA  TYPE T_EXAMPLE,
      LS_LINE  LIKE LINE OF LS_DATA-PARAMS,
      LV_VALUE TYPE STRING,
      LO_DATA  TYPE REF TO ZCL_XP_JSON_DATA_ACCESS.

    LS_LINE-NAME = `KEY1`.
    LS_LINE-VALUE = `Value1`.
    INSERT LS_LINE INTO TABLE LS_DATA-PARAMS.
    INSERT LS_LINE INTO TABLE LS_DATA-PARAMS2.

    LS_LINE-NAME = `KEY2`.
    LS_LINE-VALUE = `Value1`.
    INSERT LS_LINE INTO TABLE LS_DATA-PARAMS.
    INSERT LS_LINE INTO TABLE LS_DATA-PARAMS2.

    LS_LINE-NAME = `KEY2`.
    LS_LINE-VALUE = `Value2`.
    INSERT LS_LINE INTO TABLE LS_DATA-PARAMS.
    INSERT LS_LINE INTO TABLE LS_DATA-PARAMS2.

    LS_LINE-NAME = `KEY3`.
    LS_LINE-VALUE = `Value1, Value2`.
    INSERT LS_LINE INTO TABLE LS_DATA-PARAMS.
    INSERT LS_LINE INTO TABLE LS_DATA-PARAMS2.

    LO_DATA = ZCL_XP_JSON_DATA_ACCESS=>CREATE( IV_DATA = LS_DATA IV_COMPONENT = `params[2]-name` ).
    LO_DATA->VALUE( IMPORTING EV_DATA = LV_VALUE ).

    CL_AUNIT_ASSERT=>ASSERT_EQUALS( ACT = LV_VALUE EXP = `KEY2` MSG = `Dynamic read to table item by index fails!` ).

    LO_DATA = ZCL_XP_JSON_DATA_ACCESS=>CREATE( IV_DATA = LS_DATA IV_COMPONENT = `params[name=KEY1]-value` ).
    LO_DATA->VALUE( IMPORTING EV_DATA = LV_VALUE ).

    CL_AUNIT_ASSERT=>ASSERT_EQUALS( ACT = LV_VALUE EXP = `Value1` MSG = `Dynamic read to table item by key index fails!` ).

    LO_DATA = ZCL_XP_JSON_DATA_ACCESS=>CREATE( IV_DATA = LS_DATA IV_COMPONENT = `params` ).
    LO_DATA = LO_DATA->AT( `[name=KEY1]-value` ).
    LO_DATA->VALUE( IMPORTING EV_DATA = LV_VALUE ).

    CL_AUNIT_ASSERT=>ASSERT_EQUALS( ACT = LV_VALUE EXP = `Value1` MSG = `Dynamic read to table item by key index fails!` ).

    LO_DATA = ZCL_XP_JSON_DATA_ACCESS=>CREATE( IV_DATA = LS_DATA IV_COMPONENT = `params2[name=KEY2, value=Value2]-value` ).
    LO_DATA->VALUE( IMPORTING EV_DATA = LV_VALUE ).

    CL_AUNIT_ASSERT=>ASSERT_EQUALS( ACT = LV_VALUE EXP = `Value2` MSG = `Dynamic read to table item by key index fails!` ).

    " we do not support usage usage of "," or "]" as part of the key :(
    LO_DATA = ZCL_XP_JSON_DATA_ACCESS=>CREATE( IV_DATA = LS_DATA IV_COMPONENT = `params2[name=KEY3, value=Value1, Value2]-value` ).
    LO_DATA->VALUE( IMPORTING EV_DATA = LV_VALUE ).

    CL_AUNIT_ASSERT=>ASSERT_EQUALS( ACT = LV_VALUE EXP = `` MSG = `Dynamic read to table item by unescaped key works!` ).

  ENDMETHOD.

ENDCLASS.
