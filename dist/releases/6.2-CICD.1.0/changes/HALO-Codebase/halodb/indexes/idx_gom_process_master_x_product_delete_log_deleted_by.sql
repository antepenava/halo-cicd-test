-- liquibase formatted sql
-- changeset HALODB:1764329137494 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_x_product_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_x_product_delete_log_deleted_by.sql:null:ae987ee3d11f7a035f46c6f635f198a71fb4ec9f:create

create index halodb.idx_gom_process_master_x_product_delete_log_deleted_by on
    halodb.gom_process_master_x_product_delete_log (
        deleted_by
    );

