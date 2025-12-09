-- liquibase formatted sql
-- changeset HALODB:1764329113529 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_mfr_inv_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_mfr_inv_delete_log_entity_id.sql:null:1a6e467ea6d5c3661369f32103df4bea611df56b:create

create index halodb.idx_gom_dev_mfr_inv_delete_log_entity_id on
    halodb.gom_dev_mfr_inv_delete_log (
        entity_id
    );

