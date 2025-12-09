-- liquibase formatted sql
-- changeset HALODB:1764329112422 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_data_load_templates_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_data_load_templates_delete_log_deleted_by.sql:null:966e0e42f99025becf6290e143a369ba3a75e6a3:create

create index halodb.idx_gom_data_load_templates_delete_log_deleted_by on
    halodb.gom_data_load_templates_delete_log (
        deleted_by
    );

