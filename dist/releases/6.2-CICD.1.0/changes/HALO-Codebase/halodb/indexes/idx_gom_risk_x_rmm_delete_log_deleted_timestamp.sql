-- liquibase formatted sql
-- changeset HALODB:1764329139679 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_risk_x_rmm_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_risk_x_rmm_delete_log_deleted_timestamp.sql:null:835924da75beb080ba03dc74be63340af39dc413:create

create index halodb.idx_gom_risk_x_rmm_delete_log_deleted_timestamp on
    halodb.gom_risk_x_rmm_delete_log (
        deleted_timestamp
    );

