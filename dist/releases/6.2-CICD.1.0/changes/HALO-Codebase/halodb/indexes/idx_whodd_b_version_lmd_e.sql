-- liquibase formatted sql
-- changeset HALODB:1764329261306 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_version_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_version_lmd_e.sql:null:b695a0ccf21641007b59f1656046512e651fbafb:create

create index halodb.idx_whodd_b_version_lmd_e on
    halodb.whodd_b_version (
        last_modified_date,
        entity_id
    );

