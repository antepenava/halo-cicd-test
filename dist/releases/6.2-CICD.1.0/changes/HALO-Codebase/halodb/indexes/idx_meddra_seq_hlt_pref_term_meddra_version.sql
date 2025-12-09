-- liquibase formatted sql
-- changeset HALODB:1764329190200 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_term_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_term_meddra_version.sql:null:37ba9af896f41d7298139005dd14d53e5c638353:create

create index halodb.idx_meddra_seq_hlt_pref_term_meddra_version on
    halodb.meddra_seq_hlt_pref_term (
        meddra_version
    );

