-- liquibase formatted sql
-- changeset HALODB:1764329184393 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pref_term_primary_hlt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pref_term_primary_hlt_code.sql:null:ad981f3c963254a274e026a8cc44a1666e7419f3:create

create index halodb.idx_meddra_pref_term_primary_hlt_code on
    halodb.meddra_pref_term (
        primary_hlt_code
    );

