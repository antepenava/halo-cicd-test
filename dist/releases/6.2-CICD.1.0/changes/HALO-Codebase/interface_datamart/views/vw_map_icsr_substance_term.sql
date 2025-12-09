-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329976989 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_map_icsr_substance_term.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_map_icsr_substance_term.sql:null:1c10801014ba39eb3112029f497e7b7d26e4e98d:create

create or replace force editionable view interface_datamart.vw_map_icsr_substance_term (
    map_icsr_substance_term_id,
    mpd_substance_id,
    count_icsrs,
    count_instances,
    created_date,
    first_reported,
    mig_coded_code,
    mig_coded_level,
    modified_date,
    origin,
    reported_subid,
    reported_substance_name,
    simhash,
    stage_coded,
    top_suggestion,
    source_rowid
) as
    select
        src.map_icsr_substance_term_id,
        src.mpd_substance_id,
        src.count_icsrs,
        src.count_instances,
        src.created_date,
        src.first_reported,
        src.mig_coded_code,
        src.mig_coded_level,
        src.modified_date,
        src.origin,
        src.reported_subid,
        src.reported_substance_name,
        src.simhash,
        src.stage_coded,
        src.top_suggestion,
        src.rowid as source_rowid
    from
        halodb.vw_map_icsr_substance_term src;

