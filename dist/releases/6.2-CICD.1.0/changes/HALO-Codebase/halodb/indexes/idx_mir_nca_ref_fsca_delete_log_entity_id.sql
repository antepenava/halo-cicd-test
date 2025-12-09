-- liquibase formatted sql
-- changeset HALODB:1764329212638 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_nca_ref_fsca_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_nca_ref_fsca_delete_log_entity_id.sql:null:12c2c9cec18abd6761625e8414f04f6cfe9566d3:create

create index halodb.idx_mir_nca_ref_fsca_delete_log_entity_id on
    halodb.mir_nca_ref_fsca_delete_log (
        entity_id
    );

