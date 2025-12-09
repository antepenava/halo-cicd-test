-- liquibase formatted sql
-- changeset HALODB:1764329138284 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_x_territory_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_x_territory_delete_log_deleted_timestamp.sql:null:ee19e4ff1275bb148731b3824c494d680ee38f05:create

create index halodb.idx_gom_process_master_x_territory_delete_log_deleted_timestamp on
    halodb.gom_process_master_x_territory_delete_log (
        deleted_timestamp
    );

