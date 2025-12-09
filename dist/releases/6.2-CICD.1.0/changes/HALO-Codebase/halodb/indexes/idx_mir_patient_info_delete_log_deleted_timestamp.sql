-- liquibase formatted sql
-- changeset HALODB:1764329213586 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_patient_info_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_patient_info_delete_log_deleted_timestamp.sql:null:b4ddaf545c66c4e81d43575682be57d161c889c2:create

create index halodb.idx_mir_patient_info_delete_log_deleted_timestamp on
    halodb.mir_patient_info_delete_log (
        deleted_timestamp
    );

