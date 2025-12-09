-- liquibase formatted sql
-- changeset HALODB:1764329284190 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_cd_lmd_e.sql:null:020f2f758391556cc97994b437898ab6452fdc63:create

create index halodb.idx_whodd_sdg_cd_lmd_e on
    halodb.whodd_sdg_cd (
        last_modified_date,
        entity_id
    );

