-- liquibase formatted sql
-- changeset HALODB:1764329127138 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_last_modified_date.sql:null:07bde6c980863c7178b9fb615a07377a31868b33:create

create index halodb.idx_gom_e2br3_g_k_last_modified_date on
    halodb.gom_e2br3_g_k (
        last_modified_date
    );

