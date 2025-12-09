-- liquibase formatted sql
-- changeset HALODB:1764329946194 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_thg_grp_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_thg_grp_cd.sql:null:7bc491ecedd13c7f5ac39a11994a77559586cbfc:create

create or replace force editionable view halodb.vw_whodd_c_thg_grp_cd (
    whodd_c_thg_grp_cd_id,
    whodd_c_old_version_id,
    whodd_c_new_version_id,
    thg_grp_id,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_c_thg_grp_cd_id,
        src.whodd_c_old_version_id,
        src.whodd_c_new_version_id,
        src.thg_grp_id,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_c_thg_grp_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

