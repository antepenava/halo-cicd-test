-- liquibase formatted sql
-- changeset HALODB:1764329112635 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_data_load_templates_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_data_load_templates_delete_log_entity_id.sql:null:d8fc1409d278e313791e32a0c35f8ba1f6ae743d:create

create index halodb.idx_gom_data_load_templates_delete_log_entity_id on
    halodb.gom_data_load_templates_delete_log (
        entity_id
    );

