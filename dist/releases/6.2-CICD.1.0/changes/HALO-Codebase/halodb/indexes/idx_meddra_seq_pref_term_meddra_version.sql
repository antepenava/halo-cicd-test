-- liquibase formatted sql
-- changeset HALODB:1764329192814 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_pref_term_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_pref_term_meddra_version.sql:null:c160b708b39a467d727a04e26eafa5a57117124c:create

create index halodb.idx_meddra_seq_pref_term_meddra_version on
    halodb.meddra_seq_pref_term (
        meddra_version
    );

