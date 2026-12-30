*&---------------------------------------------------------------------*
*& Include          ZEMP_I01
*&---------------------------------------------------------------------*
MODULE user_command_0100 INPUT.

  gv_ok_code = sy-ucomm.

  CASE gv_ok_code.

    WHEN 'ADD'.
      LEAVE TO SCREEN 0200.

    WHEN 'DISP'.
      LEAVE TO SCREEN 0300.

    WHEN 'UPDT'.
      LEAVE TO SCREEN 0400.

    WHEN 'DEL'.
      LEAVE TO SCREEN 0500.

    WHEN 'REPT'.
      LEAVE TO SCREEN 0600.

    WHEN 'EXIT'.
      LEAVE PROGRAM.

  ENDCASE.

ENDMODULE.

MODULE user_command_0200 INPUT.

  gv_ok_code = sy-ucomm.

  CASE gv_ok_code.

    WHEN 'SAVE'.
      PERFORM save_employee.
     PERFORM validate_gender.

    WHEN 'CLEAR'.
      CLEAR gs_emp.

    WHEN 'BACK'.
      LEAVE TO SCREEN 0100.

  ENDCASE.

ENDMODULE.

MODULE user_command_0300 INPUT.

  gv_ok_code = sy-ucomm.

  CASE gv_ok_code.

    WHEN 'SEARCH'.
      PERFORM display_employee.
      gv_gender = gs_emp-gender.

    WHEN 'CLEAR'.
      CLEAR gs_emp.

    WHEN 'BACK'.
      LEAVE TO SCREEN 0100.

  ENDCASE.

ENDMODULE.

MODULE user_command_0400 INPUT.

  gv_ok_code = sy-ucomm.

  CASE gv_ok_code.

    WHEN 'SEARCH'.
      PERFORM search_employee_update.

    WHEN 'UPDATE'.
      TRANSLATE gs_emp-email TO LOWER CASE.
      PERFORM update_employee.

    WHEN 'CLEAR'.
      CLEAR gs_emp.

    WHEN 'BACK'.
      LEAVE TO SCREEN 0100.

  ENDCASE.

ENDMODULE.

MODULE user_command_0500 INPUT.

  gv_ok_code = sy-ucomm.

  CASE gv_ok_code.

    WHEN 'SEARCH'.
      PERFORM search_employee_delete.

    WHEN 'DELETE'.
      PERFORM delete_employee.

    WHEN 'CLEAR'.
      CLEAR gs_emp.

    WHEN 'BACK'.
      LEAVE TO SCREEN 0100.

  ENDCASE.

ENDMODULE.

MODULE user_command_0600 INPUT.

  gv_ok_code = sy-ucomm.

  CASE gv_ok_code.

    WHEN 'SEARCH'.
      PERFORM search_employee_report.

    WHEN 'REFRESH'.
      CLEAR gv_emp_id.
      CLEAR gt_emp.

      IF go_alv IS NOT INITIAL.
        CALL METHOD go_alv->refresh_table_display.
      ENDIF.

    WHEN 'ALL'.
      PERFORM display_all_employees.

    WHEN 'BACK'.
      LEAVE TO SCREEN 0100.

  ENDCASE.

ENDMODULE.
