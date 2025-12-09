-- liquibase formatted sql
-- changeset HALODB:1764329946653 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_unit_x_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_unit_x_cd.sql:null:3567002d55399eeab47b71af10a3a928860c7075:create

create or replace force editionable view halodb.vw_whodd_c_unit_x_cd (
    whodd_c_unit_x_cd_id,
    whodd_c_old_version_id,
    whodd_c_new_version_id,
    unit_id,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_c_unit_x_cd_id,
        src.whodd_c_old_version_id,
        src.whodd_c_new_version_id,
        src.unit_id,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_c_unit_x_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

