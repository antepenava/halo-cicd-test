-- liquibase formatted sql
-- changeset HALODB:1764329281986 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_mapping_id2_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_mapping_id2_ver_e.sql:null:dbb0f9dbe8f3f75f658d77b1982c47bad443bd1a:create

create index halodb.idx_whodd_crt_jp_id_mapping_id2_ver_e on
    halodb.whodd_crt_jp_id_mapping (
        id_2,
        whodd_crt_jp_version_id,
        entity_id
    );

