-- liquibase formatted sql
-- changeset HALODB:1764329189873 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_term_hlt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_term_hlt_name.sql:null:6483574d550ed92682d02ae936421850a72d32eb:create

create index halodb.idx_meddra_seq_hlt_pref_term_hlt_name on
    halodb.meddra_seq_hlt_pref_term (
        hlt_name
    );

