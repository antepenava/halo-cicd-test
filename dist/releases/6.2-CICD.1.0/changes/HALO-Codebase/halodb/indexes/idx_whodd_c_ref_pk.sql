-- liquibase formatted sql
-- changeset HALODB:1764329274650 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ref_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ref_pk.sql:null:dee6ad269fabfef8fba7d2ae52652d3e1ebb3dfa:create

create unique index halodb.idx_whodd_c_ref_pk on
    halodb.whodd_c_reference (
        whodd_c_reference_id
    );

