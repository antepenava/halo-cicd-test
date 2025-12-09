-- liquibase formatted sql
-- changeset HALODB:1764329188552 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_pref_term_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_pref_term_last_modified_date.sql:null:e99a004770a57b7dec60bbacf14049eaf7e34291:create

create index halodb.idx_meddra_seq_hlgt_pref_term_last_modified_date on
    halodb.meddra_seq_hlgt_pref_term (
        last_modified_date
    );

