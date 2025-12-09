-- liquibase formatted sql
-- changeset HALODB:1764329138068 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_x_product_temp_audit_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_x_product_temp_audit_pk.sql:null:aab2ac190b7f2d3c5115fef526bf81679777c33c:create

create unique index halodb.idx_gom_process_master_x_product_temp_audit_pk on
    halodb.gom_process_master_x_product_temp_audit (
        audit_seq,
        old_new
    );

