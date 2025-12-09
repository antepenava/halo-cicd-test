-- liquibase formatted sql
-- changeset HALODB:1764329138001 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_x_product_temp_audit_gxp_master_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_x_product_temp_audit_gxp_master_id.sql:null:56d01baf54dd295930ba7fee0d5e377c3893bdce:create

create index halodb.idx_gom_process_master_x_product_temp_audit_gxp_master_id on
    halodb.gom_process_master_x_product_temp_audit (
        gxp_master_id
    );

