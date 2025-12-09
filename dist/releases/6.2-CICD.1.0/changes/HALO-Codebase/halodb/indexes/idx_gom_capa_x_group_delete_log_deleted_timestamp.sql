-- liquibase formatted sql
-- changeset HALODB:1764329109737 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_capa_x_group_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_capa_x_group_delete_log_deleted_timestamp.sql:null:24a3ec3aa5461d1e8e0e5b9f62159fddf28d5d5e:create

create index halodb.idx_gom_capa_x_group_delete_log_deleted_timestamp on
    halodb.gom_capa_x_group_delete_log (
        deleted_timestamp
    );

