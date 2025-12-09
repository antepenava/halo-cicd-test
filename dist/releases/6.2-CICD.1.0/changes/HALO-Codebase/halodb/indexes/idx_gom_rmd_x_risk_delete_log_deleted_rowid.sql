-- liquibase formatted sql
-- changeset HALODB:1764329140032 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_risk_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_risk_delete_log_deleted_rowid.sql:null:91bc5340c72bca6697a4f44a5897416ed85f7cff:create

create index halodb.idx_gom_rmd_x_risk_delete_log_deleted_rowid on
    halodb.gom_rmd_x_risk_delete_log (
        deleted_rowid
    );

