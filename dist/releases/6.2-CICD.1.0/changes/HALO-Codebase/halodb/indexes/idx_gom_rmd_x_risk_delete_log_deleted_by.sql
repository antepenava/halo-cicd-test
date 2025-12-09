-- liquibase formatted sql
-- changeset HALODB:1764329139975 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_risk_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_risk_delete_log_deleted_by.sql:null:faa2673a71d9c04a2053e8f303eb40409dd813b2:create

create index halodb.idx_gom_rmd_x_risk_delete_log_deleted_by on
    halodb.gom_rmd_x_risk_delete_log (
        deleted_by
    );

