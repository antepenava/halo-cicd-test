-- liquibase formatted sql
-- changeset HALODB:1764329945146 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_pharm_form_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_pharm_form_cd.sql:null:cf5d2560027cf61d2d07553043575f3ab0ed2644:create

create or replace force editionable view halodb.vw_whodd_c_pharm_form_cd (
    whodd_c_pharm_form_cd_id,
    whodd_c_old_version_id,
    whodd_c_new_version_id,
    pharma_form_id,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_c_pharm_form_cd_id,
        src.whodd_c_old_version_id,
        src.whodd_c_new_version_id,
        src.pharma_form_id,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_c_pharm_form_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

