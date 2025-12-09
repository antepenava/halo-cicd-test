-- liquibase formatted sql
-- changeset HALO:1764246488675 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_get_blob_file_prc.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_get_blob_file_prc.sql:null:f42938c4342557fd5c81954e44b5ffbbcafc98bd:create

create or replace procedure halo.gom_get_blob_file_prc (
    p_id in number
) is

    l_blob_content gom_e2br3_c_1_6_1_r.c_1_6_1_r_2%type;
    l_mime_type    gom_e2br3_c_1_6_1_r.c_1_6_1_r_2_media_type%type;
    l_file_name    gom_e2br3_c_1_6_1_r.c_1_6_1_r_2_file_name%type;
begin
    select
        c_1_6_1_r_2,
        c_1_6_1_r_2_media_type,
        c_1_6_1_r_2_file_name
    into
        l_blob_content,
        l_mime_type,
        l_file_name
    from
        gom_e2br3_c_1_6_1_r
    where
        id = p_id;

    sys.htp.init;
    sys.owa_util.mime_header(l_mime_type, false);
    sys.htp.p('Content-Length: ' || dbms_lob.getlength(l_blob_content));
    sys.htp.p('Content-Disposition: filename="'
              || l_file_name || '"');
    sys.owa_util.http_header_close;
    sys.wpg_docload.download_file(l_blob_content);
    apex_application.stop_apex_engine;
exception
    when apex_application.e_stop_apex_engine then
        null;
    when others then
        htp.p('Whoops');
end;
/

