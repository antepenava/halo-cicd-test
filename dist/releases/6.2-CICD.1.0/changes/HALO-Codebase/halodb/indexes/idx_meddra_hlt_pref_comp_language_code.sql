-- liquibase formatted sql
-- changeset HALODB:1764329181488 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_comp_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_comp_language_code.sql:null:08c249b59351e9bd4571ba2ef1222e564136af3f:create

create index halodb.idx_meddra_hlt_pref_comp_language_code on
    halodb.meddra_hlt_pref_comp (
        language_code
    );

