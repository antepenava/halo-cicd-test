-- liquibase formatted sql
-- changeset HALODB:1764329137624 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_x_product_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_x_product_delete_log_deleted_timestamp.sql:null:e269a827cc4d0be5afa8106135c5172ed1054949:create

create index halodb.idx_gom_process_master_x_product_delete_log_deleted_timestamp on
    halodb.gom_process_master_x_product_delete_log (
        deleted_timestamp
    );

