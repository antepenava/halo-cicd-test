-- liquibase formatted sql
-- changeset HALODB:1764329254949 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_cntrs_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_cntrs_pk.sql:null:2a8b55e9718476a6b4f10f7e5957a93ebdc9770e:create

create unique index halodb.idx_whodd_b_cntrs_pk on
    halodb.whodd_b_countries (
        whodd_b_countries_id
    );

