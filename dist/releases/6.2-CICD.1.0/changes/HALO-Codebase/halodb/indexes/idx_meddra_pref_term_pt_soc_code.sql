-- liquibase formatted sql
-- changeset HALODB:1764329184686 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pref_term_pt_soc_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pref_term_pt_soc_code.sql:null:a4e2194ea2a73ef41b9c59c3aa09141a9762c653:create

create index halodb.idx_meddra_pref_term_pt_soc_code on
    halodb.meddra_pref_term (
        pt_soc_code
    );

