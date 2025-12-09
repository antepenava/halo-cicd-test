-- liquibase formatted sql
-- changeset HALODB:1764329125727 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_7_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_7_r_last_modified_date.sql:null:a2f670d2b57b64fffac75966de73b27bc955a8c8:create

create index halodb.idx_gom_e2br3_g_k_7_r_last_modified_date on
    halodb.gom_e2br3_g_k_7_r (
        last_modified_date
    );

