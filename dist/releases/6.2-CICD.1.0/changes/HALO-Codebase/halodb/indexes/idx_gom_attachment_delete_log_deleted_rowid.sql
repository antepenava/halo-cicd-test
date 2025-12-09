-- liquibase formatted sql
-- changeset HALODB:1764329108692 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_attachment_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_attachment_delete_log_deleted_rowid.sql:null:b414279d07379fdf0959237eeb6ade7ce4bbe53b:create

create index halodb.idx_gom_attachment_delete_log_deleted_rowid on
    halodb.gom_attachment_delete_log (
        deleted_rowid
    );

