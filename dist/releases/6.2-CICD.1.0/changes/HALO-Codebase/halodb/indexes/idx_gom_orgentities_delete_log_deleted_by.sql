-- liquibase formatted sql
-- changeset HALODB:1764329133607 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentities_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentities_delete_log_deleted_by.sql:null:07e65ba4f9deb8b5360fb2eb3fd4154c90900920:create

create index halodb.idx_gom_orgentities_delete_log_deleted_by on
    halodb.gom_orgentities_delete_log (
        deleted_by
    );

