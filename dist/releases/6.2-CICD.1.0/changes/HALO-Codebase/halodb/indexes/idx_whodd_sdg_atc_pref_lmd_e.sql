-- liquibase formatted sql
-- changeset HALODB:1764329283479 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_atc_pref_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_atc_pref_lmd_e.sql:null:e8909c7ff492016d7d23e9b76354cafc1c07d952:create

create index halodb.idx_whodd_sdg_atc_pref_lmd_e on
    halodb.whodd_sdg_atc_preferred (
        last_modified_date,
        entity_id
    );

