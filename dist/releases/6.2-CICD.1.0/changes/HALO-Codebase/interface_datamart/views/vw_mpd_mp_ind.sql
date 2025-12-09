-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329988323 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_mp_ind.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_mp_ind.sql:null:8f37c92b20648897223bdb8bd594f78a3bb1dd0e:create

create or replace force editionable view interface_datamart.vw_mpd_mp_ind (
    mpd_mp_ind_id,
    mpd_mp_id,
    meddra_version,
    meddra_level,
    meddra_code,
    sender_local_code,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_mp_ind_id,
        src.mpd_mp_id,
        src.meddra_version,
        src.meddra_level,
        src.meddra_code,
        src.sender_local_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_mp_ind src;

