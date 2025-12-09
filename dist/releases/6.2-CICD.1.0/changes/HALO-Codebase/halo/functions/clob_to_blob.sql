-- liquibase formatted sql
-- changeset HALO:1764243444279 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\clob_to_blob.sql
-- sqlcl_snapshot src/database/halo/functions/clob_to_blob.sql:null:687b33afda7b281f62c22c1c21a6175c0c7a090d:create

create or replace function halo.clob_to_blob (
    i_clob_text in clob
) return blob is
   /*
   Version 1 29-mar-2020
   */
    l_blob_file   blob;
    l_lob_length  pls_integer := dbms_lob.getlength(i_clob_text);
    l_position    pls_integer := 1;
    l_buffer_size raw(32767);
begin
    dbms_lob.createtemporary(l_blob_file, true);
    dbms_lob.open(l_blob_file, dbms_lob.lob_readwrite);
    loop
        l_buffer_size := utl_raw.cast_to_raw(dbms_lob.substr(i_clob_text, 16000, l_position));

        if utl_raw.length(l_buffer_size) > 0 then
            dbms_lob.writeappend(l_blob_file,
                                 utl_raw.length(l_buffer_size),
                                 l_buffer_size);
        end if;

        l_position := l_position + 16000;
        exit when l_position > l_lob_length;
    end loop;

    return l_blob_file;
end clob_to_blob;
/

