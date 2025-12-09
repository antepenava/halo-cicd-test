-- liquibase formatted sql
-- changeset HALODB:1764329258880 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_kr_cas_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_kr_cas_lmd_e.sql:null:3ede46a821adbeebb42dd5e83e83ec482da42a0d:create

create index halodb.idx_whodd_b_link_kr_cas_lmd_e on
    halodb.whodd_b_link_korea_cas (
        last_modified_date,
        entity_id
    );

