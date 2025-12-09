-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329992663 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_substance_group_substance.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_substance_group_substance.sql:null:83fab2317b308fc138c92d1c857e1e6fc1760cbb:create

create or replace force editionable view interface_datamart.vw_mpd_substance_group_substance (
    mpd_substance_group_substance_id,
    mpd_substance_id,
    mpd_substance_group_id,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_substance_group_substance_id,
        src.mpd_substance_id,
        src.mpd_substance_group_id,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_substance_group_substance src;

