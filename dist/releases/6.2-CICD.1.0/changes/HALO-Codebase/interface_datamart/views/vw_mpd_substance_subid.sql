-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329993110 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_substance_subid.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_substance_subid.sql:null:563f994a34c332e19a72cff69910ac82cf740daa:create

create or replace force editionable view interface_datamart.vw_mpd_substance_subid (
    mpd_substance_subid_id,
    mpd_substance_id,
    mpd_st_source_id,
    public_subid,
    sender_local_code,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_substance_subid_id,
        src.mpd_substance_id,
        src.mpd_st_source_id,
        src.public_subid,
        src.sender_local_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_substance_subid src;

