-- liquibase formatted sql
-- changeset HALODB:1764329281856 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_mapping_id12_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_mapping_id12_ver_e.sql:null:00a2c61561c0c449a0cdfb6185fc56eed4d780fe:create

create index halodb.idx_whodd_crt_jp_id_mapping_id12_ver_e on
    halodb.whodd_crt_jp_id_mapping (
        id_1,
        id_2,
        whodd_crt_jp_version_id,
        entity_id
    );

