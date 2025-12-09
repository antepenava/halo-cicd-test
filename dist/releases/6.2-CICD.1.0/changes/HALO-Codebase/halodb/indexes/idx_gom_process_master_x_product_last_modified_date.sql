-- liquibase formatted sql
-- changeset HALODB:1764329137869 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_x_product_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_x_product_last_modified_date.sql:null:7d01626bda00850e0ff2bed64454c9be8e3145ad:create

create index halodb.idx_gom_process_master_x_product_last_modified_date on
    halodb.gom_process_master_x_product (
        last_modified_date
    );

