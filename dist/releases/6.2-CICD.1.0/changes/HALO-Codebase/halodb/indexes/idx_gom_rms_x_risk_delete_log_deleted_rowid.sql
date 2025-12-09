-- liquibase formatted sql
-- changeset HALODB:1764329141819 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rms_x_risk_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rms_x_risk_delete_log_deleted_rowid.sql:null:31d17baff992c42418d7d2727b69aba2b725bacb:create

create index halodb.idx_gom_rms_x_risk_delete_log_deleted_rowid on
    halodb.gom_rms_x_risk_delete_log (
        deleted_rowid
    );

