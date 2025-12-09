-- liquibase formatted sql
-- changeset HALODB:1764329143100 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_study_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_study_delete_log_deleted_by.sql:null:071139d427bae7a2a407fe504b329cfe96ed1b70:create

create index halodb.idx_gom_study_delete_log_deleted_by on
    halodb.gom_study_delete_log (
        deleted_by
    );

