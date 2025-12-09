-- liquibase formatted sql
-- changeset HALODB:1764329183796 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pref_term_gender_specific_flag.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pref_term_gender_specific_flag.sql:null:472085293318e975da254f406afa0fd71c974fdc:create

create index halodb.idx_meddra_pref_term_gender_specific_flag on
    halodb.meddra_pref_term (
        gender_specific_flag
    );

