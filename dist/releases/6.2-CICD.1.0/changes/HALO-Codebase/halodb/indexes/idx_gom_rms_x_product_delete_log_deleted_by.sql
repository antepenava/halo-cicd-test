-- liquibase formatted sql
-- changeset HALODB:1764329141342 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rms_x_product_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rms_x_product_delete_log_deleted_by.sql:null:f5b06944c6388c451aa1e8ed74b1aa0033f78ccc:create

create index halodb.idx_gom_rms_x_product_delete_log_deleted_by on
    halodb.gom_rms_x_product_delete_log (
        deleted_by
    );

