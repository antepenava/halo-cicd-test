-- liquibase formatted sql
-- changeset HALO:1764329078638 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_icsr_reported_drug_terms.sql
-- sqlcl_snapshot src/database/halo/views/vw_icsr_reported_drug_terms.sql:null:88d499cc18f1e3375dc62e20bf010a80577afb52:create

create or replace force editionable view halo.vw_icsr_reported_drug_terms (
    map_reported_term_id,
    mpd_pi_id,
    reported_drug_name,
    reported_auth_num,
    reported_auth_country,
    reported_phpid,
    reported_mpid,
    reported_company,
    scientific_code,
    stage_coded,
    created_date,
    modified_date,
    term_type_id,
    count_instances,
    count_icsrs,
    first_reported,
    target_term
) as
    select
        m.map_reported_term_id,
        m.mpd_pi_id,
        m.reported_drug_name,
        m.reported_auth_num,
        m.reported_auth_country,
        m.reported_phpid,
        m.reported_mpid,
        m.reported_company,
        m.scientific_code,
        m.stage_coded,
        m.created_date,
        m.modified_date,
        m.term_type_id,
        m.count_instances,
        m.count_icsrs,
        m.first_reported,
        pi.product_name_variation as target_term
    from
        halo.map_reported_term m
        left join halo.mpd_pi            pi on m.mpd_pi_id = pi.mpd_pi_id;

