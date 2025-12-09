-- liquibase formatted sql
-- changeset HALODB:1764329931457 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_similar_incidents.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_similar_incidents.sql:null:087df70054ee41401db127fe66b2b357e90fec38:create

create or replace force editionable view halodb.vw_mir_similar_incidents (
    mir_similar_incidents_id,
    mir_time_period_sid_id,
    mir_time_period_n1_sid_id,
    mir_time_period_n2_sid_id,
    mir_time_period_n3_sid_id,
    similar_inc_other_repg_codes_text,
    similar_inc_md_codes_choice1_code,
    similar_inc_md_codes_choice1_term,
    similar_inc_root_cause_codes_choice1_code,
    similar_inc_root_cause_codes_choice1_term,
    similar_inc_other_in_house_codes_text,
    similar_variant,
    similar_variant_details,
    number_based_on,
    number_based_on_other_narrative,
    how_were_determined,
    master_id,
    revision,
    created_date,
    similar_inc_imdrf_codes_annex_a_flag,
    similar_inc_imdrf_codes_annex_c_flag,
    similar_inc_other_repg_codes_flag,
    similar_inc_other_in_house_codes,
    last_modified_date
) as
    select
        mir_similar_incidents_id,
        mir_time_period_sid_id,
        mir_time_period_n1_sid_id,
        mir_time_period_n2_sid_id,
        mir_time_period_n3_sid_id,
        similar_inc_other_repg_codes_text,
        similar_inc_md_codes_choice1_code,
        similar_inc_md_codes_choice1_term,
        similar_inc_root_cause_codes_choice1_code,
        similar_inc_root_cause_codes_choice1_term,
        similar_inc_other_in_house_codes_text,
        similar_variant,
        similar_variant_details,
        number_based_on,
        number_based_on_other_narrative,
        how_were_determined,
        master_id,
        revision,
        created_date,
        similar_inc_imdrf_codes_annex_a_flag,
        similar_inc_imdrf_codes_annex_c_flag,
        similar_inc_other_repg_codes_flag,
        similar_inc_other_in_house_codes,
        last_modified_date
    from
        halodb.mir_similar_incidents src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

