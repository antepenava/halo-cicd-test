-- liquibase formatted sql
-- changeset HALODB:1764329944998 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_organization_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_organization_cd.sql:null:81942b939fb8476edaf0d3b1ccb49ac39686e56d:create

create or replace force editionable view halodb.vw_whodd_c_organization_cd (
    whodd_c_organization_cd_id,
    whodd_c_old_version_id,
    whodd_c_new_version_id,
    organization_id,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_c_organization_cd_id,
        src.whodd_c_old_version_id,
        src.whodd_c_new_version_id,
        src.organization_id,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_c_organization_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

