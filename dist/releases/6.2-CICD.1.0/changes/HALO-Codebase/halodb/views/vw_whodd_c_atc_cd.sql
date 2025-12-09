-- liquibase formatted sql
-- changeset HALODB:1764329943813 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_atc_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_atc_cd.sql:null:8e6aa05dff358cb1f073b10436355fff17e6d407:create

create or replace force editionable view halodb.vw_whodd_c_atc_cd (
    whodd_c_atc_cd_id,
    whodd_c_old_version_id,
    whodd_c_new_version_id,
    atc_code,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_c_atc_cd_id,
        src.whodd_c_old_version_id,
        src.whodd_c_new_version_id,
        src.atc_code,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_c_atc_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

