-- liquibase formatted sql
-- changeset HALODB:1764329214632 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_psr_id_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_psr_id_delete_log_entity_id.sql:null:6469117f8d970160c7b237c9bab334f28898ca68:create

create index halodb.idx_mir_psr_id_delete_log_entity_id on
    halodb.mir_psr_id_delete_log (
        entity_id
    );

