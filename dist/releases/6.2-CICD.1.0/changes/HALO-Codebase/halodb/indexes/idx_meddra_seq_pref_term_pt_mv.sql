-- liquibase formatted sql
-- changeset HALODB:1764329193247 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_pref_term_pt_mv.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_pref_term_pt_mv.sql:null:160de069f459c04eb559f68c1f7efdc23137b8a4:create

create index halodb.idx_meddra_seq_pref_term_pt_mv on
    halodb.meddra_seq_pref_term (
        pt_code,
        meddra_version
    );

