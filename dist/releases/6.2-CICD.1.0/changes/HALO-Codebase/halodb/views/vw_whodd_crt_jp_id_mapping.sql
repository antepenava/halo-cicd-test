-- liquibase formatted sql
-- changeset HALODB:1764329947185 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_crt_jp_id_mapping.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_crt_jp_id_mapping.sql:null:b839d21c200b4a210ddbee39aa741f9cba8d37d3:create

create or replace force editionable view halodb.vw_whodd_crt_jp_id_mapping (
    whodd_crt_jp_id_mapping_id,
    whodd_crt_jp_version_id,
    id_mapping_type_1,
    id_1,
    id_mapping_type_2,
    id_2,
    dictionary_type,
    language_code,
    last_modified_date
) as
    select
        src.whodd_crt_jp_id_mapping_id,
        src.whodd_crt_jp_version_id,
        src.id_mapping_type_1,
        src.id_1,
        src.id_mapping_type_2,
        src.id_2,
        src.dictionary_type,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_crt_jp_id_mapping src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

