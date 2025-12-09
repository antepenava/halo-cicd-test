-- liquibase formatted sql
-- changeset HALO:1764246454686 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\download_clob.sql
-- sqlcl_snapshot src/database/halo/procedures/download_clob.sql:null:c8f71358ea09cb1f8d7115b95da5bb3bb20fadb4:create

create or replace procedure halo.download_clob (
    p_clobfile clob,
    p_filename varchar2
) is ------------------------------------------------ 
-- Purpose:            Generates a HTTP response to start download a clob file 
-- Input/Output:       clobfile: file to download, filename: filename of the downloaded file 
-- Version:            1.0, 2022-02-11 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    l_blobfile blob;
begin
    dbms_lob.createtemporary(l_blobfile, true, dbms_lob.call);
    dbms_lob.append(l_blobfile,
                    utl_i18n.string_to_raw(p_clobfile, 'AL32UTF8'));
    owa_util.mime_header('text/plain', false, 'utf-8');
    htp.p('Content-length: ' || utl_raw.length(l_blobfile));
    htp.p('Content-disposition: attachment; filename='
          || p_filename || ';');
    owa_util.http_header_close;
    wpg_docload.download_file(p_blob => l_blobfile);
    dbms_lob.freetemporary(l_blobfile);
end;
/

