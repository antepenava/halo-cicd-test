-- liquibase formatted sql
-- changeset HALO:1764246454613 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\download_blob.sql
-- sqlcl_snapshot src/database/halo/procedures/download_blob.sql:null:bcb59389e26b9459ba78453b1f9d362dd978656f:create

create or replace procedure halo.download_blob (
    p_blobfile blob,
    p_filename varchar2
) is ------------------------------------------------ 
-- Purpose:            Generates a HTTP response to start download a binary file 
-- Input/Output:       blobfile: file to download, filename: filename of the downloaded file 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    l_blobfile blob;
begin
    dbms_lob.createtemporary(l_blobfile, false);
    l_blobfile := p_blobfile;
    sys.owa_util.mime_header('application/octet-stream', false);
    sys.htp.p('Content-Disposition: attachment; filename="'
              || p_filename || '"');
    sys.htp.p('Content-length: ' || sys.dbms_lob.getlength(l_blobfile));

    sys.owa_util.http_header_close;
    sys.wpg_docload.download_file(l_blobfile);
    dbms_lob.freetemporary(l_blobfile);
end;
/

