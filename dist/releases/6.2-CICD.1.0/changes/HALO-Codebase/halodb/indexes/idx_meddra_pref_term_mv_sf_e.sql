-- liquibase formatted sql
-- changeset HALODB:1764329184328 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pref_term_mv_sf_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pref_term_mv_sf_e.sql:null:6d0af7c9934c4b961e95f111a2ca51deac4933f4:create

create index halodb.idx_meddra_pref_term_mv_sf_e on
    halodb.meddra_pref_term (
        meddra_version,
        serious_flag,
        entity_id
    );

