*******************************************************************
*   System-defined Include-files.                                 *
*******************************************************************
  INCLUDE LZWTY_DBE_ORDER_UI1TOP.            " Global Declarations
  INCLUDE LZWTY_DBE_ORDER_UI1UXX.            " Function Modules

*******************************************************************
*   User-defined Include-files (if necessary).                    *
*******************************************************************
* INCLUDE LZWTY_DBE_ORDER_UI1F...            " Subroutines
* INCLUDE LZWTY_DBE_ORDER_UI1O...            " PBO-Modules
* INCLUDE LZWTY_DBE_ORDER_UI1I...            " PAI-Modules
* INCLUDE LZWTY_DBE_ORDER_UI1E...            " Events
* INCLUDE LZWTY_DBE_ORDER_UI1P...            " Local class implement.
* INCLUDE LZWTY_DBE_ORDER_UI1T99.            " ABAP Unit tests

*******************************************************************
*   System-defined Include-files.                                 *
*******************************************************************
****  INCLUDE /DBE/lorder_ui1top.                " Global Data
  INCLUDE /DBE/lorder_ui1uxx.                " Function Modules

*******************************************************************
*   User-defined Include-files (if necessary).                    *
*******************************************************************
* INCLUDE /DBE/LORDER_UI1F...                " Subprograms
* INCLUDE /DBE/LORDER_UI1O...                " PBO-Modules
* INCLUDE /DBE/LORDER_UI1I...                " PAI-Modules

*--------------------------------------------------------

** Definitions of local classes
*  INCLUDE /DBE/lorder_ui1cl2.
*  INCLUDE /DBE/lorder_ui1cl3.

* To avoid redundant coding, the main PBO / PAI modules and their
* forms are included from the original function group /DBE/ORDER_UI

* header_screen_fields_fill
  INCLUDE /DBE/lorder_uio39.
  INCLUDE /DBE/lorder_uif98.

* screen_mod_order
  INCLUDE /DBE/lorder_uio33.
  INCLUDE /DBE/lorder_uif78.
  INCLUDE /DBE/lorder_uife3.

* debitor_text_edit_control
  INCLUDE /DBE/lorder_uio22.
  INCLUDE /DBE/lorder_uif57.

* personel_text_set
  INCLUDE /DBE/lorder_uio31.
  INCLUDE /DBE/lorder_uif73.

