-- liquibase formatted sql
-- changeset HALODB:1764329122759 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_e_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_e_delete_log_deleted_rowid.sql:null:376884224e8aa119daea9a368d477310fdbcff8e:create

create index halodb.idx_gom_e2br3_e_delete_log_deleted_rowid on
    halodb.gom_e2br3_e_delete_log (
        deleted_rowid
    );

