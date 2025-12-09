-- liquibase formatted sql
-- changeset HALO:1764243444430 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\cloblengthb.sql
-- sqlcl_snapshot src/database/halo/functions/cloblengthb.sql:null:ac7b40c3d3a689f3e2e5c903ada9066a0f19c48d:create

create or replace function halo.cloblengthb (
    p_clob in clob
) return number as

    v_temp_blob   blob;
    v_dest_offset number := 1;
    v_src_offset  number := 1;
    v_amount      integer := dbms_lob.lobmaxsize;
    v_blob_csid   number := dbms_lob.default_csid;
    v_lang_ctx    integer := dbms_lob.default_lang_ctx;
    v_warning     integer;
    v_total_size  number := 0; -- Return total clob length in bytes
begin
    if p_clob is not null then
        dbms_lob.createtemporary(
            lob_loc => v_temp_blob,
            cache   => true
        );
        dbms_lob.converttoblob(v_temp_blob, p_clob, v_amount, v_dest_offset, v_src_offset,
                               v_blob_csid, v_lang_ctx, v_warning);

        v_total_size := dbms_lob.getlength(v_temp_blob);
        dbms_lob.freetemporary(v_temp_blob);
    else
        v_total_size := null;
    end if;

    return v_total_size;
end cloblengthb;
/

