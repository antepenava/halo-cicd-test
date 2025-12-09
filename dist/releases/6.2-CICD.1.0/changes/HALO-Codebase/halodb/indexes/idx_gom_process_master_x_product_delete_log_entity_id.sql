-- liquibase formatted sql
-- changeset HALODB:1764329137681 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_x_product_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_x_product_delete_log_entity_id.sql:null:12fb2ccb040775c760e65e32ff35ee0e2ce8ddeb:create

create index halodb.idx_gom_process_master_x_product_delete_log_entity_id on
    halodb.gom_process_master_x_product_delete_log (
        entity_id
    );

