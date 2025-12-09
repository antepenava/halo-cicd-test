-- liquibase formatted sql
-- changeset HALODB:1764329112341 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_data_load_history_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_data_load_history_entity_id.sql:null:04afa4f8bf081d7e708b52c6525cf172dae2e5ad:create

create index halodb.idx_gom_data_load_history_entity_id on
    halodb.gom_data_load_history (
        entity_id
    );

