-- liquibase formatted sql
-- changeset HALODB:1764329265216 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_seq_num4_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_seq_num4_e.sql:null:27cf6995f497ded345292ca7187cc6576a213475:create

create index halodb.idx_whodd_c_full_seq_num4_e on
    halodb.whodd_c_full (
        seq_num4,
        whodd_c_version_id,
        entity_id
    );

