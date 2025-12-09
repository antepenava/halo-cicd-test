-- liquibase formatted sql
-- changeset HALODB:1764329140097 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_risk_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_risk_delete_log_deleted_timestamp.sql:null:2e6883267773ff31f893670305e32e34a20ed7d5:create

create index halodb.idx_gom_rmd_x_risk_delete_log_deleted_timestamp on
    halodb.gom_rmd_x_risk_delete_log (
        deleted_timestamp
    );

