-- liquibase formatted sql
-- changeset HALODB:1764329286701 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_version_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_version_lmd_e.sql:null:ed0c264a04e9124272486723294e2e1cb86488be:create

create index halodb.idx_whodd_sdg_version_lmd_e on
    halodb.whodd_sdg_version (
        last_modified_date,
        entity_id
    );

