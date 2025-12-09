-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329959998 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_dev_similar_incidents.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_dev_similar_incidents.sql:null:c024bb534d25cde8770998a53c70459c9d97ac18:create

create or replace force editionable view interface_datamart.vw_gom_dev_similar_incidents (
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
    number_based_on,
    number_based_on_other_narrative,
    how_were_determined,
    imdrf_codes_annex_a_flag,
    imdrf_codes_annex_c_flag,
    created_date,
    last_modified_date,
    source_rowid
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
        src.number_based_on,
        src.number_based_on_other_narrative,
        src.how_were_determined,
        src.imdrf_codes_annex_a_flag,
        src.imdrf_codes_annex_c_flag,
        src.created_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_dev_similar_incidents src;

