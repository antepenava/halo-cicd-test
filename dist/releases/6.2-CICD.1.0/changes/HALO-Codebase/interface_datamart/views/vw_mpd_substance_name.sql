-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329992810 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_substance_name.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_substance_name.sql:null:a61fb89a98b63f16e92b8b4efda87fac2aa0e0fa:create

create or replace force editionable view interface_datamart.vw_mpd_substance_name (
    mpd_substance_name_id,
    mpd_substance_id,
    mpd_st_source_id,
    substance_name_type_id,
    substance_name,
    language_code,
    deprecated_flag,
    sender_local_code,
    simhash,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_substance_name_id,
        src.mpd_substance_id,
        src.mpd_st_source_id,
        src.substance_name_type_id,
        src.substance_name,
        src.language_code,
        src.deprecated_flag,
        src.sender_local_code,
        src.simhash,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_substance_name src;

