*&---------------------------------------------------------------------*
*& Include          ZEMP_TOP
*&---------------------------------------------------------------------*
TABLES: zemp_info.

DATA: gs_emp TYPE zemp_info,
      gt_emp TYPE TABLE OF zemp_info.

DATA: gv_emp_id TYPE zemp_info-emp_id.

DATA: gv_ok_code TYPE sy-ucomm,
      gv_save_ok TYPE sy-ucomm.

DATA : gv_gender TYPE c LENGTH 10.

DATA: go_container TYPE REF TO cl_gui_custom_container,
      go_alv       TYPE REF TO cl_gui_alv_grid.

DATA: gv_alv_initialized TYPE c.