* pricing_fields_2200
* (the last three includes are only needed because
* screen 2231 is handled in the same include
  INCLUDE /DBE/lorder_uio18.
  INCLUDE /DBE/lorder_uio28.
  INCLUDE /DBE/lorder_uif66.
  INCLUDE /DBE/lorder_uif69.
  INCLUDE /DBE/lorder_uif70.

* header_screen_fields_trans
  INCLUDE /DBE/lorder_uii36.
  INCLUDE /DBE/lorder_uif99.

* item_screen_fields
  INCLUDE /DBE/lorder_uio11.
  INCLUDE /DBE/lorder_uif19.
  INCLUDE /DBE/lorder_uii14.
  INCLUDE /DBE/lorder_uif42.
*--------------------------------------------------------

  INCLUDE /DBE/lorder_ui1cl6.

  INCLUDE /DBE/lorder_ui1cl7.


  INCLUDE /DBE/lorder_ui1o01.

  INCLUDE /DBE/lorder_ui1f01.

  INCLUDE /DBE/lorder_ui1o02.

  INCLUDE /DBE/lorder_ui1f02.

  INCLUDE /DBE/lorder_ui1f03.

  INCLUDE /DBE/lorder_ui1o03.

  INCLUDE /DBE/lorder_ui1o04.

  INCLUDE /DBE/lorder_ui1f04.

*INCLUDE /DBE/LORDER_UI1CL1.


  INCLUDE /DBE/lorder_ui1i01.

  INCLUDE /DBE/lorder_ui1i02.

  INCLUDE /DBE/lorder_ui1f05.

  INCLUDE /DBE/lorder_ui1f06.
  INCLUDE /DBE/lorder_ui1o05.
  INCLUDE /DBE/lorder_ui1o06.

  INCLUDE /DBE/lorder_ui1f07.

  INCLUDE /DBE/lorder_ui1f08.

  INCLUDE /DBE/lorder_ui1f09.

  INCLUDE /DBE/lorder_ui1f11.

  INCLUDE /DBE/lorder_ui1f12.

  INCLUDE /DBE/lorder_ui1o07.

  INCLUDE /DBE/lorder_ui1f13.

  INCLUDE /DBE/lorder_ui1o08.

  INCLUDE /DBE/lorder_ui1o09.

  INCLUDE /DBE/lorder_ui1o10.

  INCLUDE /DBE/lorder_ui1f10.

  INCLUDE /DBE/lorder_ui1o11.

  INCLUDE /DBE/lorder_ui1f14.

  INCLUDE /DBE/lorder_ui1f15.

  INCLUDE /DBE/lorder_ui1f16.

  INCLUDE /DBE/lorder_ui1o50.

  INCLUDE /DBE/lorder_ui1o51.

  INCLUDE /DBE/lorder_ui1i40.

  INCLUDE /DBE/lorder_ui1o52.

  INCLUDE /DBE/lorder_ui1o54.

  INCLUDE /DBE/lorder_ui1fa1.

  INCLUDE /DBE/lorder_ui1fa2.

  INCLUDE /DBE/lorder_ui1fa3.

  INCLUDE /DBE/lorder_ui1fa4.

  INCLUDE /DBE/lorder_ui1fap.

  INCLUDE /DBE/lorder_ui1far.

  INCLUDE /DBE/lorder_ui1fas.

  INCLUDE /DBE/lorder_ui1fat.

  INCLUDE /DBE/lorder_ui1o55.

  INCLUDE /DBE/lorder_ui1fa5.

  INCLUDE /DBE/lorder_ui1i03.

  INCLUDE /DBE/lorder_ui1i04.

  INCLUDE /DBE/lorder_ui1f17.

  INCLUDE /DBE/lorder_ui1f18.

  INCLUDE /DBE/lorder_ui1o12.

  INCLUDE /DBE/lorder_ui1f19.

  INCLUDE /DBE/lorder_ui1o56.

  INCLUDE /DBE/lorder_ui1fa6.

  INCLUDE /DBE/lorder_ui1o57.

  INCLUDE /DBE/lorder_ui1o13.

  INCLUDE /DBE/lorder_ui1f20.

  INCLUDE /DBE/lorder_ui1fa7.

  INCLUDE /DBE/lorder_ui1o58.

  INCLUDE /DBE/lorder_ui1fa8.

  INCLUDE /DBE/lorder_ui1fa9.

  INCLUDE /DBE/lorder_ui1o59.

  INCLUDE /DBE/lorder_ui1fa0.

  INCLUDE /DBE/lorder_ui1f21.

  INCLUDE /DBE/lorder_ui1o60.

  INCLUDE /DBE/lorder_ui1faa.

  INCLUDE /DBE/lorder_ui1i05.

  INCLUDE /DBE/lorder_ui1f22.

  INCLUDE /DBE/lorder_ui1f23.

  INCLUDE /DBE/lorder_ui1f24.

  INCLUDE /DBE/lorder_ui1f25.

  INCLUDE /DBE/lorder_ui1f26.

  INCLUDE /DBE/lorder_ui1f27.

  INCLUDE /DBE/lorder_ui1f28.

  INCLUDE /DBE/lorder_ui1f29.

  INCLUDE /DBE/lorder_ui1f30.

  INCLUDE /DBE/lorder_ui1f31.

  INCLUDE /DBE/lorder_ui1f32.

  INCLUDE /DBE/lorder_ui1f33.

  INCLUDE /DBE/lorder_ui1i06.


  INCLUDE /DBE/lorder_ui1fab.

  INCLUDE /DBE/lorder_ui1i41.

  INCLUDE /DBE/lorder_ui1i62.

  INCLUDE /DBE/lorder_ui1o61.

  INCLUDE /DBE/lorder_ui1o62.

  INCLUDE /DBE/lorder_ui1o63.

  INCLUDE /DBE/lorder_ui1fac.

  INCLUDE /DBE/lorder_ui1fad.

  INCLUDE /DBE/lorder_ui1fae.

  INCLUDE /DBE/lorder_ui1o14.

  INCLUDE /DBE/lorder_ui1o15.

  INCLUDE /DBE/lorder_ui1o16.

  INCLUDE /DBE/lorder_ui1o17.

  INCLUDE /DBE/lorder_ui1f34.

  INCLUDE /DBE/lorder_ui1f35.

  INCLUDE /DBE/lorder_ui1i07.

  INCLUDE /DBE/lorder_ui1i08.

  INCLUDE /DBE/lorder_ui1i09.

  INCLUDE /DBE/lorder_ui1i10.

  INCLUDE /DBE/lorder_ui1f36.

  INCLUDE /DBE/lorder_ui1f37.

  INCLUDE /DBE/lorder_ui1f38.

  INCLUDE /DBE/lorder_ui1f39.

  INCLUDE /DBE/lorder_ui1f40.

  INCLUDE /DBE/lorder_ui1f41.

  INCLUDE /DBE/lorder_ui1f42.

  INCLUDE /DBE/lorder_ui1f43.

  INCLUDE /DBE/lorder_ui1f44.

  INCLUDE /DBE/lorder_ui1f45.

  INCLUDE /DBE/lorder_ui1f46.

  INCLUDE /DBE/lorder_ui1f47.

  INCLUDE /DBE/lorder_ui1f49.

  INCLUDE /DBE/lorder_ui1f48.

  INCLUDE /DBE/lorder_ui1f50.

  INCLUDE /DBE/lorder_ui1f51.

  INCLUDE /DBE/lorder_ui1f52.

  INCLUDE /DBE/lorder_ui1i11.

  INCLUDE /DBE/lorder_ui1f53.

  INCLUDE /DBE/lorder_ui1f54.

  INCLUDE /DBE/lorder_ui1f55.

  INCLUDE /DBE/lorder_ui1o18.

  INCLUDE /DBE/lorder_ui1f56.

  INCLUDE /DBE/lorder_ui1f57.

  INCLUDE /DBE/lorder_ui1o19.

  INCLUDE /DBE/lorder_ui1i12.

  INCLUDE /DBE/lorder_ui1o20.

  INCLUDE /DBE/lorder_ui1f58.

  INCLUDE /DBE/lorder_ui1o21.

  INCLUDE /DBE/lorder_ui1f59.

  INCLUDE /DBE/lorder_ui1o22.

  INCLUDE /DBE/lorder_ui1f60.

  INCLUDE /DBE/lorder_ui1f61.

*INCLUDE /DBE/LORDER_UI1CL8.

  INCLUDE /DBE/lorder_ui1f62.

  INCLUDE /DBE/lorder_ui1f63.

  INCLUDE /DBE/lorder_ui1i13.

  INCLUDE /DBE/lorder_ui1f64.

  INCLUDE /DBE/lorder_ui1o23.

  INCLUDE /DBE/lorder_ui1f65.

  INCLUDE /DBE/lorder_ui1i14.

  INCLUDE /DBE/lorder_ui1faf.

  INCLUDE /DBE/lorder_ui1i15.

  INCLUDE /DBE/lorder_ui1f66.

  INCLUDE /DBE/lorder_ui1i16.

  INCLUDE /DBE/lorder_ui1f67.

  INCLUDE /DBE/lorder_ui1f68.

  INCLUDE /DBE/lorder_ui1i17.

  INCLUDE /DBE/lorder_ui1f69.

  INCLUDE /DBE/lorder_ui1i18.

  INCLUDE /DBE/lorder_ui1o24.

  INCLUDE /DBE/lorder_ui1f70.

  INCLUDE /DBE/lorder_ui1o25.

  INCLUDE /DBE/lorder_ui1f71.

  INCLUDE /DBE/lorder_ui1o26.

  INCLUDE /DBE/lorder_ui1f72.

  INCLUDE /DBE/lorder_ui1i19.

  INCLUDE /DBE/lorder_ui1f73.

  INCLUDE /DBE/lorder_ui1o27.

  INCLUDE /DBE/lorder_ui1o28.

  INCLUDE /DBE/lorder_ui1f74.

  INCLUDE /DBE/lorder_ui1f75.

  INCLUDE /DBE/lorder_ui1f76.

  INCLUDE /DBE/lorder_ui1f77.

  INCLUDE /DBE/lorder_ui1o29.

  INCLUDE /DBE/lorder_ui1i20.

  INCLUDE /DBE/lorder_ui1i21.

  INCLUDE /DBE/lorder_ui1f78.

  INCLUDE /DBE/lorder_ui1i22.

  INCLUDE /DBE/lorder_ui1i23.

  INCLUDE /DBE/lorder_ui1i24.

  INCLUDE /DBE/lorder_ui1i25.

  INCLUDE /DBE/lorder_ui1f79.

  INCLUDE /DBE/lorder_ui1f80.

  INCLUDE /DBE/lorder_ui1f81.

  INCLUDE /DBE/lorder_ui1f82.

  INCLUDE /DBE/lorder_ui1i26.

  INCLUDE /DBE/lorder_ui1f83.

  INCLUDE /DBE/lorder_ui1i27.

  INCLUDE /DBE/lorder_ui1f84.

  INCLUDE /DBE/lorder_ui1o30.

  INCLUDE /DBE/lorder_ui1cl9.

  INCLUDE /DBE/lorder_ui1f85.

  INCLUDE /DBE/lorder_ui1i28.

  INCLUDE /DBE/lorder_ui1f86.

  INCLUDE /DBE/lorder_ui1o31.

  INCLUDE /DBE/lorder_ui1f87.

  INCLUDE /DBE/lorder_ui1i29.

  INCLUDE /DBE/lorder_ui1o32.

  INCLUDE /DBE/lorder_ui1f88.

  INCLUDE /DBE/lorder_ui1o33.

  INCLUDE /DBE/lorder_ui1f89.

  INCLUDE /DBE/lorder_ui1o34.

  INCLUDE /DBE/lorder_ui1f90.

  INCLUDE /DBE/lorder_ui1i30.

  INCLUDE /DBE/lorder_ui1f91.

  INCLUDE /DBE/lorder_ui1i31.

  INCLUDE /DBE/lorder_ui1f92.

  INCLUDE /DBE/lorder_ui1i32.

  INCLUDE /DBE/lorder_ui1f93.

  INCLUDE /DBE/lorder_ui1o35.

  INCLUDE /DBE/lorder_ui1i33.

  INCLUDE /DBE/lorder_ui1f94.

  INCLUDE /DBE/lorder_ui1i34.

  INCLUDE /DBE/lorder_ui1f95.

  INCLUDE /DBE/lorder_ui1o36.

  INCLUDE /DBE/lorder_ui1i35.

  INCLUDE /DBE/lorder_ui1f96.

  INCLUDE /DBE/lorder_ui1i36.

*INCLUDE /DBE/LORDER_UI1O37.

  INCLUDE /DBE/lorder_ui1f97.

  INCLUDE /DBE/lorder_ui1i37.

  INCLUDE /DBE/lorder_ui1f98.

*INCLUDE /DBE/LORDER_UI1I38.

*INCLUDE /DBE/LORDER_UI1F99.

  INCLUDE /DBE/lorder_ui1i39.

  INCLUDE /DBE/lorder_ui1i42.

  INCLUDE /DBE/lorder_ui1i38.

  INCLUDE /DBE/lorder_ui1f99.

  INCLUDE /DBE/lorder_ui1o39.

  INCLUDE /DBE/lorder_ui1o40.

  INCLUDE /DBE/lorder_ui1fag.

  INCLUDE /DBE/lorder_ui1o41.

  INCLUDE /DBE/lorder_ui1o42.


  INCLUDE /DBE/lorder_ui1o38.


  INCLUDE /DBE/lorder_ui1i44.

INCLUDE /DBE/LORDER_UI1I45.

INCLUDE /DBE/lorder_ui1o43.

INCLUDE /DBE/lorder_ui1o44.

INCLUDE /DBE/lorder_ui1o45.

INCLUDE /DBE/lorder_ui1i46.

INCLUDE /DBE/lorder_ui1o46.

INCLUDE /DBE/lorder_ui1o47.

INCLUDE /DBE/lorder_ui1o48.

*INCLUDE /DBE/lorder_ui1o49.

INCLUDE /DBE/lorder_ui1o49.

INCLUDE /DBE/lorder_ui1i47.

INCLUDE /DBE/lorder_ui1fav.

INCLUDE /dbe/lorder_ui1i43.
