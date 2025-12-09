-- liquibase formatted sql
-- changeset HALODB:1764329182452 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_term_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_term_meddra_version.sql:null:4129e963c7e34307409a564d50f3c807dcd64eff:create

create index halodb.idx_meddra_hlt_pref_term_meddra_version on
    halodb.meddra_hlt_pref_term (
        meddra_version
    );

