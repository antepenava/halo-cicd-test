-- liquibase formatted sql
-- changeset HALODB:1764329119186 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_7_1_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_7_1_r_delete_log_deleted_by.sql:null:df86c7c78c45c0318c08a2696902d56a3e5d4d14:create

create index halodb.idx_gom_e2br3_d_10_7_1_r_delete_log_deleted_by on
    halodb.gom_e2br3_d_10_7_1_r_delete_log (
        deleted_by
    );

