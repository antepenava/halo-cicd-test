-- liquibase formatted sql
-- changeset HALODB:1764329121543 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_9_2_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_9_2_r_delete_log_deleted_by.sql:null:7b810f0d7ea5e77065508986c19692aadfeea049:create

create index halodb.idx_gom_e2br3_d_9_2_r_delete_log_deleted_by on
    halodb.gom_e2br3_d_9_2_r_delete_log (
        deleted_by
    );

