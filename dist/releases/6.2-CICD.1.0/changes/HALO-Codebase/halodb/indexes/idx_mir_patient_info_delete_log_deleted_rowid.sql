-- liquibase formatted sql
-- changeset HALODB:1764329213529 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_patient_info_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_patient_info_delete_log_deleted_rowid.sql:null:1c6c234b14f5b53da0c569521cfb29b49df07ad9:create

create index halodb.idx_mir_patient_info_delete_log_deleted_rowid on
    halodb.mir_patient_info_delete_log (
        deleted_rowid
    );

