-- liquibase formatted sql
-- changeset HALODB:1764329182048 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_comp_pt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_comp_pt_code.sql:null:55a2c77689995cbf3f1edd8d27be4ffa2411fd5b:create

create index halodb.idx_meddra_hlt_pref_comp_pt_code on
    halodb.meddra_hlt_pref_comp (
        pt_code
    );

