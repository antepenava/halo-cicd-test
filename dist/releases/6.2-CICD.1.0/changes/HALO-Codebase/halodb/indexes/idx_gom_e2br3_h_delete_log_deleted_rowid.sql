-- liquibase formatted sql
-- changeset HALODB:1764329128180 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_delete_log_deleted_rowid.sql:null:915ae5e03396fb75768ab7c91a24a10aaf0b42d9:create

create index halodb.idx_gom_e2br3_h_delete_log_deleted_rowid on
    halodb.gom_e2br3_h_delete_log (
        deleted_rowid
    );

