-- liquibase formatted sql
-- changeset HALO:1764329085252 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_tbr_icsr_reported_substance_terms.sql
-- sqlcl_snapshot src/database/halo/views/vw_tbr_icsr_reported_substance_terms.sql:null:025c0fccfe1ed5fd34825a136397cb5b1b648d9c:create

create or replace force editionable view halo.vw_tbr_icsr_reported_substance_terms (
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
    mig_coded_code,
    mig_coded_level,
    origin,
    top_suggestion,
    target_halo_code,
    target_term,
    is_coded
) as
    select
        m.map_icsr_substance_term_id,
        m.reported_substance_name,
        m.reported_subid,
        m.mpd_substance_id,
        m.stage_coded,
        m.created_date,
        m.modified_date,
        m.count_instances,
        m.count_icsrs,
        m.first_reported,
        m.mig_coded_code,
        m.mig_coded_level,
        m.origin,
        m.top_suggestion,
        s.halo_code                as target_halo_code,
        s.substance_preferred_name as target_term,
        nvl2(s.halo_code, 1, 0)    as is_coded
    from
        halo.map_icsr_substance_term m
        left join halo.mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id;

