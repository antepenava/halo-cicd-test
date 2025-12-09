-- liquibase formatted sql
-- changeset HALODB:1764329124348 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_10_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_10_r_last_modified_date.sql:null:04ddb657ced6af5603a0caf68fa97f073312b73a:create

create index halodb.idx_gom_e2br3_g_k_10_r_last_modified_date on
    halodb.gom_e2br3_g_k_10_r (
        last_modified_date
    );

