-- liquibase formatted sql
-- changeset HALODB:1764329265026 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_seq_num1_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_seq_num1_e.sql:null:8ce1ed67abc7f0008cfb836946dc368ba95bbcb7:create

create index halodb.idx_whodd_c_full_seq_num1_e on
    halodb.whodd_c_full (
        seq_num1,
        whodd_c_version_id,
        entity_id
    );

