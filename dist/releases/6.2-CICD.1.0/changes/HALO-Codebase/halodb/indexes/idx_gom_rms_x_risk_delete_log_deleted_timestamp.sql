-- liquibase formatted sql
-- changeset HALODB:1764329141871 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rms_x_risk_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rms_x_risk_delete_log_deleted_timestamp.sql:null:a5565681b38d0579854069b9c68c1ea12aab36be:create

create index halodb.idx_gom_rms_x_risk_delete_log_deleted_timestamp on
    halodb.gom_rms_x_risk_delete_log (
        deleted_timestamp
    );

