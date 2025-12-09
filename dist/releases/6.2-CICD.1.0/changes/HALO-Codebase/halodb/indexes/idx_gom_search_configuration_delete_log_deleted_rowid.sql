-- liquibase formatted sql
-- changeset HALODB:1764329142728 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_search_configuration_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_search_configuration_delete_log_deleted_rowid.sql:null:2bc90517d194da551bb34b125a3323eda22b75f3:create

create index halodb.idx_gom_search_configuration_delete_log_deleted_rowid on
    halodb.gom_search_configuration_delete_log (
        deleted_rowid
    );

