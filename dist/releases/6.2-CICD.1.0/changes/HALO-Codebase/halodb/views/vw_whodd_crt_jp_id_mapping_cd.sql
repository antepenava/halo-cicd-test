-- liquibase formatted sql
-- changeset HALODB:1764329947264 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_crt_jp_id_mapping_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_crt_jp_id_mapping_cd.sql:null:ed50a9cad969a4d3b9b2ed1b2d18b980bd9db104:create

create or replace force editionable view halodb.vw_whodd_crt_jp_id_mapping_cd (
    whodd_crt_jp_id_mapping_cd_id,
    whodd_crt_jp_old_version_id,
    whodd_crt_jp_new_version_id,
    id_mapping_type_1,
    id_1,
    id_mapping_type_2,
    id_2,
    dictionary_type,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_crt_jp_id_mapping_cd_id,
        src.whodd_crt_jp_old_version_id,
        src.whodd_crt_jp_new_version_id,
        src.id_mapping_type_1,
        src.id_1,
        src.id_mapping_type_2,
        src.id_2,
        src.dictionary_type,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_crt_jp_id_mapping_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

