-- liquibase formatted sql
-- changeset HALODB:1764329947770 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_sdg_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_sdg_cd.sql:null:3c46c6952e555c6decf7df174291b4d968a82236:create

create or replace force editionable view halodb.vw_whodd_sdg_cd (
    whodd_sdg_cd_id,
    whodd_sdg_old_version_id,
    whodd_sdg_new_version_id,
    group_id,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_sdg_cd_id,
        src.whodd_sdg_old_version_id,
        src.whodd_sdg_new_version_id,
        src.group_id,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_sdg_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

