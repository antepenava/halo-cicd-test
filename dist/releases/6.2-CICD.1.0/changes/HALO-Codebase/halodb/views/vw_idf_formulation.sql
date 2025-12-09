-- liquibase formatted sql
-- changeset HALODB:1764329916008 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_idf_formulation.sql
-- sqlcl_snapshot src/database/halodb/views/vw_idf_formulation.sql:null:aff1066672f550a1854f40100db5b8ddca12b67a:create

create or replace force editionable view halodb.vw_idf_formulation (
    idf_formulation_id,
    usage_classification,
    dosage_form_code,
    dosage_form_kanji,
    dosage_form_en,
    loaded_timestamp,
    last_modified_date
) as
    select
        src.idf_formulation_id,
        src.usage_classification,
        src.dosage_form_code,
        src.dosage_form_kanji,
        src.dosage_form_en,
        src.loaded_timestamp,
        src.last_modified_date
    from
        halodb.idf_formulation src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

