-- liquibase formatted sql
-- changeset HALODB:1764329260390 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_mfr_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_mfr_pk.sql:null:c8eac311a5bf07c958d46c500de14178c7e6394c:create

create unique index halodb.idx_whodd_b_mfr_pk on
    halodb.whodd_b_manufacturers (
        whodd_b_manufacturers_id
    );

