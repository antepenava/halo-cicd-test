-- liquibase formatted sql
-- changeset HALODB:1764329283804 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_atc_preferred_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_atc_preferred_cd_lmd_e.sql:null:117c355b9b0ffea888e1b56d1b47910663e2e1b3:create

create index halodb.idx_whodd_sdg_atc_preferred_cd_lmd_e on
    halodb.whodd_sdg_atc_preferred_cd (
        last_modified_date,
        entity_id
    );

