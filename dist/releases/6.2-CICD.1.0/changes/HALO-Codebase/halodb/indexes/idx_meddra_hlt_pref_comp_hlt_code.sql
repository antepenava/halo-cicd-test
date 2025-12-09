-- liquibase formatted sql
-- changeset HALODB:1764329181432 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_comp_hlt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_comp_hlt_code.sql:null:7f0a7e1d0e9962af481c9a1dbc382ca51a3ea14f:create

create index halodb.idx_meddra_hlt_pref_comp_hlt_code on
    halodb.meddra_hlt_pref_comp (
        hlt_code
    );

