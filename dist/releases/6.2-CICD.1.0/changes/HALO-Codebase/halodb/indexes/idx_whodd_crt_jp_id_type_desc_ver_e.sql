-- liquibase formatted sql
-- changeset HALODB:1764329282556 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_type_desc_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_type_desc_ver_e.sql:null:83353d4508c7070917c24e0b7cd884126bbd64d9:create

create index halodb.idx_whodd_crt_jp_id_type_desc_ver_e on
    halodb.whodd_crt_jp_id_type (
        description,
        whodd_crt_jp_version_id,
        entity_id
    );

