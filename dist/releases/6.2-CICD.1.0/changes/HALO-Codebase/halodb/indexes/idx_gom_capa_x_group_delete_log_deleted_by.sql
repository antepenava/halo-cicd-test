-- liquibase formatted sql
-- changeset HALODB:1764329109612 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_capa_x_group_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_capa_x_group_delete_log_deleted_by.sql:null:828bcc57255d644825f7964cd7340d8d4d75633e:create

create index halodb.idx_gom_capa_x_group_delete_log_deleted_by on
    halodb.gom_capa_x_group_delete_log (
        deleted_by
    );

