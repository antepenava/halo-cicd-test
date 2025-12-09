-- liquibase formatted sql
-- changeset HALODB:1764329139559 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_risk_x_rmm_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_risk_x_rmm_delete_log_deleted_by.sql:null:1da524b0e9cec001c7a0b75b5878fddd869acf94:create

create index halodb.idx_gom_risk_x_rmm_delete_log_deleted_by on
    halodb.gom_risk_x_rmm_delete_log (
        deleted_by
    );

