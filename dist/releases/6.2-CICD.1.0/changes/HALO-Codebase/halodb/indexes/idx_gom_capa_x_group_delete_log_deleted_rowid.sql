-- liquibase formatted sql
-- changeset HALODB:1764329109679 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_capa_x_group_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_capa_x_group_delete_log_deleted_rowid.sql:null:b3f91f566d0a16dbcab6abcdaee31398788a4773:create

create index halodb.idx_gom_capa_x_group_delete_log_deleted_rowid on
    halodb.gom_capa_x_group_delete_log (
        deleted_rowid
    );

