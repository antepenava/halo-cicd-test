-- liquibase formatted sql
-- changeset HALODB:1764329282050 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_mapping_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_mapping_lmd_e.sql:null:5eb3058025744aa9da4515a494178d4ad4969d58:create

create index halodb.idx_whodd_crt_jp_id_mapping_lmd_e on
    halodb.whodd_crt_jp_id_mapping (
        last_modified_date,
        entity_id
    );

