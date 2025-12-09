-- liquibase formatted sql
-- changeset HALO:1764246484419 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_export_to_word.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_export_to_word.sql:null:77784f8fbd32cbf17564ba20d8e40c66fc2af1ab:create

create or replace procedure halo.gom_export_to_word (
    template_id number,
    json_data   clob
) is ------------------------------------------------ 
-- Purpose:            Exports a HALO doc template to word including download (the procedure generates the HTTP response to start download once the document is generated) 
-- Input/Output:       template_id: ID of the document template to generate, json_data: data to populate into the template 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    l_file_blob blob;
    l_file_name varchar2(255) := 'HALO-Export.docx';
begin
    dbms_lob.createtemporary(l_file_blob, false);
    l_file_blob := gom_merge_word(template_id, json_data);
    sys.owa_util.mime_header('application/octet-stream', false);
    sys.htp.p('Content-Disposition: attachment; filename="'
              || l_file_name || '"');
    sys.htp.p('Content-length: ' || sys.dbms_lob.getlength(l_file_blob));

    sys.owa_util.http_header_close;
    sys.wpg_docload.download_file(l_file_blob);   
    -- Stop page processing  */ 
    apex_application.stop_apex_engine;
end;
/

