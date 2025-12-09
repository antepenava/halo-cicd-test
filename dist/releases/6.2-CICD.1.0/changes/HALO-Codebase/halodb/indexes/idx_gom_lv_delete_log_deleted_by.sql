-- liquibase formatted sql
-- changeset HALODB:1764329130520 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_delete_log_deleted_by.sql:null:eb3d88dc8b193f2664fc96ec7236eec05753bc71:create

create index halodb.idx_gom_lv_delete_log_deleted_by on
    halodb.gom_lv_delete_log (
        deleted_by
    );

