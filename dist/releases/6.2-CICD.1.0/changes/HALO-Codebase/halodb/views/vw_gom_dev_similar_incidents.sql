-- liquibase formatted sql
-- changeset HALODB:1764329891613 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_dev_similar_incidents.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_dev_similar_incidents.sql:null:d6f48830ef129b4fc6df749f0dea1b0f026a969b:create

create or replace force editionable view halodb.vw_gom_dev_similar_incidents (
    gom_dev_similar_incidents_id,
    master_id,
    revision,
    event_id,
    other_repg_codes_text,
    md_codes_choice1_code,
    md_codes_choice1_term,
    root_cause_codes_choice1_code,
    root_cause_codes_choice1_term,
    other_in_house_codes,
    other_in_house_codes_text,
    other_repg_codes_flag,
    similar_variant,
    similar_variant_details,
    similar_variant_details_local,
    number_based_on,
    number_based_on_other_narrative,
    number_based_on_other_narrative_local,
    how_were_determined,
    how_were_determined_local,
    imdrf_codes_annex_a_flag,
    imdrf_codes_annex_c_flag,
    created_date,
    last_modified_date
) as
    select
        src.gom_dev_similar_incidents_id,
        src.master_id,
        src.revision,
        src.event_id,
        src.other_repg_codes_text,
        src.md_codes_choice1_code,
        src.md_codes_choice1_term,
        src.root_cause_codes_choice1_code,
        src.root_cause_codes_choice1_term,
        src.other_in_house_codes,
        src.other_in_house_codes_text,
        src.other_repg_codes_flag,
        src.similar_variant,
        src.similar_variant_details,
        src.similar_variant_details_local,
        src.number_based_on,
        src.number_based_on_other_narrative,
        src.number_based_on_other_narrative_local,
        src.how_were_determined,
        src.how_were_determined_local,
        src.imdrf_codes_annex_a_flag,
        src.imdrf_codes_annex_c_flag,
        src.created_date,
        src.last_modified_date
    from
        halodb.gom_dev_similar_incidents src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

