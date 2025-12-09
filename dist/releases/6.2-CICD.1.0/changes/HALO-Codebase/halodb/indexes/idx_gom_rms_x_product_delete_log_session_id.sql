-- liquibase formatted sql
-- changeset HALODB:1764329141580 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rms_x_product_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rms_x_product_delete_log_session_id.sql:null:428d5f80f1a14db9f3ddbc8b19a2c35fe0037550:create

create index halodb.idx_gom_rms_x_product_delete_log_session_id on
    halodb.gom_rms_x_product_delete_log (
        session_id
    );

