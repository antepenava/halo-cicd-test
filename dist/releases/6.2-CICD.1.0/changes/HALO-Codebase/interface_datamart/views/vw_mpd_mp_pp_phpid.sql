-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329989391 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_mp_pp_phpid.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_mp_pp_phpid.sql:null:cd2961bee1d6a275de32b9e6c54a1a33a8dc8915:create

create or replace force editionable view interface_datamart.vw_mpd_mp_pp_phpid (
    mpd_mp_pp_phpid_id,
    mpd_mp_pp_id,
    mpd_st_source_id,
    public_phpid,
    sender_local_code,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_mp_pp_phpid_id,
        src.mpd_mp_pp_id,
        src.mpd_st_source_id,
        src.public_phpid,
        src.sender_local_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_mp_pp_phpid src;

