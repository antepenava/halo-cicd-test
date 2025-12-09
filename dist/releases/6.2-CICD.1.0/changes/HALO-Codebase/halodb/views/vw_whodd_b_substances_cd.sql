-- liquibase formatted sql
-- changeset HALODB:1764329943596 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_b_substances_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_b_substances_cd.sql:null:c997d9fc2afdb58a5f8665e2956893a48236b240:create

create or replace force editionable view halodb.vw_whodd_b_substances_cd (
    whodd_b_substances_cd_id,
    whodd_b_old_version_id,
    whodd_b_new_version_id,
    cas_number,
    substance_name_lang_code,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_b_substances_cd_id,
        src.whodd_b_old_version_id,
        src.whodd_b_new_version_id,
        src.cas_number,
        src.substance_name_lang_code,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_b_substances_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

