-- liquibase formatted sql
-- changeset HALODB:1764329136479 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_delete_log_entity_id.sql:null:b2eff9421ff743b8d04d5d7ece27cbc69f2148d8:create

create index halodb.idx_gom_process_master_delete_log_entity_id on
    halodb.gom_process_master_delete_log (
        entity_id
    );

