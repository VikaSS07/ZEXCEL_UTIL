@EndUserText.label: 'Output Structure For Excel File'
define abstract entity Zabs_Excel_Output
{
  studentId     : abap.numc( 10 );
  studentName   : abap.char( 50 );
  admissionDate : abap.dats;

}
