-- liquibase formatted sql
-- changeset HALODB:1764329261369 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_version_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_version_pk.sql:null:0f0811b63def3c0435f0942d0122f6203aa2066e:create

create unique index halodb.idx_whodd_b_version_pk on
    halodb.whodd_b_version (
        whodd_b_version_id
    );

