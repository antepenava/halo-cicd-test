-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329988644 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_mp_mpid.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_mp_mpid.sql:null:06cd6ab19de15d6cf74d41a87fdde4f1b86a6c6c:create

create or replace force editionable view interface_datamart.vw_mpd_mp_mpid (
    mpd_mp_mpid_id,
    mpd_mp_id,
    mpd_st_source_id,
    public_mpid,
    sender_local_code,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_mp_mpid_id,
        src.mpd_mp_id,
        src.mpd_st_source_id,
        src.public_mpid,
        src.sender_local_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_mp_mpid src;

