-- liquibase formatted sql
-- changeset HALODB:1764329141758 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rms_x_risk_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rms_x_risk_delete_log_deleted_by.sql:null:19d4491e771c11768d0365be6d25f8bff584e9bf:create

create index halodb.idx_gom_rms_x_risk_delete_log_deleted_by on
    halodb.gom_rms_x_risk_delete_log (
        deleted_by
    );

