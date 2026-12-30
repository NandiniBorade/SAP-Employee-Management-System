//#SAP Employee Management System//

## Project Overview
The **Employee Management System** is developed using SAP ABAP Module Pool Programming in SAP S/4HANA.

This project provides an interactive user interface to manage employee information. It allows users to add, display, update, delete, and generate employee reports using ALV Grid.

## Technologies Used
- SAP ABAP
- SAP S/4HANA
- Module Pool Programming
- ABAP Dictionary (DDIC)
- Open SQL
- ALV Grid
- Custom Database Table

## Project Features
1. **Add Employee** – Add new employee details with validations.
2. **Display Employee** – Search and display employee information using Employee ID.
3. **Update Employee** – Search and modify existing employee details.
4. **Delete Employee** – Search and delete employee records.
5. **Employee Report (ALV)** – Search individual employee records, display all employee records, and refresh the ALV report.

## Database Table
**Table Name:** `ZEMP_INFO`

Employee Fields:
- Employee ID
- First Name
- Last Name
- Gender
- Date of Birth
- Department ID
- Designation
- Date of Joining
- Salary
- Email
- Phone
- Status

## Technical Objects

| Object | Name |
|---|---|
| Main Program | ZMP_EMP_MANGEMENT |
| Transaction Code | ZEMP_DETAIL |
| Database Table | ZEMP_INFO |
| TOP Include | ZEMP_TOP |
| O01 Include | ZEMP_0O1 |
| I01 Include | ZEMP_I01 |
| F01 Include | ZEMP_F01 |

## Screen Details

| Screen Number | Description |
|---|---|
| 0100 | Main Menu |
| 0200 | Add Employee |
| 0300 | Display Employee |
| 0400 | Update Employee |
| 0500 | Delete Employee |
| 0600 | Employee Report (ALV) |

## Validations
- Mandatory field validation.
- Gender validation (M/F).
- Duplicate Employee ID validation.
- Employee record existence validation.

## Testing
Functional testing performed for:
- Add Employee
- Duplicate Employee ID validation
- Display Employee
- Update Employee
- Delete Employee
- ALV single employee search
- ALV all employee records
- ALV refresh functionality

## Project Documentation
The repository includes:
- Source Code
- SE51 Layout Screenshots
- Database Backup
- Evidence Screenshots

## How to Execute
1. Log in to SAP S/4HANA.
2. Open transaction code `ZEMP`.
3. The Employee Management System main menu will appear.
4. Select the required operation.

## Conclusion
This project helped develop practical knowledge of SAP ABAP Module Pool Programming, screen development, database operations, validations, Open SQL, and ALV Grid reporting.
