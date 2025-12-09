-- liquibase formatted sql
-- changeset HALODB:1764329141515 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rms_x_product_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rms_x_product_delete_log_entity_id.sql:null:83505bec127765f806fe1c645ec19a47e4ce37a6:create

create index halodb.idx_gom_rms_x_product_delete_log_entity_id on
    halodb.gom_rms_x_product_delete_log (
        entity_id
    );

