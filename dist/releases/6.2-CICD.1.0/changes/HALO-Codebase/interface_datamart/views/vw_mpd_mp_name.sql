-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329988756 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_mp_name.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_mp_name.sql:null:0b8ea85c9003f95280dc424abaf8bcabfa2bf69d:create

create or replace force editionable view interface_datamart.vw_mpd_mp_name (
    mpd_mp_name_id,
    mpd_mp_id,
    mpd_st_source_id,
    name_variation,
    language_code,
    sender_local_code,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_mp_name_id,
        src.mpd_mp_id,
        src.mpd_st_source_id,
        src.name_variation,
        src.language_code,
        src.sender_local_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_mp_name src;

