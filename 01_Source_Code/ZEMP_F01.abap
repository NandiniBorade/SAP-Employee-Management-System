*&---------------------------------------------------------------------*
*& Include          ZEMP_F01
*&---------------------------------------------------------------------*
FORM save_employee.

  IF gs_emp-emp_id IS INITIAL.
    MESSAGE 'Enter Employee ID' TYPE 'E'.
  ENDIF.

  IF gs_emp-emp_fname IS INITIAL.
    MESSAGE 'Enter First Name' TYPE 'E'.
  ENDIF.

  IF gs_emp-emp_lname IS INITIAL.
    MESSAGE 'Enter Last Name' TYPE 'E'.
  ENDIF.

  CLEAR gv_emp_id.

  SELECT SINGLE emp_id
    INTO gv_emp_id
    FROM zemp_info
    WHERE emp_id = gs_emp-emp_id.

  IF sy-subrc = 0.
    MESSAGE 'Employee ID already exists' TYPE 'E'.
  ENDIF.

  IF gs_emp-status IS INITIAL.
    gs_emp-status = 'ACTIVE'.
  ENDIF.

  INSERT zemp_info FROM gs_emp.

  IF sy-subrc = 0.
    COMMIT WORK.
    MESSAGE 'Employee Added Successfully' TYPE 'S'.
    CLEAR gs_emp.
  ELSE.
    MESSAGE 'Employee Not Added' TYPE 'E'.
  ENDIF.

ENDFORM.

FORM validate_gender.

  IF gs_emp-gender <> 'M'
     AND gs_emp-gender <> 'F'.

    MESSAGE 'Enter Gender as M or F' TYPE 'E'.

  ENDIF.

ENDFORM.

FORM display_employee.

  IF gs_emp-emp_id IS INITIAL.
    MESSAGE 'Enter Employee ID' TYPE 'E'.
  ENDIF.

  SELECT SINGLE *
    INTO gs_emp
    FROM zemp_info
    WHERE emp_id = gs_emp-emp_id.

  IF sy-subrc <> 0.
    MESSAGE 'Employee Not Found' TYPE 'E'.
  ELSE.
    MESSAGE 'Employee Searched Successfully' TYPE 'S'.
  ENDIF.

ENDFORM.

FORM search_employee_update.

  IF gs_emp-emp_id IS INITIAL.
    MESSAGE 'Enter Employee ID' TYPE 'E'.
  ENDIF.

  SELECT SINGLE *
    INTO gs_emp
    FROM zemp_info
    WHERE emp_id = gs_emp-emp_id.

  IF sy-subrc <> 0.
    MESSAGE 'Employee Not Found' TYPE 'E'.
  ENDIF.

ENDFORM.

FORM update_employee.

  IF gs_emp-emp_id IS INITIAL.
    MESSAGE 'Enter Employee ID' TYPE 'E'.
  ENDIF.

  UPDATE zemp_info FROM gs_emp.

  IF sy-subrc = 0.
    COMMIT WORK.
    MESSAGE 'Employee Updated Successfully' TYPE 'S'.
  ELSE.
    MESSAGE 'Employee Update Failed' TYPE 'E'.
  ENDIF.

ENDFORM.

FORM search_employee_delete.

  IF gs_emp-emp_id IS INITIAL.
    MESSAGE 'Enter Employee ID' TYPE 'E'.
  ENDIF.

  SELECT SINGLE *
    INTO gs_emp
    FROM zemp_info
    WHERE emp_id = gs_emp-emp_id.

  IF sy-subrc <> 0.
    MESSAGE 'Employee Not Found' TYPE 'E'.
  ENDIF.

ENDFORM.

FORM delete_employee.

  IF gs_emp-emp_id IS INITIAL.
    MESSAGE 'Enter Employee ID' TYPE 'E'.
  ENDIF.

  DELETE FROM zemp_info
    WHERE emp_id = gs_emp-emp_id.

  IF sy-subrc = 0.
    COMMIT WORK.
    MESSAGE 'Employee Deleted Successfully' TYPE 'S'.
    CLEAR gs_emp.
  ELSE.
    MESSAGE 'Employee Delete Failed' TYPE 'E'.
  ENDIF.

ENDFORM.

FORM search_employee_report.

  IF gv_emp_id IS INITIAL.
    MESSAGE 'Enter Employee ID' TYPE 'E'.
  ENDIF.

  CLEAR gt_emp.

  SELECT *
    INTO TABLE gt_emp
    FROM zemp_info
    WHERE emp_id = gv_emp_id.

  IF sy-subrc <> 0.
    MESSAGE 'Employee Not Found' TYPE 'E'.
  ENDIF.

  IF go_alv IS NOT INITIAL.
    CALL METHOD go_alv->refresh_table_display.
  ENDIF.

ENDFORM.

FORM create_alv.

  IF go_container IS INITIAL.

    CREATE OBJECT go_container
      EXPORTING
        container_name = 'CC_EMP_ALV'.

    CREATE OBJECT go_alv
      EXPORTING
        i_parent = go_container.

    CALL METHOD go_alv->set_table_for_first_display
      EXPORTING
        i_structure_name = 'ZEMP_INFO'
      CHANGING
        it_outtab        = gt_emp.

  ENDIF.

ENDFORM.

FORM display_all_employees.

  CLEAR gt_emp.

  SELECT * INTO TABLE gt_emp
  FROM zemp_info
  ORDER BY emp_id ASCENDING.

  IF sy-subrc <> 0.
    MESSAGE 'No Employee Records Found' TYPE 'I'.
  ENDIF.

  IF go_alv IS NOT INITIAL.
    CALL METHOD go_alv->refresh_table_display.
  ENDIF.

ENDFORM.
