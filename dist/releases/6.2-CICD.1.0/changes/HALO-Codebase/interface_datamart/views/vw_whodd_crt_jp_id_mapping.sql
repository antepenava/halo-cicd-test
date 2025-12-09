-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329997855 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_crt_jp_id_mapping.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_crt_jp_id_mapping.sql:null:7dc7f2ec8395cde7ae08705c82dba2a7a44b9651:create

create or replace force editionable view interface_datamart.vw_whodd_crt_jp_id_mapping (
    whodd_crt_jp_id_mapping_id,
    whodd_crt_jp_version_id,
    id_mapping_type_1,
    id_1,
    id_mapping_type_2,
    id_2,
    dictionary_type,
    language_code,
    last_modified_date,
    source_rowid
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
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_crt_jp_id_mapping src;

