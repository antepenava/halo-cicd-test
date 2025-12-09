-- liquibase formatted sql
-- changeset HALODB:1764329211547 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_investigation_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_investigation_delete_log_entity_id.sql:null:7eb5f4eb068c73d8b109bcc3710d65afe44d329c:create

create index halodb.idx_mir_mfr_investigation_delete_log_entity_id on
    halodb.mir_mfr_investigation_delete_log (
        entity_id
    );

