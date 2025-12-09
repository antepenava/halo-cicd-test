-- liquibase formatted sql
-- changeset HALODB:1764329946536 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_unit_l_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_unit_l_cd.sql:null:9c2e7c2fba5f78c1026ef8c72c26dd91bbbec3ab:create

create or replace force editionable view halodb.vw_whodd_c_unit_l_cd (
    whodd_c_unit_l_cd_id,
    whodd_c_old_version_id,
    whodd_c_new_version_id,
    unit_id,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_c_unit_l_cd_id,
        src.whodd_c_old_version_id,
        src.whodd_c_new_version_id,
        src.unit_id,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_c_unit_l_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

