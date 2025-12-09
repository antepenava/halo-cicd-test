-- liquibase formatted sql
-- changeset HALODB:1764329132069 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_master_metadata_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_master_metadata_delete_log_deleted_by.sql:null:47dc91070e690cb4f636062acb2b565854ed2019:create

create index halodb.idx_gom_master_metadata_delete_log_deleted_by on
    halodb.gom_master_metadata_delete_log (
        deleted_by
    );

