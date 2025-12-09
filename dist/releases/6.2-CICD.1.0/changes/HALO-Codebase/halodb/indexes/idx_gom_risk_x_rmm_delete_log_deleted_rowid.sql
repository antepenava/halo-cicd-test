-- liquibase formatted sql
-- changeset HALODB:1764329139620 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_risk_x_rmm_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_risk_x_rmm_delete_log_deleted_rowid.sql:null:c996726da53172d3b22dced599ea6d532f99f029:create

create index halodb.idx_gom_risk_x_rmm_delete_log_deleted_rowid on
    halodb.gom_risk_x_rmm_delete_log (
        deleted_rowid
    );

