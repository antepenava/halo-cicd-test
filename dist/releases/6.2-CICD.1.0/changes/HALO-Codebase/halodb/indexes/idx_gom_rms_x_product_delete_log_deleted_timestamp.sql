-- liquibase formatted sql
-- changeset HALODB:1764329141460 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rms_x_product_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rms_x_product_delete_log_deleted_timestamp.sql:null:7cddcecd9342e6ed53c9019ac168ad9d3641d80a:create

create index halodb.idx_gom_rms_x_product_delete_log_deleted_timestamp on
    halodb.gom_rms_x_product_delete_log (
        deleted_timestamp
    );

