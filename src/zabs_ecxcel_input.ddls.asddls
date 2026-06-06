@EndUserText.label: 'Import Structure For Excel File'
define root abstract entity ZABS_ECXCEL_INPUT
{
      @EndUserText.label: 'Select Excel File'
  key FileContent : abap.rawstring(0);
      MimeType    : abap.char( 200 );
      Filename    : abap.char(128);

}
