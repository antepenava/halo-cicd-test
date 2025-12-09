-- liquibase formatted sql
-- changeset HALODB:1764329122361 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_delete_log_deleted_rowid.sql:null:f2f82f12ef17524aca9b223af95b194f4208c4d8:create

create index halodb.idx_gom_e2br3_d_delete_log_deleted_rowid on
    halodb.gom_e2br3_d_delete_log (
        deleted_rowid
    );

