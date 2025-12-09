-- liquibase formatted sql
-- changeset HALODB:1764329137737 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_x_product_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_x_product_delete_log_session_id.sql:null:1eebae742c5b0a20ede59b2f2082a7aa3df98ed9:create

create index halodb.idx_gom_process_master_x_product_delete_log_session_id on
    halodb.gom_process_master_x_product_delete_log (
        session_id
    );

