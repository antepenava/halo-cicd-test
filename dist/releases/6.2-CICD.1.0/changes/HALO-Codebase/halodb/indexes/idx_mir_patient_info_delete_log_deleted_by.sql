-- liquibase formatted sql
-- changeset HALODB:1764329213486 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_patient_info_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_patient_info_delete_log_deleted_by.sql:null:5aa7443fbedb58569fff3d04d4449fc8e63ae1bc:create

create index halodb.idx_mir_patient_info_delete_log_deleted_by on
    halodb.mir_patient_info_delete_log (
        deleted_by
    );

