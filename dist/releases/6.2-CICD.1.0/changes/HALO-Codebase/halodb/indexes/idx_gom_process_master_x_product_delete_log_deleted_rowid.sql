-- liquibase formatted sql
-- changeset HALODB:1764329137559 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_x_product_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_x_product_delete_log_deleted_rowid.sql:null:54ac48d6e5de184289696ef5402cfbe18aeec597:create

create index halodb.idx_gom_process_master_x_product_delete_log_deleted_rowid on
    halodb.gom_process_master_x_product_delete_log (
        deleted_rowid
    );

