-- liquibase formatted sql
-- changeset HALODB:1764329282685 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_type_mt_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_type_mt_ver_e.sql:null:838552ed7f879aefc8640522707984e40f4a9f26:create

create unique index halodb.idx_whodd_crt_jp_id_type_mt_ver_e on
    halodb.whodd_crt_jp_id_type (
        id_mapping_type,
        whodd_crt_jp_version_id,
        entity_id
    );

