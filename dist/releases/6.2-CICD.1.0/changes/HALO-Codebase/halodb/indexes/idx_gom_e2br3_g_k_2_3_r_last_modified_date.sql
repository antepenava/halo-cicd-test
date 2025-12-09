-- liquibase formatted sql
-- changeset HALODB:1764329124823 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_2_3_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_2_3_r_last_modified_date.sql:null:b1ec65b11ce7e571ee8437670ffe1e828ae61cb8:create

create index halodb.idx_gom_e2br3_g_k_2_3_r_last_modified_date on
    halodb.gom_e2br3_g_k_2_3_r (
        last_modified_date
    );

