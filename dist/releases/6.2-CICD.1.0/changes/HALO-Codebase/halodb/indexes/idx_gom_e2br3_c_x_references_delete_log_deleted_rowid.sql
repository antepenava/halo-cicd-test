-- liquibase formatted sql
-- changeset HALODB:1764329118932 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_x_references_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_x_references_delete_log_deleted_rowid.sql:null:417e6ea0da87816709307ff3df635bdbe635ec4d:create

create index halodb.idx_gom_e2br3_c_x_references_delete_log_deleted_rowid on
    halodb.gom_e2br3_c_x_references_delete_log (
        deleted_rowid
    );

