-- liquibase formatted sql
-- changeset HALODB:1764329192749 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_pref_term_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_pref_term_last_modified_date.sql:null:9a3c6cdfe9cd404cfc801dcce3dcad7652c76538:create

create index halodb.idx_meddra_seq_pref_term_last_modified_date on
    halodb.meddra_seq_pref_term (
        last_modified_date
    );

