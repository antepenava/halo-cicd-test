-- liquibase formatted sql
-- changeset HALODB:1764329945069 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_pharm_form.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_pharm_form.sql:null:a1f26612ffb2d951c0871982180ba485abdb714e:create

create or replace force editionable view halodb.vw_whodd_c_pharm_form (
    whodd_c_pharm_form_id,
    whodd_c_version_id,
    pharma_form_id,
    form_text,
    language_code,
    last_modified_date
) as
    select
        src.whodd_c_pharm_form_id,
        src.whodd_c_version_id,
        src.pharma_form_id,
        src.form_text,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_c_pharm_form src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

