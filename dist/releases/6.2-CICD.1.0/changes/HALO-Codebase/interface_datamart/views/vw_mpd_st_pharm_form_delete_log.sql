-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329992068 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_st_pharm_form_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_st_pharm_form_delete_log.sql:null:caeface5ff1a26f23935024034ddebdb4d234e55:create

create or replace force editionable view interface_datamart.vw_mpd_st_pharm_form_delete_log (
    pk,
    mpd_st_pharm_form_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_st_pharm_form_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_st_pharm_form_delete_log src;

