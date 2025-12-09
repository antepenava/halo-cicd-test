-- liquibase formatted sql
-- changeset HALODB:1764329947402 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_crt_jp_id_type_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_crt_jp_id_type_cd.sql:null:67997f11596e82c7f89f5b231f41d531331d92d1:create

create or replace force editionable view halodb.vw_whodd_crt_jp_id_type_cd (
    whodd_crt_jp_id_type_cd_id,
    whodd_crt_jp_old_version_id,
    whodd_crt_jp_new_version_id,
    id_mapping_type,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_crt_jp_id_type_cd_id,
        src.whodd_crt_jp_old_version_id,
        src.whodd_crt_jp_new_version_id,
        src.id_mapping_type,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_crt_jp_id_type_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

