-- liquibase formatted sql
-- changeset HALODB:1764329125263 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_4_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_4_r_last_modified_date.sql:null:ce6b23c4dd6ad6d52d0e3e8d2a2d464b4b9201c6:create

create index halodb.idx_gom_e2br3_g_k_4_r_last_modified_date on
    halodb.gom_e2br3_g_k_4_r (
        last_modified_date
    );

