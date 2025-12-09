-- liquibase formatted sql
-- changeset HALODB:1764329921213 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_map_icsr_substance_term.sql
-- sqlcl_snapshot src/database/halodb/views/vw_map_icsr_substance_term.sql:null:14ce3af3c84479df58409f337a7529224e1a74a0:create

create or replace force editionable view halodb.vw_map_icsr_substance_term (
    map_icsr_substance_term_id,
    reported_substance_name,
    reported_subid,
    mpd_substance_id,
    stage_coded,
    created_date,
    modified_date,
    count_instances,
    count_icsrs,
    first_reported,
    mig_coded_level,
    origin,
    mig_coded_code,
    top_suggestion,
    simhash
) as
    select
        map_icsr_substance_term_id,
        reported_substance_name,
        reported_subid,
        mpd_substance_id,
        stage_coded,
        created_date,
        modified_date,
        count_instances,
        count_icsrs,
        first_reported,
        mig_coded_level,
        origin,
        mig_coded_code,
        top_suggestion,
        simhash
    from
        halodb.map_icsr_substance_term src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

