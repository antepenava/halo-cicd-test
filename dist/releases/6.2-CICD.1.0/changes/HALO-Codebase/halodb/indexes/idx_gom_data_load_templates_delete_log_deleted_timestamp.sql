-- liquibase formatted sql
-- changeset HALODB:1764329112567 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_data_load_templates_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_data_load_templates_delete_log_deleted_timestamp.sql:null:6113dd024007061dac2f085add475f6fec20228d:create

create index halodb.idx_gom_data_load_templates_delete_log_deleted_timestamp on
    halodb.gom_data_load_templates_delete_log (
        deleted_timestamp
    );

