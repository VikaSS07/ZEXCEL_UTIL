CLASS lhc_ZCE_EXCEL_UTIL DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zce_excel_util RESULT result.

    METHODS read FOR READ
      IMPORTING keys FOR READ zce_excel_util RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zce_excel_util.
    METHODS convertexceldata FOR MODIFY
      IMPORTING keys FOR ACTION zce_excel_util~convertexceldata RESULT result.
    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zce_excel_util RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE zce_excel_util.

ENDCLASS.

CLASS lhc_ZCE_EXCEL_UTIL IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.


  METHOD read.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD ConvertExcelData.
    DATA: lt_students TYPE TABLE OF Zabs_Excel_Output.
    DATA(lv_keys) = keys[ 1 ].
    DATA(lo_document) = xco_cp_xlsx=>document->for_file_content( keys[ 1 ]-%param-FileContent )->read_access( ).
    LOOP AT lo_document->get_workbook( )->worksheet->all->get( ) INTO DATA(lo_sheet).
      DATA(lv_sheetname) =  lo_sheet->get_name( ).
    ENDLOOP.
    lo_sheet = lo_document->get_workbook( )->worksheet->at_position( 1 ).
    IF lo_sheet->exists( ).
      DATA(lo_pattern) = xco_cp_xlsx_selection=>pattern_builder->simple_from_to( )->get_pattern( ).
      DATA(lo_result) = lo_sheet->select( lo_pattern )->row_stream( )->operation->write_to( REF #( lt_students ) )->set_value_transformation( xco_cp_xlsx_read_access=>value_transformation->string_value )->execute( ).
      IF lo_result->succeeded EQ abap_false.
        LOOP AT lo_result->messages INTO DATA(lo_message).
        ENDLOOP.
        ELSE.
         result =  VALUE #( for ls_students in lt_students ( %cid = lv_keys-%cid %param = VALUE #( studentId = ls_students-studentId
                                                                                              admissionDate = ls_students-admissionDate
                                                                                              studentName = ls_students-studentName  ) ) ).
      ENDIF.
    ENDIF.
*    result = VALUE #( ( %cid = lv_keys-%cid %param = VALUE #(  studentId = 1  admissionDate = '20260101' studentName = 'Vikas' ) )
*                      ( %cid = lv_keys-%cid %param = VALUE #(  studentId = 2  admissionDate = '20260102' studentName = 'Ankit' ) ) ).
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD create.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZCE_EXCEL_UTIL DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZCE_EXCEL_UTIL IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
  ENDMETHOD.

  METHOD cleanup.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
