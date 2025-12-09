-- liquibase formatted sql
-- changeset HALODB:1764329184454 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pref_term_pt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pref_term_pt_code.sql:null:3f6009beedd9cf611e5cd771d92080dc3827d70c:create

create index halodb.idx_meddra_pref_term_pt_code on
    halodb.meddra_pref_term (
        pt_code
    );

