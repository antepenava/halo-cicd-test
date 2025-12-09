-- liquibase formatted sql
-- changeset HALODB:1764329274588 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ref_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ref_lmd_e.sql:null:97255c45674ef9bd6f80df5717962f69d9438b7b:create

create index halodb.idx_whodd_c_ref_lmd_e on
    halodb.whodd_c_reference (
        last_modified_date,
        entity_id
    );

