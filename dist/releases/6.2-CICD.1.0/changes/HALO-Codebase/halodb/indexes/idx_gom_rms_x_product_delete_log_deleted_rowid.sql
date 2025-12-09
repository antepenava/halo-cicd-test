-- liquibase formatted sql
-- changeset HALODB:1764329141400 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rms_x_product_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rms_x_product_delete_log_deleted_rowid.sql:null:01f5a74eb2633ab3d8dee84e129ac2e3f9e9b273:create

create index halodb.idx_gom_rms_x_product_delete_log_deleted_rowid on
    halodb.gom_rms_x_product_delete_log (
        deleted_rowid
    );

