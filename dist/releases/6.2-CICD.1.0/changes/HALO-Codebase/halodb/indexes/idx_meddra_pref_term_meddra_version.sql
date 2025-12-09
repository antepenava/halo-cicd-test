-- liquibase formatted sql
-- changeset HALODB:1764329184056 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pref_term_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pref_term_meddra_version.sql:null:a2b1ff6364aae41608c178352acacee5b8f22169:create

create index halodb.idx_meddra_pref_term_meddra_version on
    halodb.meddra_pref_term (
        meddra_version
    );

