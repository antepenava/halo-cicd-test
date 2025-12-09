-- liquibase formatted sql
-- changeset HALODB:1764329181159 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_pref_term_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_pref_term_meddra_version.sql:null:334566b821b7aad97cc96a28dd1238dac289e290:create

create index halodb.idx_meddra_hlgt_pref_term_meddra_version on
    halodb.meddra_hlgt_pref_term (
        meddra_version
    );

